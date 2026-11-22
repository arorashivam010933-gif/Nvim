-- ============================================================
--  core/keymaps.lua
-- ============================================================
local map = vim.keymap.set

-- Leader key
vim.g.mapleader      = " "
vim.g.maplocalleader = "\\"

-- ── File Explorer (neo-tree) ─────────────────────────────────
map("n", "<leader>e",  "<cmd>Neotree toggle left<CR>",     { desc = "Toggle sidebar (left)" })
map("n", "<leader>eR", "<cmd>Neotree toggle right<CR>",    { desc = "Toggle sidebar (right)" })
map("n", "<leader>ef", "<cmd>Neotree focus<CR>",           { desc = "Focus file explorer" })
map("n", "<leader>eg", "<cmd>Neotree git_status<CR>",      { desc = "Git status tree" })

-- ── Telescope (fuzzy finder) ─────────────────────────────────
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>",    { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>",     { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>",       { desc = "Buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>",     { desc = "Help tags" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>",      { desc = "Recent files" })
map("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "Document symbols" })
map("n", "<leader>fc", "<cmd>Telescope git_commits<CR>",   { desc = "Git commits" })
map("n", "<leader>fd", "<cmd>Telescope diagnostics<CR>",   { desc = "Diagnostics" })

-- ── Git (gitsigns + fugitive + diffview) ─────────────────────
map("n", "<leader>gs", "<cmd>Git<CR>",                     { desc = "Git status (fugitive)" })
map("n", "<leader>gd", "<cmd>DiffviewOpen<CR>",            { desc = "Diffview open" })
map("n", "<leader>gh", "<cmd>DiffviewFileHistory %<CR>",   { desc = "File git history" })
map("n", "<leader>gH", "<cmd>DiffviewFileHistory<CR>",     { desc = "Repo git history" })
map("n", "<leader>gx", "<cmd>DiffviewClose<CR>",           { desc = "Diffview close" })
map("n", "<leader>gB", "<cmd>Telescope git_branches<CR>",  { desc = "Git branches" })
-- Gitsigns hunk navigation (set after gitsigns loads — see plugins/git.lua)

-- ── Buffers ─────────────────────────────────────────────────
map("n", "<S-l>",      "<cmd>bnext<CR>",                   { desc = "Next buffer" })
map("n", "<S-h>",      "<cmd>bprevious<CR>",               { desc = "Prev buffer" })
map("n", "<leader>bd", "<cmd>bd<CR>",                      { desc = "Delete buffer" })
map("n", "<leader>bD", "<cmd>%bd|e#|bd#<CR>",              { desc = "Delete all other buffers" })

-- ── Windows ──────────────────────────────────────────────────
map("n", "<C-h>", "<C-w>h",  { desc = "Move to left split" })
map("n", "<C-j>", "<C-w>j",  { desc = "Move to lower split" })
map("n", "<C-k>", "<C-w>k",  { desc = "Move to upper split" })
map("n", "<C-l>", "<C-w>l",  { desc = "Move to right split" })
map("n", "<C-Up>",    "<cmd>resize +2<CR>",          { desc = "Increase window height" })
map("n", "<C-Down>",  "<cmd>resize -2<CR>",          { desc = "Decrease window height" })
map("n", "<C-Left>",  "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })

-- ── LSP (set up globally; also overridden per-buffer in lsp.lua) ──
map("n", "<leader>lf", vim.lsp.buf.format,             { desc = "Format file" })
map("n", "<leader>la", vim.lsp.buf.code_action,        { desc = "Code actions" })
map("n", "<leader>lr", vim.lsp.buf.rename,             { desc = "Rename symbol" })
map("n", "<leader>ld", vim.diagnostic.open_float,      { desc = "Show diagnostic" })
map("n", "[d",         vim.diagnostic.goto_prev,        { desc = "Prev diagnostic" })
map("n", "]d",         vim.diagnostic.goto_next,        { desc = "Next diagnostic" })

-- ── Misc ─────────────────────────────────────────────────────
map("n", "<Esc>",      "<cmd>noh<CR>",                 { desc = "Clear search highlights" })
map("n", "<leader>w",  "<cmd>w<CR>",                   { desc = "Save file" })
map("n", "<leader>q",  "<cmd>q<CR>",                   { desc = "Quit" })
map("n", "<leader>Q",  "<cmd>qa!<CR>",                 { desc = "Force quit all" })
map("n", "<leader>tn", "<cmd>tabnew<CR>",              { desc = "New tab" })
map("n", "<leader>tc", "<cmd>tabclose<CR>",            { desc = "Close tab" })

-- Stay in visual indent mode
map("v", "<",  "<gv")
map("v", ">",  ">gv")

-- Move lines up/down in visual mode
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
