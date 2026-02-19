Go 전용 코드 리뷰를 위한 go-reviewer 에이전트 호출

## Instructions

1. **Static Analysis**
   ```bash
   go vet ./...
   ```

2. **Review Categories**

   ### Security (CRITICAL)
   - SQL injection, command injection
   - Race conditions (`go test -race`)
   - Exposed credentials
   - Unsafe pointer usage

   ### Error Handling (HIGH)
   - Unwrapped errors (missing `fmt.Errorf("context: %w", err)`)
   - Panic in library code
   - Missing context propagation

   ### Concurrency (HIGH)
   - Goroutine leaks
   - Unsynchronized shared data
   - Missing context cancellation

   ### Code Quality (MEDIUM)
   - Non-idiomatic patterns
   - Missing documentation on exports
   - Stuttering names (`user.UserName`)

   ### Performance
   - Unnecessary allocations
   - Missing slice pre-allocation
   - String concatenation in loops

3. **Output**: Findings by severity with Go-idiomatic fixes

## Related

- `/go-test` - Verify with tests
- `/go-build` - Fix compilation issues
- `/code-review` - Language-agnostic review
