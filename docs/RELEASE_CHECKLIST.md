# Release Checklist

Use this before merging the identity migration, tagging a release, or publishing a package.

## Required Gates

```bash
make prepublish
bash scripts/prepublish_check.sh
bash scripts/privacy_check.sh
gitleaks detect --source . --redact
python -m build
python -m twine check dist/*
```

## Public Surface Review

- README explains the pain clearly in the first screen.
- GitHub description names the category and mechanism: local continuity control, sanitized handoffs, current-lineage selection, and stale re-entry checks.
- GitHub topics match `docs/LAUNCH_COPY.md` and emphasize `agent-continuity`, `safe-resume`, `handoff`, `context-engineering`, and `local-first`.
- Launch copy is reviewed in `docs/LAUNCH_COPY.md`.
- Docs match the current CLI behavior.
- Examples are synthetic and do not describe a private system.
- No local absolute paths appear in tracked files or package artifacts.
- No personal emails, secrets, tokens, credentials, or session data appear.
- No private project names, customer names, internal repo names, or private workflows appear.
- Security policy, contribution guide, code of conduct, changelog, and license are present.

## Code Preview

The `0.2.0` release candidate can be shared as an untagged code preview after local checks and public surface review.

## Stable GitHub Release Steps

- Merge the reviewed identity migration only after the product gates pass.
- Confirm CI and Security workflows pass on GitHub.
- Keep `.github/workflows/security.yml` active with a `gitleaks` scan.
- Enable secret scanning and push protection when available.
- Protect `main` with CI and Security checks required.
- Require independent external confirmation of the problem and one repeat external use, plus final privacy review and owner approval.
- Create a signed or clearly authored `v0.2.0` tag only after those gates pass.
- Draft release notes from `CHANGELOG.md`.
- Do not describe clone traffic, stars, or repository visibility as adoption.

## Package Release Steps

- Build from a clean working tree.
- Run `twine check` against the generated artifacts.
- Inspect `sdist` and `wheel` contents before upload.
- Publish only after the GitHub release is green.
