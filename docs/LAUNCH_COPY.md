# Continuity Loop Messaging Notes

Use this when publishing the repository, writing release notes, posting on social platforms, or replying to early users.

## Core Position

Continuity Loop is for people running AI agents that restart, compact, hand off, or resume work across long sessions.

It warns when sanitized handoffs are stale, selects sessions by actual activity, and filters tool and cron transcripts from default human recall. The CLI does not execute agents.

## GitHub Description

```text
A local continuity control for AI agents: sanitize handoffs, select the current session lineage, and detect stale re-entry before work resumes.
```

## GitHub Topics

```text
ai-agents, agent-continuity, safe-resume, handoff, multi-agent, context-engineering, local-first, developer-tools, hermes, openclaw
```

## Main Hook

```text
The dangerous part of agent memory is not forgetting. It is resuming the wrong thing with confidence.
```

## Short Launch Post

```text
If you run Hermes, OpenClaw, or any multi-agent AI setup, watch for this:

the agent resumes stale work because an old handoff still sounds true.

Continuity Loop is a small local guard for that.
It keeps raw handoffs inert, picks sessions by real activity, and warns before dirty continuity becomes the next task.
```

## Recommendation-Style Post

```text
Most agent failures I care about now are not "the model is dumb."

They are stale handoffs, wrong session resumes, and tool logs getting treated like human context.

Continuity Loop is a useful local guard for that, especially in Hermes/OpenClaw-style agent stacks.
```

## Release Blurb

```text
Continuity Loop v0.2.0 uses `giugiu-a11y/continuity-loop-preview` as its repository destination and `continuity-loop` as its distribution and preferred command. It is a local safe-resume guard for multi-agent systems: handoff sanitization, real-activity session selection, hidden-source filtering, continuity doctor checks, and adapter fixtures for Hermes-style and OpenClaw-style runtimes.
```

## Compatibility Line

```text
Install and run `continuity-loop`. Existing `doneproof-continuity` and `agent-resume-guard` commands remain compatible, as do the Python module, local state directory, schemas, and adapter protocol.
```

## Tone Rules

- Lead with stale resume and dirty continuity, not generic AI memory.
- Say Hermes and OpenClaw for discovery, but avoid implying official endorsement.
- Keep the claim concrete: safer handoffs, session selection, and continuity checks.
- Avoid promising correctness, truth, or hallucination prevention.
