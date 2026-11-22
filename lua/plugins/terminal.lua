-- ============================================================
--  plugins/terminal.lua — toggleterm (floating / split terminal)
-- ============================================================
return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { "<leader>tt", "<cmd>ToggleTerm direction=float<CR>",      desc = "Float terminal" },
      { "<leader>th", "<cmd>ToggleTerm direction=horizontal<CR>", desc = "Horizontal terminal" },
      { "<leader>tv", "<cmd>ToggleTerm direction=vertical<CR>",   desc = "Vertical terminal" },
      { "<C-\\>",     "<cmd>ToggleTerm<CR>",                      desc = "Toggle terminal", mode = { "n", "t" } },
    },
    opts = {
      size = function(term)
        if term.direction == "horizontal" then return 15
        elseif term.direction == "vertical" then return math.floor(vim.o.columns * 0.4)
        end
      end,
      open_mapping    = [[<C-\>]],
      direction       = "float",
      float_opts      = { border = "curved", winblend = 3 },
      shade_terminals = true,
      shading_factor  = 2,
    },
    config = function(_, opts)
      require("toggleterm").setup(opts)

      -- lazygit in a floating terminal
      local Terminal = require("toggleterm.terminal").Terminal
      local lazygit  = Terminal:new({ cmd = "lazygit", hidden = true, direction = "float" })
      vim.keymap.set("n", "<leader>gg", function() lazygit:toggle() end, { desc = "Lazygit" })
    end,
  },
}
