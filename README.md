# Claude Code Custom Config

A curated Claude Code configuration optimized for WSL2 + tmux + team mode workflows.

## Features

- **12 specialized agents** for code review, TDD, security, Go, planning, and more
- **10 rules** covering coding style, security, testing, Git workflow, performance, and Go
- **Team mode** support with multi-agent orchestration
- **Go language** first-class support (build resolver, reviewer, test patterns)
- **Custom hooks** for automatic Go checks, file size limits, and git push validation
- **9 skill modules** for reusable agent workflows
- **21 slash commands** for quick task execution

## Directory Structure

```
claude-code-config/
├── agents/              # Specialized agent definitions (12 agents)
│   ├── architect.md
│   ├── build-error-resolver.md
│   ├── code-reviewer.md
│   ├── database-reviewer.md
│   ├── doc-updater.md
│   ├── e2e-runner.md
│   ├── go-build-resolver.md
│   ├── go-reviewer.md
│   ├── planner.md
│   ├── refactor-cleaner.md
│   ├── security-reviewer.md
│   └── tdd-guide.md
├── rules/               # Global coding rules (10 rules)
│   ├── agents.md        # Agent orchestration guidelines
│   ├── coding-style.md  # Immutability, file organization, error handling
│   ├── git-workflow.md  # Commit format, PR workflow
│   ├── hooks.md         # Hook system documentation
│   ├── patterns.md      # API response format, repository pattern
│   ├── performance.md   # Model selection, context window management
│   ├── security.md      # Security checklist, secret management
│   ├── team-mode.md     # Team mode configuration
│   ├── testing.md       # TDD workflow, 80% coverage requirement
│   └── wsl2-environment.md  # WSL2-specific configuration
├── skills/              # Reusable skill modules (9 skills)
│   ├── continuous-learning-v2/
│   ├── golang-patterns/
│   ├── golang-testing/
│   ├── iterative-retrieval/
│   ├── security-review/
│   ├── strategic-compact/
│   ├── tdd-workflow/
│   ├── team-mode/
│   └── verification-loop/
├── commands/            # Slash commands (21 commands)
├── hooks/               # Shell hooks for automation
│   ├── pre-bash-check.sh       # tmux reminder for long-running commands
│   ├── pre-git-push-check.sh   # Review before push
│   ├── post-edit-go-check.sh   # Auto Go format/vet after edit
│   ├── post-file-size-check.sh # Warn on large files
│   ├── stop-go-audit.sh        # Go audit on session end
│   ├── notify-input.sh         # Notification on input
│   └── notify-done.sh          # Notification on completion
├── settings.json.example  # Example settings (safe to commit)
├── install.sh             # Installer script
└── README.md
```

## Installation

```bash
git clone https://github.com/whgusgma/claude-code-config.git
cd claude-code-config
chmod +x install.sh
./install.sh
```

Then copy and customize settings:

```bash
cp settings.json.example ~/.claude/settings.json
# Edit ~/.claude/settings.json as needed
```

Restart Claude Code to apply all changes.

## Key Agents

| Agent | Purpose |
|-------|---------|
| `planner` | Implementation planning for complex features |
| `architect` | System design and architectural decisions |
| `tdd-guide` | Test-driven development enforcement |
| `code-reviewer` | Post-implementation code review |
| `security-reviewer` | Security analysis before commits |
| `go-reviewer` | Go-specific code review |
| `go-build-resolver` | Fix Go build errors |
| `build-error-resolver` | General build error resolution |
| `e2e-runner` | Playwright E2E testing |
| `refactor-cleaner` | Dead code cleanup |
| `doc-updater` | Documentation updates |
| `database-reviewer` | Database schema and query review |

## Hooks

Hooks run automatically on tool events:

- **PreToolUse/Bash**: Suggests tmux for long-running commands; validates before git push
- **PostToolUse/Write|Edit**: Runs `go fmt` and `go vet` on Go files; checks file size limits
- **Stop**: Runs Go security audit (`govulncheck`) at session end

## MCP Servers

This config is designed to work with the following MCP servers (install separately):

- `sequential-thinking` - Enhanced reasoning chains
- `github` - GitHub API integration
- `oh-my-claudecode` - HUD, LSP, Python REPL, AST grep

## Coding Rules Summary

- **Immutability**: Always create new objects, never mutate
- **File size**: 200-400 lines typical, 800 max
- **Test coverage**: Minimum 80%, TDD workflow required
- **Security**: No hardcoded secrets, validate all inputs
- **Error handling**: Always handle errors comprehensively
- **Model selection**: Haiku for workers, Sonnet for main dev, Opus for architecture

## License

MIT
