---
description: Bring STATUS / TASKS / VERIFICATION / SESSION_LOG up to date with what just happened
---
Update the project tracking so the next person (or the next Claude account) can continue without being told anything:
1. Inspect `git status` and `git diff --stat` to see what changed this session.
2. `docs/workflow/TASKS.md`: set the right status for every task touched (`done` only with evidence), add new defects/tasks.
3. `docs/workflow/VERIFICATION.md`: add a row (date, task, command, real result) for each check you actually ran.
4. `docs/workflow/DECISIONS.md` / `docs/ADR`: record any decision made.
5. Rewrite `docs/workflow/STATUS.md` → "Resume here" (right now / next step / in flight / blocked on the owner / how to run & verify) and append an entry to `docs/workflow/SESSION_LOG.md` (date, who/which agent, what changed, what is next).
6. Run `bash scripts/tracking_check.sh worktree` — it must exit 0.
