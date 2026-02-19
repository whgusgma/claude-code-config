# Hooks System

## Hook Types

- **PreToolUse**: Runs before a tool executes (validation, warnings)
- **PostToolUse**: Runs after a tool executes (code quality checks)
- **Notification**: Runs when Claude needs user input (idle notifications)
- **Stop**: Runs when a session ends (final audit + completion notification)
- **statusLine**: Persistent HUD shown in the Claude Code status bar

## Current Active Hooks (~/.claude/settings.json)

### PreToolUse

**Matcher: `Bash`**
- **Long-command tip**: Detects long-running commands (`go build`, `go test`, `go run`, `npm install`, `pnpm install`, `cargo build`, `docker`, `make`) and prints a tip suggesting timeout or background execution.

### PostToolUse

**Matcher: `Write|Edit`**
- **Go fmt.Print detector**: After editing `.go` files, scans for uncommented `fmt.Print` statements and emits a warning to remove them before committing.

### Notification

**Matcher: (all)**
- **Windows Toast (input needed)**: Runs `bash /home/hh/.claude/notify-input.sh` to send a Windows toast notification when Claude is waiting for user input.

### Stop

Runs two hooks sequentially when the session ends:

1. **Go fmt.Print audit**: Scans staged and unstaged Go files in the current git repo for `fmt.Print` statements and logs an audit warning for each file that contains them.
2. **Windows Toast (done)**: Runs `bash /home/hh/.claude/notify-done.sh` to send a Windows toast notification when the session completes.

### statusLine

- **OMC HUD**: Runs `node /home/hh/.claude/hud/omc-hud.mjs` to display the Oh-My-ClaudeCode HUD in the status bar.

## Auto-Accept Permissions

Configured for automatic approval:
- `defaultMode: "bypassPermissions"` enabled in settings
- All tool executions are auto-approved without prompts
- `permissions.allow` list grants explicit access to specific tools (python3, python, go, WebSearch, WebFetch for github.com)
- Can be disabled by removing `defaultMode` or setting it to `"default"`

## Notification Scripts

| Script | Path | Trigger |
|--------|------|---------|
| notify-input.sh | `/home/hh/.claude/notify-input.sh` | Claude waiting for user input |
| notify-done.sh | `/home/hh/.claude/notify-done.sh` | Session ends |

Both scripts send Windows toast notifications via WSL interop.
