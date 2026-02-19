테스트 커버리지 분석 및 개선

## Instructions

1. **Run Coverage**
   ```bash
   go test -coverprofile=coverage.out ./...
   go tool cover -func=coverage.out
   ```

2. **Analyze Report**
   - Identify files below 80% threshold
   - Find untested code paths
   - Prioritize by importance

3. **Generate Tests**
   For each under-covered file:
   - Analyze untested code paths
   - Write appropriate test types:
     - Unit tests for functions
     - Integration tests for APIs
     - Table-driven tests for multiple scenarios

4. **Focus Areas**
   - Happy path scenarios
   - Error/failure conditions
   - Edge cases (nil, empty, boundary values)
   - Concurrent access patterns

5. **Report**
   ```
   Coverage Report
   ===============
   Before: X%
   After:  Y%

   Files Improved:
   - file.go: 60% → 85%

   Target: 80%+ overall
   ```

## Commands

```bash
go test -cover ./...                    # Quick check
go test -coverprofile=c.out ./...       # Profile
go tool cover -html=c.out              # HTML report
go tool cover -func=c.out              # By function
```
