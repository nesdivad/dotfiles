# dotfiles

Personlige dotfiles for macOS og Linux/WSL. Repositoryet samler
terminal-, editor-, Git-, Claude Code- og pnpm-konfigurasjon, samt lister
over installeringspakker.

## Oppsett

Kjør [`install.sh`](install.sh) for å lage symbolkoblinger fra repositoryet til
konfigurasjonsplassene i hjemmekatalogen. Skriptet hopper over mål som allerede
eksisterer, og oppretter ikke konfigurasjonsfiler ved å overskrive dem.

Hovedmålene er:

- `nvim` -> `~/.config/nvim`
- `rex` -> `~/.config/rex`
- `git/.gitconfig` -> `~/.gitconfig`
- `tmux/.tmux.conf` -> `~/.tmux.conf`
- Claude-konfigurasjon -> `~/.claude`
- pnpm-konfigurasjon -> pnpm's konfigurasjon for platformen

I tillegg symlinker `claude/link-skills.sh` de lokale Claude-skillsene til
`~/.claude/skills`.

## Hvordan repositoryet er organisert

- [`nvim/`](nvim) — Neovim-konfigurasjon med innstillinger, hurtigtaster,
  pluginmoduler, LSP, Treesitter og øktgjenoppretting.
- [`rex/`](rex) — macOS-terminalkonfigurasjon med tmux-lignende hurtigtaster.
- [`tmux/.tmux.conf`](tmux/.tmux.conf) — tmux-konfigurasjon for Linux/WSL.
- [`ghostty/config`](ghostty/config) — Ghostty-utseende og terminalatferd.
- [`claude/`](claude) — Claude Code-innstillinger, permisjoner, statuslinje,
  hooks og egne skills.
- [`git/.gitconfig`](git/.gitconfig) — Git-identitet og standardinnstillinger.
- [`pnpm/config.yaml`](pnpm/config.yaml) — pnpm-trust-policy og utgivelsesalder.
- [`apt/`](apt) og [`homebrew/`](homebrew) — pakker og installeringsskript for
  Linux og macOS.

Neovim bruker Neovims innebygde `vim.pack`-funksjon for plugins.
[`nvim/nvim-pack-lock.json`](nvim/nvim-pack-lock.json) låser pluginrevisjonene.

## Viktige inngangspunkter

1. [`install.sh`](install.sh) — symlinkbasert installasjon av hele oppsettet.
2. [`nvim/init.lua`](nvim/init.lua) — Neovims hovedfil. Den laster inn
   innstillinger, plugins, hurtigtaster, LSP, Treesitter og økthåndtering.
3. [`nvim/lua/plugins/init.lua`](nvim/lua/plugins/init.lua) — samler pluginmodulene.
4. [`nvim/lua/lsp.lua`](nvim/lua/lsp.lua) — diagnostikk, LSP-hurtigtaster og
   konfigurasjon av språkservere.
5. [`nvim/lua/keymap.lua`](nvim/lua/keymap.lua) — globale redigerings-, søke-,
   diagnostikk- og filutforsker-hurtigtaster.
6. [`claude/settings.json`](claude/settings.json) — Claude Code-permisjoner,
   sandbox, hooks og statuslinje.
7. [`tmux/.tmux.conf`](tmux/.tmux.conf) eller [`rex/init.lua`](rex/init.lua) —
   terminalmultiplexer-oppsett avhengig av plattform.

## Anbefalt leserekkefølge

1. `install.sh` for å forstå hvordan filene aktiveres.
2. `nvim/init.lua` for å se den globale oppstartsrekkefølgen.
3. `nvim/lua/settings.lua` og `nvim/lua/keymap.lua` for editorens grunnleggende
   oppførsel.
4. `nvim/lua/plugins/init.lua`, deretter de aktuelle filene under
   `nvim/lua/plugins/`.
5. `nvim/lua/lsp.lua` for språkservere og LSP-søk.
6. `claude/CLAUDE.md` og `claude/settings.json` for personlige Claude-instruksjoner
   og sikkerhetsinnstillinger.
7. Den relevante terminalkonfigurasjonen: `tmux/.tmux.conf` på Linux/WSL eller
   `rex/init.lua` på macOS.
