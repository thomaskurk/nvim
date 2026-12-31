<div align="center">

# ⚡ Neovim Config

**A modular, fast, NixOS-friendly Neovim setup built around native LSP, Treesitter, and lazy.nvim.**

[![Neovim](https://img.shields.io/badge/Neovim-0.11%2B-57A143?style=for-the-badge&logo=neovim&logoColor=white)](https://neovim.io/)
[![Lua](https://img.shields.io/badge/Lua-5.1-2C2D72?style=for-the-badge&logo=lua&logoColor=white)](https://www.lua.org/)
[![NixOS](https://img.shields.io/badge/NixOS-Flake-5277C3?style=for-the-badge&logo=nixos&logoColor=white)](https://nixos.org/)
[![Lazy.nvim](https://img.shields.io/badge/Plugin_Manager-lazy.nvim-ffcc00?style=for-the-badge)](https://github.com/folke/lazy.nvim)

</div>

---

## 📑 Table of Contents

- [✨ Highlights](#highlights)
- [📦 Requirements](#requirements)
- [🚀 Installation](#installation)
- [❄️ NixOS & Home Manager](#nixos-home-manager)
- [⌨️ Keymaps](#keymaps)
- [🧩 Plugin Stack](#plugin-stack)
- [🎨 Colorschemes](#colorschemes)
- [🧠 LSP, Formatting & Linting](#lsp-formatting-linting)
- [🗂️ Project Layout](#project-layout)
- [🛠️ Customization](#customization)
- [🩺 Troubleshooting](#troubleshooting)
- [📝 Notes](#notes)

---

<a id="highlights"></a>
## ✨ Highlights

| | |
|---|---|
| **🧩 Modular by design** | Plugins are split into `ui`, `coding`, and `util` and imported automatically by `lazy.nvim`. |
| **🧠 Native LSP** | Uses `vim.lsp.config` + `vim.lsp.enable`, rounded floating windows, document highlighting on `CursorHold`, and buffer-local LSP keys. |
| **🌳 Treesitter** | Highlighting, indentation, and custom `af` / `if` function text objects. |
| **⚡ Fast startup** | Lazy-loaded plugins, snacks dashboard disabled, `shortmess+=I` for a clean buffer. |
| **🎨 Clean look** | 15-scheme shortlist with Gruvbox Material as default, a transparency patch, custom Lualine, rounded popups, and inline color previews. |
| **📝 Format on save** | `conform.nvim` formats Lua, Nix, Python, JSON, CSS, and Java; `nvim-lint` runs linters automatically. |
| **🔍 Fuzzy everything** | Telescope pickers for files, buffers, grep, man pages, git, symbols, and the Neovim config itself. |
| **🌿 Git workflow** | LazyGit, Fugitive, Telescope git pickers, and Undotree. |
| **📋 Clipboard-friendly** | System clipboard mappings, Yanky history, and OSC52 yanking over SSH. |
| **🛠️ Small custom modules** | Sticky function/class header, doc-comment generator, floating terminal, and Treesitter helpers. |

---

<a id="requirements"></a>
## 📦 Requirements

### Core

Everything here is needed to run the config comfortably:

| Requirement | Why |
|---|---|
| **Neovim 0.11+** | `vim.lsp.config`, `vim.lsp.enable`, `vim.hl.on_yank`, `vim.uv` |
| **Git** | Cloning plugins through `lazy.nvim` |
| **Nerd Font** | Icons throughout the UI (author uses JetBrainsMono Nerd Font) |
| **Clipboard tool** | `wl-clipboard` on Wayland or `xclip` on X11; OSC52 works over SSH |
| **`ripgrep`** | Telescope live grep |
| **`make` + C compiler** | Builds `telescope-fzf-native.nvim` |

### Optional

Nothing below is required to start Neovim. Add only what you use:

- **Convenience:** `fd` (faster file finding), `lazygit` (LazyGit), `nodejs` + `yarn` (Markdown preview), `tree-sitter` CLI (local parser builds)
- **Lua:** `lua-language-server`, `stylua`
- **Nix:** `nixd`, `alejandra`
- **Python:** `basedpyright`, `ruff`
- **Java:** `jdtls`, `jdk21`, `open-java-format`
- **JSON / CSS:** `vscode-json-language-server`, `vscode-css-language-server`, `prettier`
- **Linters:** `eslint`, `markdownlint`, `yamllint`

Language tooling expected on `PATH`:

| Tool | Purpose |
|---|---|
| `lua-language-server` | Lua LSP |
| `stylua` | Lua formatter |
| `nixd`, `alejandra` | Nix LSP/formatter |
| `jdtls`, `jdk21` | Java LSP |
| `basedpyright` | Python types and navigation |
| `ruff` | Python lint, imports, formatting |
| `prettier` | JSON and CSS formatting |
| `vscode-json-language-server` | JSON/JSONC LSP |
| `vscode-css-language-server` | CSS/SCSS/SASS LSP |
| `open-java-format` | Java formatter (`open_javafmt`) — optional |
| `eslint`, `markdownlint`, `yamllint` | Linters — optional |

---

<a id="installation"></a>
## 🚀 Installation

```bash
# 1. Back up your existing config (if any)
mv ~/.config/nvim ~/.config/nvim.bak

# 2. Clone this repo
git clone https://github.com/thomaskurk/nvim.git ~/.config/nvim

# 3. Start Neovim — lazy.nvim bootstraps itself
nvim
```

Then run:

```vim
:Lazy sync
:TSUpdate
:checkhealth
```

> [!TIP]
> Most plugin keymaps are lazy-loaded. Press `<Space>` and wait a moment for `which-key` to show available groups.

---

<a id="nixos-home-manager"></a>
## ❄️ NixOS & Home Manager

The config works with a very small NixOS package set. Language tooling is optional — install only what you actually edit.

```nix
home.packages = with pkgs; [
  # Core
  neovim
  git
  ripgrep
  wl-clipboard
  gnumake
  gcc

  # Optional convenience
  # fd
  # lazygit
  # nodejs
  # yarn

  # Optional language tooling — uncomment what you use
  # lua-language-server
  # stylua
  # nixd
  # alejandra
  # prettier
  # ruff
  # basedpyright
  # jdt-language-server
  # jdk21
  # open-java-format
];
```

Live-link this repo into your Home Manager config:

```nix
xdg.configFile."nvim".source =
  config.lib.file.mkOutOfStoreSymlink
    "${config.home.homeDirectory}/NixDotfiles/config/nvim";
```

> [!NOTE]
> `nixd` automatically finds your NixOS flake from this config's location (`<flake>/config/nvim`), `~/NixDotfiles`, or `/etc/nixos`, and defaults to the `nixos` configuration. Override with:
>
> ```bash
> export NIXOS_FLAKE=/path/to/your/flake
> export NIXOS_HOST=your-hostname
> ```

---

<a id="keymaps"></a>
## ⌨️ Keymaps

Leader is **Space**.

### Core

| Key | Action |
|---|---|
| `<leader>w` | Save file |
| `<leader>wq` | Save and quit |
| `<leader>qq` | Quit all |
| `<leader>e` | Open file explorer (Netrw) |
| `<leader>p` / `<leader>y` / `<leader>d` | Clipboard paste / yank / delete without yanking |
| `<leader>O` | OSC52 yank |
| `<leader>Y` | Telescope yank history |
| `p` (visual) | Paste without overwriting the unnamed register |
| `jj` (insert) | Leave insert mode |
| `Q` | Disable Ex mode |
| `n` / `N` | Next/previous search result, centered |
| `J` | Join lines while keeping cursor position |
| `J` / `K` (visual) | Move selected lines down/up |
| `<leader>co` / `cl` | Open/close quickfix |
| `<leader>cn` / `cp` | Quickfix next/previous |
| `<leader>k` / `<leader>j` | Location list next/previous |
| `<leader>s` | Replace word under cursor on current line |
| `<leader>x` | Make current file executable |
| `<leader>rl` | Reload Neovim config |
| `<leader>cm` | Run `make` in current directory |
| `<leader>cc` | Prompt for compile command, run it, send errors to quickfix |
| `<leader>cF` | Format buffer with `conform.nvim` |
| `<leader>cD` | Generate a doc comment for the function under the cursor |
| `<leader>tt` | Toggle floating terminal |
| `<leader>th` / `<leader>tu` | Hide/unhide sticky context header |
| `<leader>gg` | Open LazyGit |

### Telescope

| Key | Picker |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fr` | Recent files |
| `<leader>fs` | Live grep |
| `<leader>fc` | Grep word under cursor |
| `<leader>fg` | Grep with prompt |
| `<leader>fb` | Open buffers |
| `<leader>fh` | Help tags |
| `<leader>fm` | Man pages |
| `<leader>fi` | Find in Neovim config |
| `<leader>ft` | Find TODOs |
| `<leader>gc` | Git commits |
| `<leader>gS` | Git status |
| `<leader>ld` | Document symbols |
| `<leader>lw` | Workspace symbols |

### LSP

Available buffer-locally once an LSP client attaches:

| Key | Action |
|---|---|
| `K` | Hover documentation |
| `gd` / `gD` | Go to definition / declaration |
| `gi` / `go` | Implementation / type definition |
| `gr` / `gs` | References / signature help |
| `gl` | Line diagnostics |
| `<leader>li` | Open `:checkhealth vim.lsp` |
| `<leader>lq` | Send diagnostics to location list |
| `<leader>cr` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>cf` | Format buffer with LSP |
| `<F2>` | Rename |
| `<F3>` | Format buffer (normal/visual) |
| `<F4>` | Code action |

### Which-key groups

`<leader>c` → **Code** · `<leader>f` → **Find** · `<leader>g` → **Git** · `<leader>l` → **LSP** · `<leader>q` → **Quit** · `<leader>r` → **Reload** · `<leader>t` → **Terminal / Context**

---

<a id="plugin-stack"></a>
## 🧩 Plugin Stack

### UI

| Plugin | Role |
|---|---|
| `sainnhe/gruvbox-material` | Default colorscheme — see [Colorschemes](#colorschemes) for alternatives |
| `brenoprata10/nvim-highlight-colors` | Inline hex/named color previews |
| `nvim-lualine/lualine.nvim` | Custom statusline with git branch, diagnostics, LSP |
| `MunifTanjim/nui.nvim` | Popup, input, and menu helpers |
| `folke/snacks.nvim` | Indent guides and utilities (dashboard disabled) |
| `nvim-telescope/telescope.nvim` | Fuzzy finder + custom pickers |
| `nvim-lua/plenary.nvim` | Lua utility library for Telescope |
| `nvim-telescope/telescope-fzf-native.nvim` | Native fzf sorter |
| `folke/which-key.nvim` | Keymap hints and group labels |

### Coding

| Plugin | Role |
|---|---|
| `nvim-treesitter/nvim-treesitter` | Treesitter parsing, highlighting, indentation |
| `nvim-treesitter/nvim-treesitter-textobjects` | Text objects |
| `hrsh7th/nvim-cmp` | Completion engine |
| `hrsh7th/cmp-nvim-lsp` / `cmp-buffer` / `cmp-path` | Completion sources |
| `L3MON4D3/LuaSnip` + `cmp_luasnip` | Snippets |
| `echasnovski/mini.icons` | Icons |
| `theprimeagen/vim-be-good` | Motion practice game |

### Utilities

| Plugin | Role |
|---|---|
| `windwp/nvim-autopairs` | Auto-close brackets and quotes |
| `folke/todo-comments.nvim` | Highlight TODO / FIX / HACK / NOTE |
| `stevearc/conform.nvim` | Formatting integration |
| `kylechui/nvim-surround` | Surround actions |
| `kdheepak/lazygit.nvim` | LazyGit integration |
| `iamcco/markdown-preview.nvim` | Browser Markdown preview |
| `tpope/vim-fugitive` | Git commands inside Vim |
| `ThePrimeagen/harpoon` (`harpoon2`) | File marks and quick navigation |
| `mfussenegger/nvim-lint` | Asynchronous linters |
| `williamboman/mason.nvim` | Server/package manager |
| `williamboman/mason-lspconfig.nvim` | Mason + LSP bridge |
| `neovim/nvim-lspconfig` | LSP client configs |
| `ojroques/vim-oscyank` | OSC52 yank over SSH |
| `mbbill/undotree` | Visual undo tree |
| `gbprod/yanky.nvim` | Yank history ring |

### Custom Modules

| File | Role |
|---|---|
| `lua/context.lua` | Sticky header for the enclosing function/class |
| `lua/docgen.lua` | Doc-comment generator for C/C++/Go/Rust/Python |
| `lua/flterm.lua` | Floating terminal (`:Flterm`) |
| `lua/sitter.lua` | Treesitter bootstrap, query directives, `af`/`if` text objects |

---

<a id="colorschemes"></a>
## 🎨 Colorschemes

The active default is **Gruvbox Material** with a transparency patch. `lua/plugins/ui/colors.lua` has this shortlist in comments; switch by changing the plugin spec and `vim.cmd.colorscheme(...)`.

| Scheme | Plugin / variants |
|---|---|
| **Gruvbox Material** | `sainnhe/gruvbox-material` — **default** |
| Evergarden | `everviolet/nvim` — winter, fall, spring, summer |
| Thorn | `jpwol/thorn.nvim` |
| Everforest | `mhersson/everforest-dark-nvim` |
| Miasma | `xero/miasma.nvim` |
| Everblush | `Everblush/nvim` |
| TokyoNight | `folke/tokyonight.nvim` — moon, storm, night, day |
| Rose Pine | `rose-pine/neovim` — main, moon, dawn |
| Catppuccin | `catppuccin/nvim` — latte, frappe, macchiato, mocha |
| Melange | `savq/melange-nvim` |
| Gruvbox | `ellisonleao/gruvbox.nvim` |
| Ashen | `ficcdaf/ashen.nvim` |
| Kanagawa | `rebelot/kanagawa.nvim` — wave, dragon, lotus |
| VSCode | `Mofiqul/vscode.nvim` — dark, light |
| Nord | `shaunsingh/nord.nvim` |

> [!TIP]
> Only the selected scheme is installed by `lazy.nvim`; to try another, replace the `gruvbox-material` spec in `lua/plugins/ui/colors.lua` and update `vim.cmd.colorscheme(...)`.

<a id="lsp-formatting-linting"></a>
## 🧠 LSP, Formatting & Linting

### Language Servers

| Server | Filetypes |
|---|---|
| `lua_ls` | Lua |
| `jsonls` | JSON / JSONC |
| `cssls` | CSS / SCSS / SASS |
| `nixd` | Nix |
| `jdtls` | Java |
| `basedpyright` | Python (types/navigation) |
| `ruff` | Python (lint + imports) |

`clangd`, `gopls`, and `rust_analyzer` are included as commented-out examples — uncomment them after installing the binaries.

### Formatters (`conform.nvim`)

| Filetype | Formatter(s) |
|---|---|
| Lua | `stylua` |
| JSON / CSS | `prettier` |
| Nix | `alejandra` |
| Python | `ruff_organize_imports`, `ruff_format` |
| Java | `open_javafmt` → `open-java-format` |

Formatting runs on save with a 500 ms timeout and LSP fallback. Manual formatting: `<leader>cF`.

### Linters (`nvim-lint`)

Runs on `BufWritePost`, `BufReadPost`, and `InsertLeave`:

| Filetype | Linter |
|---|---|
| JavaScript / TypeScript / React | `eslint` |
| Python | `ruff` |
| Markdown | `markdownlint` |
| YAML | `yamllint` |

---

<a id="project-layout"></a>
## 🗂️ Project Layout

```text
~/.config/nvim/
├── init.lua                     # Entry point
├── lazy-lock.json               # Pinned plugin versions
├── after/
│   └── ftplugin/
│       ├── jsonc.lua            # 2-space indent for JSONC
│       ├── man.lua              # Wrap + conceal off for man pages
│       └── nix.lua              # 2-space indent for Nix
└── lua/
    ├── config/
    │   ├── autocmds.lua         # Global autocmds
    │   ├── keybinds.lua         # Core keymaps
    │   ├── lazy.lua             # lazy.nvim bootstrap
    │   └── options.lua          # Editor options
    ├── plugins/
    │   ├── coding/
    │   │   ├── completion.lua   # nvim-cmp + LuaSnip
    │   │   ├── icons.lua        # mini.icons
    │   │   ├── textobjects.lua  # Treesitter text objects
    │   │   ├── treesitter.lua   # nvim-treesitter
    │   │   └── vimbegood.lua    # vim-be-good
    │   ├── ui/
    │   │   ├── colors.lua       # Colorscheme list + transparency
    │   │   ├── lualine.lua      # Statusline
    │   │   ├── nui.lua          # Popup helpers
    │   │   ├── snacks.lua       # Indent guides & utilities
    │   │   ├── telescope.lua    # Fuzzy finder
    │   │   └── whichkey.lua     # Keymap hints
    │   └── util/
    │       ├── auto-pairs.lua   # Auto-close brackets
    │       ├── comments.lua     # TODO highlights
    │       ├── conform.lua      # Formatters
    │       ├── editor.lua       # Surround, LazyGit, Markdown preview
    │       ├── fugitive.lua     # Git inside Vim
    │       ├── harpoon.lua      # Harpoon 2 file marks
    │       ├── linters.lua      # nvim-lint
    │       ├── lsp.lua          # Mason + LSP configs
    │       ├── oscyank.lua      # OSC52 yank
    │       ├── undotree.lua     # Undo tree
    │       └── yank.lua         # Yanky ring
    ├── context.lua              # Sticky function/class header
    ├── docgen.lua               # Doc-comment generator
    ├── flterm.lua               # Floating terminal
    └── sitter.lua               # Treesitter helpers & text objects
```

`lazy-lock.json` is tracked in Git so plugin versions stay pinned. Run `:Lazy sync` after pulling and commit the updated lockfile.

---

<a id="customization"></a>
## 🛠️ Customization

- **Add a plugin:** drop a `.lua` file under `lua/plugins/ui`, `lua/plugins/coding`, or `lua/plugins/util`. `lazy.lua` imports all three directories automatically.
- **Change core mappings:** edit `lua/config/keybinds.lua`; plugin-local keys live beside their plugin spec.
- **Change options:** edit `lua/config/options.lua`.
- **Change colorscheme:** edit `lua/plugins/ui/colors.lua` — the top of the file lists alternatives.
- **Change which-key groups:** edit `lua/plugins/ui/whichkey.lua`.
- **Enable more LSP servers:** edit `lua/plugins/util/lsp.lua`; uncomment `clangd`, `gopls`, or `rust_analyzer`.
- **NixOS paths:** set `NIXOS_FLAKE` and `NIXOS_HOST` if your flake or host configuration isn't auto-detected.

---

<a id="troubleshooting"></a>
## 🩺 Troubleshooting

| Symptom | Try |
|---|---|
| Plugins missing or stale | `:Lazy sync` |
| General health check | `:checkhealth` |
| LSP not attaching | `:checkhealth vim.lsp`, then verify the server binary is on `PATH` |
| Formatter not working | `:ConformInfo` |
| Treesitter errors | `:TSUpdate` or `:TSInstall <parser>` |
| `telescope-fzf-native` build fails | Install `make` and a C compiler |
| Markdown preview build fails | Install `nodejs` and `yarn`, or disable the plugin |
| Clipboard over SSH | Use `<leader>O`; inside tmux set `vim.g.oscyank_term = "tmux"` in `oscyank.lua` |
| Java formatting errors | Install `open-java-format` or remove the `java` entry from `conform.lua` |
| `nixd` missing NixOS options | Set `NIXOS_FLAKE` and `NIXOS_HOST`, or check that `~/NixDotfiles/flake.nix` exists |

---

<a id="notes"></a>
## 📝 Notes

- This is a personal, opinionated config.
- OSC52 works over SSH; local clipboard requires a terminal/display clipboard tool.
- Built for Neovim 0.11+.

<div align="center">

**Made for a NixOS + Wayland workflow · Powered by `lazy.nvim` and native Neovim APIs**

</div>
