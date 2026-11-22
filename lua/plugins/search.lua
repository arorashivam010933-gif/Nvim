-- ============================================================
--  plugins/search.lua — VSCode-like Project Search & Outline
-- ============================================================
return {
  -- ── grug-far: VSCode-style Global Search & Replace side-panel ────
  {
    "MagicDuck/grug-far.nvim",
    cmd = { "GrugFar" },
    keys = {
      {
        "<leader>sr",
        function()
          require("grug-far").open({ prefills = { paths = vim.fn.expand("%") } })
        end,
        desc = "Search in current file",
      },
      {
        "<leader>sR",
        function()
          require("grug-far").open()
        end,
        desc = "Project search & replace (VSCode style)",
      },
      {
        "<leader>sw",
        function()
          require("grug-far").open({ prefills = { search = vim.fn.expand("<cword>") } })
        end,
        desc = "Search word under cursor",
      },
      {
        "<C-f>",
        function()
          require("grug-far").open({ prefills = { paths = vim.fn.expand("%") } })
        end,
        desc = "Find & replace in file",
      },
    },
    opts = {
      headerMaxWidth = 80,
      transient = true,
      windowCreationCommand = "topleft vsplit",
    },
  },

  -- ── outline.nvim: Symbol & Code Structure sidebar (Top Right / Right side) ──
  {
    "hedyhli/outline.nvim",
    cmd = { "Outline", "OutlineOpen" },
    keys = {
      { "<leader>o", "<cmd>Outline<CR>", desc = "Toggle Code Outline (Right side)" },
    },
    opts = {
      outline_window = {
        position = "right",
        width = 30,
        relative_width = true,
        auto_close = false,
        auto_jump = false,
        jump_highlight_duration = 300,
        center_on_jump = true,
        show_numbers = false,
        show_relative_numbers = false,
        wrap = false,
        show_cursorline = true,
        hide_cursor = false,
        focus_on_open = true,
        winhl = "",
      },
      symbols = {
        icon_fetcher = nil,
        icon_source = "mini.icons",
      },
    },
  },
}
