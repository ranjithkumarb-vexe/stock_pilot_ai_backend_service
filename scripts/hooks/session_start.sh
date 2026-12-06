#!/usr/bin/env bash
# Claude Code SessionStart hook: print where the project stands so a fresh session (any account) starts oriented.
root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"; cd "$root" || exit 0
echo "== StockPilot AI: resume context (from docs/workflow/STATUS.md) =="
echo "branch: $(git branch --show-current 2>/dev/null)  |  uncommitted files: $(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')"
awk '/^## Resume here/{f=1;print;next} /^## /{if(f)exit} f' docs/workflow/STATUS.md 2>/dev/null | head -60
echo "-- Protocol: docs/workflow/AGENT_PROTOCOL.md | Tasks: docs/workflow/TASKS.md | Agents: AGENTS.md | Commands: /resume /update-tracking"
