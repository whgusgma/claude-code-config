# Performance Optimization

## Model Selection Strategy

**Haiku 4.5** (model ID: claude-haiku-4-5-20251001):
- Lightweight agents with frequent invocation
- Pair programming and code generation
- Worker agents in multi-agent systems

**Sonnet 4.6** (model ID: claude-sonnet-4-6):
- Main development work
- Orchestrating multi-agent workflows
- Complex coding tasks

**Opus 4.6** (model ID: claude-opus-4-6):
- Complex architectural decisions
- Maximum reasoning requirements
- Research and analysis tasks

## Team Mode Model Strategy

**Team Lead: Opus 4.6**
- Planning, coordination, review, decision-making
- Do NOT use for direct code implementation
- Delegates implementation tasks to teammates

**Team Members: Sonnet 4.6**
- Research, implementation, code review
- Main workhorse for feature development

**Runner Agents: Haiku 4.5**
- Fast parallel tasks (search, read, analyze)
- High-frequency lightweight operations

## Opus 1M Context Window Strategy

Leverage Opus 4.6's 1M context window for:
- Large-scale codebase analysis across many files
- Maintaining context across long sessions

## Context Window Management

Avoid last 20% of context window for:
- Large-scale refactoring
- Feature implementation spanning multiple files
- Debugging complex interactions

Lower context sensitivity tasks:
- Single-file edits
- Independent utility creation
- Documentation updates
- Simple bug fixes

## Ultrathink + Plan Mode

For complex tasks requiring deep reasoning:
1. Use `ultrathink` for enhanced thinking
2. Enable **Plan Mode** for structured approach
3. "Rev the engine" with multiple critique rounds
4. Use split role sub-agents for diverse analysis

## Build Troubleshooting

If build fails:
1. Use **build-error-resolver** agent
2. Analyze error messages
3. Fix incrementally
4. Verify after each fix
