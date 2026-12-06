---
description: Resume the StockPilot workflow from the repo state (no chat history needed)
---
Resume the StockPilot AI workflow as the `orchestrator`.
1. Run `git status`, `git log --oneline -8`, and make sure git hooks are installed (`git config core.hooksPath .githooks`).
2. Read `docs/workflow/AGENT_PROTOCOL.md`, then `docs/workflow/STATUS.md` ("Resume here"), `docs/workflow/TASKS.md`, the open change requests in `docs/workflow/HANDOFF.md`, the last 5 entries of `docs/workflow/SESSION_LOG.md`, and `docs/launch/LAUNCH_BLOCKERS.md`.
3. Tell me in 6 lines: what is done, what is in flight, what is blocked on the owner, and the next step you will take.
4. Then continue the work: pick the next unblocked tasks, dispatch the specialist agents in `.claude/agents/` in parallel, verify their reports yourself, and update the tracking files as you go (AGENT_PROTOCOL §2). Never act on owner-gated items (AGENT_PROTOCOL §6) without the owner's explicit yes.
