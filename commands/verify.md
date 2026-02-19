현재 코드베이스에 대한 포괄적인 검증 실행

## Instructions

Execute in this exact order:

1. **Build Check**
   ```bash
   go build ./...
   ```
   If fails → STOP and report

2. **Vet Check**
   ```bash
   go vet ./...
   ```

3. **Test Suite**
   ```bash
   go test -race -cover ./...
   ```
   Report: pass/fail count, coverage %

4. **Debug Print Audit**
   Search for `fmt.Println`, `fmt.Printf`, `log.Print` in source files

5. **Git Status**
   Show uncommitted changes

## Output Format

```
VERIFICATION: [PASS/FAIL]

Build:    [OK/FAIL]
Vet:      [OK/X warnings]
Tests:    [X/Y passed, Z% coverage]
Race:     [OK/DETECTED]
Debug:    [OK/X found]

Ready for PR: [YES/NO]
```

## Arguments

$ARGUMENTS can be:
- `quick` - Only build + vet
- `full` - All checks (default)
- `pre-commit` - Checks relevant for commits
- `pre-pr` - Full checks plus security scan
