빌드 오류를 점진적으로 수정하는 build-error-resolver 에이전트 호출

## Instructions

1. Run build: `go build ./...`
2. Parse error output, group by file, sort by severity
3. For each error:
   - Show error context (5 lines before/after)
   - Explain the issue
   - Propose fix
   - Apply fix
   - Re-run build
   - Verify error resolved
4. Stop if:
   - Fix introduces new errors
   - Same error persists after 3 attempts
   - User requests pause
5. Show summary: errors fixed, remaining, new errors

**Fix one error at a time for safety!**

## Related

- `/go-build` - Go-specific build resolution
- `/verify` - Full verification loop
