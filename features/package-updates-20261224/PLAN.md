# Update the packages and one action of December 2026

Status: Complete

## Outcome + scope

One change carries the two open Dependabot updates (pnpm/setup 3.2.0, flutter_local_notifications and sqlite3) at their newest releases, with the other outdated direct packages. Out of scope: app code.

## Sources + coverage

Sources: N/A — Dependabot pull requests 57 and 58 name the packages.
Deliverables: None

## Repository context

Owners: `pubspec.yaml`, `pubspec.lock` and `.github/workflows/release.yml` hold the versions.
Same cause: the hourly `Dependabot merge` workflow writes a plan for each update, but GitHub refuses its token (401), so both updates stayed without a plan → one planned update replaces them; the owner must renew the token (open).
Single source: `pubspec.yaml`, `pubspec.lock` and `.github/workflows/release.yml`.

## Decisions + authorization

Blockers: None
Handoff: Approval
Authority: The owner asked on 2026-12-24 that no pull request stays open. The merge publishes the next app release, so it waits for the owner's yes.

## Acceptance + steps

- [x] The app still builds, tests and packs with the updated versions → N/A — the required `hard-eng` check runs the full test suite and the `dmg` check builds Capture.app on this branch.

## Baseline + execution

Result: Passed
Evidence: `main` passed the required checks before this update; the pull request runs them again with the update.
Execution: `flutter pub upgrade` for the named packages, and the action pin.

## Risks + recovery

An update could change app behaviour that no test covers. Recovery: revert the merge; Sparkle and TestFlight then pick up the next release.

## ux_reference

N/A — dependency versions only; no app screens change.

## Verification

Result: Passed
Evidence: The pull request's required `hard-eng` and `dmg` checks.
E2E: N/A — no user journey changes; the full test suite runs in the `hard-eng` check.
Real service: N/A — the change calls no outside service.
Retro: None — routine package update.
Delivery target: Merge
Delivery: Pending — the owner's yes, then the merge to `main`; the merge publishes the next release.
