외부 소스로부터 직관 가져오기

## Usage

```
/instinct-import team-instincts.yaml
/instinct-import https://github.com/org/repo/instincts.yaml
/instinct-import --from-skill-creator acme/webapp
```

## Process

1. Fetch instinct file
2. Validate format
3. Check for duplicates
4. Merge or add to `~/.claude/homunculus/instincts/inherited/`

## Merge Strategy

When duplicates found:
- Higher confidence wins
- Observation counts combine
- Timestamps update
- Contradicting instincts: skip and flag for review

## Options

```
--dry-run            # Preview changes
--force              # Override conflicts
--merge-strategy     # Resolution approach
--min-confidence     # Filter threshold
```

## Sources

- Teammate exports
- Skill Creator analysis
- Community collections
- Previous machine backups
