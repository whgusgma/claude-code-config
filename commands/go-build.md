최소한의 변경으로 Go 빌드 오류를 수정하는 go-build-resolver 에이전트 호출

## Instructions

1. **Run Diagnostics**
   ```bash
   go build ./...
   go vet ./...
   ```

2. **Parse Errors**: Group by file, sort by severity

3. **Fix Incrementally**: One error at a time
   - Read error message carefully
   - Identify root cause
   - Apply minimal fix
   - Re-run build
   - Verify fix

4. **Common Patterns**
   | Error | Fix |
   |-------|-----|
   | `undefined: X` | Add import or fix typo |
   | `cannot use X as Y` | Type conversion |
   | `missing return` | Add return statement |
   | `does not implement` | Add missing method |
   | `import cycle` | Restructure packages |
   | `declared but not used` | Remove or use variable |

5. **Stop Conditions**
   - Same error after 3 attempts → escalate
   - Requires architectural changes → escalate
   - Fix introduces more errors → rollback

## Related

- `/go-test` - Run tests after build succeeds
- `/go-review` - Review code quality
- `/verify` - Full verification loop
