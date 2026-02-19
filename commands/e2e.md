엔드투엔드 테스팅을 위한 e2e-runner 에이전트 호출

## Instructions

1. **Identify Critical Flows**
   - Core user journeys
   - Financial/data integrity operations
   - Authentication flows

2. **Generate Tests**
   - Use Page Object Model pattern
   - Add proper waits and assertions
   - Capture artifacts on failure

3. **Execute Tests**
   - Run across target environments
   - Capture screenshots, logs, traces

4. **Report Results**
   ```
   E2E Report
   ==========
   Total: X tests
   Passed: Y
   Failed: Z
   Flaky: W

   Failed Tests:
   1. [Name] - file:line - Error: ...
   ```

5. **Handle Flaky Tests**
   - Identify with multiple runs
   - Quarantine with issue references
   - Fix root cause (race conditions, timing)

## Related

- `/verify` - Full verification
- `/test-coverage` - Coverage analysis
