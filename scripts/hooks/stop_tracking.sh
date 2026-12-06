#!/usr/bin/env bash
# Claude Code Stop hook: do not let a session end with code changes but stale tracking docs.
# Blocks at most once per stop (stop_hook_active guard) so it can never loop.
input="$(cat)"
active="$(printf '%s' "$input" | python3 -c 'import sys,json
try: print(str(json.load(sys.stdin).get("stop_hook_active", False)).lower())
except Exception: print("false")')"
[ "$active" = "true" ] && exit 0
msg="$(bash "$(dirname "$0")/../tracking_check.sh" worktree 2>&1)" && exit 0
python3 - "$msg" <<'PY'
import json, sys
reason = ("Before finishing, update the project tracking (docs/workflow/AGENT_PROTOCOL.md §2-3): rewrite the 'Resume here' section of "
          "docs/workflow/STATUS.md (right now / next step / in flight / blocked on owner / how to run), append an entry to "
          "docs/workflow/SESSION_LOG.md, and make sure TASKS.md and VERIFICATION.md reflect what you did. Details: " + sys.argv[1].replace("\n", " "))
print(json.dumps({"decision": "block", "reason": reason}))
PY
exit 0
