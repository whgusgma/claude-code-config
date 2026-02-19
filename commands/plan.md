상세한 구현 계획을 생성하는 planner 에이전트 호출

## Instructions

1. Restate requirements from the user's request
2. Assess risks and dependencies
3. Break work into phases with specific steps
4. Identify exact file paths, function names, and variable names
5. Present the plan for user approval

**CRITICAL: Do NOT write any code until the user explicitly confirms the plan with "yes" or "proceed".**

## Arguments

$ARGUMENTS can modify the plan scope:
- `modify: [changes]` - Adjust the plan
- `different approach: [alternative]` - Try another approach

## After Approval

Transition to:
- `/tdd` for test-driven implementation
- `/go-build` for build error resolution
- `/code-review` for completed code review
