---
name: porter
description: Inspect and terminate Linux listening TCP processes whose current working directory is the current directory or a descendant.
author: alexgorbatchev
metadata:
  created_on: 2026-10-14 15:12
  last_modified: 2026-12-16 07:51
  status: current
---

# Usage

Run `porter` from the directory to inspect. Both stdin and stdout must be interactive terminals; it requires Linux 5.3+ with socket diagnostics, `/proc` and pidfd. Rows are listening IPv4/IPv6 TCP sockets whose owning process's current working directory is this directory or a descendant (the current directory, not a launch-origin record), one row per process and port, sorted by PID, port and command.

Keys: `j`/Down and `k`/Up move, `r` refreshes, `q` or Ctrl-C quits; other modifier combinations do nothing. `x` sends SIGTERM (never SIGKILL) to the selected process through its retained pidfd, affecting all of that process's sockets; an exited process's handle cannot signal a process that reused its PID. Rows refresh every 750 ms and 200 ms after `x`. Errors and signal results appear in the status line; on a socket-diagnostics failure the last successful rows remain and `r` retries. Metadata hidden by permissions or process exit is skipped.

The tool writes no files and makes no network requests outside `skill install`. Success exits 0; argument, unsupported-runtime, terminal, rendering or restoration failures exit 1 with one error line on stderr (`ERR:` in agent mode, `[ERROR]` otherwise) and no usage screen. `AGENT=1` (or `true`/`yes`) selects compact help output; version output is identical in both modes.

Other commands: `porter help [COMMAND]...`, `porter skill` (prints the install command and skill URL offline), `porter skill install <dir>` (installs the skill with Git, rejects an existing `<dir>/porter`, prints `installed: <path>`), and `porter completion <shell>` (bash, elvish, fish, powershell, zsh). `-h, --help` is a bool, default false; `-V, --version` is a bool, default false, and prints the raw package version.

## Contributing fixes

When you verify a bug in this tool or a mismatch between this skill and the tool, fix it in
<https://github.com/alexgorbatchev/porter> with a regression test that fails without the fix, and open a
pull request. Use a minimal sanitized reproduction; keep raw logs, transcripts, credentials, private
endpoints and caller data out of the pull request.
