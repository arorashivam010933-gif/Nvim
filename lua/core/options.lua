-- ============================================================
--  core/options.lua — vim settings
-- ============================================================
local opt = vim.opt

-- UI
opt.number         = true          -- line numbers
opt.relativenumber = true          -- relative line numbers (great for motions)
opt.signcolumn     = "yes"         -- always show sign column (git/diagnostics)
opt.cursorline     = true          -- highlight current line
opt.termguicolors  = true          -- true color support
opt.scrolloff      = 8             -- keep 8 lines above/below cursor
opt.sidescrolloff  = 8
opt.wrap           = false         -- no line wrapping
opt.list           = true          -- show invisible chars
opt.listchars      = { tab = "→ ", trail = "·", nbsp = "␣" }
opt.showmode       = false         -- mode shown in lualine instead
opt.cmdheight      = 1
opt.pumheight      = 10            -- popup menu height
opt.colorcolumn    = "120"         -- soft column ruler

-- Tabs / indentation
opt.tabstop        = 2
opt.softtabstop    = 2
opt.shiftwidth     = 2
opt.expandtab      = true
opt.smartindent    = true
opt.autoindent     = true

-- Search
opt.ignorecase     = true
opt.smartcase      = true
opt.hlsearch       = true
opt.incsearch      = true

-- Splits
opt.splitbelow     = true
opt.splitright     = true

-- Files
opt.undofile       = true          -- persistent undo
opt.swapfile       = false
opt.backup         = false
opt.updatetime     = 250           -- faster CursorHold (used by gitsigns)
opt.timeoutlen     = 300           -- which-key popup delay

-- Clipboard
opt.clipboard      = "unnamedplus" -- system clipboard

-- Folding (treesitter-based)
opt.foldmethod     = "expr"
opt.foldexpr       = "nvim_treesitter#foldexpr()"
opt.foldenable     = false         -- open all folds by default
opt.foldlevel      = 99

-- Mouse
opt.mouse          = "a"
