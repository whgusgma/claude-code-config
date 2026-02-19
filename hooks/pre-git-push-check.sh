#!/usr/bin/env bash
# PreToolUse Bash hook: Warn before git push

input=$(cat)
command=$(echo "$input" | python3 -c "import sys, json; d=json.load(sys.stdin); print(d.get('command', d.get('input', {}).get('command', '')))" 2>/dev/null || echo "")

if echo "$command" | grep -q 'git push'; then
    echo "WARNING: git push detected. Ensure code is reviewed and tests pass before pushing." >&2
fi

exit 0
