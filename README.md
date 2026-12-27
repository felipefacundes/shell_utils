# Shell Utils Framework 🐚

[![pt-BR](https://img.shields.io/badge/lang-pt--BR-green.svg)](./README_pt.md) [![es](https://img.shields.io/badge/lang-es-yellow.svg)](./README_es.md) [![en](https://img.shields.io/badge/lang-en-red.svg)](./README.md)

<div align="center">

![Shell Utils Logo](./icons/logo.png)

*A Dynamic Collection of Shell Scripts with Educational Purpose*

![GitHub stars](https://img.shields.io/github/stars/felipefacundes/shell_utils?style=social)
![GitHub forks](https://img.shields.io/github/forks/felipefacundes/shell_utils?style=social)
![GitHub issues](https://img.shields.io/github/issues/felipefacundes/shell_utils)
![GitHub license](https://img.shields.io/github/license/felipefacundes/shell_utils)

</div>

## 🌟 Overview

Shell Utils is a framework for **Bash, Zsh and Fish** built over many
years: **443 scripts**, **2,634 aliases**, functions, environment
variables, completions, tutorials and ASCII-art themes — **3,779
catalogued entries** in total. Version 2.0 rebuilds the core so the
whole collection is safe to load at every shell startup and easy to
drive from scripts and **AI agents** (Muse, GPT, Claude, …) as well
as by hand.

Design rules of the 2.0 core:

- **Startup has no side effects.** Loading the framework does no
  network, no clone, no rc rewrite, no history mutation, no ASCII
  art. Every extra is opt-in (see [Opt-ins](#-opt-in-extras)).
- **System commands are never hijacked.** `curl`, `ssh`, `dd`,
  `clear`, `reboot`, … always mean the system tool. Framework
  variants have their own names (`curl_help`, `clear_art`,
  `reboot_wait`, …). See [docs/MIGRATION.md](docs/MIGRATION.md).
- **Deterministic loading.** Modules load in sorted order, a broken
  module is reported by name and skipped, and your shell survives.
- **PATH is append-only and idempotent.** System binaries win name
  collisions; reloading never grows PATH. `scripts/faqs` is
  deliberately *not* on PATH — it contains files named `find`,
  `curl`, `dd`, `ssh` that would shadow system commands.
- **Config is data, not code.** User config files are parsed with a
  whitelist, never `source`d.
- **One CLI for everything:** `shell-utils`, with `--json` output,
  honest exit codes and risk labels. See
  [docs/AI-AGENTS.md](docs/AI-AGENTS.md).

✅ Includes third-party scripts, such as those from
[Fred's ImageMagick](http://www.fmwconcepts.com/imagemagick/index.php)
*(credits maintained in the scripts)* and the `funcoeszz` collection
(`scripts/zz`). Vendored code is catalogued but never rewritten by
framework tooling.

## 🚀 Installation

**Recommended — with the external frameworks integrated**
(oh-my-bash, oh-my-zsh + plugins, Oh My Fish):

```sh
curl -fsSL https://raw.githubusercontent.com/felipefacundes/shell_utils/refs/heads/main/install.sh | bash -s -- --shell all --with-oh-my
```

**Without the external frameworks:**

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/felipefacundes/shell_utils/refs/heads/main/install.sh)"
```

**Manual:** clone and install from the checkout:

```sh
git clone https://github.com/felipefacundes/shell_utils ~/.shell_utils
cd ~/.shell_utils
./install.sh --shell all        # or bash | zsh | fish
```

At any time after installing, the same installer is one command away:

```sh
shell-utils install --shell all --with-oh-my
```

The installer:

- Installs the project's own `bashrc`/`zshrc` (completions and
  framework integration live there), backing up your current rc first.
- Fish gets a symlink in `~/.config/fish/conf.d/`.
- `--with-oh-my` additionally installs oh-my-bash, oh-my-zsh (with the
  autosuggestions, syntax-highlighting, notify and auto-notify plugins
  and the spaceship theme) and Oh My Fish.
- `--dry-run` shows exactly what would change; `--uninstall` removes
  the integration and keeps your files; `--from-here` installs from
  the current checkout; `--launch` opens a new shell at the end.
- Finishes by running `shell-utils doctor` so you see the health
  of the installation immediately.

Manual alternative — add one line to your rc:

```sh
# bash / zsh
source ~/.shell_utils/shell_utils.sh
# fish: symlink or source
source ~/.shell_utils/shell_utils.fish
```

## 🧭 The `shell-utils` CLI

```sh
shell-utils list                 # every script, alias and function
shell-utils search "resize"      # find by name/description
shell-utils show spritesheet-generator
shell-utils run spritesheet-generator -- --help
shell-utils doctor               # installation health checks
shell-utils lint                 # syntax + ShellCheck (error level)
shell-utils bench                # loader startup time per shell
shell-utils completion bash      # completions generated from the catalog
shell-utils new my-tool          # scaffold a new script (--python/--fish)
shell-utils test                 # run the test suite
shell-utils env                  # resolved framework environment
shell-utils catalog --json       # full catalog dump
```

Contract (humans and agents alike):

| Rule | Meaning |
|---|---|
| stdout = result, stderr = diagnostics | `--json` is pure JSON on stdout |
| No color off-TTY | also honours `NO_COLOR` |
| Exit `0` ok · `1` problem · `2` usage · `3` refused | destructive/privileged `run` needs `--yes` |
| Discovery executes nothing | `list`/`search`/`show` only read files (cached) |
| Risk labels | `destructive`, `privileged`, `network`, `remote-code`, `gui`, `interactive` |

Typical agent workflow:

```sh
shell-utils search "sprite sheet" --json
shell-utils show spritesheet-generator --json   # check risks/deps first
shell-utils run png2godotpng -- --dry-run       # preview
shell-utils run png2godotpng --yes -- .         # only with user approval
```


## 📁 Directory structure

```bash
~/.shell_utils/
├── scripts/shell-utils        # the CLI
├── shell_utils.sh         # bash/zsh loader
├── shell_utils.fish       # fish loader (conf.d safe: return, never exit)
├── priority/              # loaded first
├── variables/             # environment + 2,998-color palette
├── functions/             # shell functions
├── aliases/               # 2,634 aliases (bash/zsh + fish twins)
├── scripts/               # 439 scripts
│   ├── utils/             # framework utilities (update, config sync…)
│   ├── faqs/              # tutorials (NOT on PATH, by design)
│   ├── helps/             # educational help functions
│   └── Freds_img/         # vendored Fred's ImageMagick scripts
├── modules_for_scripts/   # shared libraries for scripts
├── utilities/completions/ # bash/zsh completions
├── ascii_arts_themes/     # ASCII art themes
├── tools/gen-loaders.py   # regenerates the per-category loaders
├── tests/run.sh           # test suite
└── docs/                  # AI-AGENTS.md, MIGRATION.md
```

Load order is always `priority → variables → functions → aliases`,
sorted (`LC_ALL=C`), framework first and then your persistent
customizations, which override by loading later.

## 🛡️ Persistent user structure

Your customizations live outside the checkout and survive updates:

```bash
~/.local/share/shell_utils/   # XDG_DATA_HOME respected
├── priority/  variables/  functions/  aliases/
└── scripts/   scripts/utils/
~/.config/shell_utils/        # config (whitelist-parsed, never sourced)
```

Drop a `function.sh`/`function.fish` in the matching folder and it is
loaded on the next shell start — deterministically, and a broken file
is reported by name instead of killing your shell.

## 🤖 Automation & AI projects

Shell Utils is not only a shell framework — it is also a working
toolbox of **automation and AI pipelines** built and used daily.
Highlights, all in `scripts/` and discoverable with
`shell-utils search <term>`:

- **Voice cloning & TTS** — `tts-voice-cloner`,
  `tts-voice-cloner-f5tts` and `tts-voice-cloner-GPT-SoVITS` clone a
  voice from samples; `text2audio-piper-tts`, `clipboard2tts` and the
  `piper-tts-module-*-setup` scripts set up fast local Piper TTS.
- **Speech-to-text** — `audio2text-whisper.py`,
  `audio2text-with-whisper-cli` and `audio2text-whisper-loop-all`
  transcribe audio with Whisper, including batch/loop modes.
- **Image AI** — background removal with rembg and remove.bg
  (`autoremove-background-*`, `backgroundremover`, `rembg`),
  `enhanced-image`, `upscale` and `video-upscale-with-anime4k` for
  AI upscaling of images and video.
- **OCR & documents** — `ocr-shell`, `pdf-ocr` and `img2pdfocr`
  turn images and PDFs into text.
- **Game-dev automation** — `spritesheet-generator` and
  `spritesheet-slicer` build and slice sprite sheets,
  `video2sprite` extracts sprites from video, and the `godot-*`
  scripts automate Godot project backup, cache cleanup and repair.
- **Everyday automation** — hundreds of scripts for media
  conversion, downloads, system maintenance, window-manager control
  and file organization, each with `--help`, confirmation on
  destructive actions and risk labels in the catalog.

Because every entry is catalogued with description, tags and risk
level, AI agents can discover and drive these pipelines safely:
`shell-utils search whisper --json`, `shell-utils show
tts-voice-cloner`, `shell-utils run <name> --yes`.

Messages in the framework's own scripts follow the system language
— **English, Portuguese and Spanish** (`declare -A MESSAGES` with a
`case` on `LC_ALL`/`LC_MESSAGES`/`LANG`, English fallback).

The ASCII theme manager accepts any ANSI color directly:
`ascii-theme-select ansi 1;38;2;174;255;0` (common, 256-color or
true color), written straight to its config.

## 🎛️ Opt-in extras

Nothing below runs unless you set the variable:

| Variable | Effect |
|---|---|
| auto-update (config) | the loader calls `shell-utils-update` with no arguments; it auto-creates `~/.config/shell_utils/shell_utils_update.conf` enabled (`SHELL_UTILS_AUTO_UPDATE=1`, `UPDATE_CHECK_INTERVAL=21600`, `SHELL_UTILS_AUTO_BACKUP=1`), checks the interval before any network, keeps the core pure and saves local changes as patch/tarball backups first; set `SHELL_UTILS_AUTO_UPDATE=0` in the config to disable |
| `SHELL_UTILS_PROFILE=minimal` | load only priority + variables |
| `SHELL_UTILS_DEBUG=1` | per-module load report/timing |
| `SHELL_UTILS_QUIET=1` | silence loader messages |
| `SHELL_UTILS_HOME=/path` | framework location |

## 🔐 Security notes

- No `curl | sh` at startup or in aliases. Remote scripts go through
  `scripts/utils/remote-script`: HTTPS only, shows SHA-256, size and
  the first lines, asks before running, `--sha256` pinning supported.
- Destructive scripts ask for confirmation and support
  `--yes`/`--dry-run`/`--help`.
- Secrets come from the environment (`REMOVEBG_API_KEY`,
  `GOOGLE_DRIVE_API_KEY`, …), never hardcoded. **If you used older
  versions, rotate those keys** — they were in the public history.
- `shell-utils doctor` checks for hardcoded secrets, duplicate
  aliases, broken alias targets, non-portable loaders, PATH
  duplication and rc integration.

## 🧪 Development

```sh
tests/run.sh            # full suite (syntax, CLI contract, isolated-HOME install/load)
tests/run.sh --quick    # skip ShellCheck
shell-utils lint        # syntax + ShellCheck error level, whole catalog
python3 tools/gen-loaders.py --check   # loaders match their generator
```

CI (GitHub Actions) runs the suite with bash, zsh, fish and
ShellCheck on every push/PR.

Adding a script:

```sh
shell-utils new my-tool            # bash: --help, strict mode, stdout/stderr contract
shell-utils new my-tool --python   # python3 scaffold
```

House rules: support `--help`; results to stdout, diagnostics to
stderr; non-zero exit on failure; `--dry-run`/`--yes` if destructive;
no hardcoded secrets or `/home/<user>` paths; quote expansions;
`#!/usr/bin/env bash` / `#!/usr/bin/env python3` shebangs.

## 📚 Catalog at a glance

| Category | Entries |
|---|---:|
| Aliases (names) | 2,634 |
| Scripts | 439 |
| Fred's ImageMagick (vendored) | 373 |
| Alias files | 96 |
| Help topics | 78 |
| Framework utils | 35 |
| Core | 31 |
| FAQs/tutorials | 29 |
| Functions | 34 |
| Variables | 10 |
| Completions | 9 |
| Modules | 7 |
| Priority | 4 |

Languages: bash 2,345 · fish 1,373 · python 51 · zsh 6 · sh 4.
Risk-labelled entries: destructive 518 · interactive 356 ·
privileged 101 · gui 93 · network 76 · remote-code 3.
Run `shell-utils list` for the live numbers.

## 🔄 Migrating from 1.x

Renamed aliases (`curl_help`, `clear_art`, `reboot_wait`, …), opt-in
startup extras, the new installer and the color-palette suffixes are
documented in [docs/MIGRATION.md](docs/MIGRATION.md).

## 📄 License

GPLv3 — see [LICENSE](LICENSE). Credits: Felipe Facundes and the
authors of the vendored collections, credited in their scripts.
