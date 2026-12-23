# shell_utils for AI agents

This framework is designed to be driven by AI agents (Muse, GPT,
Claude, …) as safely as by humans. One entry point, machine-readable
output, honest exit codes, and no surprises at shell startup.

## The contract

`shell-utils` (in `bin/`, on PATH after loading the framework):

| Command | Purpose |
|---|---|
| `shell-utils list [--json]` | Catalog of every script, alias and function |
| `shell-utils search QUERY [--json]` | Find entries by name/description |
| `shell-utils show NAME [--json]` | Description, risks, dependencies, path |
| `shell-utils run NAME [--yes] [-- ARGS…]` | Run a catalog entry |
| `shell-utils catalog [--json]` | Full catalog dump |
| `shell-utils doctor [--json]` | Installation/health checks |
| `shell-utils lint` | Syntax + ShellCheck (error level) |
| `shell-utils bench` | Loader startup time per shell |
| `shell-utils env [--json]` | Resolved framework environment |
| `shell-utils completion bash\|zsh\|fish` | Completions from the catalog |
| `shell-utils new NAME [--python\|--fish]` | Scaffold a new script |
| `shell-utils test` | Run `tests/run.sh` |

Rules an agent can rely on:

- **stdout is the result, stderr is diagnostics.** `--json` output is
  pure JSON on stdout, nothing else.
- **No color** when stdout is not a TTY or `NO_COLOR` is set.
- **Exit codes:** `0` ok · `1` problem/failure · `2` usage error ·
  `3` refused for safety (e.g. destructive script without `--yes`).
- **Discovery executes nothing.** `list`/`search`/`show`/`catalog`
  only read files. Results are cached in
  `~/.cache/shell_utils/catalog.json` (fingerprint-checked).
- **Risk labels** on every entry: `destructive`, `privileged`,
  `network`, `remote-code`, `gui`, `interactive`. `run` refuses
  destructive/privileged entries unless `--yes` is passed — an agent
  must get explicit user approval first, then pass `--yes`.
- **Startup is side-effect free.** Loading `shell_utils.sh` /
  `shell_utils.fish` does no network, no clone, no rc rewrite, no
  history mutation, no ASCII art. Extras are opt-in environment
  variables (see README / MIGRATION.md).
- **System commands are never hijacked.** `curl`, `ssh`, `dd`,
  `clear`, `reboot`, … keep their system meaning; framework variants
  have distinct names (`curl_help`, `clear_art`, `reboot_wait`, …).
- **PATH is append-only and idempotent.** Framework directories go
  after system ones, so system binaries win name collisions, and
  reloading never grows PATH.
- **Config is data, not code.** User config files are parsed with a
  whitelist, never `source`d.

## Typical agent workflow

```sh
shell-utils search "resize image" --json   # find candidates
shell-utils show png2godotpng --json       # check risks/deps first
shell-utils run png2godotpng -- --dry-run  # preview
shell-utils run png2godotpng --yes -- .    # only with user approval
shell-utils doctor --json                  # verify installation
```

## Adding a script

```sh
shell-utils new my-tool            # bash scaffold with --help,
                                   # strict mode, stdout/stderr contract
shell-utils new my-tool --python   # python3 scaffold
```

New scripts should: support `--help`, exit non-zero on failure,
print results to stdout and diagnostics to stderr, offer
`--dry-run`/`--yes` if destructive, and never hardcode secrets or
`/home/<user>` paths (use `$SHELL_UTILS_HOME`, XDG dirs, env vars).
