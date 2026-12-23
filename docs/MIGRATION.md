# Migration: shell_utils 1.x → 2.0

The framework was rebuilt for deterministic, side-effect-free startup
and safe use by humans and AI agents. Your own customizations in
`~/.config/shell_utils/` are preserved. What changed for you:

## Renamed aliases (system commands are yours again)

These names used to be hijacked as FAQ/help pages or delayed actions.
They now mean the system command; the framework variant has a new name:

| Old alias | Now | Framework variant |
|---|---|---|
| `curl` | system curl | `curl_help` |
| `ssh` / `sftp` / `scp` | system tools | `ssh_help` / `sftp_help` / `scp_help` |
| `dd` | system dd | `dd_faq` |
| `wget` / `rsync` | system tools | `wget_help` / `rsync_help` |
| `clear` | system clear | `clear_art` (with ASCII art) |
| `reboot` / `shutdown` / `poweroff` | system commands | `reboot_wait` / `shutdown_wait` / `poweroff_wait` |

`desligar`/`des` still point to the delayed shutdown. The optional
`su` shortcut for the new CLI is opt-in: `SHELL_UTILS_SU_ALIAS=1`
(the CLI itself is `shell-utils`, because `su` is a system command).

## Startup extras are opt-in now

Nothing phones home, rewrites your rc, touches history or prints art
at startup unless you ask:

| Variable | Effect |
|---|---|
| `SHELL_UTILS_AUTO_UPDATE=1` | check for updates (interval first, then network) |
| `SHELL_UTILS_ASCII=1` | ASCII art greeting (also on automatically when your theme config already exists; `=0` forces off) |
| `SHELL_UTILS_HISTORY_SECURITY=1` | mask secrets in shell history |
| `SHELL_UTILS_SMARTCD=1` | smartcd integration (zsh) |
| `SHELL_UTILS_PROFILE=minimal` | load only priority + variables |
| `SHELL_UTILS_DEBUG=1` | per-module load timing |
| `SHELL_UTILS_QUIET=1` | suppress loader messages |
| `SHELL_UTILS_HOME=/path` | framework location (default `~/.shell_utils`) |

## Installer

`install.sh` no longer replaces your `.bashrc`/`.zshrc`. It inserts a
marked block (`# >>> shell_utils >>>` … `# <<< shell_utils <<<`),
backs the rc up first, and supports `--dry-run`, `--uninstall`,
`--shell bash|zsh|fish|all`, `--from-here`, `--with-oh-my`
(oh-my-zsh/bash download is opt-in now) and `--launch`.

## Color palette

224 duplicated keys in `variables/shell_colors.sh` silently
overwrote each other. The intense-background variants now carry the
`_intense_bg` suffix (e.g. `uired_on_black_intense_bg`); the original
names keep the first definition. All 2,998 keys are unique now.

## Secrets

Scripts that had hardcoded API keys now read them from the
environment: `REMOVEBG_API_KEY` (autoremove-background*) and
`GOOGLE_DRIVE_API_KEY` (gdrive-dl-folder). **Rotate the old keys** —
they remain in the public git history.
