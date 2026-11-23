# Continuity Loop Rule For Hermes-Style Systems

Before resuming prior work:

1. sanitize the raw handoff;
2. pick the freshest session lineage by real latest activity;
3. do not continue prior work unless the new user message explicitly asked to resume, continue, or inspect it.

Recommended commands:

```bash
continuity-loop ingest --adapter-export <exported-runtime-bundle.json>
continuity-loop pick-session --format json
continuity-loop doctor
```

Recommended local example:

```bash
continuity-loop ingest --adapter-export examples/hermes-adapter-export.json
continuity-loop doctor
```
