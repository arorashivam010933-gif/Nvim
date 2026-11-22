-- ============================================================
--  plugins/telescope.lua — fuzzy finder king
-- ============================================================
return {
  {
    "nvim-telescope/telescope.nvim",
    cmd          = "Telescope",
    version      = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
      "nvim-telescope/telescope-file-browser.nvim",
      "nvim-telescope/telescope-ui-select.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    keys = {
      -- Top-dropdown Quick Open (like VSCode Cmd+P)
      {
        "<C-p>",
        function()
          require("telescope.builtin").find_files(require("telescope.themes").get_dropdown({
            previewer = false,
            prompt_title = "🔍 Quick Open File",
            layout_config = { width = 0.65, height = 0.45 },
          }))
        end,
        desc = "Quick open file (top dropdown)",
      },
      {
        "<leader>ff",
        function()
          require("telescope.builtin").find_files(require("telescope.themes").get_dropdown({
            previewer = false,
            prompt_title = "🔍 Find Files",
            layout_config = { width = 0.65, height = 0.45 },
          }))
        end,
        desc = "Find files (top dropdown)",
      },
      { "<leader>fg", "<cmd>Telescope live_grep<CR>",                 desc = "Live grep (project)" },
      { "<leader>fb", "<cmd>Telescope buffers sort_mru=true<CR>",     desc = "Buffers" },
      { "<leader>fh", "<cmd>Telescope help_tags<CR>",                 desc = "Help" },
      { "<leader>fr", "<cmd>Telescope oldfiles<CR>",                  desc = "Recent files" },
      { "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>",      desc = "Document symbols" },
      { "<leader>fw", "<cmd>Telescope grep_string<CR>",               desc = "Grep word" },
      { "<leader>fc", "<cmd>Telescope git_commits<CR>",               desc = "Git commits" },
      { "<leader>fC", "<cmd>Telescope git_bcommits<CR>",              desc = "Buffer commits" },
      { "<leader>fd", "<cmd>Telescope diagnostics<CR>",               desc = "Diagnostics" },
      { "<leader>fk", "<cmd>Telescope keymaps<CR>",                   desc = "Keymaps" },
      { "<leader>fm", "<cmd>Telescope marks<CR>",                     desc = "Marks" },
      { "<leader>fp", "<cmd>Telescope file_browser<CR>",              desc = "File browser" },
      { "<leader>fn", "<cmd>Telescope notify<CR>",                    desc = "Notifications" },
    },
    config = function()
      local telescope = require("telescope")
      local actions   = require("telescope.actions")

      telescope.setup({
        defaults = {
          prompt_prefix   = "  ",
          selection_caret = " ",
          entry_prefix    = "  ",
          border          = true,
          borderchars     = { "─","│","─","│","╭","╮","╯","╰" },
          layout_strategy = "horizontal",
          layout_config   = {
            horizontal = {
              preview_width = 0.55,
              prompt_position = "top",
            },
          },
          sorting_strategy = "ascending",
          file_ignore_patterns = { "node_modules", ".git/", "dist/", "build/" },
          mappings = {
            i = {
              ["<C-j>"]   = actions.move_selection_next,
              ["<C-k>"]   = actions.move_selection_previous,
              ["<C-v>"]   = actions.select_vertical,
              ["<C-x>"]   = actions.select_horizontal,
              ["<C-q>"]   = actions.send_to_qflist + actions.open_qflist,
              ["<Esc>"]   = actions.close,
              ["<C-u>"]   = false,
              ["<C-d>"]   = false,
            },
          },
        },
        extensions = {
          fzf = { fuzzy = true, override_generic_sorter = true, override_file_sorter = true },
          ["ui-select"] = { require("telescope.themes").get_dropdown() },
          file_browser = { hidden = true, grouped = true, hijack_netrw = false },
        },
      })

      telescope.load_extension("fzf")
      telescope.load_extension("file_browser")
      telescope.load_extension("ui-select")
      telescope.load_extension("notify")
    end,
  },
}
