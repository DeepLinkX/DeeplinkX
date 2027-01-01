import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch
from zipfile import ZipFile

import demo_apks
import release_assets

CERT = "ab" * 32
SIGNER = ("Number of signers: 1\n"
          "Signer #1 certificate DN: CN=Release\n"
          "Signer #1 certificate SHA-256 digest: " + CERT)
V2_SIGNER = SIGNER.replace("Signer #1", "V2 Signer:")
PACKAGE = "package: name='io.github.deeplinkx.demo' versionCode='2123' versionName='2.4.0'"


class SigningWorkflowTest(unittest.TestCase):
    def test_signing_job_receives_environment_secrets_directly(self):
        workflow = Path(__file__).resolve().parents[1] / "workflows" / "publish.yml"
        # actionlint checks YAML syntax. Guard the job boundary that left the
        # reusable workflow with empty signing credentials in v2.5.0.
        jobs = workflow.read_text().split("\njobs:\n", 1)[1]
        signing = jobs.split("  demo-apks:\n", 1)[1].split("\n  publish:\n", 1)[0]
        self.assertIn("    environment: demo-signing", signing.splitlines())
        self.assertIn("    needs: [verify-tag-on-master, readiness]", signing.splitlines())
        self.assertIn("github.ref_protected", signing)
        self.assertIn("    steps:", signing.splitlines())
        self.assertNotIn("secrets: inherit", jobs)
        for key in ("DEMO_KEYSTORE_BASE64", "DEMO_KEYSTORE_PASSWORD",
                    "DEMO_KEY_ALIAS", "DEMO_KEY_PASSWORD"):
            mapping = key + ": ${{ secrets." + key + " }}"
            # Each key is checked, then used for keystore restoration or signing.
            self.assertEqual(signing.count(mapping), 2, key)
            self.assertNotIn("secrets." + key, jobs.replace(signing, ""))


class ApkTest(unittest.TestCase):
    def test_hosted_build_tools_signer_label(self):
        # The v2.4.0 runner reported V2 Signer, local Build Tools 36 used Signer #1.
        report = (V2_SIGNER + "\nV2 Signer: public key SHA-256 digest: " + "ff" * 32)
        self.assertEqual(2123, demo_apks.verify_identity(PACKAGE, report, "2.4.0", CERT))

    def test_reject_ambiguous_and_incomplete_signer_reports(self):
        for report in (SIGNER, V2_SIGNER):
            count, subject, digest = report.splitlines()
            for invalid in [
                subject + "\n" + digest, count + "\n" + digest, count + "\n" + subject,
                report.replace("signers: 1", "signers: 2"), report + "\n" + count,
                report + "\n" + digest, report + "\nOther certificate SHA-256 digest: " + CERT,
                report.replace(CERT, "ff" * 32), report.replace(CERT, "invalid"),
                report.replace("certificate SHA-256", "public key SHA-256"),
                report.replace("certificate SHA-256", "certificate SHA-1"),
                report.replace("CN=Release", "O=Example, CN=Android Debug"),
            ]:
                with self.subTest(report=invalid), self.assertRaises(ValueError):
                    demo_apks.verify_identity(PACKAGE, invalid, "2.4.0", CERT)
        for invalid in [V2_SIGNER.replace("V2 Signer:", "Unknown Signer:"),
                        V2_SIGNER.replace("V2 Signer:", "Signer #1", 1)]:
            with self.assertRaises(ValueError):
                demo_apks.verify_identity(PACKAGE, invalid, "2.4.0", CERT)

    def test_exact_identity(self):
        demo_apks.verify_identity(PACKAGE, SIGNER, "2.4.0", ":".join(["AB"] * 32))
        for badging, signer in [
            (PACKAGE.replace("2.4.0", "2.3.0"), SIGNER),
            (PACKAGE.replace("2123", "0"), SIGNER),
            (PACKAGE.replace("demo", "other"), SIGNER),
            (PACKAGE, SIGNER.replace(CERT, "ff" * 32)),
            (PACKAGE, "Signer #1 certificate DN: CN=Android Debug, O=Android\n" + SIGNER),
            (PACKAGE, SIGNER + "\n" + SIGNER), (PACKAGE, ""),
        ]:
            with self.assertRaises(ValueError):
                demo_apks.verify_identity(badging, signer, "2.4.0", CERT)

    def test_wrong_abi(self):
        with TemporaryDirectory() as tmp:
            path = Path(tmp) / "wrong.apk"
            with ZipFile(path, "w") as archive:
                archive.writestr("lib/x86_64/libapp.so", b"fixture")
            with self.assertRaisesRegex(ValueError, "native libraries"):
                demo_apks.verify_apk(None, path, "arm64-v8a", "2.4.0", CERT)

    def test_manifest_rejects_missing_unexpected_and_modified_files(self):
        with TemporaryDirectory() as tmp:
            folder = Path(tmp)
            for name in demo_apks.APKS:
                (folder / name).write_bytes(b"fixture")
            manifest = demo_apks.digests(folder, False)
            with self.assertRaises(ValueError):
                demo_apks.verified_manifest(folder)
            (folder / demo_apks.MANIFEST).write_text(json.dumps(manifest))
            self.assertEqual(demo_apks.verified_manifest(folder), manifest)
            (folder / name).write_bytes(b"changed")
            with self.assertRaisesRegex(ValueError, "differ"):
                demo_apks.verified_manifest(folder)
            (folder / "extra.apk").touch()
            with self.assertRaisesRegex(ValueError, "Unexpected"):
                demo_apks.verified_manifest(folder)


class ReleaseTest(unittest.TestCase):
    def setUp(self):
        self.asset = dict(name="example.apk", state="uploaded", digest="sha256:abc")
        self.expected = {"example.apk": "sha256:abc"}
        self.draft = dict(id=1, tag_name="v2.4.0", draft=True, assets=[])
        self.complete = dict(self.draft, assets=[self.asset])
        self.public = dict(self.complete, draft=False, html_url="https://example.test/1")

    def test_never_replace_existing_assets(self):
        for bad in (dict(self.asset, name="unknown"), dict(self.asset, state="starter"),
                    dict(self.asset, digest=None), dict(self.asset, digest="sha256:def")):
            with self.assertRaises(ValueError):
                release_assets.missing_assets(dict(self.draft, assets=[bad]), self.expected)
        with self.assertRaises(ValueError):
            release_assets.missing_assets(dict(self.draft, draft=False), self.expected)

    @patch("release_assets.gh")
    def test_only_confirmed_missing_release_can_be_created(self, gh):
        gh.side_effect = subprocess.CalledProcessError(1, ["gh"], stderr="HTTP 403")
        with self.assertRaises(subprocess.CalledProcessError):
            release_assets.find_release("owner/repo", "v2.4.0")
        gh.assert_called_once()
        gh.side_effect = [subprocess.CalledProcessError(1, ["gh"], stderr="HTTP 404"),
                          json.dumps([[self.draft]])]
        self.assertEqual(release_assets.find_release("owner/repo", "v2.4.0"), self.draft)

    @patch("release_assets.verified_manifest")
    @patch("release_assets.find_release")
    @patch("release_assets.gh")
    def test_resume_then_repeat_without_writes(self, gh, find, verify):
        verify.return_value = self.expected
        find.side_effect = [self.draft, self.public]
        gh.side_effect = ["", json.dumps(self.complete), json.dumps(self.public)]
        release_assets.publish("owner/repo", "v2.4.0", Path("test"))
        self.assertEqual(gh.call_args_list[0].args,
                         ("release", "upload", "v2.4.0", "--repo", "owner/repo", "test/example.apk"))
        self.assertIn("draft=false", gh.call_args_list[-1].args)
        gh.reset_mock()
        release_assets.publish("owner/repo", "v2.4.0", Path("test"))
        gh.assert_not_called()

    @patch("release_assets.verified_manifest")
    @patch("release_assets.find_release")
    @patch("release_assets.gh")
    def test_create_draft_but_do_not_publish_incomplete_upload(self, gh, find, verify):
        verify.return_value = self.expected
        find.side_effect = [None, self.draft]
        gh.side_effect = ["", "", json.dumps(self.draft)]
        with self.assertRaisesRegex(ValueError, "missing assets"):
            release_assets.publish("owner/repo", "v2.4.0", Path("test"))
        self.assertIn("--draft", gh.call_args_list[0].args)
        self.assertIn("--verify-tag", gh.call_args_list[0].args)
        self.assertFalse(any("PATCH" in call.args for call in gh.call_args_list))
