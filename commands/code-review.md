포괄적인 품질 분석을 위한 code-reviewer 에이전트 호출

## Instructions

1. Identify changed files via `git diff`
2. Review each file for:

### Security (CRITICAL)
- Hardcoded credentials, API keys, tokens
- SQL injection, XSS, CSRF vulnerabilities
- Input validation gaps
- Path traversal exploits

### Code Quality
- Functions > 50 lines
- Files > 800 lines
- Nesting > 4 levels deep
- Missing error handling
- Debug statements (fmt.Println, log.Print)

### Performance
- Unnecessary allocations
- N+1 query patterns
- Missing pre-allocation

3. Categorize findings: CRITICAL / HIGH / MEDIUM / LOW
4. Block commit if security vulnerabilities found

## Output Format

```
# Code Review Report

## CRITICAL
1. [Issue] - file:line - Fix: ...

## HIGH
...

## Decision: APPROVE / REQUEST CHANGES
```

## Related

- `/go-review` - Go-specific review
- `/verify` - Full verification loop
