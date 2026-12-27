# Shell Utils Framework 🐚

[![pt-BR](https://img.shields.io/badge/lang-pt--BR-green.svg)](./README_pt.md) [![es](https://img.shields.io/badge/lang-es-yellow.svg)](./README_es.md) [![en](https://img.shields.io/badge/lang-en-red.svg)](./README.md)

<div align="center">

![Shell Utils Logo](./icons/logo.png)

*Uma Coleção Dinâmica de Scripts Shell com Propósito Educacional*

![GitHub stars](https://img.shields.io/github/stars/felipefacundes/shell_utils?style=social)
![GitHub forks](https://img.shields.io/github/forks/felipefacundes/shell_utils?style=social)
![GitHub issues](https://img.shields.io/github/issues/felipefacundes/shell_utils)
![GitHub license](https://img.shields.io/github/license/felipefacundes/shell_utils)

</div>

## 🌟 Visão geral

O Shell Utils é um framework para **Bash, Zsh e Fish** construído ao
longo de muitos anos: **439 scripts**, **2.634 aliases**, funções,
variáveis de ambiente, completions, tutoriais e temas em arte ASCII —
**3.779 entradas catalogadas** no total. A versão 2.0 reconstrói o
núcleo para a coleção inteira ser segura de carregar a cada abertura
de terminal e fácil de operar por scripts e **agentes de IA**
(Muse, GPT, Claude, …), além de manualmente.

Regras de projeto do núcleo 2.0:

- **A inicialização não tem efeitos colaterais.** Carregar o
  framework não faz rede, não clona, não reescreve rc, não mexe no
  histórico e não imprime arte ASCII. Todo extra é opt-in (veja
  [Extras opt-in](#-extras-opt-in)).
- **Comandos do sistema nunca são sequestrados.** `curl`, `ssh`,
  `dd`, `clear`, `reboot`, … sempre significam a ferramenta do
  sistema. As variantes do framework têm nomes próprios
  (`curl_help`, `clear_art`, `reboot_wait`, …). Veja
  [docs/MIGRATION.md](docs/MIGRATION.md).
- **Carga determinística.** Os módulos carregam em ordem ordenada,
  um módulo quebrado é reportado pelo nome e pulado, e o seu shell
  sobrevive.
- **PATH só cresce no fim e é idempotente.** Binários do sistema
  vencem colisões de nome; recarregar nunca aumenta o PATH.
  `scripts/faqs` deliberadamente *não* está no PATH — contém
  arquivos chamados `find`, `curl`, `dd`, `ssh` que sombreariam
  comandos do sistema.
- **Configuração é dado, não código.** Arquivos de config do usuário
  são lidos por whitelist, nunca com `source`.
- **Um CLI para tudo:** `shell-utils`, com saída `--json`, códigos de
  saída honestos e rótulos de risco. Veja
  [docs/AI-AGENTS.md](docs/AI-AGENTS.md).

✅ Inclui scripts de terceiros, como os do
[Fred's ImageMagick](http://www.fmwconcepts.com/imagemagick/index.php)
*(créditos mantidos nos scripts)* e a coleção `funcoeszz`
(`scripts/zz`). Código vendorizado é catalogado, mas nunca reescrito
pelas ferramentas do framework.

## 🚀 Instalação

**Recomendado — já integrando as frameworks externas**
(oh-my-bash, oh-my-zsh + plugins, Oh My Fish):

```sh
curl -fsSL https://raw.githubusercontent.com/felipefacundes/shell_utils/refs/heads/main/install.sh | bash -s -- --shell all --with-oh-my
```

**Sem integração com as frameworks externas:**

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/felipefacundes/shell_utils/refs/heads/main/install.sh)"
```

**Manual:** clone e instale a partir do checkout:

```sh
git clone https://github.com/felipefacundes/shell_utils ~/.shell_utils
cd ~/.shell_utils
./install.sh --shell all        # ou bash | zsh | fish
```

A qualquer tempo depois de instalar, o mesmo instalador está a um comando:

```sh
shell-utils install --shell all --with-oh-my
```

O instalador:

- Instala o `bashrc`/`zshrc` do projeto (é lá que vivem os completions
  e a integração com as frameworks), com backup do seu rc atual antes.
- Fish recebe um symlink em `~/.config/fish/conf.d/`.
- `--with-oh-my` instala também oh-my-bash, oh-my-zsh (com os plugins
  autosuggestions, syntax-highlighting, notify e auto-notify e o tema
  spaceship) e Oh My Fish.
- `--dry-run` mostra exatamente o que mudaria; `--uninstall` remove a
  integração e mantém seus arquivos; `--from-here` instala a partir do
  checkout atual; `--launch` abre um shell novo no final.
- Termina rodando `shell-utils doctor` para você ver a saúde da
  instalação na hora.

Alternativa manual — adicione uma linha ao seu rc:

```sh
# bash / zsh
source ~/.shell_utils/shell_utils.sh
# fish: symlink ou source
source ~/.shell_utils/shell_utils.fish
```

## 🧭 O CLI `shell-utils`

```sh
shell-utils list                 # todos os scripts, aliases e funções
shell-utils search "resize"      # busca por nome/descrição
shell-utils show spritesheet-generator
shell-utils run spritesheet-generator -- --help
shell-utils doctor               # checagens de saúde da instalação
shell-utils lint                 # sintaxe + ShellCheck (nível error)
shell-utils bench                # tempo de carga por shell
shell-utils completion bash      # completions geradas do catálogo
shell-utils new meu-tool         # scaffold de script novo (--python/--fish)
shell-utils test                 # roda a suíte de testes
shell-utils env                  # ambiente resolvido do framework
shell-utils catalog --json       # catálogo completo
```

Contrato (para humanos e agentes):

| Regra | Significado |
|---|---|
| stdout = resultado, stderr = diagnóstico | `--json` é JSON puro no stdout |
| Sem cor fora de TTY | também respeita `NO_COLOR` |
| Saída `0` ok · `1` problema · `2` uso · `3` recusado | `run` destrutivo/privilegiado exige `--yes` |
| Descoberta não executa nada | `list`/`search`/`show` só leem arquivos (com cache) |
| Rótulos de risco | `destructive`, `privileged`, `network`, `remote-code`, `gui`, `interactive` |

Fluxo típico de um agente:

```sh
shell-utils search "sprite sheet" --json
shell-utils show spritesheet-generator --json   # riscos/deps primeiro
shell-utils run png2godotpng -- --dry-run       # prévia
shell-utils run png2godotpng --yes -- .         # só com aprovação do usuário
```


## 📁 Estrutura de diretórios

```bash
~/.shell_utils/
├── scripts/shell-utils        # o CLI
├── shell_utils.sh         # loader bash/zsh
├── shell_utils.fish       # loader fish (seguro em conf.d: return, nunca exit)
├── priority/              # carrega primeiro
├── variables/             # ambiente + paleta de 2.998 cores
├── functions/             # funções de shell
├── aliases/               # 2.634 aliases (bash/zsh + gêmeos fish)
├── scripts/               # 439 scripts
│   ├── utils/             # utilitários do framework (update, config sync…)
│   ├── faqs/              # tutoriais (FORA do PATH, de propósito)
│   ├── helps/             # funções educativas de ajuda
│   └── Freds_img/         # scripts vendorizados do Fred's ImageMagick
├── modules_for_scripts/   # bibliotecas compartilhadas dos scripts
├── utilities/completions/ # completions bash/zsh
├── ascii_arts_themes/     # temas de arte ASCII
├── tools/gen-loaders.py   # regenera os loaders por categoria
├── tests/run.sh           # suíte de testes
└── docs/                  # AI-AGENTS.md, MIGRATION.md
```

A ordem de carga é sempre `priority → variables → functions →
aliases`, ordenada (`LC_ALL=C`), framework primeiro e depois suas
customizações persistentes, que sobrescrevem por carregarem depois.

## 🛡️ Estrutura persistente do usuário

Suas customizações vivem fora do checkout e sobrevivem a updates:

```bash
~/.local/share/shell_utils/   # respeita XDG_DATA_HOME
├── priority/  variables/  functions/  aliases/
└── scripts/   scripts/utils/
~/.config/shell_utils/        # config (whitelist, nunca source)
```

Coloque um `function.sh`/`function.fish` na pasta correspondente e
ele carrega na próxima abertura do shell — deterministicamente, e um
arquivo quebrado é reportado pelo nome em vez de matar seu shell.

## 🤖 Automação e projetos de IA

O Shell Utils não é só um framework de shell — é também uma caixa de
ferramentas viva de **automação e pipelines de IA**, construída e
usada no dia a dia. Destaques, todos em `scripts/` e encontráveis com
`shell-utils search <termo>`:

- **Clonagem de voz e TTS** — `tts-voice-cloner`,
  `tts-voice-cloner-f5tts` e `tts-voice-cloner-GPT-SoVITS` clonam
  uma voz a partir de amostras; `text2audio-piper-tts`,
  `clipboard2tts` e os `piper-tts-module-*-setup` configuram o
  Piper TTS local e rápido.
- **Fala para texto** — `audio2text-whisper.py`,
  `audio2text-with-whisper-cli` e `audio2text-whisper-loop-all`
  transcrevem áudio com Whisper, incluindo modos em lote/loop.
- **IA de imagem** — remoção de fundo com rembg e remove.bg
  (`autoremove-background-*`, `backgroundremover`, `rembg`),
  `enhanced-image`, `upscale` e `video-upscale-with-anime4k` para
  upscale de imagens e vídeo com IA.
- **OCR e documentos** — `ocr-shell`, `pdf-ocr` e `img2pdfocr`
  transformam imagens e PDFs em texto.
- **Automação para gamedev** — `spritesheet-generator` e
  `spritesheet-slicer` geram e fatiam spritesheets, `video2sprite`
  extrai sprites de vídeo, e os scripts `godot-*` automatizam
  backup, limpeza de cache e reparo de projetos Godot.
- **Automação do dia a dia** — centenas de scripts de conversão de
  mídia, downloads, manutenção do sistema, controle de gerenciador
  de janelas e organização de arquivos, cada um com `--help`,
  confirmação em ações destrutivas e rótulo de risco no catálogo.

Como cada entrada é catalogada com descrição, tags e nível de
risco, agentes de IA podem descobrir e operar esses pipelines com
segurança: `shell-utils search whisper --json`, `shell-utils show
tts-voice-cloner`, `shell-utils run <nome> --yes`.

As mensagens dos scripts do próprio framework seguem o idioma do
sistema — **inglês, português e espanhol** (`declare -A MESSAGES`
com `case` em `LC_ALL`/`LC_MESSAGES`/`LANG`, fallback em inglês).

O gerenciador de temas ASCII aceita qualquer cor ANSI direto:
`ascii-theme-select ansi 1;38;2;174;255;0` (comum, 256 cores ou
true color), gravada direto na config dele.

## 🎛️ Extras opt-in

Nada abaixo roda sem você definir a variável:

| Variável | Efeito |
|---|---|
| `SHELL_UTILS_AUTO_UPDATE=1` | checagem de update (intervalo antes da rede; alterações locais salvas como patch antes de qualquer reset) |
| `SHELL_UTILS_PROFILE=minimal` | carrega só priority + variables |
| `SHELL_UTILS_DEBUG=1` | relatório/tempo por módulo |
| `SHELL_UTILS_QUIET=1` | silencia mensagens do loader |
| `SHELL_UTILS_HOME=/caminho` | localização do framework |

## 🔐 Notas de segurança

- Nada de `curl | sh` na inicialização ou em aliases. Scripts
  remotos passam por `scripts/utils/remote-script`: só HTTPS, mostra
  SHA-256, tamanho e as primeiras linhas, pede confirmação e aceita
  pinagem com `--sha256`.
- Scripts destrutivos pedem confirmação e suportam
  `--yes`/`--dry-run`/`--help`.
- Segredos vêm do ambiente (`REMOVEBG_API_KEY`,
  `GOOGLE_DRIVE_API_KEY`, …), nunca hardcoded. **Se você usou
  versões antigas, rotacione essas chaves** — elas estavam no
  histórico público.
- `shell-utils doctor` checa segredos hardcoded, aliases duplicados,
  alvos quebrados, loaders não portáteis, duplicação de PATH e
  integração com o rc.

## 🧪 Desenvolvimento

```sh
tests/run.sh            # suíte completa (sintaxe, contrato do CLI, install/load em HOME isolado)
tests/run.sh --quick    # pula o ShellCheck
shell-utils lint        # sintaxe + ShellCheck error, catálogo inteiro
python3 tools/gen-loaders.py --check   # loaders batem com o gerador
```

O CI (GitHub Actions) roda a suíte com bash, zsh, fish e ShellCheck
a cada push/PR.

Adicionando um script:

```sh
shell-utils new meu-tool           # bash: --help, modo estrito, contrato stdout/stderr
shell-utils new meu-tool --python  # scaffold python3
```

Regras da casa: suporte `--help`; resultado no stdout, diagnóstico
no stderr; saída não-zero em falha; `--dry-run`/`--yes` se
destrutivo; nada de segredo hardcoded nem caminho `/home/<usuário>`;
expansões entre aspas; shebangs `#!/usr/bin/env bash` /
`#!/usr/bin/env python3`.

## 📚 Catálogo em resumo

| Categoria | Entradas |
|---|---:|
| Aliases (nomes) | 2.634 |
| Scripts | 439 |
| Fred's ImageMagick (vendorizado) | 373 |
| Arquivos de alias | 96 |
| Tópicos de ajuda | 78 |
| Utils do framework | 35 |
| Núcleo | 31 |
| FAQs/tutoriais | 29 |
| Funções | 34 |
| Variáveis | 10 |
| Completions | 9 |
| Módulos | 7 |
| Priority | 4 |

Linguagens: bash 2.345 · fish 1.373 · python 51 · zsh 6 · sh 4.
Entradas com rótulo de risco: destructive 518 · interactive 356 ·
privileged 101 · gui 93 · network 76 · remote-code 3.
Rode `shell-utils list` para os números ao vivo.

## 🔄 Migrando da 1.x

Aliases renomeados (`curl_help`, `clear_art`, `reboot_wait`, …),
extras de inicialização opt-in, o novo instalador e os sufixos da
paleta de cores estão documentados em
[docs/MIGRATION.md](docs/MIGRATION.md).

## 📄 Licença

GPLv3 — veja [LICENSE](LICENSE). Créditos: Felipe Facundes e os
autores das coleções vendorizadas, creditados nos seus scripts.
