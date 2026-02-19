개발 체크포인트 생성, 검증 또는 목록 표시

## Instructions

### Create Checkpoint
```bash
/checkpoint create [name]
```
1. Run verification (`/verify quick`)
2. Create git stash or commit
3. Log to `.claude/checkpoints.log`: timestamp, name, SHA

### Verify Against Checkpoint
```bash
/checkpoint verify [name]
```
1. Compare current state vs checkpoint
2. Report: files changed, test delta, coverage delta

### List Checkpoints
```bash
/checkpoint list
```
Show all: name, timestamp, SHA, status (current/behind/ahead)

### Clear Old Checkpoints
```bash
/checkpoint clear
```
Remove old checkpoints, keep latest 5.

## Typical Workflow

```
/checkpoint create feature-start
# ... implement core feature ...
/checkpoint create core-done
/verify
/checkpoint create refactored
# ... final polish ...
/checkpoint verify feature-start
```
