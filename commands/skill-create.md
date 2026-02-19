코딩 패턴을 문서화하는 SKILL.md 파일을 생성하기 위해 git 히스토리 분석

## Instructions

1. Examine commits, file changes, and workflows
2. Identify patterns:
   - Commit message conventions
   - File co-change patterns
   - Architecture and folder structure
   - Testing conventions
   - Repeated workflows
3. Generate SKILL.md with documented patterns

## Usage

```
/skill-create                    # Basic analysis (last 50 commits)
/skill-create --commits 100      # Extended history
/skill-create --output ./skills  # Custom output path
/skill-create --instincts        # Also generate instinct files
```

## Output Sections

- **Commit Conventions**: feat:, fix:, chore:, etc.
- **Code Architecture**: Package structure, patterns
- **Workflows**: Common development sequences
- **Testing Patterns**: Test file organization, naming

## Generated File Location

`~/.claude/skills/learned/[project-name].md`
