#!/usr/bin/env bash
# Copies the shared workflow files from the backend repo (canonical) to the web repo.
# Repo-specific files are NOT copied: STATUS.md, TASKS.md, HANDOFF.md, SESSION_LOG.md, VERIFICATION.md, DECISIONS.md, CLAUDE.md.
set -euo pipefail
SRC="$(cd "$(dirname "$0")/.." && pwd)"
DST="${1:-$SRC/../../ReactProjects/stock_pilot_ai_web_app}"
mkdir -p "$DST/.claude/agents" "$DST/.claude/commands" "$DST/docs/workflow" "$DST/docs/launch" "$DST/scripts/hooks" "$DST/.githooks"
cp "$SRC"/.claude/agents/*.md "$DST/.claude/agents/"
cp "$SRC"/.claude/commands/*.md "$DST/.claude/commands/"
cp "$SRC/.claude/settings.json" "$DST/.claude/settings.json"
cp "$SRC"/scripts/hooks/*.sh "$DST/scripts/hooks/"
cp "$SRC/scripts/tracking_check.sh" "$DST/scripts/tracking_check.sh"
cp "$SRC"/.githooks/* "$DST/.githooks/"
chmod +x "$DST"/scripts/hooks/*.sh "$DST/scripts/tracking_check.sh" "$DST"/.githooks/*
cp "$SRC/AGENTS.md" "$DST/AGENTS.md"
cp "$SRC/docs/workflow/WORKFLOW.md" "$SRC/docs/workflow/CONTRACT.md" "$SRC/docs/workflow/AGENT_PROTOCOL.md" "$DST/docs/workflow/"
cp "$SRC/docs/launch/LAUNCH_BLOCKERS.md" "$DST/docs/launch/"
cp "$SRC/docs/SPEC.md" "$DST/docs/SPEC.md"
echo "synced to $DST"
