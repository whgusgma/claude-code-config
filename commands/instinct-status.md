신뢰도 지표와 함께 학습된 직관 표시

## Instructions

Read instincts from:
- `~/.claude/homunculus/instincts/personal/`
- `~/.claude/homunculus/instincts/inherited/`

## Output

Group by domain (Code Style, Testing, Workflow, etc.):
- Trigger conditions
- Associated actions
- Confidence levels
- Source attribution and timestamps

## Filters

```
/instinct-status                    # All instincts
/instinct-status --domain testing   # By domain
/instinct-status --low-confidence   # Weak instincts
/instinct-status --high-confidence  # Strong instincts
/instinct-status --source session   # By source
/instinct-status --json             # Programmatic output
```

## Metadata

- Total count (personal vs inherited)
- Observer activity timing
- Domain distribution
