"""Resume a draft release safely. Never replace or delete an asset."""

import json
import os
from pathlib import Path
import subprocess
from urllib.parse import quote

from demo_apks import verified_manifest


def gh(*args):
    return subprocess.check_output(["gh", *args], text=True, stderr=subprocess.PIPE)


def find_release(repo, tag):
    endpoint = f"repos/{repo}/releases"
    try:
        return json.loads(gh("api", f"{endpoint}/tags/{quote(tag, safe='')}"))
    except subprocess.CalledProcessError as error:
        if "HTTP 404" not in (error.stderr or ""):
            raise

    # A tag lookup can omit unpublished drafts. A failed list must stop creation.
    pages = json.loads(gh("api", endpoint, "--paginate", "--slurp"))
    matches = [r for page in pages for r in page if r["tag_name"] == tag]
    if len(matches) > 1:
        raise ValueError("More than one release matches the tag")
    return matches[0] if matches else None


def missing_assets(release, expected):
    missing = set(expected)
    for asset in release["assets"]:
        name = asset["name"]
        if (name not in missing or asset["state"] != "uploaded"
                or asset.get("digest") != expected[name]):
            raise ValueError("Unexpected release asset, state or digest")
        missing.remove(name)
    if missing and not release["draft"]:
        raise ValueError("Published release is incomplete. Manual recovery required.")
    return sorted(missing)


def publish(repo, tag, directory):
    expected = verified_manifest(directory)
    release = find_release(repo, tag)
    if release is None:
        gh("release", "create", tag, "--repo", repo, "--draft", "--verify-tag",
           "--title", tag, "--generate-notes")
        release = find_release(repo, tag)
    if not release or release["tag_name"] != tag:
        raise ValueError("Could not verify the draft release")

    missing = missing_assets(release, expected)
    if not release["draft"]:
        print("Published assets already match")
        return
    if missing:
        gh("release", "upload", tag, "--repo", repo, *(str(directory / n) for n in missing))

    endpoint = f"repos/{repo}/releases/{release['id']}"
    updated = json.loads(gh("api", endpoint))
    if updated["tag_name"] != tag or not updated["draft"] or missing_assets(updated, expected):
        raise ValueError("Draft changed or missing assets")
    published = json.loads(gh("api", endpoint, "-X", "PATCH", "-F", "draft=false"))
    if published["draft"] or published["tag_name"] != tag or missing_assets(published, expected):
        raise ValueError("Published release verification failed")
    print(published["html_url"])


if __name__ == "__main__":
    publish(os.environ["GITHUB_REPOSITORY"], os.environ["GITHUB_REF_NAME"],
            Path(os.environ["RUNNER_TEMP"]) / "demo-apks")
