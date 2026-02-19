현재 코드베이스 상태와 문서 동기화

## Instructions

1. **Scripts Reference**: Extract and document build/run commands
2. **Environment Variables**: Catalog from config files
3. **Developer Guide**: Update onboarding materials
4. **Operations Manual**: Document deployment and troubleshooting
5. **Staleness Audit**: Flag docs not updated in 90+ days
6. **Change Report**: Show what was modified

## Source of Truth

Use actual code and config files as authoritative sources:
- `go.mod` for dependencies
- `cmd/*/main.go` for entry points
- `CLAUDE.md` for project overview

## For GLD-4 Project

Key docs to maintain:
- Build commands (`go build -o sim.exe ./cmd/sim`)
- Run commands (headless vs webui)
- Test commands (`go test ./...`)
- Architecture (package dependency graph)
- Agent types and configuration
- Time/price/quantity units
