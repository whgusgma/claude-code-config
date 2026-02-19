공유 또는 백업을 위해 학습된 직관 내보내기

## Instructions

Read from `~/.claude/homunculus/instincts/personal/` and produce standardized output.

## Usage

```
/instinct-export                           # Default YAML export
/instinct-export --format json             # JSON format
/instinct-export --format markdown         # Markdown format
/instinct-export --domain testing          # Filter by domain
/instinct-export --min-confidence 0.8      # High confidence only
/instinct-export --output ./instincts.yaml # Custom path
```

## Exported Data

Includes:
- Trigger patterns
- Actions
- Confidence scores
- Domains
- Observation counts

Excludes (privacy):
- Code snippets
- File paths
- Session transcripts
- Personal identifiers

## Use Cases

- Share with team members
- Migrate to new machines
- Establish project-wide conventions
