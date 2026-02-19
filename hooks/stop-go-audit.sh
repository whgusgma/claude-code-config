#!/usr/bin/env bash
# Stop hook: Audit changed Go files for fmt.Print statements

go_files=""

# Try staged files first
staged=$(git diff --name-only --cached 2>/dev/null || true)
if [ -n "$staged" ]; then
    go_files=$(echo "$staged" | grep '\.go$' || true)
fi

# Fall back to unstaged changes
if [ -z "$go_files" ]; then
    unstaged=$(git diff --name-only 2>/dev/null || true)
    go_files=$(echo "$unstaged" | grep '\.go$' || true)
fi

if [ -z "$go_files" ]; then
    exit 0
fi

while IFS= read -r f; do
    [ -z "$f" ] && continue
    if [ -f "$f" ] && grep -q 'fmt\.Print' "$f" 2>/dev/null; then
        echo "AUDIT: $f contains fmt.Print statements. Clean before commit." >&2
    fi
done <<< "$go_files"

exit 0
