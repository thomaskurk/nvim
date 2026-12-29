<div align="center">

# ⚡ Neovim Config

**A clean, modular, NixOS-native Neovim setup built for speed, clarity, and Wayland.**

[![Neovim](https://img.shields.io/badge/Neovim-0.11%2B-57A143?style=for-the-badge&logo=neovim&logoColor=white)](https://neovim.io/)
[![Lua](https://img.shields.io/badge/Lua-5.1-2C2D72?style=for-the-badge&logo=lua&logoColor=white)](https://www.lua.org/)
[![NixOS](https://img.shields.io/badge/NixOS-Flake-5277C3?style=for-the-badge&logo=nixos&logoColor=white)](https://nixos.org/)
[![Lazy.nvim](https://img.shields.io/badge/Plugin_Manager-lazy.nvim-ffcc00?style=for-the-badge)](https://github.com/folke/lazy.nvim)

</div>

---

## ✨ Features

- **Modular `lazy.nvim` architecture** — plugins cleanly split into `ui`, `coding`, and `util`.
- **Native LSP & Treesitter** — modern `vim.lsp.config` API with Mason, document highlighting on `CursorHold`, and rounded floating borders globally.
- **Zero-lag startup** — snacks dashboard disabled for an instant blank buffer (`shortmess+=I`), lazy-loaded plugins, and fast startup.
- **Format on Save + Manual Format** — `conform.nvim` handles `stylua`, `alejandra`, `prettier`, and `ruff`; `nvim-lint` handles diagnostics.
- **Custom lightweight modules** — sticky function context header, doc-comment generator, floating terminal, and treesitter textobjects (`af`/`if`).
- **Deep Git workflow** — LazyGit, Fugitive, Telescope git pickers, Undotree, and Yanky ring.
- **Clipboard over SSH** — OSC52 support via `vim-oscyank`.
- **XDG-compliant** — state, cache, and data stay inside `~/.local` and `~/.config`.
- **NixOS + Home Manager ready** — live-linked via `mkOutOfStoreSymlink`; edits apply immediately with zero rebuilds.

---

## 📂 Directory Structure

```text
~/.config/nvim/
├── init.lua                     # Entry point
├── lazy-lock.json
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
    │   │   ├── textobjects.lua  # treesitter-textobjects
    │   │   ├── treesitter.lua   # nvim-treesitter
    │   │   └── vimbegood.lua    # vim-be-good training
    │   ├── ui/
    │   │   ├── colors.lua       # TokyoNight / Kanagawa + transparency
    │   │   ├── lualine.lua      # Custom statusline
    │   │   ├── nui.lua          # UI popups & menus
    │   │   ├── snacks.lua       # Indent guides & utilities
    │   │   ├── telescope.lua    # Fuzzy finder & pickers
    │   │   └── whichkey.lua     # Keymap hints
    │   └── util/
    │       ├── auto-pairs.lua   # Auto close brackets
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
    ├── context.lua              # Sticky function header
    ├── docgen.lua               # Doc-comment generator
    ├── flterm.lua               # Floating terminal
    └── sitter.lua               # Treesitter bootstrap & textobjects
