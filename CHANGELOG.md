# Changelog

All notable changes to Continuity Loop will be documented here.

## 0.2.0 - Release Candidate

- Aligned the distribution and preferred CLI on `continuity-loop` and set `giugiu-a11y/continuity-loop-preview` as the repository destination.
- Preserved `doneproof-continuity` and `agent-resume-guard` as compatibility commands.
- Preserved the `ai_agent_resume_guard` Python module, `.agent-resume/` state, schemas, and adapter contract.
- Separated positioning from any suite or master-brand claim.
- Rewrote public documentation around the verified re-entry cycle and made non-claims explicit.
- Pinned every external GitHub Action to a verified full commit SHA and upgraded checkout and Gitleaks to their current major releases.
- Corrected the public clone directory and documentation URL so the quick start follows the default `main` branch.
- Added a dedicated GitHub Security workflow for automated Gitleaks scanning on pull requests, pushes to `main`, manual dispatches, and weekly scheduled runs.
- Hardened prepublish checks so release readiness fails if the security workflow or required Gitleaks command disappears.
- Added project-file tests that lock release-readiness and security workflow expectations.
- Added CI and Security status badges to README.

## 0.1.0 - Private Incubation

- Added the AI Agent Resume Guard CLI.
- Added safe handoff sanitization.
- Added activity-based session lineage selection.
- Added a local continuity doctor.
- Added policy, session manifest, and adapter export schemas.
- Added the `ai-agent-resume-guard.adapter-export/v1` integration contract.
- Added generic, Hermes-style, and OpenClaw-style adapter fixtures.
- Added CI, package build checks, prepublish checks, and privacy checks.
