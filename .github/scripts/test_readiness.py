import unittest
from unittest.mock import patch
from urllib.error import HTTPError

import readiness
import web_inputs

RUN = dict(id=19, path=".github/workflows/coveralls.yml", head_branch="master",
           head_sha="abc", event="push", run_attempt=2, status="in_progress",
           html_url="https://example.test/19")
GATE = dict(name="ci-ready", head_sha="abc", run_id=19, run_attempt=2,
            status="completed", conclusion="success")


class ReadinessTest(unittest.TestCase):
    def test_release_does_not_depend_on_pages(self):
        for run in (RUN, dict(RUN, status="completed", conclusion="failure")):
            self.assertTrue(readiness.ready(run, [GATE, dict(name="deploy")]))

    def test_pending_and_missing(self):
        self.assertFalse(readiness.ready(RUN, []))
        self.assertFalse(readiness.ready(RUN, [dict(GATE, status="queued")]))
        with self.assertRaisesRegex(ValueError, "Re-run all"):
            readiness.ready(dict(RUN, status="completed"), [])

    def test_terminal_failure_and_duplicate(self):
        for result in ("skipped", "cancelled", "timed_out", "failure", "neutral", None):
            with self.subTest(result=result), self.assertRaises(ValueError):
                readiness.ready(RUN, [dict(GATE, conclusion=result)])
        with self.assertRaises(ValueError):
            readiness.ready(RUN, [GATE, GATE])
        with self.assertRaises(ValueError):
            readiness.ready(dict(RUN, conclusion="cancelled"), [GATE])

    def test_job_identity(self):
        for change in (dict(head_sha="other"), dict(run_attempt=1), dict(run_id=20)):
            with self.subTest(change=change), self.assertRaises(ValueError):
                readiness.ready(RUN, [dict(GATE, **change)])

    @patch("readiness.get")
    def test_wrong_workflow_event_ref_or_sha(self, get):
        for change in (dict(event="pull_request"), dict(event="workflow_dispatch"),
                       dict(head_branch="other"), dict(head_sha="other"),
                       dict(path=".github/workflows/publish.yml")):
            get.return_value = {"total_count": 1, "workflow_runs": [dict(RUN, **change)]}
            with self.subTest(change=change), self.assertRaises(ValueError):
                readiness.latest("abc")

    @patch("readiness.get")
    def test_pagination(self, get):
        get.side_effect = [{"total_count": 2, "jobs": [{"name": "test"}]},
                           {"total_count": 2, "jobs": [GATE]}]
        self.assertTrue(readiness.ready(RUN, readiness.jobs_for(RUN)))
        self.assertIn("attempts/2/jobs?per_page=100&page=2", get.call_args.args[0])

    @patch("readiness.time.sleep")
    @patch("readiness.time.monotonic", side_effect=[0, 0, 180])
    @patch("readiness.get", return_value={"total_count": 0, "workflow_runs": []})
    def test_missing_run_deadline(self, *_):
        with self.assertRaisesRegex(TimeoutError, "No matching master push"):
            readiness.wait("abc")

    @patch("readiness.time.sleep")
    @patch("readiness.time.monotonic", side_effect=[0, 0, 23 * 60])
    @patch("readiness.latest", return_value=RUN)
    @patch("readiness.jobs_for", return_value=[])
    def test_pending_deadline(self, *_):
        with self.assertRaisesRegex(TimeoutError, "Timed out"):
            readiness.wait("abc")

    @patch("readiness.time.sleep")
    @patch("readiness.jobs_for")
    @patch("readiness.latest")
    def test_recheck_latest_attempt_before_success(self, latest, jobs, sleep):
        rerun = dict(RUN, run_attempt=3)
        latest.side_effect = [RUN, rerun, rerun, rerun]
        jobs.side_effect = [[GATE], [dict(GATE, run_attempt=3)]]
        readiness.wait("abc")
        sleep.assert_called_once_with(15)

    @patch.dict("os.environ", GITHUB_REPOSITORY="owner/repo", GH_TOKEN="test")
    @patch("readiness.time.sleep")
    @patch("readiness.urlopen")
    def test_retry_transient_errors_only(self, request, sleep):
        for code, count in ((403, 1), (404, 1), (429, 3), (503, 3)):
            request.reset_mock()
            request.side_effect = HTTPError("https://example.test", code, "", {}, None)
            with self.assertRaises(HTTPError):
                readiness.get("runs")
            self.assertEqual(request.call_count, count)


class WebInputsTest(unittest.TestCase):
    @patch("web_inputs.subprocess.check_output")
    def test_pr_diff_and_missing_base(self, git):
        self.assertTrue(web_inputs.needs_build("0" * 40, "head", False))
        git.assert_not_called()
        git.side_effect = ["common\n", b"", b"lib/feature.dart\0"]
        self.assertFalse(web_inputs.needs_build("base", "head", True))
        self.assertIn("common", git.call_args.args[0])
        self.assertTrue(web_inputs.needs_build("base", "head", False))

    @patch.dict("os.environ", GITHUB_SHA="old")
    @patch("web_inputs.api")
    def test_docs_change_allowed_but_new_example_supersedes(self, api):
        def tree(**entries):
            return {"truncated": False, "tree": [{"path": key, "sha": value}
                    for key, value in entries.items()]}

        for new_example in ("same", "different"):
            api.side_effect = [
                {"commit": {"sha": "master"}},
                tree(**{".github": "gh", "doc": "new", "example": new_example}),
                tree(workflows="one"),
                tree(**{".github": "gh", "doc": "old", "example": "same"}),
                tree(workflows="one"),
            ]
            self.assertEqual(web_inputs.is_current(), new_example == "same")

    @patch("web_inputs.api", return_value={"truncated": True})
    def test_incomplete_tree_fails(self, _):
        with self.assertRaises(ValueError):
            web_inputs.web_tree("sha")
