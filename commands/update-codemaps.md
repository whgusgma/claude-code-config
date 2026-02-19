코드베이스 아키텍처 문서를 스캔하고 업데이트

## Instructions

1. **Scan** source files for imports, exports, dependencies
2. **Generate** documentation:
   - Overall architecture map
   - Package dependency graph
   - Data flow documentation
   - Module responsibilities
3. **Change Detection**
   - Calculate diff percentage from last update
   - If > 30% changed, request user approval
4. **Archive** diff report to `.reports/codemap-diff.txt`

## Output

```
docs/CODEMAPS/
├── architecture.md      # Overall system structure
├── packages.md          # Package dependency graph
├── dataflow.md          # Data flow between components
└── modules.md           # Module responsibilities
```

## Focus

Document high-level structure, not implementation details. Keep token-efficient and maintainable.

## For GLD-4 Project

Key areas to map:
- `types` → `rng` → `orderbook` → `matching` → `market` → `agent` → `engine`
- Agent scheduling via min-heap
- LOB snapshot data flow
- WebSocket streaming pipeline
