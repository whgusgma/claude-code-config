복잡한 작업을 위한 순차적 에이전트 워크플로우 실행

## Predefined Workflows

| Workflow | Agent Chain |
|----------|------------|
| **feature** | planner → tdd-guide → code-reviewer → security-reviewer |
| **bugfix** | tdd-guide → go-build-resolver → code-reviewer |
| **refactor** | architect → code-reviewer → tdd-guide |
| **security** | security-reviewer → code-reviewer → architect |

## Usage

```
/orchestrate feature [description]
/orchestrate bugfix [description]
/orchestrate refactor [description]
/orchestrate security [description]
/orchestrate custom "agent1,agent2,agent3" [description]
```

## How It Works

Each agent passes findings to the next via:
- Context summary
- Modified files list
- Open questions
- Recommendations

## Final Report

```
Orchestration Report
====================
Agents: [list]
Files Modified: X
Tests: PASS/FAIL
Security: PASS/FAIL
Recommendation: SHIP / NEEDS WORK / BLOCKED
```

## Guidelines

- Always include code-reviewer before merging
- Include security-reviewer for auth, payments, sensitive data
- Use planner first for complex features
