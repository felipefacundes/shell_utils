# shell_utils 2.0 — o que estava, o que foi corrigido

Reconstrução a partir do commit `41f392e` (2026-12-22). Cópia da
versão original preservada em `shell_utils-original-41f392e.tar.gz`.
Diff completo em `shell_utils-2.0.diff`. Relatórios de auditoria
(somente leitura) em `reports/`.

## Resumo

- **663 arquivos** tocados (653 modificados, 9 novos conjuntos,
  1 renomeado), ~4.100 inserções / ~4.950 deleções no diff rastreado.
- Novo CLI `scripts/shell-utils` (list/search/show/run/catalog/doctor/
  lint/bench/env/completion/new/test), contrato para agentes em
  `docs/AI-AGENTS.md`, migração em `docs/MIGRATION.md`, suíte em
  `tests/run.sh` + CI em `.github/workflows/tests.yml`.
- Catálogo: 3.779 entradas (439 scripts, 2.634 aliases, 373 Fred
  vendorizado, 78 helps, 35 utils, 31 núcleo, 29 FAQs, 34 funções…).

## Correções mais graves (como estava → como ficou)

1. **Loaders com `/home/rfacundes` fixo** (122 linhas) → gerados por
   `tools/gen-loaders.py` com `$SHELL_UTILS_HOME`, ordem determinística,
   módulo quebrado reportado e pulado, sem escrever no repo.
2. **`curl`/`ssh`/`sftp`/`dd`/`clear`/`reboot` sequestrados** como
   FAQ/ação → sistema de volta; variantes `curl_help`, `clear_art`,
   `reboot_wait` etc. (docs/MIGRATION.md).
3. **PATH multiplicava a cada reload** e `scripts/faqs` no PATH
   sombreava `find`/`curl`/`dd`/`ssh` (travava o loader fish) → PATH
   append idempotente, faqs fora do PATH, loaders com `command find`.
4. **Chaves de API hardcoded** (remove.bg ×2, Google Drive) → variáveis
   de ambiente. ⚠️ **Rotacionar as chaves**: continuam no histórico
   público do git.
5. **Injeção de comando** nos extratores PyQt (`shell=True` com
   arquivo/pasta/senha) → `scripts/archive_tools.py` com argv lists;
   `.tar.gz` deixou de ser ramo morto; original não é mais apagado.
6. **Completion executava o que você digitava** (`eval echo`, TAB em
   `$(cmd)`) → expansão por lookup, sem eval; `--help` durante
   completion só opt-in. Ghost completion apagava `~/.zshrc` → não
   apaga mais, hooks corretos, opt-in.
7. **Instalador substituía o rc inteiro**, `curl|sh` de master,
   sucesso mesmo com falha → bloco marcador, backup, dry-run,
   uninstall, oh-my opt-in, doctor no final.
8. **Auto-update opt-out com rede a cada terminal** e
   `post_update.sh` relativo ao cwd → opt-in, intervalo antes da
   rede, caminhos absolutos, patch das alterações locais, flock.
9. **Paleta de cores**: 224 chaves duplicadas se sobrescreviam →
   sufixo `_intense_bg`, 2.998 chaves únicas.
10. **Python**: 42/52 scripts não executavam (shebang `python` sem 3)
    → `python3`; 22 imports mortos removidos; `password-generate`
    com `secrets` (era `random`); `extract.py` com extensões compostas;
    locale C não quebra mais; bare `except:` e args obrigatórios
    corrigidos; timeout em requests (incl. bug `.json(, timeout=)`
    corrigido em waybar-wttr).
11. **Erros ShellCheck** em hardware-info, math (reescrito: expressão
    é dado, não código), ocr-shell (glob como array, sem eval),
    omb-theme-manager, pdfroff, rpmtoarch, screensaver-sh e
    wincur2xcur (extglob removido; `rm -rf` seguro).
12. **Destrutivos sem confirmação** (flush-nft, ram-cleaner,
    waydroid-factory-reset, poweroff-if-down-app, família *-config
    com merge sem backup) → confirmação, `--yes`, `--dry-run`,
    backup e substituição de verdade via `config_sync.sh`.
13. **Correções em massa**: 49 shebangs, 575 newlines finais, 66
    diretivas shellcheck em arquivos sourced, bits executáveis.
14. **READMEs** PT/EN/ES expandidos (141 → ~260 linhas cada).

## Testes (números reais)

- `tests/run.sh`: **25/25** (sintaxe bash/zsh/fish, Python compile,
  segredos, loaders, paleta, contrato do CLI, install/idempotência/
  uninstall em HOME isolado, carga nos 3 shells, PATH estável).
- `shell-utils lint`: limpo, 3.779 entradas (vendorizado fora do gate).
- `shell-utils doctor`: 14/15 no checkout (falha só integração rc,
  esperada fora de uma instalação).
- Bench de carga: bash ~289 ms, zsh ~31 ms, fish ~486 ms (medianas).

## Limitações declaradas

- Vendorizado (`scripts/Freds_img/`, `scripts/zz`, `grml/`) catalogado,
  não reescrito; `shapemorph2-fred` mantém erro de sintaxe de terceiros.
- Duplicatas legadas (pyholidays ×3, sway-preview, instagram ×3…)
  mantidas por compatibilidade, catalogadas com risco.
- Warnings ShellCheck (nível warning) ainda existem em scripts
  antigos; o gate é nível error. 233 scripts sem `--help` próprio são
  cobertos pela descrição do catálogo.
- Senha de zip/7z/rar ainda vai como argumento (limite das
  ferramentas, visível no `ps` durante a execução).

## Arquivo por arquivo

`A`=novo, `M`=modificado, `R`=renomeado. Linhas: +adições/−deleções.



### Aliases (86)

| Tipo | Arquivo | +/− |
|---|---|---|
| M | `aliases/adb.fish` | +1/−1 |
| M | `aliases/adb.sh` | +2/−1 |
| M | `aliases/aliases.fish` | +1/−1 |
| M | `aliases/aliases.sh` | +2/−1 |
| M | `aliases/cd.sh` | +2/−1 |
| M | `aliases/chatgpt_aliases.fish` | +1/−1 |
| M | `aliases/chatgpt_aliases.sh` | +2/−1 |
| M | `aliases/check_for_alias.fish` | +1/−1 |
| M | `aliases/check_for_alias.sh` | +2/−1 |
| M | `aliases/coin.fish` | +1/−1 |
| M | `aliases/coin.sh` | +2/−1 |
| M | `aliases/date.fish` | +1/−1 |
| M | `aliases/date.sh` | +2/−1 |
| M | `aliases/dictionaries.fish` | +1/−1 |
| M | `aliases/dictionaries.sh` | +2/−1 |
| M | `aliases/editors_vim_emacs.fish` | +1/−1 |
| M | `aliases/editors_vim_emacs.sh` | +2/−1 |
| M | `aliases/extract_files.fish` | +1/−1 |
| M | `aliases/extract_files.sh` | +2/−1 |
| M | `aliases/ffmpeg.fish` | +1/−1 |
| M | `aliases/ffmpeg.sh` | +2/−1 |
| M | `aliases/files.fish` | +1/−1 |
| M | `aliases/files.sh` | +2/−1 |
| M | `aliases/fonts.fish` | +1/−1 |
| M | `aliases/fonts.sh` | +2/−1 |
| M | `aliases/for_scripts.fish` | +4/−4 |
| M | `aliases/for_scripts.sh` | +5/−4 |
| M | `aliases/freds_aliases.fish` | +5/−1 |
| M | `aliases/freds_aliases.sh` | +6/−1 |
| M | `aliases/functions.fish` | +1/−1 |
| M | `aliases/functions.sh` | +2/−1 |
| M | `aliases/game.fish` | +2/−2 |
| M | `aliases/game.sh` | +3/−2 |
| M | `aliases/git.fish` | +1/−1 |
| M | `aliases/git.sh` | +2/−1 |
| M | `aliases/godot.sh` | +2/−1 |
| M | `aliases/helps.fish` | +1/−2 |
| M | `aliases/helps.sh` | +2/−2 |
| M | `aliases/image_magick.fish` | +1/−1 |
| M | `aliases/image_magick.sh` | +2/−1 |
| M | `aliases/inch.sh` | +1/−0 |
| M | `aliases/ls.sh` | +1/−0 |
| M | `aliases/math.fish` | +1/−1 |
| M | `aliases/math.sh` | +2/−1 |
| M | `aliases/net.fish` | +1/−1 |
| M | `aliases/net.sh` | +2/−1 |
| M | `aliases/nvidia.fish` | +1/−1 |
| M | `aliases/nvidia.sh` | +2/−1 |
| M | `aliases/ocr.fish` | +1/−1 |
| M | `aliases/ocr.sh` | +2/−1 |
| M | `aliases/pdf.fish` | +1/−1 |
| M | `aliases/pdf.sh` | +2/−1 |
| M | `aliases/pictures.fish` | +1/−1 |
| M | `aliases/pictures.sh` | +2/−1 |
| M | `aliases/pip.sh` | +1/−0 |
| M | `aliases/py.sh` | +1/−0 |
| M | `aliases/rename_cases.fish` | +1/−1 |
| M | `aliases/rename_cases.sh` | +2/−1 |
| M | `aliases/shell_utils.fish` | +2/−2 |
| M | `aliases/shell_utils.sh` | +3/−2 |
| M | `aliases/system/directory.fish` | +1/−1 |
| M | `aliases/system/directory.sh` | +2/−1 |
| M | `aliases/system/disks.fish` | +1/−1 |
| M | `aliases/system/disks.sh` | +2/−1 |
| M | `aliases/system/display.fish` | +1/−1 |
| M | `aliases/system/display.sh` | +2/−1 |
| M | `aliases/system/kernel.sh` | +1/−0 |
| M | `aliases/system/pacman.fish` | +10/−1 |
| M | `aliases/system/pacman.sh` | +17/−1 |
| M | `aliases/system/ram.sh` | +1/−0 |
| M | `aliases/system/sensors.fish` | +1/−1 |
| M | `aliases/system/sensors.sh` | +2/−1 |
| M | `aliases/system/system.fish` | +27/−22 |
| M | `aliases/system/system.sh` | +28/−22 |
| M | `aliases/system/user.fish` | +7/−4 |
| M | `aliases/system/user.sh` | +8/−4 |
| M | `aliases/tiff.sh` | +1/−0 |
| M | `aliases/translation.fish` | +1/−1 |
| M | `aliases/translation.sh` | +2/−1 |
| M | `aliases/typescripting.fish` | +1/−1 |
| M | `aliases/typescripting.sh` | +2/−1 |
| M | `aliases/video.sh` | +1/−0 |
| M | `aliases/vnc_ssh_telnet_servers.fish` | +1/−1 |
| M | `aliases/vnc_ssh_telnet_servers.sh` | +2/−1 |
| M | `aliases/waydroid.sh` | +1/−0 |
| M | `aliases/webcam.sh` | +1/−0 |

### CI (1)

| Tipo | Arquivo | +/− |
|---|---|---|
| A | `.github/workflows/tests.yml` | +13/−0 |

### CLI (1)

| Tipo | Arquivo | +/− |
|---|---|---|
| A | `scripts/shell-utils` | +858/−0 |

### Completions (9)

| Tipo | Arquivo | +/− |
|---|---|---|
| M | `utilities/completions/bash/bash_history_fzf.bash` | +1/−1 |
| M | `utilities/completions/bash/complete_env_var.bash` | +1/−1 |
| M | `utilities/completions/bash/docker-manager-completion.bash` | +5/−100 |
| M | `utilities/completions/bash/fix_bash_history.bash` | +1/−1 |
| M | `utilities/completions/bash/fzf-bindings.bash` | +1/−1 |
| M | `utilities/completions/bash/fzf_complete_all.bash` | +44/−26 |
| M | `utilities/completions/zsh/docker-manager-completion.zsh` | +4/−2 |
| M | `utilities/completions/zsh/supplementary-ghost.zsh` | +61/−73 |
| M | `utilities/completions/zsh/zsh_history_fzf.zsh` | +1/−1 |

### Documentação (2)

| Tipo | Arquivo | +/− |
|---|---|---|
| A | `docs/AI-AGENTS.md` | +74/−0 |
| A | `docs/MIGRATION.md` | +61/−0 |

### Ferramentas (1)

| Tipo | Arquivo | +/− |
|---|---|---|
| A | `tools/gen-loaders.py` | +66/−0 |

### Frameworks oh-my (2)

| Tipo | Arquivo | +/− |
|---|---|---|
| M | `frameworks/oh-my-bash-config.sh` | +16/−3 |
| R096 | `frameworks/oh-my-zsh-config.sh` → `frameworks/oh-my-zsh-config.zsh` | +?/−? |

### Funções (12)

| Tipo | Arquivo | +/− |
|---|---|---|
| M | `functions/cd.fish` | +12/−21 |
| M | `functions/cd.sh` | +11/−4 |
| M | `functions/cmd.fish` | +1/−1 |
| M | `functions/cmd.sh` | +13/−20 |
| M | `functions/duplicate_lines.sh` | +24/−9 |
| M | `functions/functions_browser.fish` | +4/−2 |
| M | `functions/functions_browser.sh` | +32/−10 |
| M | `functions/fzf.fish` | +1/−1 |
| M | `functions/notifications.fish` | +53/−131 |
| M | `functions/notifications.sh` | +88/−138 |
| M | `functions/xterm_auto_xrdb.fish` | +1/−1 |
| M | `functions/xterm_auto_xrdb.sh` | +2/−1 |

### Módulos (7)

| Tipo | Arquivo | +/− |
|---|---|---|
| A | `modules_for_scripts/config_sync.sh` | +97/−0 |
| M | `modules_for_scripts/draw_progress.sh` | +23/−28 |
| M | `modules_for_scripts/help_for_commented_texts.sh` | +18/−40 |
| M | `modules_for_scripts/image_extension.sh` | +20/−3 |
| M | `modules_for_scripts/script-wrapper-to-be-used-in-the-same-folder.sh` | +14/−2 |
| M | `modules_for_scripts/show_documentation.sh` | +17/−30 |
| M | `modules_for_scripts/show_documentation2.sh` | +6/−7 |

### Núcleo/raiz (13)

| Tipo | Arquivo | +/− |
|---|---|---|
| A | `.gitignore` | +4/−0 |
| M | `.shell_utils_upgrade.sh` | +1/−1 |
| M | `aliases.fish` | +50/−47 |
| M | `aliases.sh` | +54/−49 |
| M | `functions.fish` | +9/−6 |
| M | `functions.sh` | +11/−6 |
| M | `install.sh` | +246/−122 |
| M | `priority.fish` | +5/−2 |
| M | `priority.sh` | +7/−2 |
| M | `shell_utils.fish` | +77/−210 |
| M | `shell_utils.sh` | +126/−177 |
| M | `variables.fish` | +7/−4 |
| M | `variables.sh` | +11/−6 |

### Priority (4)

| Tipo | Arquivo | +/− |
|---|---|---|
| M | `priority/check_command_alias_function.fish` | +1/−1 |
| M | `priority/check_command_alias_function.sh` | +2/−1 |
| M | `priority/shell.fish` | +3/−6 |
| M | `priority/shell.sh` | +11/−6 |

### READMEs (3)

| Tipo | Arquivo | +/− |
|---|---|---|
| M | `README.md` | +213/−98 |
| M | `README_es.md` | +223/−100 |
| M | `README_pt.md` | +222/−99 |

### Scripts (462)

| Tipo | Arquivo | +/− |
|---|---|---|
| M | `scripts/16-9-calculator` | +1/−1 |
| M | `scripts/acf` | +1/−1 |
| M | `scripts/adb-oasis-feng-greenify-and-more` | +1/−1 |
| M | `scripts/adb-remove-google-apps` | +1/−1 |
| M | `scripts/alarm-daemon-multilingual` | +1/−1 |
| M | `scripts/alias-fuzzy-cmd` | +1/−1 |
| M | `scripts/align-right-shell` | +1/−1 |
| M | `scripts/android-vector2svg` | +1/−1 |
| M | `scripts/animated2shell` | +1/−1 |
| M | `scripts/arch-lsb-release` | +1/−1 |
| A | `scripts/archive_tools.py` | +144/−0 |
| M | `scripts/asp-export` | +1/−1 |
| M | `scripts/audio-drivers-install` | +1/−1 |
| M | `scripts/audio-exists-here` | +1/−1 |
| M | `scripts/audio-exists-here-recursive` | +1/−1 |
| M | `scripts/audio-select` | +1/−1 |
| M | `scripts/audio2text-google.py` | +2/−2 |
| M | `scripts/audio2text-loop-all` | +1/−1 |
| M | `scripts/audio2text-mozilla-deepspeech.py` | +2/−2 |
| M | `scripts/audio2text-whisper-loop-all` | +1/−1 |
| M | `scripts/audio2text-whisper.py` | +3/−3 |
| M | `scripts/audio2text-with-whisper-cli` | +1/−1 |
| M | `scripts/audio2text.py` | +2/−2 |
| M | `scripts/aur-gen-repo` | +1/−1 |
| M | `scripts/aur-gen-repo2` | +1/−1 |
| M | `scripts/aur-helper-shell-light` | +1/−1 |
| M | `scripts/autoremove-background-with-apiremovebg.py` | +4/−5 |
| M | `scripts/autoremove-background-with-apiremovebg2.py` | +4/−6 |
| M | `scripts/autoremove-background-with-rembg-2.py` | +2/−2 |
| M | `scripts/autoremove-background-with-rembg.py` | +1/−1 |
| M | `scripts/awesome-theme-select` | +1/−1 |
| M | `scripts/backgroundremover` | +1/−1 |
| M | `scripts/backup-existing-packages-cache` | +1/−1 |
| M | `scripts/bash-colisor-minimo-para-jogo` | +1/−1 |
| M | `scripts/bat2sh` | +1/−1 |
| M | `scripts/batch-run` | +1/−1 |
| M | `scripts/bible` | +1/−1 |
| M | `scripts/bible-sh` | +1/−1 |
| M | `scripts/bing-wallpaper` | +1/−1 |
| M | `scripts/bing-wallpaper-simple` | +1/−1 |
| M | `scripts/blender-qremeshify` | +1/−1 |
| M | `scripts/brightness` | +1/−1 |
| M | `scripts/browser-for-help` | +1/−1 |
| M | `scripts/cachyos-repository` | +1/−1 |
| M | `scripts/calendar-hebrew` | +1/−1 |
| M | `scripts/calendar-hebrew.py` | +1/−2 |
| M | `scripts/centralize-text` | +1/−1 |
| M | `scripts/check-command` | +1/−1 |
| M | `scripts/check-duplicate-shell-color-palette` | +1/−1 |
| M | `scripts/check-fonts` | +1/−1 |
| M | `scripts/check-if-documented` | +1/−1 |
| M | `scripts/chromium-kiosk` | +1/−1 |
| M | `scripts/clear-all-variables-and-functions` | +1/−1 |
| M | `scripts/clip2file` | +1/−1 |
| M | `scripts/clipboard2tts` | +1/−1 |
| M | `scripts/cliptext2image` | +1/−1 |
| M | `scripts/cliptext2pdf` | +1/−1 |
| M | `scripts/cls.py` | +11/−4 |
| M | `scripts/comfy-cli` | +1/−1 |
| M | `scripts/comfy-cli-docker` | +1/−1 |
| M | `scripts/comfy-cli-docker2` | +1/−1 |
| M | `scripts/commands` | +1/−1 |
| M | `scripts/compound-interest` | +1/−1 |
| M | `scripts/compress-file` | +1/−1 |
| M | `scripts/copy-progress.py` | +1/−1 |
| M | `scripts/create-new-user` | +1/−1 |
| M | `scripts/custom-terminal-for-nautilus` | +1/−1 |
| M | `scripts/deb2pkgbuild` | +1/−1 |
| M | `scripts/deepseek-cli` | +1/−1 |
| M | `scripts/desktop-install` | +1/−1 |
| M | `scripts/desktop-shortcut-creator` | +1/−1 |
| M | `scripts/diff-fish-sh` | +1/−1 |
| M | `scripts/directory-structure-analyzer` | +1/−1 |
| M | `scripts/doas-config` | +1/−1 |
| M | `scripts/docker-manager` | +1/−1 |
| M | `scripts/documentation-read` | +1/−1 |
| M | `scripts/emoji-selector.py` | +1/−2 |
| M | `scripts/emoji-selector.py.BKP` | +1/−2 |
| M | `scripts/enable-multilib-pacman-conf` | +1/−1 |
| M | `scripts/extract-audio-frequency.py` | +2/−2 |
| M | `scripts/extract-color-palette.py` | +2/−2 |
| M | `scripts/extract-colorcode-hexadecimal` | +1/−1 |
| M | `scripts/extract-colorcode-hexadecimal-plot-view.py` | +3/−7 |
| M | `scripts/extract-colorcode-hexadecimal.py` | +3/−8 |
| M | `scripts/extract-file-password-support-kdialog` | +1/−1 |
| M | `scripts/extract-file-password-support-pyqt6.py` | +48/−195 |
| M | `scripts/extract-file-password-support-zenity` | +1/−1 |
| M | `scripts/extract-file-simple-without-password-pyqt6.py` | +14/−62 |
| M | `scripts/extract-files` | +1/−1 |
| M | `scripts/extract.py` | +42/−58 |
| M | `scripts/faqs/arch-install-tutorial` | +1/−1 |
| M | `scripts/faqs/bkp` | +1/−1 |
| M | `scripts/faqs/blender4-shortcuts` | +1/−1 |
| M | `scripts/faqs/clip` | +1/−1 |
| M | `scripts/faqs/curl` | +1/−1 |
| M | `scripts/faqs/dd` | +1/−1 |
| M | `scripts/faqs/du` | +1/−1 |
| M | `scripts/faqs/find` | +1/−1 |
| M | `scripts/faqs/fish-reset-cleaner` | +1/−1 |
| M | `scripts/faqs/help-hyprland` | +1/−1 |
| M | `scripts/faqs/help-openbox` | +1/−1 |
| M | `scripts/faqs/help-sway` | +1/−1 |
| M | `scripts/faqs/help-wayfire` | +1/−1 |
| M | `scripts/faqs/if-statements-help` | +1/−1 |
| M | `scripts/faqs/intel-modesetting` | +1/−1 |
| M | `scripts/faqs/list-gpu` | +1/−1 |
| M | `scripts/faqs/mouse-coordinates` | +1/−1 |
| M | `scripts/faqs/myip` | +1/−1 |
| M | `scripts/faqs/numbers-characters` | +1/−1 |
| M | `scripts/faqs/nvidia-modesetting` | +1/−1 |
| M | `scripts/faqs/pdftotext-help` | +1/−1 |
| M | `scripts/faqs/reflector-help` | +1/−1 |
| M | `scripts/faqs/sftp` | +1/−1 |
| M | `scripts/faqs/ssh` | +1/−1 |
| M | `scripts/faqs/timezone-info` | +1/−1 |
| M | `scripts/faqs/xrandr-addmode` | +1/−1 |
| M | `scripts/ffplay-subtitled` | +1/−1 |
| M | `scripts/fill-background` | +1/−1 |
| M | `scripts/fix-lib` | +1/−1 |
| M | `scripts/fix-lib-utils` | +1/−1 |
| M | `scripts/fix-pulseaudio` | +1/−1 |
| M | `scripts/flowframes-shell` | +1/−1 |
| M | `scripts/fontpreview` | +1/−1 |
| M | `scripts/frames2video` | +1/−1 |
| M | `scripts/freq-sound-without-recording-support.py` | +1/−1 |
| M | `scripts/freq-sound.py` | +1/−1 |
| M | `scripts/fullhd-9-16` | +1/−1 |
| M | `scripts/fuzzy-search` | +1/−1 |
| M | `scripts/fzf-fm` | +1/−1 |
| M | `scripts/fzf-fm2` | +1/−1 |
| M | `scripts/fzffm` | +1/−1 |
| M | `scripts/fzffm2` | +1/−1 |
| M | `scripts/gdrive-dl-folder` | +1/−1 |
| M | `scripts/glow-less` | +1/−1 |
| M | `scripts/gnome-keyring-fix` | +1/−1 |
| M | `scripts/godot-animation-snap-calculator` | +1/−1 |
| M | `scripts/godot-backup-manager` | +1/−1 |
| M | `scripts/godot-backup-manager-strong` | +1/−1 |
| M | `scripts/gpu-select` | +1/−1 |
| M | `scripts/grub-install-wrapper` | +1/−1 |
| M | `scripts/grub-kernel-selector` | +1/−1 |
| M | `scripts/grub-prepare` | +1/−1 |
| M | `scripts/grub-theme-selector` | +1/−1 |
| M | `scripts/hardware-info` | +7/−4 |
| M | `scripts/help-shell` | +1/−1 |
| M | `scripts/help-shell-fzf` | +1/−1 |
| M | `scripts/helps/7z.sh` | +1/−1 |
| M | `scripts/helps/abnt-tcc.sh` | +1/−1 |
| M | `scripts/helps/adb.sh` | +1/−1 |
| M | `scripts/helps/aur.sh` | +1/−1 |
| M | `scripts/helps/blender4-shortcuts.sh` | +1/−1 |
| M | `scripts/helps/clear-all-variables-and-functions.sh` | +1/−1 |
| M | `scripts/helps/complete_bash.sh` | +1/−1 |
| M | `scripts/helps/cursor-theme-fix.sh` | +1/−1 |
| M | `scripts/helps/docker_basic.sh` | +1/−1 |
| M | `scripts/helps/extensions.sh` | +1/−1 |
| M | `scripts/helps/ffmpeg-sounds.sh` | +1/−1 |
| M | `scripts/helps/ffmpeg.sh` | +1/−1 |
| M | `scripts/helps/find.sh` | +1/−1 |
| M | `scripts/helps/fix-lib.sh` | +1/−1 |
| M | `scripts/helps/function-mark-reader.sh` | +1/−1 |
| M | `scripts/helps/get-mouse-pointer.sh` | +1/−1 |
| M | `scripts/helps/gif.sh` | +1/−1 |
| M | `scripts/helps/git.sh` | +1/−1 |
| M | `scripts/helps/godot.sh` | +1/−1 |
| M | `scripts/helps/grub.sh` | +1/−1 |
| M | `scripts/helps/im-options.sh` | +1/−1 |
| M | `scripts/helps/image-magick.sh` | +1/−1 |
| M | `scripts/helps/list-files-from-current-date.sh` | +1/−1 |
| M | `scripts/helps/ls.sh` | +1/−1 |
| M | `scripts/helps/markdown-terminal-reader.sh` | +1/−1 |
| M | `scripts/helps/markdowns/animation-generate.md` | +1/−1 |
| M | `scripts/helps/markdowns/auto-confirm-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/auto-confirm.md` | +1/−1 |
| M | `scripts/helps/markdowns/basico_de_screen.md` | +1/−1 |
| M | `scripts/helps/markdowns/basico_de_tmux.md` | +1/−1 |
| M | `scripts/helps/markdowns/complete_bash.md` | +1/−1 |
| M | `scripts/helps/markdowns/complete_bash_pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/disks-boot-and-zerofill-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/disks-boot-and-zerofill.md` | +1/−1 |
| M | `scripts/helps/markdowns/docker_basic.md` | +1/−1 |
| M | `scripts/helps/markdowns/examples/40-custom` | +1/−1 |
| M | `scripts/helps/markdowns/examples/40-custom-2022` | +1/−1 |
| M | `scripts/helps/markdowns/examples/40-custom.example.2` | +2/−2 |
| M | `scripts/helps/markdowns/ffmpeg-tips-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/ffmpeg-tips.md` | +1/−1 |
| M | `scripts/helps/markdowns/force_resize.md` | +1/−1 |
| M | `scripts/helps/markdowns/force_resize_pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/gerar-animacoes.md` | +1/−1 |
| M | `scripts/helps/markdowns/gif.md` | +1/−1 |
| M | `scripts/helps/markdowns/godot-editor-theme-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/godot-editor-theme.md` | +1/−1 |
| M | `scripts/helps/markdowns/godot_instantiate_methods.md` | +1/−1 |
| M | `scripts/helps/markdowns/godot_instantiate_methods_pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/gpuPassthrough-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/gpuPassthrough-tuto2-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/gpuPassthrough-tuto2.md` | +1/−1 |
| M | `scripts/helps/markdowns/gpuPassthrough.md` | +1/−1 |
| M | `scripts/helps/markdowns/guestmount-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/guestmount.md` | +1/−1 |
| M | `scripts/helps/markdowns/image2video-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/image2video.md` | +1/−1 |
| M | `scripts/helps/markdowns/list-files-from-current-date-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/list-files-from-current-date.md` | +1/−1 |
| M | `scripts/helps/markdowns/ls-tips-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/ls-tips.md` | +1/−1 |
| M | `scripts/helps/markdowns/marcadores.md` | +1/−1 |
| M | `scripts/helps/markdowns/markers.md` | +1/−1 |
| M | `scripts/helps/markdowns/multiboot.md` | +1/−1 |
| M | `scripts/helps/markdowns/nouveau-nvk-zink-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/nouveau-nvk-zink.md` | +1/−1 |
| M | `scripts/helps/markdowns/permissions.md` | +1/−1 |
| M | `scripts/helps/markdowns/permissions_pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/printers-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/printers.md` | +1/−1 |
| M | `scripts/helps/markdowns/rclone-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/rclone.md` | +1/−1 |
| M | `scripts/helps/markdowns/remove-extension-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/remove-extension.md` | +1/−1 |
| M | `scripts/helps/markdowns/samba-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/samba.md` | +1/−1 |
| M | `scripts/helps/markdowns/screen_basic.md` | +1/−1 |
| M | `scripts/helps/markdowns/swap-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/swap.md` | +1/−1 |
| M | `scripts/helps/markdowns/tmux_basic.md` | +1/−1 |
| M | `scripts/helps/markdowns/trap-signals-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/trap-signals.md` | +1/−1 |
| M | `scripts/helps/markdowns/tuneis_e_servidor.md` | +1/−1 |
| M | `scripts/helps/markdowns/tunnel_and_server.md` | +1/−1 |
| M | `scripts/helps/markdowns/video-clear-metadat-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/video-clear-metadat.md` | +1/−1 |
| M | `scripts/helps/markdowns/video2sprite-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/video2sprite.md` | +1/−1 |
| M | `scripts/helps/markdowns/vim-learn.md` | +1/−1 |
| M | `scripts/helps/markdowns/waydroid-pt.md` | +1/−1 |
| M | `scripts/helps/markdowns/waydroid.md` | +1/−1 |
| M | `scripts/helps/markdowns/windows-to-go.md` | +1/−1 |
| M | `scripts/helps/markers.sh` | +1/−1 |
| M | `scripts/helps/no_arrow.sh` | +1/−1 |
| M | `scripts/helps/nouveau-nvk-zink.sh` | +1/−1 |
| M | `scripts/helps/openssl-sign-full-tips.sh` | +1/−1 |
| M | `scripts/helps/pdf.sh` | +1/−1 |
| M | `scripts/helps/pdftotext-help.sh` | +1/−1 |
| M | `scripts/helps/printers.sh` | +1/−1 |
| M | `scripts/helps/qemu.sh` | +1/−1 |
| M | `scripts/helps/rar.sh` | +1/−1 |
| M | `scripts/helps/rclone.sh` | +1/−1 |
| M | `scripts/helps/rife-ncnn-vulkan.sh` | +1/−1 |
| M | `scripts/helps/samba.sh` | +1/−1 |
| M | `scripts/helps/screen_help.sh` | +1/−1 |
| M | `scripts/helps/set-default-browser.sh` | +1/−1 |
| M | `scripts/helps/split-files.sh` | +1/−1 |
| M | `scripts/helps/spritesheet.sh` | +1/−1 |
| M | `scripts/helps/system/pacman.sh` | +1/−1 |
| M | `scripts/helps/system/screen.sh` | +1/−1 |
| M | `scripts/helps/system/swap.sh` | +1/−1 |
| M | `scripts/helps/system/terminal-help.sh` | +1/−1 |
| M | `scripts/helps/system/user.sh` | +1/−1 |
| M | `scripts/helps/tips/clima-no-terminal.sh` | +1/−1 |
| M | `scripts/helps/tmux_help.sh` | +1/−1 |
| M | `scripts/helps/translate-shell.sh` | +1/−1 |
| M | `scripts/helps/trap-signals.sh` | +1/−1 |
| M | `scripts/helps/tunnel_and_server.sh` | +1/−1 |
| M | `scripts/helps/vectors.sh` | +1/−1 |
| M | `scripts/helps/waydroid.sh` | +1/−1 |
| M | `scripts/helps/windows-to-go.sh` | +1/−1 |
| M | `scripts/hex2ansi` | +1/−1 |
| M | `scripts/hexacode2palette` | +1/−1 |
| M | `scripts/holidays` | +5/−3 |
| M | `scripts/html2doc` | +1/−1 |
| M | `scripts/hyperland-all-windows-focused` | +1/−1 |
| M | `scripts/hyprland-video-wallpaper` | +1/−1 |
| M | `scripts/illuminated-hoarding-bash` | +1/−1 |
| M | `scripts/illuminated-hoarding-felipe` | +1/−1 |
| M | `scripts/image-exists-here` | +1/−1 |
| M | `scripts/image2info` | +1/−1 |
| M | `scripts/images-oversize-detector` | +1/−1 |
| M | `scripts/img2pdfA4` | +1/−1 |
| M | `scripts/img2pdfocr` | +1/−1 |
| M | `scripts/imgtobase64` | +1/−1 |
| M | `scripts/import-gsettings` | +2/−2 |
| M | `scripts/inch` | +1/−1 |
| M | `scripts/inch.py` | +2/−2 |
| M | `scripts/instagram-download-video` | +1/−1 |
| M | `scripts/instagram-download-video-noprogress.py` | +1/−1 |
| M | `scripts/instagram-download-video.py` | +2/−2 |
| M | `scripts/instagram-download-video2.py` | +1/−1 |
| M | `scripts/install-codecs` | +1/−1 |
| M | `scripts/install-printers` | +1/−1 |
| M | `scripts/install-these-ttf-fonts` | +1/−1 |
| M | `scripts/inverter-efficiency-calc` | +1/−1 |
| M | `scripts/iommu-group` | +1/−1 |
| M | `scripts/ipv42ipv6` | +1/−1 |
| M | `scripts/kernel-check-update` | +1/−1 |
| M | `scripts/kja` | +1/−1 |
| M | `scripts/kjf` | +1/−1 |
| M | `scripts/less-image` | +1/−1 |
| M | `scripts/lgtv` | +1/−1 |
| M | `scripts/lgtv-current-volume` | +1/−1 |
| M | `scripts/lgtv-shell` | +1/−1 |
| M | `scripts/lgtv-youtube-id` | +1/−1 |
| M | `scripts/logviewer` | +1/−1 |
| M | `scripts/logviewer-simple-without-whiptail` | +1/−1 |
| M | `scripts/logviewer-whiptail-without-grep-search` | +1/−1 |
| M | `scripts/ls-image` | +1/−1 |
| M | `scripts/magnet-to-torrent.py` | +1/−1 |
| M | `scripts/markdown-reader` | +1/−1 |
| M | `scripts/markdown-reader-old` | +1/−1 |
| M | `scripts/math` | +29/−23 |
| M | `scripts/md2html` | +1/−1 |
| M | `scripts/md2odt` | +1/−1 |
| M | `scripts/merge-all-text-file` | +1/−1 |
| M | `scripts/merge-pdf` | +1/−1 |
| M | `scripts/metadata4media` | +1/−1 |
| M | `scripts/metaprogramming-non-procedural-order-example` | +1/−1 |
| M | `scripts/metaprogramming-non-procedural-order-with-multiple-arguments` | +1/−1 |
| M | `scripts/micomamba-conda-setup` | +1/−1 |
| M | `scripts/mime-type` | +1/−1 |
| M | `scripts/mpv-playlist` | +1/−1 |
| M | `scripts/multicolor2onecolor` | +1/−1 |
| M | `scripts/multiple-arguments` | +1/−1 |
| M | `scripts/multiple-arguments-getopts` | +1/−1 |
| M | `scripts/multiple-arguments.py` | +1/−1 |
| M | `scripts/my-favorite-omf-themes.fish` | +2/−2 |
| M | `scripts/networkmanager-install` | +1/−1 |
| M | `scripts/no-read` | +1/−1 |
| M | `scripts/no-sleep` | +2/−2 |
| M | `scripts/no-sleep.py` | +1/−3 |
| M | `scripts/nouveau-blacklist-toggle` | +1/−1 |
| M | `scripts/nouveau-check-modules` | +1/−1 |
| M | `scripts/nvidia-blacklist-toggle` | +1/−1 |
| M | `scripts/nvidia-check-modules` | +1/−1 |
| M | `scripts/nvidia-icd-check` | +1/−1 |
| M | `scripts/nvidia-install` | +1/−1 |
| M | `scripts/nvidia-overwrite` | +1/−1 |
| M | `scripts/ocr-shell` | +25/−24 |
| M | `scripts/omb-theme-manager` | +2/−2 |
| M | `scripts/omf-theme-selector.fish` | +1/−1 |
| M | `scripts/open-with-linux.py` | +2/−3 |
| M | `scripts/package-all-as-tar-xz` | +1/−1 |
| M | `scripts/package-all-as-tar-zst` | +1/−1 |
| M | `scripts/package-as-tar.zst` | +1/−1 |
| M | `scripts/pacman-history` | +1/−1 |
| M | `scripts/pacman-history-installed-log` | +1/−1 |
| M | `scripts/pacman-history-removed-log` | +1/−1 |
| M | `scripts/pacman-nuclear-repair` | +1/−1 |
| M | `scripts/pacstrap-base-install` | +1/−1 |
| M | `scripts/password-generate` | +39/−46 |
| M | `scripts/pdf-exists-here` | +1/−1 |
| M | `scripts/pdf-ocr` | +1/−1 |
| M | `scripts/pdf-to-vector` | +1/−1 |
| M | `scripts/pdfgenerate` | +1/−1 |
| M | `scripts/pdfroff` | +2/−1 |
| M | `scripts/pendrive-zero` | +1/−1 |
| M | `scripts/pendrive-zero-with-eval` | +1/−1 |
| M | `scripts/persistent-pid` | +1/−1 |
| M | `scripts/piper-tts-module-setup` | +1/−1 |
| M | `scripts/piper-tts-module-simple-setup` | +1/−1 |
| M | `scripts/prepare-games-dependencies` | +1/−1 |
| M | `scripts/preview` | +1/−1 |
| M | `scripts/prime-numbers` | +1/−1 |
| M | `scripts/prime-run` | +1/−1 |
| M | `scripts/progress-does-not-preserve-permissions.py` | +1/−1 |
| M | `scripts/pyholidays-calendar` | +5/−4 |
| M | `scripts/pyholidays-calendar-pyqt5` | +3/−3 |
| M | `scripts/pyholidays-calendar-pyqt6` | +5/−3 |
| M | `scripts/pyholidays-calendar-pyqt6-with-select` | +6/−4 |
| M | `scripts/qemu-run-win11` | +1/−1 |
| M | `scripts/quake-terminal` | +1/−1 |
| M | `scripts/racer-pseudo3d` | +1/−1 |
| M | `scripts/ratio-size-dynamic` | +1/−1 |
| M | `scripts/record-audio` | +1/−1 |
| M | `scripts/rembg` | +1/−1 |
| M | `scripts/remove-background` | +1/−1 |
| M | `scripts/remove-background-ffmpeg` | +1/−1 |
| M | `scripts/remove-old-system` | +1/−1 |
| M | `scripts/remove-region` | +1/−1 |
| M | `scripts/rename-cases` | +1/−1 |
| M | `scripts/rename-ext` | +1/−1 |
| M | `scripts/rename-pingpong-seq` | +1/−1 |
| M | `scripts/rename-scripts-shell-utils` | +1/−1 |
| M | `scripts/render-cycles` | +1/−1 |
| M | `scripts/render-eevee` | +1/−1 |
| M | `scripts/render-viewport` | +1/−1 |
| M | `scripts/resize-mult16` | +1/−1 |
| M | `scripts/return-a-directory-to-previous-folder` | +1/−1 |
| M | `scripts/rpmtoarch` | +1/−1 |
| M | `scripts/screen-record` | +1/−1 |
| M | `scripts/screensaver-sh` | +18/−12 |
| M | `scripts/seat-config` | +1/−1 |
| M | `scripts/sequential-rename` | +2/−2 |
| M | `scripts/shell-utils-bkp` | +1/−1 |
| M | `scripts/shell-utils-command-install` | +1/−1 |
| M | `scripts/shutdown-wait-pacman` | +1/−1 |
| M | `scripts/sign` | +1/−1 |
| M | `scripts/simple-battery-manager` | +1/−1 |
| M | `scripts/simple-check-command` | +1/−1 |
| M | `scripts/snake-beta-sh` | +1/−1 |
| M | `scripts/sonic-pygame` | +1/−1 |
| M | `scripts/spritesheet-generator` | +1/−1 |
| M | `scripts/spritesheet-slicer` | +1/−1 |
| M | `scripts/sudoers-config` | +1/−1 |
| M | `scripts/super-mario-python` | +1/−1 |
| M | `scripts/suspend-if-inert` | +1/−1 |
| M | `scripts/sway-all-windows-focused` | +1/−1 |
| M | `scripts/sway-keepassxc-hide-show` | +1/−1 |
| M | `scripts/sway-video-wallpaper` | +1/−1 |
| M | `scripts/sway-window-preview-cli.py` | +4/−4 |
| M | `scripts/sway-window-preview.py` | +2/−2 |
| M | `scripts/sway-window-preview2.py` | +2/−2 |
| M | `scripts/sway-workspace-history` | +1/−1 |
| M | `scripts/switch-windows` | +1/−1 |
| M | `scripts/system-info-for-panels` | +1/−1 |
| M | `scripts/systray-icon.py` | +2/−3 |
| M | `scripts/test-battery` | +1/−1 |
| M | `scripts/test-file-type` | +1/−1 |
| M | `scripts/text-it` | +1/−1 |
| M | `scripts/text2audio-piper-tts` | +1/−1 |
| M | `scripts/textgen-oobabooga` | +1/−1 |
| M | `scripts/thumbnails-update` | +1/−1 |
| M | `scripts/tiff-color-to-black-white` | +1/−1 |
| M | `scripts/trans-deepL.py` | +1/−1 |
| M | `scripts/translate-to-clipboard` | +1/−1 |
| M | `scripts/tts-voice-cloner` | +1/−1 |
| M | `scripts/tts-voice-cloner-GPT-SoVITS` | +1/−1 |
| M | `scripts/tts-voice-cloner-f5tts` | +1/−1 |
| M | `scripts/unsplash-wallpaper` | +1/−1 |
| M | `scripts/upscale` | +1/−1 |
| M | `scripts/verify-sign` | +1/−1 |
| M | `scripts/video-detect-orientation` | +1/−1 |
| M | `scripts/video-drivers-install` | +1/−1 |
| M | `scripts/video-exists-here` | +1/−1 |
| M | `scripts/video-info-extractor` | +1/−1 |
| M | `scripts/video-info-extractor-pt` | +1/−1 |
| M | `scripts/video-upscale` | +1/−1 |
| M | `scripts/video-upscale-with-anime4k` | +1/−1 |
| M | `scripts/video2frames` | +1/−1 |
| M | `scripts/video2images` | +1/−1 |
| M | `scripts/video2info` | +1/−1 |
| M | `scripts/video2sprite` | +1/−1 |
| M | `scripts/video2whatsapp` | +1/−1 |
| M | `scripts/video2whatsapp2` | +1/−1 |
| M | `scripts/videoinfo` | +1/−1 |
| M | `scripts/volume-with-osd` | +1/−1 |
| M | `scripts/vpn-wgcf-warp-cloudflare` | +1/−1 |
| M | `scripts/waydroid-start` | +1/−1 |
| M | `scripts/webcam-with-ffplay` | +1/−1 |
| M | `scripts/webp2gif` | +1/−1 |
| M | `scripts/wincur2xcur` | +12/−3 |
| M | `scripts/wireguard-protocols.conf` | +1/−1 |
| M | `scripts/word-generator.py` | +2/−2 |
| M | `scripts/word-generator2.py` | +4/−4 |
| M | `scripts/xorg-install` | +1/−1 |
| M | `scripts/xorg-no-sleep-config` | +1/−1 |
| M | `scripts/xrandr-flash-primary-screen` | +1/−1 |
| M | `scripts/xresources-settings` | +1/−1 |
| M | `scripts/youtube-id-extractor` | +1/−1 |
| M | `scripts/youtube-music-cli` | +1/−1 |
| M | `scripts/youtube-music-cli2` | +1/−1 |
| M | `scripts/youtube-music-light` | +1/−1 |
| M | `scripts/youtube-terminal` | +1/−1 |
| M | `scripts/zombie-processes` | +1/−1 |

### Scripts utils (35)

| Tipo | Arquivo | +/− |
|---|---|---|
| M | `scripts/utils/ascii-theme-select` | +34/−24 |
| M | `scripts/utils/awesome-config` | +11/−70 |
| M | `scripts/utils/code-create-with-permission` | +18/−29 |
| M | `scripts/utils/dotfiles` | +26/−64 |
| M | `scripts/utils/flush-nft` | +16/−7 |
| M | `scripts/utils/free-status` | +8/−2 |
| M | `scripts/utils/godot-cache-projects-clean` | +16/−16 |
| M | `scripts/utils/godot-fix-project` | +2/−2 |
| M | `scripts/utils/godot-reset` | +2/−2 |
| M | `scripts/utils/jgmenu-config` | +11/−70 |
| M | `scripts/utils/jgmenu-toggle` | +21/−15 |
| M | `scripts/utils/lowriter` | +49/−59 |
| M | `scripts/utils/mpv-config` | +11/−70 |
| M | `scripts/utils/odt2pdf` | +25/−1 |
| M | `scripts/utils/optipng-recursive` | +43/−47 |
| M | `scripts/utils/pacman-is-active` | +21/−55 |
| M | `scripts/utils/photon-launcher` | +11/−10 |
| M | `scripts/utils/png-recursive-color-reduce` | +45/−32 |
| M | `scripts/utils/png2godotpng` | +67/−81 |
| M | `scripts/utils/poweroff-if-down-app` | +36/−16 |
| M | `scripts/utils/ram-cleaner` | +18/−24 |
| A | `scripts/utils/remote-script` | +59/−0 |
| M | `scripts/utils/rofi-config` | +11/−70 |
| M | `scripts/utils/shell-history-security` | +66/−75 |
| M | `scripts/utils/shell-utils-update` | +111/−641 |
| M | `scripts/utils/sway-config` | +11/−70 |
| M | `scripts/utils/tar-it` | +28/−21 |
| M | `scripts/utils/tint2-config` | +11/−70 |
| M | `scripts/utils/u` | +44/−16 |
| M | `scripts/utils/video4godot` | +29/−6 |
| M | `scripts/utils/waybar-config` | +11/−70 |
| M | `scripts/utils/waydroid-factory-reset` | +27/−9 |
| M | `scripts/utils/waydroid-stop` | +20/−7 |
| M | `scripts/utils/windows-serial` | +18/−3 |
| M | `scripts/utils/xdg-desktop-portal-force` | +38/−38 |

### Testes (1)

| Tipo | Arquivo | +/− |
|---|---|---|
| A | `tests/run.sh` | +149/−0 |

### Utilities/dotfiles (15)

| Tipo | Arquivo | +/− |
|---|---|---|
| M | `utilities/dotfiles/sway/scripts/swayfader.py` | +1/−0 |
| M | `utilities/dotfiles/waybar/scripts/pyholidays-calendar` | +4/−2 |
| M | `utilities/dotfiles/waybar/scripts/waybar-wttr.py` | +2/−2 |
| M | `utilities/dotfiles/zshrc` | +1/−1 |
| M | `utilities/sources/bash-command-indicator` | +1/−1 |
| M | `utilities/sources/bash-like-fish` | +1/−1 |
| M | `utilities/sources/bash-like-fish2` | +1/−1 |
| M | `utilities/sources/bash-line-editor` | +1/−1 |
| M | `utilities/sources/bash-sintax-highlight` | +1/−1 |
| M | `utilities/sources/ble-simple` | +1/−1 |
| M | `utilities/sources/ble-simple2` | +1/−1 |
| M | `utilities/sources/install-bash-smartcd` | +1/−1 |
| M | `utilities/sources/smartcd-with-fzf` | +1/−1 |
| M | `utilities/sources/smartfile-with-fzf` | +1/−1 |
| M | `utilities/sources/smartfile-with-fzf-work` | +1/−1 |

### Variáveis (10)

| Tipo | Arquivo | +/− |
|---|---|---|
| M | `variables/environment/commons.fish` | +56/−69 |
| M | `variables/environment/commons.sh` | +69/−69 |
| M | `variables/environment/go.fish` | +7/−40 |
| M | `variables/environment/go.sh` | +9/−39 |
| M | `variables/environment/user.fish` | +3/−2 |
| M | `variables/environment/user.sh` | +4/−2 |
| M | `variables/ffmpeg.fish` | +1/−1 |
| M | `variables/ffmpeg.sh` | +4/−1 |
| M | `variables/shell_colors.sh` | +230/−224 |
| M | `variables/shell_colors_indexed_array.sh` | +1/−0 |
