# Shell Utils Framework 🐚

[![pt-BR](https://img.shields.io/badge/lang-pt--BR-green.svg)](./README_pt.md) [![es](https://img.shields.io/badge/lang-es-yellow.svg)](./README_es.md) [![en](https://img.shields.io/badge/lang-en-red.svg)](./README.md)

<div align="center">

![Shell Utils Logo](./icons/logo.png)

*Una Colección Dinámica de Scripts Shell con Propósito Educacional*

![GitHub stars](https://img.shields.io/github/stars/felipefacundes/shell_utils?style=social)
![GitHub forks](https://img.shields.io/github/forks/felipefacundes/shell_utils?style=social)
![GitHub issues](https://img.shields.io/github/issues/felipefacundes/shell_utils)
![GitHub license](https://img.shields.io/github/license/felipefacundes/shell_utils)

</div>

## 🌟 Visión general

Shell Utils es un framework para **Bash, Zsh y Fish** construido
durante muchos años: **439 scripts**, **2.634 alias**, funciones,
variables de entorno, completions, tutoriales y temas de arte ASCII
— **3.779 entradas catalogadas** en total. La versión 2.0 reconstruye
el núcleo para que toda la colección sea segura de cargar en cada
inicio de terminal y fácil de operar desde scripts y **agentes de
IA** (Muse, GPT, Claude, …), además de a mano.

Reglas de diseño del núcleo 2.0:

- **El inicio no tiene efectos secundarios.** Cargar el framework no
  usa red, no clona, no reescribe el rc, no toca el historial y no
  imprime arte ASCII. Todo extra es opt-in (ver
  [Extras opt-in](#-extras-opt-in)).
- **Los comandos del sistema nunca son secuestrados.** `curl`, `ssh`,
  `dd`, `clear`, `reboot`, … siempre significan la herramienta del
  sistema. Las variantes del framework tienen nombres propios
  (`curl_help`, `clear_art`, `reboot_wait`, …). Ver
  [docs/MIGRATION.md](docs/MIGRATION.md).
- **Carga determinista.** Los módulos cargan en orden ordenado, un
  módulo roto se reporta por nombre y se salta, y tu shell sobrevive.
- **PATH solo crece al final y es idempotente.** Los binarios del
  sistema ganan las colisiones de nombre; recargar nunca agranda el
  PATH. `scripts/faqs` deliberadamente *no* está en el PATH —
  contiene archivos llamados `find`, `curl`, `dd`, `ssh` que
  sombrearían comandos del sistema.
- **La configuración es dato, no código.** Los archivos de config del
  usuario se leen con whitelist, nunca con `source`.
- **Un CLI para todo:** `shell-utils`, con salida `--json`, códigos
  de salida honestos y etiquetas de riesgo. Ver
  [docs/AI-AGENTS.md](docs/AI-AGENTS.md).

✅ Incluye scripts de terceros, como los de
[Fred's ImageMagick](http://www.fmwconcepts.com/imagemagick/index.php)
*(créditos mantenidos en los scripts)* y la colección `funcoeszz`
(`scripts/zz`). El código vendorizado se cataloga, pero nunca lo
reescriben las herramientas del framework.

## 🚀 Instalación

**Recomendado — ya integrando los frameworks externos**
(oh-my-bash, oh-my-zsh + plugins, Oh My Fish):

```sh
curl -fsSL https://raw.githubusercontent.com/felipefacundes/shell_utils/refs/heads/main/install.sh | bash -s -- --shell all --with-oh-my
```

**Sin integración con los frameworks externos:**

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/felipefacundes/shell_utils/refs/heads/main/install.sh)"
```

**Manual:** clona e instala desde el checkout:

```sh
git clone https://github.com/felipefacundes/shell_utils ~/.shell_utils
cd ~/.shell_utils
./install.sh --shell all        # o bash | zsh | fish
```

En cualquier momento después de instalar, el mismo instalador está a un comando:

```sh
shell-utils install --shell all --with-oh-my
```

El instalador:

- Instala el `bashrc`/`zshrc` del proyecto (ahí viven las completions
  y la integración con los frameworks), con copia de tu rc actual antes.
- Fish recibe un symlink en `~/.config/fish/conf.d/`.
- `--with-oh-my` instala también oh-my-bash, oh-my-zsh (con los plugins
  autosuggestions, syntax-highlighting, notify y auto-notify y el tema
  spaceship) y Oh My Fish.
- `--dry-run` muestra exactamente lo que cambiaría; `--uninstall` quita
  la integración y mantiene tus archivos; `--from-here` instala desde
  el checkout actual; `--launch` abre un shell nuevo al final.
- Termina ejecutando `shell-utils doctor` para que veas la salud de la
  instalación al momento.

Alternativa manual — agrega una línea a tu rc:

```sh
# bash / zsh
source ~/.shell_utils/shell_utils.sh
# fish: symlink o source
source ~/.shell_utils/shell_utils.fish
```

## 🧭 El CLI `shell-utils`

```sh
shell-utils list                 # todos los scripts, alias y funciones
shell-utils search "resize"      # busca por nombre/descripción
shell-utils show spritesheet-generator
shell-utils run spritesheet-generator -- --help
shell-utils doctor               # chequeos de salud de la instalación
shell-utils lint                 # sintaxis + ShellCheck (nivel error)
shell-utils bench                # tiempo de carga por shell
shell-utils completion bash      # completions generadas del catálogo
shell-utils new mi-tool          # scaffold de script nuevo (--python/--fish)
shell-utils test                 # ejecuta la suite de tests
shell-utils env                  # entorno resuelto del framework
shell-utils catalog --json       # catálogo completo
```

Contrato (para humanos y agentes):

| Regla | Significado |
|---|---|
| stdout = resultado, stderr = diagnóstico | `--json` es JSON puro en stdout |
| Sin color fuera de TTY | también respeta `NO_COLOR` |
| Salida `0` ok · `1` problema · `2` uso · `3` rechazado | `run` destructivo/privilegiado exige `--yes` |
| Descubrir no ejecuta nada | `list`/`search`/`show` solo leen archivos (con caché) |
| Etiquetas de riesgo | `destructive`, `privileged`, `network`, `remote-code`, `gui`, `interactive` |

Flujo típico de un agente:

```sh
shell-utils search "sprite sheet" --json
shell-utils show spritesheet-generator --json   # riesgos/deps primero
shell-utils run png2godotpng -- --dry-run       # vista previa
shell-utils run png2godotpng --yes -- .         # solo con aprobación del usuario
```


## 📁 Estructura de directorios

```bash
~/.shell_utils/
├── scripts/shell-utils        # el CLI
├── shell_utils.sh         # loader bash/zsh
├── shell_utils.fish       # loader fish (seguro en conf.d: return, nunca exit)
├── priority/              # carga primero
├── variables/             # entorno + paleta de 2.998 colores
├── functions/             # funciones de shell
├── aliases/               # 2.634 alias (bash/zsh + gemelos fish)
├── scripts/               # 439 scripts
│   ├── utils/             # utilidades del framework (update, config sync…)
│   ├── faqs/              # tutoriales (FUERA del PATH, a propósito)
│   ├── helps/             # funciones educativas de ayuda
│   └── Freds_img/         # scripts vendorizados de Fred's ImageMagick
├── modules_for_scripts/   # bibliotecas compartidas de los scripts
├── utilities/completions/ # completions bash/zsh
├── ascii_arts_themes/     # temas de arte ASCII
├── tools/gen-loaders.py   # regenera los loaders por categoría
├── tests/run.sh           # suite de tests
└── docs/                  # AI-AGENTS.md, MIGRATION.md
```

El orden de carga es siempre `priority → variables → functions →
aliases`, ordenado (`LC_ALL=C`), framework primero y después tus
personalizaciones persistentes, que sobrescriben por cargar después.

## 🛡️ Estructura persistente del usuario

Tus personalizaciones viven fuera del checkout y sobreviven a las
actualizaciones:

```bash
~/.local/share/shell_utils/   # respeta XDG_DATA_HOME
├── priority/  variables/  functions/  aliases/
└── scripts/   scripts/utils/
~/.config/shell_utils/        # config (whitelist, nunca source)
```

Coloca un `function.sh`/`function.fish` en la carpeta correspondiente
y cargará en el próximo inicio del shell — determinísticamente, y un
archivo roto se reporta por nombre en vez de matar tu shell.

## 🤖 Automatización y proyectos de IA

Shell Utils no es solo un framework de shell: también es una caja de
herramientas viva de **automatización y pipelines de IA**, construida
y usada a diario. Destacados, todos en `scripts/` y localizables con
`shell-utils search <término>`:

- **Clonación de voz y TTS** — `tts-voice-cloner`,
  `tts-voice-cloner-f5tts` y `tts-voice-cloner-GPT-SoVITS` clonan
  una voz desde muestras; `text2audio-piper-tts`, `clipboard2tts` y
  los `piper-tts-module-*-setup` configuran Piper TTS local y rápido.
- **Voz a texto** — `audio2text-whisper.py`,
  `audio2text-with-whisper-cli` y `audio2text-whisper-loop-all`
  transcriben audio con Whisper, incluidos modos por lotes/en bucle.
- **IA de imagen** — eliminación de fondo con rembg y remove.bg
  (`autoremove-background-*`, `backgroundremover`, `rembg`),
  `enhanced-image`, `upscale` y `video-upscale-with-anime4k` para
  upscale de imágenes y video con IA.
- **OCR y documentos** — `ocr-shell`, `pdf-ocr` e `img2pdfocr`
  convierten imágenes y PDF en texto.
- **Automatización para gamedev** — `spritesheet-generator` y
  `spritesheet-slicer` generan y cortan spritesheets, `video2sprite`
  extrae sprites de video, y los scripts `godot-*` automatizan
  backup, limpieza de caché y reparación de proyectos Godot.
- **Automatización diaria** — cientos de scripts de conversión de
  medios, descargas, mantenimiento del sistema, control del gestor
  de ventanas y organización de archivos, cada uno con `--help`,
  confirmación en acciones destructivas y etiqueta de riesgo.

Como cada entrada está catalogada con descripción, etiquetas y nivel
de riesgo, los agentes de IA pueden descubrir y operar estos
pipelines con seguridad: `shell-utils search whisper --json`,
`shell-utils show tts-voice-cloner`, `shell-utils run <nombre> --yes`.

Los mensajes de los scripts del framework siguen el idioma del
sistema: **inglés, portugués y español** (`declare -A MESSAGES` con
`case` en `LC_ALL`/`LC_MESSAGES`/`LANG`, respaldo en inglés).

El gestor de temas ASCII acepta cualquier color ANSI directo:
`ascii-theme-select ansi 1;38;2;174;255;0` (común, 256 colores o
true color), guardado directamente en su configuración.

## 🎛️ Extras opt-in

Nada de esto corre sin que definas la variable:

| Variable | Efecto |
|---|---|
| `SHELL_UTILS_AUTO_UPDATE=1` | chequeo de actualización (intervalo antes que red; cambios locales guardados como parche antes de cualquier reset) |
| `SHELL_UTILS_PROFILE=minimal` | carga solo priority + variables |
| `SHELL_UTILS_DEBUG=1` | reporte/tiempo por módulo |
| `SHELL_UTILS_QUIET=1` | silencia mensajes del loader |
| `SHELL_UTILS_HOME=/ruta` | ubicación del framework |

## 🔐 Notas de seguridad

- Nada de `curl | sh` al inicio ni en alias. Los scripts remotos
  pasan por `scripts/utils/remote-script`: solo HTTPS, muestra
  SHA-256, tamaño y las primeras líneas, pide confirmación y acepta
  fijación con `--sha256`.
- Los scripts destructivos piden confirmación y soportan
  `--yes`/`--dry-run`/`--help`.
- Los secretos vienen del entorno (`REMOVEBG_API_KEY`,
  `GOOGLE_DRIVE_API_KEY`, …), nunca hardcodeados. **Si usaste
  versiones antiguas, rota esas claves** — estaban en el historial
  público.
- `shell-utils doctor` chequea secretos hardcodeados, alias
  duplicados, destinos rotos, loaders no portables, duplicación de
  PATH e integración con el rc.

## 🧪 Desarrollo

```sh
tests/run.sh            # suite completa (sintaxis, contrato del CLI, install/load en HOME aislado)
tests/run.sh --quick    # salta ShellCheck
shell-utils lint        # sintaxis + ShellCheck error, catálogo entero
python3 tools/gen-loaders.py --check   # los loaders coinciden con el generador
```

El CI (GitHub Actions) ejecuta la suite con bash, zsh, fish y
ShellCheck en cada push/PR.

Añadiendo un script:

```sh
shell-utils new mi-tool            # bash: --help, modo estricto, contrato stdout/stderr
shell-utils new mi-tool --python   # scaffold python3
```

Reglas de la casa: soporta `--help`; resultado en stdout,
diagnóstico en stderr; salida no-cero en fallo; `--dry-run`/`--yes`
si es destructivo; nada de secretos hardcodeados ni rutas
`/home/<usuario>`; expansiones entre comillas; shebangs
`#!/usr/bin/env bash` / `#!/usr/bin/env python3`.

## 📚 Catálogo en resumen

| Categoría | Entradas |
|---|---:|
| Alias (nombres) | 2.634 |
| Scripts | 439 |
| Fred's ImageMagick (vendorizado) | 373 |
| Archivos de alias | 96 |
| Temas de ayuda | 78 |
| Utils del framework | 35 |
| Núcleo | 31 |
| FAQs/tutoriales | 29 |
| Funciones | 34 |
| Variables | 10 |
| Completions | 9 |
| Módulos | 7 |
| Priority | 4 |

Lenguajes: bash 2.345 · fish 1.373 · python 51 · zsh 6 · sh 4.
Entradas con etiqueta de riesgo: destructive 518 · interactive 356 ·
privileged 101 · gui 93 · network 76 · remote-code 3.
Ejecuta `shell-utils list` para los números en vivo.

## 🔄 Migrando desde 1.x

Alias renombrados (`curl_help`, `clear_art`, `reboot_wait`, …),
extras de inicio opt-in, el nuevo instalador y los sufijos de la
paleta de colores están documentados en
[docs/MIGRATION.md](docs/MIGRATION.md).

## 📄 Licencia

GPLv3 — ver [LICENSE](LICENSE). Créditos: Felipe Facundes y los
autores de las colecciones vendorizadas, acreditados en sus scripts.
