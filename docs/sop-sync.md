# Assistant–Human Sync Protocol

## Principles
- **Repo is the source of truth.** If it isn't in Git, it didn't happen.
- **Evidence first.** After you run steps, paste outputs into the relevant GitHub Issue.
- **Determinism.** Scripts idempotent; versions pinned where practical.

## Workflow
1. We propose steps in a GitHub Issue (label: `assistant-plan`).
2. You run the steps locally.
3. You capture outputs using the Issue template or attach files produced by:
   ```bash
   ./scripts/verify_env.sh > state/verify_env.txt
   ./scripts/collect_sysinfo.sh
   ```
   Commit `state/*` and link the commit in the issue.
4. If reality deviates, we open an ADR or update the issue with **Observed vs Expected**.

## “Sync Check” before each sprint
- Run `./scripts/verify_env.sh` and commit outputs.
- Paste `git rev-parse HEAD` to confirm commit hash we both reference.
- Note any local changes not committed.

## Don’ts
- Don’t run manual tweaks without noting them in the issue.
- Don’t rely on memory. Paste logs / screenshots as evidence.
