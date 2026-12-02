# Agent log

Every agent (Claude Code, Codex, ChatGPT) appends an entry here when it stops working on this repository, newest at the bottom. Keep entries short. This repository is public: follow the rules in `docs/CONTEXT.md` and `AGENTS.md`.

Template:

```
## YYYY-MM-DD · <agent and model> · <branch or commit>
- Changed:
- Verified:
- Pending / next:
```

## 2026-12-01 · Codex (ChatGPT) · PR #15 and follow-ups (reconstructed by Claude Code from the Codex thread)
- Changed: production portfolio (admin, bilingual profile, résumé, cases, posts), Coolify deployment, favicons and social metadata.
- Verified: CI, accessibility and staging smoke.
- Pending / next: full career and Atlantis attribution.

## 2026-12-02 · Claude Code (Claude Opus 5.5) · PR #16 → `4366beb`
- Changed: full career on the résumé, `/projects`, eight seeded cases with an upsert, EN/PT flag toggle, smoke test for the new pages.
- Verified: 21 tests and RuboCop in WSL, `db:seed` twice, screenshots at 1280 px and 390 px, CI green, production smoke.
- Pending / next: see `docs/STATUS.md`.

## 2026-12-02 · Claude Code (Claude Opus 5.5) · docs/agent-context
- Changed: AGENTS.md replaces the old agents.md and CLAUDE.md content; CLAUDE.md imports it; added docs/CONTEXT.md, docs/STATUS.md and this log; README seed note corrected.
- Verified: docs only.
- Pending / next: none.
