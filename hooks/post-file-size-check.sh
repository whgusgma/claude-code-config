#!/usr/bin/env bash
# PostToolUse Write|Edit hook: Warn if file exceeds 800 lines

input=$(cat)
file_path=$(echo "$input" | python3 -c "import sys, json; d=json.load(sys.stdin); print(d.get('file_path', d.get('input', {}).get('file_path', '')))" 2>/dev/null || echo "")

if [ -z "$file_path" ] || [ ! -f "$file_path" ]; then
    exit 0
fi

line_count=$(wc -l < "$file_path" 2>/dev/null || echo 0)

if [ "$line_count" -gt 800 ]; then
    echo "WARNING: $file_path has $line_count lines (exceeds 800-line limit). Consider splitting into smaller files." >&2
fi

exit 0
