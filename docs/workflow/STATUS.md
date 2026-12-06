# Project status — backend (stock_pilot_ai_backend_service)

_Last updated: 2026-12-06 by orchestrator. Rewrite "Resume here" at the end of every session (AGENT_PROTOCOL §3)._

## Resume here

### 1. Right now (2026-12-06)
Code is feature-complete and tested on a laptop dev environment: backend 1,583 tests + 38 live browser journeys passed on 2026-11-02 (Chromium), the security review has 0 critical/high/medium open, and the QA scenario matrix is done (`docs/qa/SCENARIO_MATRIX.md`). **It is NOT ready to roll out** (`docs/launch/LAUNCH_BLOCKERS.md`): it has never run with a real login, real market data or a real LLM, and nothing is deployed. `main` in both repos is still the initial commit; all work is on `develop` (the owner raises the PRs). Owner decisions on 2026-12-06: **close development and testing in the dev environment first**; use a **free open-source LLM** (Meta credits are gone); use **Alpaca paper keys** for market data (data API only, never trading endpoints); host on **AWS** (web on S3+CloudFront, API on a very low-cost AWS compute, DB on Supabase); legal review, beta operations and production secrets come **at the end**. A **dev Supabase project `stockpilot-ai-dev`** (id `ndjcgdoysepzxmwslrst`, region ap-south-1, $0/month) was created; nothing is wired to it yet.

### 2. Next step
1. Let the three resumed launch agents finish (data refresh + earnings + drift API; performance + Sentry + CI scanning + admin-pool ADR; web legal pages + react-router v7 + browsers + drift card), then re-run **all** gates yourself and commit (backend `make test lint prod-check eval`, web `npm run lint typecheck test build e2e e2e:deploy`).
2. Dispatch `llm-engineer`: add an OpenAI-compatible open-model provider and verify live against the local Ollama model `llama3.1:8b` (already installed with `nomic-embed-text`); run evals; write an ADR.
3. Dispatch an agent to verify against the dev Supabase project (apply migrations, confirm pgvector/RLS/roles, a real JWT with `aal2` via a test user + TOTP, JWKS).
4. When the owner supplies the Alpaca **secret**, run `data-integrations-engineer` live verification (data API only).
5. Prepare AWS infrastructure-as-code + cost estimate with `devops-engineer` (no provisioning until the owner approves the target and the cost).

### 3. In flight
Agents resumed on 2026-12-06 (uncommitted work lives in the working trees of both repos): LB-11/12/13 (data-integrations), LB-14/16/19/20 (reliability), LB-13w/15/16w/17/18/19w/21w (web). Check `git status` and `TASKS.md` for their rows. This session also added the full agent/tracking system (AGENTS.md, AGENT_PROTOCOL.md, hooks, slash commands).

### 4. Blocked on the owner
1. Raise PRs `develop → main` (backend first, then web): `https://github.com/ranjithkumarb-vexe/stock_pilot_ai_backend_service/compare/main...develop` and `https://github.com/ranjithkumarb-vexe/stock_pilot_ai_web_app/compare/main...develop`.
2. Finish `gh auth login` (token expired): a terminal tab is waiting; press Enter, copy the one-time code, approve in the browser.
3. Alpaca: add the paper **secret** (only the key ID was shared) to the backend `.env` as `ALPACA_SECRET=` (never in chat or in the repo).
4. Choose a contact for the SEC `User-Agent` (`SEC_USER_AGENT="StockPilot <contact email>"`), preferably a project mailbox rather than a personal address; decide whether to rewrite `develop` history to remove an address committed earlier (see Known issues).
5. At the end (after dev closes): legal/regulatory review and final Terms/Privacy text, beta operations (on-call, invite list), production secrets, approval + cost for AWS provisioning, and a free hosted open-model host (e.g. Groq/OpenRouter key) if the model will not run locally.

### 5. How to run & verify
Backend (`stock_pilot_ai_backend_service`): `make setup` · `make test` · `make lint` · `make run` (port 8000, set `AUTH_MODE=dev` locally) · `make seed` · `make eval` · `make prod-check` · `bash scripts/tracking_check.sh worktree`.
Web (`stock_pilot_ai_web_app`): `npm ci` · `npm run lint && npm run typecheck && npm run test && npm run build` · `npm run e2e` (starts backend :8010 + preview :5180) · `npm run e2e:deploy`.
Local services: Postgres 15 on the unix socket (`psql -d postgres`), Ollama running with `llama3.1:8b`. No Docker and no Redis on the dev machine.

## Known issues
- A personal email address was used as the SEC `User-Agent` during live ingests on 2026-11-01 and was written into two docs committed on `develop` (now replaced with `<contact email>`; it remains in earlier git history until history is rewritten with the owner's approval). Policy since 2026-12-06: no personal data in the repo or in provider headers without the owner's explicit approval.
- Unverified until real services exist: Supabase Google/TOTP, live LLM, live Alpaca/Finnhub, Docker build, GitHub Actions, Firefox/WebKit, load on real hardware (full list: `docs/RELEASE.md` §5).

## Task tallies (see TASKS.md for the live board)
Backend: 19 done, 6 partial (BE-09, 13, 14, 16, 17, SEC-01); launch tasks LB-11..LB-22 in progress. Web: 13/13 done; launch tasks LB-13w..LB-21w in progress.

## Sibling repo
Web app: https://github.com/ranjithkumarb-vexe/stock_pilot_ai_web_app (local: /Users/ranjithkumar/Desktop/MyMac/ReactProjects/stock_pilot_ai_web_app)
