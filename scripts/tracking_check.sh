#!/usr/bin/env bash
# Exit 1 (and say why) when code changed but docs/workflow/STATUS.md did not. Used by the Stop hook and pre-commit hook.
# usage: tracking_check.sh [worktree|staged]
set -u
mode="${1:-worktree}"
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)" || exit 0
if [ "$mode" = staged ]; then files="$(git diff --cached --name-only)"; else files="$(git status --porcelain | sed -E 's/^.{3}//; s/.* -> //')"; fi
# "code" = anything that is not documentation, screenshots, agent/workflow metadata or git hooks
code="$(printf '%s\n' "$files" | grep -Ev '(^$|\.md$|^docs/|^\.claude/|^\.githooks/|^scripts/hooks/|^scripts/tracking_check\.sh$|^scripts/sync_workflow\.sh$|^evals/results/)' || true)"
status_touched="$(printf '%s\n' "$files" | grep -c '^docs/workflow/STATUS\.md$' || true)"
if [ -n "$code" ] && [ "$status_touched" = "0" ]; then
  echo "Tracking is stale: these files changed but docs/workflow/STATUS.md ('Resume here') was not updated:" >&2
  printf '%s\n' "$code" | head -8 | sed 's/^/  - /' >&2
  exit 1
fi
exit 0
