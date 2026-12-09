#!/usr/bin/env bash
# agent-browser session hygiene for long runs.
#
# Give each run its own namespace before starting opencode:
#   export AGENT_BROWSER_NAMESPACE=lr-myproject
# Then:
#   tools/ab-sessions.sh list  [namespace]   # list sessions (default: $AGENT_BROWSER_NAMESPACE)
#   tools/ab-sessions.sh close [namespace]   # close every session in the namespace (run this when the run ended)
#   tools/ab-sessions.sh count               # Chrome-for-Testing main processes on this machine
set -euo pipefail
cmd="${1:-list}"; ns="${2:-${AGENT_BROWSER_NAMESPACE:-}}"

case "$cmd" in
  list|close)
    [[ -n "$ns" ]] || { echo "namespace required (argument or AGENT_BROWSER_NAMESPACE)" >&2; exit 1; }
    sessions=$(AGENT_BROWSER_NAMESPACE="$ns" agent-browser session list --json \
      | python3 -c 'import json,sys; print(" ".join(json.load(sys.stdin)["data"]["sessions"]))')
    if [[ "$cmd" == list ]]; then echo "${sessions:-<none>}"; exit 0; fi
    for s in $sessions; do
      AGENT_BROWSER_NAMESPACE="$ns" agent-browser --session "$s" close >/dev/null && echo "closed $s"
    done ;;
  count)
    { pgrep -f "Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing" || true; } | wc -l | tr -d ' ' ;;
  *) echo "usage: $0 list|close [namespace] | count" >&2; exit 1 ;;
esac
