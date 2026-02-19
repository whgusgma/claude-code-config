Go 테스트 주도 개발을 위한 tdd-guide 에이전트 호출

## Instructions

Follow Go TDD workflow:

1. **Write table-driven tests** (RED)
   ```go
   func TestFunction(t *testing.T) {
       tests := []struct {
           name string
           input int
           want  int
       }{
           {"case1", 1, 2},
       }
       for _, tt := range tests {
           t.Run(tt.name, func(t *testing.T) {
               got := Function(tt.input)
               if got != tt.want {
                   t.Errorf("got %d; want %d", got, tt.want)
               }
           })
       }
   }
   ```

2. **Run tests** — verify FAIL
3. **Implement** minimal code (GREEN)
4. **Run tests** — verify PASS
5. **Refactor** while keeping tests green
6. **Check coverage**
   ```bash
   go test -cover ./...
   ```

## Coverage Targets

| Code Type | Target |
|-----------|--------|
| Critical logic | 100% |
| Public APIs | 90%+ |
| General code | 80%+ |

## Commands

```bash
go test -v ./...              # Verbose
go test -race ./...           # Race detection
go test -run TestName ./...   # Specific test
go test -bench=. -benchmem ./... # Benchmarks
go test -fuzz=FuzzName ./...  # Fuzzing
```

## Related

- `/go-build` - Fix build errors first
- `/go-review` - Review code after tests pass
