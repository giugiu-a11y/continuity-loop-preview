# Project Status

## Continuity Loop

- Status: release candidate; not released
- Version: `0.2.0`
- Category: local continuity control for AI agent re-entry
- Goal: make agent re-entry inspectable before prior work becomes active again
- Audience: local agent runtimes that export session metadata and optional handoffs

## Current Scope

- local CLI with canonical `continuity-loop` and compatible `doneproof-continuity` and `agent-resume-guard` commands
- versioned adapter export contract
- safe handoff sanitizer
- latest-activity session-lineage picker
- continuity doctor
- policy, manifest, and adapter schemas
- Hermes-style, OpenClaw-style, and generic integration fixtures
- privacy, package, CI, and release checks

## Explicit Non-Scope

- executing the agent
- detecting infinite execution loops
- hosted memory or telemetry
- provider-specific orchestration
- background synchronization
- correctness or hallucination guarantees

## Compatibility Rule

The `0.2.0` identity migration sets the distribution and preferred CLI to `continuity-loop` and targets `giugiu-a11y/continuity-loop-preview` on GitHub. The former `doneproof-continuity` and original `agent-resume-guard` commands remain compatible, as do the Python module, local storage, schemas, and adapter protocol.

## Release Rule

A public release requires behavior-matched docs, local test and package checks, privacy review, and a clean diff without private paths, names, runtime details, or secrets.
