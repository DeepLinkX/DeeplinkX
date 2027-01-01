# CI and automatic releases

[CI and example](workflows/coveralls.yml) runs for every PR targeting master and every push to master. Only PR runs cancel older work. The workflow path also serves the coverage badge in the README.

| Job | Pass condition |
| --- | --- |
| `test` | Formatting, analysis, tests, 100% line coverage including the configurator, and Coveralls succeed. |
| `pub-readiness` | Current Pana awards full points and the publish dry run succeeds. |
| `workflow-checks` | The SDK pin matches, workflow lint and script tests pass, and the job determines whether the web example needs a rebuild. |
| `example` | Example tests pass. Changes to [web inputs](scripts/web_inputs.py) also require a Wasm build and artifact upload. |
| `ios-visibility` | The unsigned iOS example matches the social profile and the query limit for the SDK linked into Runner. |
| `ci-ready` | All five jobs explicitly succeeded on the same run. |

## Pages

A PR uploads only a test artifact. A master push deploys its own Pages artifact after the gate passes. Deployment runs one at a time and skips stale inputs. A later documentation-only change does not invalidate the build.

For diagnostics, run **CI and example** from the Actions tab. To redeploy, select **master** and enable **Redeploy the verified master example**. This also requires the successful master push for that exact SHA. A manual run cannot qualify a release.

## Local checks

Use a clean checkout without local package overrides. Run from the repository root with the pinned FVM SDK, Python 3.9 or later, Go and the WebP tools. To use a verified local actionlint 1.7.12 binary instead of Go, set `ACTIONLINT` to its absolute path.

```sh
bash .github/scripts/lint-workflows.sh
python3 -B -m unittest discover -s .github/scripts -p 'test_*.py'
fvm flutter pub get
fvm dart format --output=none --set-exit-if-changed .
fvm flutter analyze --no-pub
fvm flutter test --no-pub --coverage
fvm dart pub global activate pana
fvm dart pub global run pana --exit-code-threshold 0 .
fvm flutter pub publish --dry-run
(cd example && fvm flutter pub get && fvm flutter test --no-pub)
(cd example && fvm flutter build web --no-pub --release --wasm --base-href /DeeplinkX/)
```

Check the LCOV assertion in `test`. A missing configurator or any uncovered line must fail. Use normal dependency resolution for the Android release build so Flutter regenerates its release plugin registry.

Keep direct actions and the external publishing workflow pinned to full SHAs. After changing action references, regenerate [actions.lock](workflows/actions.lock) with the [official extension](https://docs.github.com/en/actions/how-tos/secure-your-work/lock-workflow-dependencies) using `gh actions-lock --no-narrow`, inspect the transitive changes, then run `gh actions-lock --verify`. Review the external publisher's internal pins separately. Never auto-accept moved references. Run `fvm flutter pub outdated` in the root and example when reviewing Dart dependencies.

## Rollout checklist

1. Preserve two rulesets for `refs/tags/v*`. Restrict creation to repository admins and block updates and deletions separately without bypass. Hold release tags during credential migration.
2. Restrict `github-pages` to the branch `master`. Restrict `demo-signing` and `pub.dev` to tags matching `v*`. Use separate branch and tag filters. Confirm [pub.dev automated publishing](https://pub.dev/packages/deeplink_x/admin) requires the `pub.dev` environment for DeepLinkX/DeeplinkX and its version tags.
3. Before releasing from these workflows, provision `DEMO_KEYSTORE_BASE64`, `DEMO_KEYSTORE_PASSWORD`, `DEMO_KEY_ALIAS` and `DEMO_KEY_PASSWORD` in the signing environment from trusted storage. Set the environment variable `DEMO_SIGNER_SHA256` to the certificate fingerprint verified independently against a previous known good APK. Never derive it from a candidate build. Verify the migration before removing the old repository secrets. Keep tags paused if either prerequisite is unconfirmed.
4. Verify docs-only, code, fork and Dependabot PRs, two rapid master pushes and a negative gate test. Ensure PRs have neither release secrets nor write or OIDC access. Confirm the GitHub Actions check names on a fresh PR before requiring `test`, `pub-readiness` and `ci-ready` on master. Require up-to-date branches. Retain the PR requirement with zero peer approvals for a single maintainer. Remove blanket admin bypass once recovery is documented.
5. Test action pin enforcement and prohibited tag and environment operations in an isolated repository before tightening policy. Keep secret scanning, push protection and Actions CodeQL enabled. Review findings privately.
6. Measure runner seconds and elapsed time separately for ten comparable runs of each event type, distinguishing web builds. Check for zero automatic Pages polling jobs. Investigate median regressions over 15% without relaxing quality checks.

## Release and recovery

The `demo-apks` job runs directly in [publish.yml](workflows/publish.yml) on protected version tag pushes in `DeepLinkX/DeeplinkX`. It reads the four signing secrets from `demo-signing` at the steps that need them. Keep this job in the release workflow. Moving it to a reusable workflow would [require the caller to pass each secret](https://docs.github.com/en/actions/how-tos/reuse-automations/reuse-workflows), even with an environment on the called job. Other eligible workflows can still access any repository copies. Retire those copies only after independently confirming signing through the environment and securing recovery material.

The manual [migration workflow](workflows/migrate-demo-signing.yml) is separate from releases. Its GitHub App policy binds authentication to the reviewed migration commit, actor, workflow, branch and manual event. It rejects a populated destination. Do not broaden that policy for normal releases or rerun migration to troubleshoot a signing failure.

An authorized release tag starts the workflow automatically. Only tag a verified master commit that contains these workflows. The exact version must match the package. The gate waits up to three minutes for the master push and up to 23 minutes overall. It checks the latest attempt and excludes PR and manual runs. If a partial rerun lacks `ci-ready`, rerun **all jobs on the original master push**, then retry the failed tag jobs.

Before publication, validate the signer, application ID, version, native libraries and distinct version codes for all three ABI splits. The internal artifact contains three APKs and their digest manifest for seven days. The public release contains only the APKs.

The verifier requires a successful `apksigner verify --verbose --print-certs` and exactly one signer. Local Build Tools 36 printed `Signer #1` for the 2.4.0 APKs. The [2.4.0 runner](https://github.com/DeepLinkX/DeeplinkX/actions/runs/52953359107/job/163949021760) printed `V2 Signer:`. The certificate DN and SHA-256 digest must use the same label. If the format changes, reproduce it with a trusted release and add a test before accepting it. Never substitute the public key digest or update the fingerprint from a failed build.

If pub.dev succeeded, rerun only the failed GitHub Release job with the original artifact. Matching assets are preserved. Missing draft assets can be resumed. A digest mismatch, unexpected asset, incomplete published release or expired artifact requires recovery review. Never move a tag or repeat a successful pub.dev publication.

To roll back, pause tagging and restore compatible required checks before reverting the CI entry point and readiness consumer together. Keep tag and credential protections in place. If emergency access is needed, record the affected SHA, reason, approver and temporary ruleset change. Restore protection promptly, verify the settings and rerun checks before resuming releases.
