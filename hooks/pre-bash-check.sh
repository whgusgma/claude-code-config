#!/usr/bin/env bash
# PreToolUse Bash hook: Detect long-running commands and suggest tmux/background usage

input=$(cat)
command=$(echo "$input" | python3 -c "import sys, json; d=json.load(sys.stdin); print(d.get('command', d.get('input', {}).get('command', '')))" 2>/dev/null || echo "")

long_patterns=("go build" "go test" "go run" "npm install" "pnpm install" "pnpm" "cargo build" "cargo test" "docker" "make" "yarn" "bun install" "pip install" "apt" "apt-get")

for pattern in "${long_patterns[@]}"; do
    if echo "$command" | grep -q "$pattern"; then
        echo "TIP: '$pattern' detected. Consider running long commands with timeout or in background (tmux)." >&2
        break
    fi
done

exit 0
