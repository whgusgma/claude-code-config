데드 코드를 찾아 제거하는 refactor-cleaner 에이전트 호출

## Instructions

1. **Analyze** unused code:
   ```bash
   go vet ./...
   ```
   Find unused exports, functions, types, variables

2. **Categorize by Risk**
   - SAFE: Clearly unused, no references
   - CAUTION: Few references, may be dynamic
   - DANGER: Config files, entry points, interfaces

3. **Safe Removal Process**
   For each candidate:
   - Search all references
   - Check dynamic usage patterns
   - Run full test suite BEFORE deletion
   - Apply change
   - Re-run tests
   - Rollback if tests fail

4. **Report**
   ```
   Cleanup Report
   ==============
   Analyzed: X files
   Found: Y unused items
   Removed: Z items
   Kept (risky): W items
   ```

**CRITICAL: Never delete code without running tests first!**

## Related

- `/verify` - Verify after cleanup
- `/go-review` - Review remaining code
