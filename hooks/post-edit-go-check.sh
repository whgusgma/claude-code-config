#!/usr/bin/env bash
# PostToolUse Write|Edit hook: Detect fmt.Print statements in edited Go files

input=$(cat)
file_path=$(echo "$input" | python3 -c "import sys, json; d=json.load(sys.stdin); print(d.get('file_path', d.get('input', {}).get('file_path', '')))" 2>/dev/null || echo "")

if [[ "$file_path" != *.go ]]; then
    exit 0
fi

if [ ! -f "$file_path" ]; then
    exit 0
fi

matches=$(grep -n 'fmt\.Print' "$file_path" | grep -v '^\s*//' || true)

if [ -n "$matches" ]; then
    echo "WARNING: Found fmt.Print statements in $file_path. Remove before commit." >&2
    echo "$matches" >&2
fi

exit 0
