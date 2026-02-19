현재 세션에서 재사용 가능한 패턴 추출

## Instructions

When a non-trivial problem is solved, capture the pattern:

1. **Identify Pattern Type**
   - Error Resolution: what went wrong, root cause, fix
   - Debugging Technique: unconventional approaches, tool combinations
   - Workaround: library quirks, API limits, version-specific fixes
   - Project-Specific: codebase conventions, architecture decisions

2. **Document Pattern**
   Save as markdown in `~/.claude/skills/learned/`:
   - Problem statement
   - Solution approach
   - Code examples
   - Activation triggers

3. **Quality Filter**
   Exclude:
   - Trivial fixes (typos, basic syntax)
   - One-time issues (service outages)
   - Overly broad patterns

4. **Confirm** before saving

## Arguments

$ARGUMENTS describes the pattern to extract. If empty, analyze the current session for extractable patterns.
