import plistlib
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import ios_visibility


class IOSVisibilityTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.app = Path(tmp.name)
        self.profile = self.app / "profile.plist"

    def verify(self, sdk, entries, *, linked=None, expected=None):
        key = "LSApplicationQueriesSchemes"
        self.profile.write_bytes(plistlib.dumps({key: entries if expected is None else expected}))
        info = {"DTSDKName": "iphoneos" + sdk, key: entries}
        (self.app / "Info.plist").write_bytes(plistlib.dumps(info, fmt=plistlib.FMT_BINARY))
        output = "    minos 15.0\n      sdk " + (linked or sdk) + "\n"
        with patch("ios_visibility.subprocess.check_output", return_value=output):
            ios_visibility.check(self.app, self.profile)

    def test_linked_sdk_limits(self):
        for sdk, limit in [("26.4", 50), ("27.0", 25), ("28.1", 25)]:
            entries = [f"scheme{i}" for i in range(limit)]
            self.verify(sdk, entries)
            with self.assertRaises(ValueError):
                self.verify(sdk, entries + ["extra"])

    def test_wrong_sdk_or_profile_and_duplicates(self):
        with self.assertRaisesRegex(ValueError, "metadata"):
            self.verify("26.0", ["maps"], linked="27.3")
        with self.assertRaisesRegex(ValueError, "one linked"):
            self.verify("26.0", ["maps"], linked="26.0\n  sdk 27.0")
        with self.assertRaisesRegex(ValueError, "profile"):
            self.verify("27.3", ["maps"], expected=["whatsapp"])
        with self.assertRaisesRegex(ValueError, "Duplicate"):
            self.verify("27.3", ["maps", "MAPS"])

    def test_profiles_preserve_runner_metadata(self):
        ios = Path(__file__).resolve().parents[2] / "example/ios"

        def metadata(file):
            data = plistlib.loads(file.read_bytes())
            del data["LSApplicationQueriesSchemes"]
            return data

        runner = metadata(ios / "Runner/Info.plist")
        for profile in (ios / "profiles").glob("*.plist"):
            self.assertEqual(metadata(profile), runner, profile.name)
