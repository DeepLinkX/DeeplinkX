"""Check the unsigned example against its linked SDK and selected source profile."""

import plistlib
import re
import subprocess
import sys
from pathlib import Path


def check(app, profile):
    build = subprocess.check_output(["xcrun", "vtool", "-show-build", app / "Runner"], text=True)
    versions = set(re.findall(r"^\s*sdk\s+(\d+(?:\.\d+)*)\s*$", build, re.MULTILINE))
    if len(versions) != 1:
        raise ValueError("Expected one linked iOS SDK across all architectures")
    sdk = versions.pop()
    major = int(sdk.split(".")[0])
    limit = 50 if 15 <= major < 27 else 25
    info = plistlib.loads((app / "Info.plist").read_bytes())
    if info["DTSDKName"] != "iphoneos" + sdk:
        raise ValueError("Packaged SDK metadata differs from the linked SDK")
    key = "LSApplicationQueriesSchemes"
    queries = info[key]
    if not isinstance(queries, list) or queries != plistlib.loads(profile.read_bytes())[key]:
        raise ValueError("Built queries differ from the selected profile")
    if len(queries) > limit or len({item.lower() for item in queries}) != len(queries):
        raise ValueError("Duplicate or over-budget queries in the built example")
    print(f"Linked iOS SDK {sdk}, {len(queries)}/{limit} entries in {profile.name}")


if __name__ == "__main__":
    check(Path(sys.argv[1]), Path(sys.argv[2]))
