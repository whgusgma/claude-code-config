# WSL2 Environment

## File System Boundaries

ALWAYS work in Linux filesystem (~/, /home/):
- /mnt/c/ is 5-10x slower due to 9P protocol overhead
- Clone repos to ~/projects/, NOT /mnt/c/Users/...

## Path Handling

Windows paths in WSL2:
- Linux → Windows: /mnt/c/Users/Admin/...
- Windows → Linux: \\wsl$\Ubuntu\home\hh\...
- NEVER hardcode Windows paths in scripts

## tmux Session Management

- Name sessions descriptively: tmux new -s project-name
- Use prefix+r to reload config (~/.tmux.conf)
- history-limit: 50000 (balance of memory and scrollback)
- Kill dead sessions regularly: tmux kill-session -t old-name

## Windows Interop

- Toast notifications via powershell.exe (notify-input.sh, notify-done.sh)
- Browser opening: wslview or explorer.exe
- Clipboard: clip.exe (write), powershell.exe Get-Clipboard (read)

## Performance Tips

- NODE_OPTIONS="--max-old-space-size=2048" (prevent OOM in constrained WSL2)
- vm.swappiness=10 (minimize swap on virtual disk)
- pageReporting=true + autoMemoryReclaim=gradual in .wslconfig
