# Agents

StockPilot AI is built and maintained by a team of Claude agents (and humans who use the same files). Each agent has a file in `.claude/agents/` with its **mission, end goal, owned files, do's and don'ts, definition of done and tracking duties**. All of them follow [`docs/workflow/AGENT_PROTOCOL.md`](docs/workflow/AGENT_PROTOCOL.md).

## Resume in one step
Open Claude Code in this repo and run **`/resume`** (or say "resume the StockPilot workflow"). The `SessionStart` hook already prints the "Resume here" block from `docs/workflow/STATUS.md`. Works on any Claude account, no chat history needed.

| Agent | Goal | Use for |
|---|---|---|
| [`orchestrator`](.claude/agents/orchestrator.md) | Run the whole project: plan waves, dispatch agents, verify, commit, keep tracking current. | Start/resume work, end of a wave |
| [`architect`](.claude/agents/architect.md) | One coherent contract, error model, auth model; ADRs. | Anything crossing modules or repos |
| [`database-engineer`](.claude/agents/database-engineer.md) | Schema, migrations, RLS + tests, seed. | Tables, policies, seed changes |
| [`backend-engineer`](.claude/agents/backend-engineer.md) | FastAPI modules and domain logic with tests. | BE-* tasks |
| [`frontend-engineer`](.claude/agents/frontend-engineer.md) | Faithful, accessible React screens on real API data. | FE-* tasks |
| [`integration-engineer`](.claude/agents/integration-engineer.md) | Frontend/backend contract sync and real end-to-end journeys. | After contract changes, INT-* tasks |
| [`qa-engineer`](.claude/agents/qa-engineer.md) | Scenario matrix, regression/E2E/a11y/error-path tests, bug repros. | QA-* tasks, before releases |
| [`security-reviewer`](.claude/agents/security-reviewer.md) | Find and prove security problems; regression tests; findings table. | SEC-* tasks, before releases |
| [`release-manager`](.claude/agents/release-manager.md) | Deploy artifacts, RUNBOOK, honest RELEASE report. | REL-* / release gates |
| [`data-integrations-engineer`](.claude/agents/data-integrations-engineer.md) | Scheduled data refresh and provider adapters (Alpaca, Finnhub, SEC) built against fakes. | LB-11, LB-12 |
| [`reliability-engineer`](.claude/agents/reliability-engineer.md) | Performance, resilience, optional Sentry/metrics, alert rules. | LB-14, LB-16, LB-20 |
| [`llm-engineer`](.claude/agents/llm-engineer.md) | Open-source/local LLM provider, prompts, model choice and quality evals. | LB-04b (open-source model) |
| [`devops-engineer`](.claude/agents/devops-engineer.md) | AWS deployment (S3+CloudFront web, tiny API compute, Supabase DB), only with owner approval. | LB-07, deployment validation |

## Where things are tracked (the repo is the memory)
| File | What it answers |
|---|---|
| `docs/workflow/STATUS.md` → **Resume here** | Where we left off, the next step, what is in flight, what is blocked on the owner, how to run/verify |
| `docs/workflow/TASKS.md` | Every task with dependencies, acceptance criteria, status (`todo/in_progress/blocked/partial/done/deferred`) |
| `docs/workflow/HANDOFF.md` | Interfaces between modules, **open change requests**, gotchas |
| `docs/workflow/SESSION_LOG.md` | Append-only diary: who did what, when, what was next |
| `docs/workflow/VERIFICATION.md` | Evidence: command + real result for every `done` |
| `docs/workflow/DECISIONS.md`, `docs/ADR/` | Why things are the way they are |
| `docs/launch/LAUNCH_BLOCKERS.md` | Everything standing between the code and a beta rollout (owner vs agent items) |
| `docs/RELEASE.md`, `docs/RUNBOOK.md` | Release gates with evidence; how to deploy/operate |
| `docs/qa/SCENARIO_MATRIX.md`, `docs/security/FINDINGS.md` | Test coverage per SPEC scenario; security findings |
| `docs/SPEC.md`, `docs/workflow/CONTRACT.md` | What we build; the API contract between backend and web |

## Tracking updates itself
- Every agent's file lists the tracking it must update (AGENT_PROTOCOL §2).
- `Stop` hook (`.claude/settings.json` → `scripts/hooks/stop_tracking.sh`): a Claude session cannot end with code changes unless `docs/workflow/STATUS.md` was updated.
- `.githooks/pre-commit`: commits with code changes but no STATUS.md change are rejected. Enable once per clone: `git config core.hooksPath .githooks` (the `/resume` command checks this).
- `/update-tracking` brings all tracking files up to date; `/status` prints a short summary.
- Sibling repo: the backend is canonical for workflow files; `bash scripts/sync_workflow.sh` (run from the backend repo) copies the shared files to the web repo.
