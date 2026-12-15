# Continuity Loop

[![CI](https://github.com/giugiu-a11y/continuity-loop-preview/actions/workflows/ci.yml/badge.svg)](https://github.com/giugiu-a11y/continuity-loop-preview/actions/workflows/ci.yml)
[![Security](https://github.com/giugiu-a11y/continuity-loop-preview/actions/workflows/security.yml/badge.svg)](https://github.com/giugiu-a11y/continuity-loop-preview/actions/workflows/security.yml)

**Pick the right agent session after a restart.**

Continuity Loop selects sessions by actual activity rather than session ID, sanitizes restart handoffs, and warns when a sanitized handoff is stale. The CLI does not execute agents.

It is built for Hermes-style orchestrators, OpenClaw-style local stacks, coding agents, and custom runtimes that restart, compact, delegate, or cross long-running session boundaries.

## Why Restart Context Matters

Agent systems often fail before model intelligence becomes the problem:

- an old handoff is injected as if it were a live instruction;
- a fresh request accidentally resumes an unrelated task;
- the newest-looking session ID is not the lineage with the latest real activity;
- tool and cron transcripts overpower human context;
- a sanitized handoff becomes older than the raw handoff it was meant to control.

Continuity Loop turns that fragile re-entry into an inspectable local cycle:

```text
export runtime state
        ↓
sanitize handoff
        ↓
select current lineage
        ↓
run continuity doctor
        ↓
resume only with explicit current intent
```

## What It Does

- sanitizes raw handoffs into inert continuity pointers;
- selects the freshest visible session lineage by `last_activity_at`;
- excludes operational sources such as `tool` and `cron` from default human recall;
- warns when the safe handoff is stale relative to the raw handoff;
- validates continuity state with a local `doctor`;
- exposes versioned schemas and an adapter-export contract for runtime integrations.

## What It Does Not Claim

Continuity Loop does not execute your agent, detect infinite execution loops, prove that a model answer is correct, or make raw memory trustworthy. It controls the boundary immediately before an agent re-enters prior work.

## Quick Start

Requires Python 3.10+. The commands below use a POSIX shell (macOS or Linux).

```bash
git clone https://github.com/giugiu-a11y/continuity-loop-preview.git
cd continuity-loop-preview
python3 -m venv .venv
. .venv/bin/activate
python -m pip install .
continuity-loop init
continuity-loop ingest --adapter-export examples/multi-lineage-adapter-export.json
continuity-loop pick-session --format json
continuity-loop doctor
```

The example should select `20260417_busy_root`: it has the latest human activity,
even though its session ID sorts before the others. The newer tool and cron
entries are ignored by default. The example uses synthetic data and writes local
state in `.agent-resume/`; it does not start an agent.

To try your own data, follow the [adapter export guide](docs/ADAPTER_CONTRACT.md).

## Commands

```bash
continuity-loop init
continuity-loop ingest --adapter-export path/to/runtime-export.json
continuity-loop ingest --manifest path/to/session-manifest.json
continuity-loop handoff-sanitize
continuity-loop pick-session
continuity-loop doctor
continuity-loop schema --kind policy
continuity-loop schema --kind session-manifest
continuity-loop schema --kind adapter-export
```

## Compatibility

Version `0.2.0` makes the product identity match the install and first-use path without breaking existing automation.

- distribution: `continuity-loop`
- Python module: `ai_agent_resume_guard`
- compatibility commands: `doneproof-continuity`, `agent-resume-guard`
- adapter contract: `ai-agent-resume-guard.adapter-export/v1`
- local state directory: `.agent-resume/`

Existing automation can migrate to `continuity-loop` when convenient. All three commands call the same implementation; the Python module, local state, schemas, and adapter contract remain unchanged.

## Related Tool

[DoneProof](https://github.com/giugiu-a11y/doneproof) records local execution evidence before work is called done.

## Status

The `0.2.0` release candidate is a code preview. The current scope is deliberately local and reviewable: handoff sanitization, lineage selection, source filtering, schemas, adapter fixtures, and continuity diagnostics.

## Docs

- [Architecture](docs/ARCHITECTURE.md)
- [Adapter Contract](docs/ADAPTER_CONTRACT.md)
- [Integrations](docs/INTEGRATIONS.md)
- [Field Lessons](docs/FIELD_LESSONS.md)
- [Release Checklist](docs/RELEASE_CHECKLIST.md)
- [Roadmap](ROADMAP.md)
- [Support](SUPPORT.md)
