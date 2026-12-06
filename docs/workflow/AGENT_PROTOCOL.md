# Agent protocol (every agent and every human teammate follows this)

StockPilot AI is a personalized equity-research and **paper-trading** copilot (educational, no real orders, no tailored buy/sell advice).
Two repos: **backend** (`stock_pilot_ai_backend_service`, FastAPI + Postgres) and **web** (`stock_pilot_ai_web_app`, Vite + React + TS). The same agents and workflow files live in both; the backend copy is canonical (`scripts/sync_workflow.sh` copies them to the web repo).

The goal of this protocol: **a new person, on a new Claude account, with no chat history, can clone both repos, run `/resume`, and continue exactly where the last person stopped.** The repo is the memory. Chat is not.

## 1. Start of every session (mandatory, takes 2 minutes)
1. `git status`, `git log --oneline -5`, `git branch --show-current` (work on `develop`).
2. Read `docs/workflow/STATUS.md` → section **"Resume here"** (what is happening, the next step, how to run things).
3. Read your task row(s) in `docs/workflow/TASKS.md` and the **Open change requests** in `docs/workflow/HANDOFF.md`.
4. Skim the last 5 entries of `docs/workflow/SESSION_LOG.md`.
5. Read your own agent file (`.claude/agents/<you>.md`) — mission, don'ts, definition of done.
(Claude Code does steps 1–3 for you via the `SessionStart` hook and the `/resume` command.)

## 2. The tracking contract — what you update, and when (this is how nobody has to re-tell the project history)
| Event | You MUST update, in the same change |
|---|---|
| You start a task | `TASKS.md`: status `in_progress`, your agent name, date |
| You finish (or stop) a task | `TASKS.md` status (`done` only if every acceptance bullet has evidence; else `partial`/`blocked` + exactly what is missing); a row in `VERIFICATION.md` (date, command, result); `STATUS.md` → "Done recently" |
| You make a decision or deviate from SPEC | `DECISIONS.md` row (+ `docs/ADR/NNN-*.md` if it has consequences) |
| API shape changes | `CONTRACT.md`, regenerate `docs/contracts/openapi.json` (`make openapi`), sync the web copy (`npm run gen:api`, `scripts/check_contract.sh`) |
| You cannot verify something (needs a key, an account, a real service) | `docs/VERIFIED.md` and `docs/RELEASE.md` §5 "Unverified", never silently "done" |
| You need a change in a file you do not own | A Change Request in `HANDOFF.md` ("Open change requests") — do not edit it |
| You find a defect you will not fix now | `TASKS.md` defect row or `HANDOFF.md` CR, with a repro command |
| You are blocked on the owner (credential, account, money, legal) | `TASKS.md` `blocked (owner)` + `STATUS.md` → "Blocked on the owner" with the exact action needed |
| **End of every session / turn that changed anything** | Rewrite `STATUS.md` → "Resume here" (see §3) and append an entry to `SESSION_LOG.md` |
The hooks enforce this: the `Stop` hook blocks a Claude session from ending when code changed but `STATUS.md` did not, and `.githooks/pre-commit` rejects commits with code changes but no `STATUS.md` change (`SKIP_TRACKING=1` only for typo-level commits).

## 3. How to write "Resume here" in STATUS.md (rewrite it, don't append)
Five short parts: **(1) Right now** — one paragraph of truth (what works, what is half-done). **(2) Next step** — the single most useful next action and the exact command/file to start with. **(3) In flight** — agents/branches/uncommitted work and where it lives. **(4) Blocked on the owner** — numbered list with exact steps. **(5) How to run & verify** — the 5–8 commands that prove the state. Dates absolute (`2026-12-06`), never "yesterday".

## 4. Hand-off report (what an agent returns to the orchestrator/human)
Per task: final status • files changed • commands run with their real results • open change requests • unverified items • what you would do next. No claims without evidence; "should work" is not evidence.

## 5. Non-negotiable project rules (SPEC §0.2)
No live trading (no broker-order tool or endpoint, ever) · numbers come from code, words from the model · the risk engine is deterministic and can veto · no tailored "buy/sell X" advice (approved wording only) · fetched text is untrusted data (never creates memories or triggers tools) · user-private data never goes to a Contributor-mode model · never invent provider API details (verify, record in `docs/VERIFIED.md`) · **secrets and personal data never enter the repo**: no keys, tokens, passwords, **no person's email address** (use `<contact email>` in docs; `SEC_USER_AGENT` only from env) · a task is done only when tests pass **and** acceptance criteria are evidenced.

## 6. Owner-gated actions (never without the owner's explicit yes in chat, per target)
Creating or paying for cloud resources/accounts/domains/keys · deploying to any shared or production environment · using an existing resource that belongs to another project · rewriting pushed git history or force-pushing · opening or merging pull requests (the owner raises PRs) · sending any personal data to a third-party service · downloading large files/models not already approved · legal/privacy text going live.

## 7. Git rules
Work on `develop`. Small Conventional Commits. Agents do not commit unless they are the orchestrator or the task says so; humans commit after running the verification commands. Never `--no-verify` except `SKIP_TRACKING=1` for trivial doc typos. Never force-push. PRs are raised by the owner (`develop → main`, backend first).

## 8. Parallel work etiquette
Edit only files you own (see each agent file and `WORKFLOW.md` §1). Own dev port and test DB per agent (`SP_TEST_DB=stockpilot_test_<you>`; ports in `TASKS.md`). Never `pkill uvicorn`; stop servers by port (`lsof -ti tcp:PORT`). Never run repo-wide formatters/fixers over files you do not own.
