# Team Mode Rules

## Model Hierarchy

| Role | Model | Responsibility |
|------|-------|---------------|
| Team Lead | Opus 4.6 | Planning, coordination, review (NO coding) |
| Team Member | Sonnet 4.6 | Research, implementation, review |
| Runner | Haiku 4.5 | Fast parallel tasks (search, read, analyze) |

## Task Protocol

- Create tasks with TaskCreate before spawning agents
- Assign tasks via TaskUpdate with owner parameter
- Mark completed immediately after finishing
- Check TaskList after completing each task

## Communication Rules

- Team lead coordinates all work via SendMessage
- Team members report to lead, not directly to user
- Use summary field for quick status visibility
- Never send structured JSON as messages

## File Ownership

- Each team member owns specific files/directories
- NO cross-writing between members (prevents conflicts)
- Lead assigns file ownership in task description

## Shutdown Protocol

- Lead sends shutdown_request to each member
- Members approve via shutdown_response
- Lead calls TeamDelete after all members terminated

## decisions.md

- Update on every significant decision
- Include: context, decision, rationale, impact
- Read at session start to restore context
