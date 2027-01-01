"""Verify the split demo APKs before publishing, then bind names to digests."""

import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import zipfile

APKS = {f"deeplink-x-demo-{abi}.apk": abi for abi in ("arm64-v8a", "armeabi-v7a", "x86_64")}
MANIFEST = "sha256.json"


def certificate(value):
    digest = value.strip().replace(":", "").lower()
    if not re.fullmatch("[0-9a-f]{64}", digest):
        raise ValueError("Invalid signing certificate fingerprint")
    return digest


def verify_signer(report, expected):
    # apksigner labels a single certificate by index or by signature scheme.
    # Count all records first so an extra, unfamiliar signer cannot be ignored.
    lines = report.splitlines()
    counts = [line for line in lines if line.startswith("Number of signers:")]
    subjects = [line for line in lines if " certificate DN:" in line]
    digests = [line for line in lines if " certificate SHA-256 digest:" in line]
    if counts != ["Number of signers: 1"] or len(subjects) != 1 or len(digests) != 1:
        raise ValueError("Expected one APK signer with one certificate")

    label, _, subject = subjects[0].partition(" certificate DN: ")
    if label not in ("Signer #1", "V2 Signer:") or not subject.strip():
        raise ValueError("Unrecognized APK signer label or missing identity")
    if re.search(r"\bCN\s*=\s*Android Debug\s*(?:,|$)", subject, re.IGNORECASE):
        raise ValueError("Debug signing is forbidden for releases")

    digest_label, _, digest = digests[0].partition(" certificate SHA-256 digest: ")
    if digest_label != label or certificate(digest) != certificate(expected):
        raise ValueError("Unexpected APK signing certificate")


def verify_identity(badging, signers, version, expected):
    package = re.search(r"^package: (.*)$", badging, re.MULTILINE)
    fields = dict(re.findall(r"(\w+)='([^']*)'", package[1])) if package else {}
    if (fields.get("name") != "io.github.deeplinkx.demo"
            or fields.get("versionName") != version
            or int(fields.get("versionCode", "0")) <= 0):
        raise ValueError("Unexpected APK package or version")
    verify_signer(signers, expected)
    return int(fields["versionCode"])


def verify_apk(tools, path, abi, version, expected):
    with zipfile.ZipFile(path) as archive:
        abis = {name.split("/")[1] for name in archive.namelist()
                if name.startswith("lib/") and name.endswith(".so")}
    if abis != {abi}:
        raise ValueError(f"Unexpected native libraries for {path.name}")
    badging = subprocess.check_output([tools / "aapt", "dump", "badging", path], text=True)
    signers = subprocess.check_output(
        [tools / "apksigner", "verify", "--verbose", "--print-certs", path], text=True
    )
    return verify_identity(badging, signers, version, expected)


def digests(directory, with_manifest):
    expected = set(APKS)
    if with_manifest:
        expected.add(MANIFEST)
    if {p.name for p in directory.iterdir()} != expected:
        raise ValueError("Unexpected or missing release files")
    if any(p.is_symlink() or not p.is_file() for p in directory.iterdir()):
        raise ValueError("Expected regular files")
    return {name: "sha256:" + hashlib.sha256((directory / name).read_bytes()).hexdigest()
            for name in APKS}


def verified_manifest(directory):
    actual = digests(directory, with_manifest=True)
    if actual != json.loads((directory / MANIFEST).read_text()):
        raise ValueError("Downloaded APKs differ from the signing job")
    return actual


if __name__ == "__main__":
    folder = Path(os.environ["RUNNER_TEMP"]) / "demo-apks"
    manifest = digests(folder, with_manifest=False)
    codes = {verify_apk(Path(sys.argv[1]), folder / name, abi,
                        os.environ["GITHUB_REF_NAME"][1:], os.environ["DEMO_SIGNER_SHA256"])
             for name, abi in APKS.items()}
    if len(codes) != len(APKS):
        raise ValueError("Split APKs must have distinct version codes")
    (folder / MANIFEST).write_text(json.dumps(manifest, sort_keys=True) + "\n")
