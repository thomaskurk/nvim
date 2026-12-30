# ⚡ Neovim Config

**A clean, modular Neovim setup built for speed, clarity, and a NixOS + Wayland workflow.**

[![Neovim](https://img.shields.io/badge/Neovim-0.11%2B-57A143?style=for-the-badge&logo=neovim&logoColor=white)](https://neovim.io/)
[![Lua](https://img.shields.io/badge/Lua-5.1-2C2D72?style=for-the-badge&logo=lua&logoColor=white)](https://www.lua.org/)
[![NixOS](https://img.shields.io/badge/NixOS-Flake-5277C3?style=for-the-badge&logo=nixos&logoColor=white)](https://nixos.org/)
[![Lazy.nvim](https://img.shields.io/badge/Plugin_Manager-lazy.nvim-ffcc00?style=for-the-badge)](https://github.com/folke/lazy.nvim)

---

## Overview

A personal Neovim configuration split into small, focused modules:

- `lazy.nvim` manages plugins, grouped into `ui`, `coding`, and `util`.
- Native LSP, Treesitter, and `vim.diagnostic` are configured directly.
- Formatting runs on save through `conform.nvim`.
- A handful of small Lua modules provide a sticky context header, doc-comment generation, a floating terminal, and Treesitter text objects.
- The config is terminal/XDG-friendly and designed for a NixOS + Wayland setup, though it works on any system with the required tools.

## Table of Contents

- [Requirements](#requirements)
- [Installation](#installation)
- [NixOS / Home Manager](#nixos--home-manager)
- [Features](#features)
- [Keymaps](#keymaps)
- [Plugins](#plugins)
- [LSP, Formatters, and Linters](#lsp-formatters-and-linters)
- [Directory Structure](#directory-structure)
- [Customization](#customization)
- [Troubleshooting](#troubleshooting)
- [Notes](#notes)

## Requirements

- **Neovim 0.11+** — uses `vim.lsp.config`, `vim.lsp.enable`, `vim.hl.on_yank`, and `vim.uv`.
- **Git** — required by `lazy.nvim` to install plugins.
- **A Nerd Font** — icons are used throughout (the author uses JetBrainsMono Nerd Font).
- **A clipboard provider** — `wl-clipboard` on Wayland or `xclip` on X11; OSC52 works over SSH.
- **Build tools** — `make` and a C compiler for `telescope-fzf-native.nvim`.
- **ripgrep** — needed for Telescope live grep.
- **Optional but useful:** `fd`, `lazygit`, `node`/`yarn` (for `markdown-preview.nvim`).

Language tooling expected on `PATH` for the configured LSP servers and formatters:

| Tool | Used for |
|---|---|
| `lua-language-server` | Lua LSP |
| `stylua` | Lua formatting |
| `nixd`, `alejandra` | Nix LSP/formatting |
| `jdtls`, `jdk21` | Java LSP |
| `basedpyright` | Python types/navigation |
| `ruff` | Python linting, imports, formatting |
| `prettier` | JSON/CSS formatting |
| `vscode-json-language-server`, `vscode-css-language-server` | JSON/CSS LSP |
| `eslint`, `markdownlint`, `yamllint` | `nvim-lint` linters (optional) |

## Installation

Back up any existing config first:

```bash
mv ~/.config/nvim ~/.config/nvim.bak
```

Clone the repo:

```bash
git clone https://github.com/thomaskurk/nvim.git ~/.config/nvim
```

Start Neovim. `lazy.nvim` bootstraps itself and installs plugins:

```bash
nvim
```

Then run:

```vim
:Lazy sync
:TSUpdate
:checkhealth
```

If you want the configured LSP servers managed by Mason:

```vim
:Mason
```

## NixOS / Home Manager

On NixOS, the cleanest approach is to install the language tooling through Nix rather than letting Mason download binaries. A typical Home Manager setup:

```nix
home.packages = with pkgs; [
  neovim
  git
  ripgrep
  fd
  gnumake
  gcc
  wl-clipboard
  lua-language-server
  stylua
  nixd
  alejandra
  prettier
  ruff
  basedpyright
  jdt-language-server
  jdk21
  lazygit
  nodejs
  yarn
];
```

To keep this repository as the live config source:

```nix
xdg.configFile."nvim".source =
  config.lib.file.mkOutOfStoreSymlink
    "${config.home.homeDirectory}/NixDotfiles/config/nvim";
```

Adjust the path if your dotfiles checkout lives somewhere else.

With `mkOutOfStoreSymlink`, edits apply immediately and Neovim reads directly from the repository. `lazy-lock.json` is generated in the config directory and is ignored by Git in this repo.

**NixOS caveat:** the `nixd` configuration in `lua/plugins/util/lsp.lua` currently points at `/home/thom17/NixDotfiles` and the `nixos` configuration. Update those paths if you use this config on another machine.

## Features

- **Modular `lazy.nvim` architecture** — plugins are split into `ui`, `coding`, and `util` directories and imported automatically.
- **Native LSP** — configured with the modern `vim.lsp.config` API. Includes rounded floating borders, `CursorHold` document highlighting, and buffer-local LSP keymaps.
- **Treesitter** — parsing, highlighting, indentation, and custom `af` / `if` text objects.
- **Fast startup** — lazy-loaded plugins, the snacks dashboard disabled, and `shortmess+=I` for a clean blank buffer.
- **Format on save** — `conform.nvim` handles Lua, JSON, CSS, Nix, and Python formatting; `nvim-lint` runs linters on write/read/insert-leave.
- **Completion** — `nvim-cmp` with LSP, buffer, path, and LuaSnip sources.
- **Fuzzy finding** — Telescope with fzf-native acceleration, custom pickers for files, buffers, man pages, git, symbols, and the Neovim config.
- **Git workflow** — LazyGit, Fugitive, Telescope git pickers, and Undotree.
- **Clipboard** — system clipboard mappings, Yanky ring, and OSC52 yanking over SSH.
- **Custom lightweight modules** — sticky function/class context header, doc-comment generator for C/C++/Go/Rust/Python, floating terminal, and extra Treesitter helpers.
- **XDG-friendly** — undo files and plugin state live under `~/.local`, config under `~/.config`.

## Keymaps

The leader key is **Space** (`vim.g.mapleader = " "`). Many plugin mappings are lazy-loaded; wait a moment for `which-key` to show the available groups (`<leader>f` Find, `<leader>g` Git, `<leader>c` Code).

### Core

| Key | Action |
|---|---|
| `<leader>w` | Save file |
| `<leader>wq` | Save and quit |
| `<leader>qq` | Quit all |
| `<leader>cd` | Open Netrw file explorer |
| `<leader>p` / `<leader>y` / `<leader>d` | Paste/yank/delete via `"+` or `"_` registers |
| `p` (visual) | Paste without overwriting the unnamed register |
| `jj` (insert) | Leave insert mode |
| `Q` | Disable Ex mode |
| `n` / `N` | Next/previous search result, centered |
| `J` | Join lines and keep the cursor position |
| `J` / `K` (visual) | Move selected lines down/up |
| `<leader>fq` | Populate location list with diagnostics |
| `<leader>co` / `cl` / `cn` / `cp` | Quickfix open/close/next/previous |
| `<leader>k` / `<leader>j` | Location list next/previous |
| `<leader>s` | Replace word under cursor on the current line |
| `<leader>x` | Make current file executable |
| `<leader>rl` | Reload Neovim config |
| `<leader>mm` | Run `make` in the current directory |
| `<leader>li` | Open `:checkhealth vim.lsp` |
| `<leader>cc` | Prompt for compile command, then run it and open errors in quickfix |
| `<leader>ft` | Toggle floating terminal |
| `<leader>th` / `<leader>tu` | Hide/unhide sticky context header |
| `<leader>nd` | Generate a doc comment for the function under the cursor |
| `<leader>oy` | OSC52 yank (operator/visual) |
| `<leader>sy` | Open Telescope yank history |
| `<leader>gg` | Open LazyGit |
| `<leader>qf` | Format buffer with `conform.nvim` |

### Telescope

| Key | Picker |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fr` | Recent files |
| `<leader>fs` | Live grep |
| `<leader>fc` | Grep word under cursor |
| `<leader>fg` | Grep with prompt |
| `<leader>fb` | Buffers |
| `<leader>fh` | Help tags |
| `<leader>fm` | Man pages |
| `<leader>fi` | Find in Neovim config |
| `<leader>gc` | Git commits |
| `<leader>gS` | Git status |
| `<leader>ds` | Document symbols |
| `<leader>ws` | Workspace symbols |

### LSP

These are attached buffer-locally when an LSP client starts:

| Key | Action |
|---|---|
| `K` | Hover documentation |
| `gd` / `gD` | Definition / declaration |
| `gi` / `go` | Implementation / type definition |
| `gr` / `gs` | References / signature help |
| `gl` | Line diagnostics |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>cf` | Format buffer with LSP |
| `]d` / `[d` | Next/previous diagnostic (`vim.diagnostic` defaults) |

## Plugins

### UI

| Plugin | Purpose |
|---|---|
| `savq/melange-nvim` | Active colorscheme (Melange) with transparency |
| `brenoprata10/nvim-highlight-colors` | Inline color previews |
| `nvim-lualine/lualine.nvim` | Statusline with git branch, diagnostics, and LSP info |
| `MunifTanjim/nui.nvim` | Popup/input/menu helpers exposed as `vim.g.nui.*` |
| `folke/snacks.nvim` | Indent guides and utilities; dashboard disabled |
| `nvim-telescope/telescope.nvim` | Fuzzy finder with `fzf-native` and custom pickers |
| `folke/which-key.nvim` | Keymap hints and grouped prefixes |

### Coding

| Plugin | Purpose |
|---|---|
| `nvim-treesitter/nvim-treesitter` | Treesitter highlighting and indentation |
| `nvim-treesitter/nvim-treesitter-textobjects` | Text-object support |
| `hrsh7th/nvim-cmp` + sources | LSP/buffer/path completion with LuaSnip |
| `L3MON4D3/LuaSnip` | Snippet engine |
| `echasnovski/mini.icons` | Filetype and UI icons |
| `theprimeagen/vim-be-good` | Vim motion practice |

### Utilities

| Plugin | Purpose |
|---|---|
| `windwp/nvim-autopairs` | Auto-close brackets and quotes |
| `folke/todo-comments.nvim` | Highlight TODO/FIX/HACK comments |
| `stevearc/conform.nvim` | Formatter integration |
| `kylechui/nvim-surround` | Surround motions |
| `kdheepak/lazygit.nvim` | LazyGit inside Neovim |
| `iamcco/markdown-preview.nvim` | Markdown preview in the browser |
| `tpope/vim-fugitive` | Git commands inside Vim |
| `ThePrimeagen/harpoon` (harpoon2) | Quick file marks |
| `mfussenegger/nvim-lint` | Asynchronous linters |
| `williamboman/mason.nvim` + `mason-lspconfig.nvim` | LSP server installation helper |
| `neovim/nvim-lspconfig` | LSP client configuration |
| `ojroques/vim-oscyank` | OSC52 clipboard over SSH |
| `mbbill/undotree` | Visual undo tree |
| `gbprod/yanky.nvim` | Yank history ring |

### Custom modules

| File | Purpose |
|---|---|
| `lua/context.lua` | Sticky header for the innermost enclosing function/class |
| `lua/docgen.lua` | Doc-comment generator for C/C++/Go/Rust/Python |
| `lua/flterm.lua` | Reusable floating terminal (`:Flterm`) |
| `lua/sitter.lua` | Treesitter bootstrap, query directives, and `af`/`if` text objects |

## LSP, Formatters, and Linters

### LSP servers

Configured in `lua/plugins/util/lsp.lua`:

| Server | Filetypes |
|---|---|
| `lua_ls` | Lua |
| `jsonls` | JSON / JSONC |
| `cssls` | CSS / SCSS / SASS |
| `nixd` | Nix |
| `jdtls` | Java |
| `basedpyright` | Python (types/navigation) |
| `ruff` | Python (lint + imports) |

`clangd`, `gopls`, and `rust_analyzer` are included as commented-out examples. Uncomment them after installing the corresponding binaries.

Mason is configured to ensure `lua_ls`, `jsonls`, and `cssls` are installed. The remaining servers are expected to be available on `PATH`; this is why the NixOS setup above installs them explicitly.

### Formatters

Managed by `conform.nvim`:

| Filetype | Formatter |
|---|---|
| Lua | `stylua` |
| JSON / CSS | `prettier` |
| Nix | `alejandra` |
| Python | `ruff_organize_imports`, `ruff_format` |

### Linters

Managed by `nvim-lint` and run on `BufWritePost`, `BufReadPost`, and `InsertLeave`:

| Filetype | Linter |
|---|---|
| JavaScript / TypeScript / React | `eslint` |
| Python | `ruff` |
| Markdown | `markdownlint` |
| YAML | `yamllint` |

## Directory Structure

```text
~/.config/nvim/
├── init.lua                     # Entry point
├── .gitignore                   # Ignores lazy-lock.json
├── after/
│   └── ftplugin/
│       ├── jsonc.lua            # 2-space indent for JSONC
│       ├── man.lua              # Wrap + conceal off for manpages
│       └── nix.lua              # 2-space indent for Nix
└── lua/
    ├── config/
    │   ├── autocmds.lua         # Global autocommands
    │   ├── keybinds.lua         # Core keymaps
    │   ├── lazy.lua             # lazy.nvim bootstrap
    │   └── options.lua          # Editor options
    ├── plugins/
    │   ├── coding/
    │   │   ├── completion.lua   # nvim-cmp + LuaSnip
    │   │   ├── icons.lua        # mini.icons
    │   │   ├── textobjects.lua  # Treesitter text objects
    │   │   ├── treesitter.lua   # nvim-treesitter
    │   │   └── vimbegood.lua    # vim-be-good training
    │   ├── ui/
    │   │   ├── colors.lua       # Melange + transparency + color previews
    │   │   ├── lualine.lua      # Custom statusline
    │   │   ├── nui.lua          # Popup helpers
    │   │   ├── snacks.lua       # Indent guides & utilities
    │   │   ├── telescope.lua    # Fuzzy finder & pickers
    │   │   └── whichkey.lua     # Keymap hints
    │   └── util/
    │       ├── auto-pairs.lua   # Auto-close brackets
    │       ├── comments.lua     # TODO/FIX/HACK highlights
    │       ├── conform.lua      # Formatter integration
    │       ├── editor.lua       # Surround, LazyGit, Markdown preview
    │       ├── fugitive.lua     # Git inside Vim
    │       ├── harpoon.lua      # Harpoon 2 file marks
    │       ├── linters.lua      # nvim-lint
    │       ├── lsp.lua          # Mason + LSP configs
    │       ├── oscyank.lua      # OSC52 yank over SSH
    │       ├── undotree.lua     # Visual undo tree
    │       └── yank.lua         # Yanky ring
    ├── context.lua              # Sticky function/class header
    ├── docgen.lua               # Doc-comment generator
    ├── flterm.lua               # Floating terminal
    └── sitter.lua               # Treesitter bootstrap & text objects
```

`lazy-lock.json` is generated by `lazy.nvim` when plugins install and is intentionally ignored by Git.

## Customization

- **Add a plugin:** create a `.lua` file under `lua/plugins/ui`, `lua/plugins/coding`, or `lua/plugins/util` returning a lazy.nvim spec. The `lazy.lua` config imports all three directories automatically.
- **Change core mappings:** edit `lua/config/keybinds.lua`; plugin-specific keys live in each plugin file.
- **Change options:** edit `lua/config/options.lua`.
- **Change colorscheme:** edit `lua/plugins/ui/colors.lua`; the file also contains a list of alternative colorschemes in comments.
- **Update which-key groups:** edit `lua/plugins/ui/whichkey.lua`.
- **LSP servers:** edit `lua/plugins/util/lsp.lua`; comment/uncomment the extra server examples as needed.

## Troubleshooting

- **Plugins not installed / outdated:** `:Lazy sync`
- **Check health:** `:checkhealth`
- **LSP problems:** `:checkhealth vim.lsp`, `:LspInfo` (or `:checkhealth lsp`)
- **Formatter debugging:** `:ConformInfo`
- **Treesitter parsers:** `:TSUpdate` or `:TSInstall <parser>`
- **`telescope-fzf-native` build fails:** make sure `make` and a C compiler are installed.
- **Markdown preview fails to build:** install `node`/`yarn` or disable the plugin.
- **Clipboard over SSH:** use `<leader>oy`; if running inside tmux, change `vim.g.oscyank_term` in `lua/plugins/util/oscyank.lua` to `"tmux"`.
- **Missing LSP servers:** install the binaries listed in [Requirements](#requirements) and verify they are on `PATH` inside the shell that launched Neovim.

## Notes

- This is a personal config; plugin choices and keymaps are opinionated.
- OSC52 is supported for remote sessions; local clipboard still depends on your terminal/display server.
- `lazy-lock.json` is not committed, so plugin versions follow upstream unless you remove it from `.gitignore` and commit it.
- The `nixd` setup assumes the author's NixOS flake path; update it for your own system if you copy this config.
- Plugin versions require Neovim 0.11+.
