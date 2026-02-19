테스트 주도 개발을 적용하는 tdd-guide 에이전트 호출

## Instructions

Follow the TDD cycle strictly:

1. **Define** type interfaces and contracts upfront
2. **Write tests** that intentionally fail (RED)
3. **Verify** tests fail appropriately
4. **Implement** minimal code to pass (GREEN)
5. **Confirm** all tests pass
6. **Refactor** to improve quality (IMPROVE)
7. **Re-run** tests to ensure nothing breaks
8. **Verify** coverage meets 80%+ threshold

## Critical Rules

- Tests MUST be written BEFORE implementation
- 100% coverage for critical business logic
- 80%+ coverage for general code
- Test behavior, not implementation details
- Use table-driven tests (Go idiom)

## Go Commands

```bash
go test -v ./...              # Run tests
go test -race ./...           # Race detection
go test -cover ./...          # Coverage
go test -run TestName ./...   # Specific test
```

## Related

- `/go-test` - Go-specific testing
- `/go-build` - Fix build errors
- `/code-review` - Review completed code
