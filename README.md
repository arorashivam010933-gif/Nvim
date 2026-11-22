# nvimConfig 🚀

A complete, pro-grade Neovim IDE configuration for CLI power users — built with [lazy.nvim](https://github.com/folke/lazy.nvim).

Inspired by VSCode + Antigravity, configured entirely in modular Lua.

## ✨ Features

- 🗂️ **VSCode-style File Explorer** — neo-tree sidebar with git status icons, toggle with `<Space>e`
- 🔀 **Full Git Integration** — Gitsigns (inline blame + staged/unstaged gutter), Fugitive, Diffview, Lazygit (`<Space>gg`)
- 🌈 **Colorful Syntax** — Treesitter AST-based highlighting, rainbow brackets, todo-comments
- 🎨 **Dual Themes** — Toggle between Catppuccin Mocha and Pure Black Dark Universe (`:themeone` / `:themetwo`)
- 🔍 **Telescope Fuzzy Finder** — files, grep, LSP symbols, git commits (`Ctrl+p`)
- 🧠 **LSP + Mason** — intellisense, autocomplete, diagnostics for 15 languages
- 🐛 **DAP Debugger** — breakpoints, step-through debugging, variable inspection (`<F5>`, `<leader>db`, `<leader>du`)
- 📌 **Harpoon 2** — instantaneous teleport between pinned files (`<leader>1` - `<leader>4`)
- 🧪 **Neotest** — interactive test runner with summary tree & output popup (`<leader>rt`, `<leader>rf`, `<leader>rs`)
- 💾 **Persistence** — auto-saves and restores sessions across restarts (`<leader>Ss`, `<leader>Sl`)
- 🌳 **Undotree** — visual infinite undo history tree (`<leader>U`)
- 🖥️ **Toggleterm** — floating terminal + Lazygit inside Neovim
- 🎯 **Leap.nvim** — jump anywhere on screen in 2 keystrokes
- ⌨️ **Which-key** — press `<Space>` to see all shortcuts

## 📁 Structure

```
~/.config/nvim/          ← symlink or copy here
├── init.lua
└── lua/
    ├── core/
    │   ├── options.lua
    │   ├── keymaps.lua
    │   └── lazy.lua
    └── plugins/
        ├── colorscheme.lua
        ├── explorer.lua
        ├── git.lua
        ├── treesitter.lua
        ├── lsp.lua
        ├── completion.lua
        ├── telescope.lua
        ├── search.lua
        ├── editing.lua
        ├── formatting.lua
        ├── icons.lua
        ├── terminal.lua
        └── ui.lua
```

## 🚀 Setup

### Prerequisites
```bash
# macOS
brew install neovim lazygit ripgrep fd node
brew install --cask font-jetbrains-mono-nerd-font

# Ubuntu/Debian
sudo apt install neovim ripgrep fd-find nodejs npm
# Install lazygit manually — see https://github.com/jesseduffield/lazygit
# Install JetBrainsMono Nerd Font from https://www.nerdfonts.com/

# Arch Linux
sudo pacman -S neovim lazygit ripgrep fd nodejs ttf-jetbrains-mono-nerd
```

### Install
```bash
# Clone directly into Neovim config location
git clone https://github.com/arorashivam010933-gif/Nvim.git ~/.config/nvim

# Open Neovim — plugins auto-install on first launch
nvim
```

After launch, run `:Mason` to install formatters (`prettierd`, `black`, `stylua`, `shfmt`).

## ⌨️ Key Shortcuts (Leader = `Space`)

| Shortcut | Action |
|---|---|
| `<Space> e` | Toggle file explorer |
| `Ctrl+p` | Quick Open file (top dropdown) |
| `<Space> fg` | Live grep project |
| `<Space> gg` | Lazygit |
| `]h` / `[h` | Next / prev git hunk |
| `<Space> hs` | Stage hunk under cursor |
| `<Space> o` | Code outline (right sidebar) |
| `<Space> sR` | Global search & replace |
| `<Space> ha` | Harpoon: Pin active file |
| `<Space> hh` | Harpoon: Open quick menu |
| `<Space> 1` - `4` | Harpoon: Jump to pinned file 1-4 |
| `<F5>` / `<leader>dc` | Debug: Start / Continue |
| `<F10>` / `<F11>` | Debug: Step Over / Step Into |
| `<leader>db` | Debug: Toggle Breakpoint |
| `<leader>du` | Debug: Toggle DAP UI Panels |
| `<leader>rt` | Test: Run nearest test |
| `<leader>rf` | Test: Run current file tests |
| `<leader>rs` | Test: Toggle test summary panel |
| `<leader>Ss` | Session: Restore directory session |
| `<leader>Sl` | Session: Restore last session |
| `<leader>U` | UndoTree: Toggle visual undo tree |
| `Ctrl+\` | Toggle terminal |
| `<Space> u1` / `<Space> u2` | Switch themes |

Type `:themeone` or `:themetwo` to toggle themes.

Press `<Space>` and wait to see **all** shortcuts via which-key.

## 🎨 Themes

| Command | Theme |
|---|---|
| `:themeone` | Catppuccin Mocha (soft dark palette) |
| `:themetwo` | Pure Black Dark Universe (`#000000` OLED) |
| `:themetoggle` | Toggle between both |

Theme choice is **persisted across restarts**.
