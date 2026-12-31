"""Wait for the exact master push, independent of the Pages deployment."""

import json
import os
import time
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

WORKFLOW = "coveralls.yml"
POLL = 15


def get(path):
    url = f"https://api.github.com/repos/{os.environ['GITHUB_REPOSITORY']}/actions/{path}"
    request = Request(url, headers={"Authorization": "Bearer " + os.environ["GH_TOKEN"]})
    for attempt in range(3):
        try:
            with urlopen(request, timeout=15) as response:
                return json.load(response)
        except HTTPError as error:
            error.close()
            if attempt == 2 or (error.code != 429 and error.code < 500):
                raise
        except (URLError, TimeoutError, ConnectionError):
            if attempt == 2:
                raise
        time.sleep(POLL)


def latest(sha):
    runs = get(f"workflows/{WORKFLOW}/runs?branch=master&event=push&head_sha={sha}&per_page=1")
    if runs["total_count"] == 0 and runs["workflow_runs"] == []:
        return None
    run, = runs["workflow_runs"]
    if (run["path"] != f".github/workflows/{WORKFLOW}" or run["head_sha"] != sha
            or run["event"] != "push" or run["head_branch"] != "master"
            or run["run_attempt"] < 1):
        raise ValueError("Unexpected master workflow identity")
    return run


def jobs_for(run):
    path = f"runs/{run['id']}/attempts/{run['run_attempt']}/jobs"
    jobs = []
    for page in range(1, 11):
        data = get(f"{path}?per_page=100&page={page}")
        jobs.extend(data["jobs"])
        if len(jobs) == data["total_count"]:
            return jobs
        if not data["jobs"]:
            break
    raise ValueError("Incomplete job response")


def ready(run, jobs):
    if run.get("conclusion") in ("cancelled", "timed_out", "skipped"):
        raise ValueError(f"Master run concluded {run['conclusion']}")
    gates = [job for job in jobs if job["name"] == "ci-ready"]
    if len(gates) > 1:
        raise ValueError("Duplicate ci-ready jobs")
    if gates:
        gate = gates[0]
        if (gate["run_id"] != run["id"] or gate["run_attempt"] != run["run_attempt"]
                or gate["head_sha"] != run["head_sha"]):
            raise ValueError("Stale ci-ready result")
        if gate["status"] == "completed":
            if gate["conclusion"] != "success":
                raise ValueError(f"ci-ready concluded {gate['conclusion']}")
            return True
    if run["status"] == "completed":
        raise ValueError("Missing completed ci-ready job. Re-run all jobs on the master push.")
    return False


def wait(sha):
    start = time.monotonic()
    while time.monotonic() - start < 23 * 60:
        run = latest(sha)
        if run is None:
            if time.monotonic() - start >= 180:
                raise TimeoutError("No matching master push after three minutes")
        else:
            print(f"{run['html_url']} attempt {run['run_attempt']} for {sha}", flush=True)
            if ready(run, jobs_for(run)):
                current = latest(sha)
                if (current and current["id"] == run["id"]
                        and current["run_attempt"] == run["run_attempt"]
                        and current.get("conclusion") == run.get("conclusion")
                        and time.monotonic() - start < 23 * 60):
                    print("ci-ready passed")
                    return
        time.sleep(POLL)
    raise TimeoutError("Timed out waiting for ci-ready")


if __name__ == "__main__":
    commit = os.environ["GITHUB_SHA"]
    try:
        wait(commit)
    except (ValueError, KeyError, TypeError, OSError) as exc:
        raise SystemExit(f"Master verification failed for {commit}: {exc}") from exc
