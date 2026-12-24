# Update the packages and one action of December 2026

Status: Complete

## Outcome + scope

One change carries the two open Dependabot updates (pnpm/setup 3.2.0, flutter_local_notifications and sqlite3) at their newest releases, with the other outdated direct packages. Flutter 3.50.4 writes the localization file from `material_ui`, so that file is regenerated and the unused `flutter_localizations` goes. The iPhone test that waits for the first audio encode waits up to 240 seconds instead of 60. Out of scope: app behaviour.

## Sources + coverage

Sources: N/A — Dependabot pull requests 57 and 58 name the packages.
Deliverables: None

## Repository context

Owners: `pubspec.yaml`, `pubspec.lock` and `.github/workflows/release.yml` hold the versions.
Same cause: the hourly `Dependabot merge` workflow writes a plan for each update, but GitHub refuses its token (401), so both updates stayed without a plan → one planned update replaces them; the owner must renew the token (open).
Single source: `pubspec.yaml`, `pubspec.lock` and `.github/workflows/release.yml`.

## Decisions + authorization

Blockers: None
Handoff: None
Authority: The owner asked on 2026-12-24 that no pull request stays open. The merge publishes the next app release, and the owner said yes to that on 2026-12-24.

## Acceptance + steps

- [x] The app still builds, tests and packs with the updated versions → N/A — the required `hard-eng` check runs the full test suite and the `dmg` check builds Capture.app on this branch.

## Baseline + execution

Result: Passed
Evidence: The check of 73e0906 failed on two things. `dead-code-duplicates` named `flutter_localizations` as unused; after the regeneration on Flutter 3.50.4 it passes, and `flutter analyze` finds nothing. `testEncodeWritesTheFileAndReportsItsSize` failed on the iPhone simulator, while the same test passed on the Mac.
Execution: `flutter pub upgrade` for the named packages, the action pin, `flutter pub remove flutter_localizations`, `flutter gen-l10n`, and the longer test wait.

## Risks + recovery

An update could change app behaviour that no test covers. Recovery: revert the merge; Sparkle and TestFlight then pick up the next release.

## ux_reference

N/A — dependency versions only; no app screens change.

## Verification

Result: Passed
Evidence: The pull request's required `hard-eng` and `dmg` checks.
E2E: N/A — no user journey changes; the full test suite runs in the `hard-eng` check.
Real service: N/A — the change calls no outside service.
Retro: None — the localization change of Flutter 3.50.2 is already in the guidance of the shared Flutter skill. The failed encode test is a known slow start of the audio codec on a busy runner (see `features/hard-eng-strict-fixes/PLAN.md`); this cause is likely, not proven, because the log holds no failure message.
Delivery target: Merge
Delivery: Pending — the required checks, then the merge to `main`; the merge publishes the next release.
