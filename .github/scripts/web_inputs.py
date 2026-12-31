"""Select the web build and guard serialized Pages deployments against stale input."""

import json
import os
import subprocess
import sys

INPUTS = (
    "example", "lib", "analysis_options.yaml", "pubspec.yaml", "pubspec.lock",
    ".fvmrc", ".github/workflows", ".github/scripts",
)


def needs_build(base, head, pull_request):
    if not base or base == "0" * 40:
        return True
    try:
        if pull_request:
            base = subprocess.check_output(
                ["git", "merge-base", base, head], text=True
            ).strip()
        paths = subprocess.check_output([
            "git", "diff", "--name-only", "--no-renames", "-z", base, head, "--",
            *INPUTS,
        ])
    except subprocess.CalledProcessError:
        print("Comparison unavailable, building the example.")
        return True
    return bool(paths)


def api(path):
    endpoint = f"repos/{os.environ['GITHUB_REPOSITORY']}/{path}"
    return json.loads(subprocess.check_output(["gh", "api", endpoint]))


def web_tree(ref):
    def tree(sha):
        data = api(f"git/trees/{sha}")
        if data["truncated"] is not False:
            raise ValueError("Incomplete tree for " + sha)
        return {entry["path"]: entry["sha"] for entry in data["tree"]}

    root = tree(ref)
    github = tree(root[".github"])
    return [github.get(path.removeprefix(".github/")) if path.startswith(".github/") else root.get(path)
            for path in INPUTS]


def is_current():
    sha = os.environ["GITHUB_SHA"]
    master = api("branches/master")["commit"]["sha"]
    if master == sha or web_tree(master) == web_tree(sha):
        return True
    print(f"Skipping obsolete Pages build {sha}, master is {master}")
    return False


if __name__ == "__main__":
    if sys.argv[1] == "current":
        name, result = "current", is_current()
    else:
        event = os.environ["GITHUB_EVENT_NAME"]
        name = "web_required"
        if event == "workflow_dispatch":
            result = os.environ["DEPLOY_PAGES"] == "true"
        else:
            result = needs_build(os.environ["BASE"], os.environ["HEAD_SHA"],
                                 event == "pull_request")
    with open(os.environ["GITHUB_OUTPUT"], "a") as output:
        print(f"{name}={str(result).lower()}", file=output)
