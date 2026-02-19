수집된 직관을 분석하고 상위 수준 구조로 진화

## Instructions

1. Read instincts from `~/.claude/homunculus/instincts/`
2. Group by domain similarity and trigger patterns
3. Cluster related instincts (minimum 3+)
4. Generate appropriate structures:
   - **Commands**: For user-requested actions
   - **Skills**: For auto-triggered behaviors
   - **Agents**: For complex multi-step processes

## Usage

```
/evolve --dry-run          # Preview suggestions
/evolve --execute          # Create structures
/evolve --domain testing   # Focus on specific domain
/evolve --threshold 5      # Minimum cluster size
```

## Output

```
Evolution Results
================
Cluster 1: "Go Error Handling" (5 instincts, 87% confidence)
  → Evolved to: Skill
Cluster 2: "Test Setup" (3 instincts, 72% confidence)
  → Evolved to: Command
```

Files created in `~/.claude/homunculus/evolved/`
