# Continuity Loop Rule For OpenClaw-Style Local Agent Stacks

Before worker continuation:

1. export a session manifest;
2. keep operational transcripts marked as `tool` or `cron`;
3. sanitize the raw handoff;
4. use activity-based lineage selection instead of session-id ordering.

Recommended commands:

```bash
continuity-loop ingest --adapter-export <exported-runtime-bundle.json>
continuity-loop pick-session --format json
continuity-loop doctor
```

Recommended local example:

```bash
continuity-loop ingest --adapter-export examples/openclaw-adapter-export.json
continuity-loop pick-session --format json
continuity-loop doctor
```
