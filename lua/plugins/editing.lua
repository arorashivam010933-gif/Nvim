-- ============================================================
--  plugins/editing.lua — autopairs, comments, surround, leap, etc.
-- ============================================================
return {
  -- Auto-close brackets/quotes
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts  = {
      check_ts = true,     -- treesitter integration
      ts_config = { lua = { "string" }, javascript = { "template_string" } },
      fast_wrap = { map = "<M-e>", chars = { "{", "[", "(", '"', "'" }, pattern = "[%'%\"%)%>%]%)%}%,]" },
    },
    config = function(_, opts)
      local ap    = require("nvim-autopairs")
      local cmp_ap = require("nvim-autopairs.completion.cmp")
      ap.setup(opts)
      require("cmp").event:on("confirm_done", cmp_ap.on_confirm_done())
    end,
  },

  -- Comment with gc / gcc
  {
    "numToStr/Comment.nvim",
    event = "BufReadPost",
    opts  = { opleader = { line = "gc", block = "gb" } },
  },

  -- Surround: ys, ds, cs motions (like vim-surround)
  {
    "kylechui/nvim-surround",
    version = "*",
    event   = "BufReadPost",
    opts    = {},
  },

  -- Leap: lightning-fast 2-char motions (like EasyMotion on steroids)
  {
    "ggandor/leap.nvim",
    keys = {
      { "s",  mode = { "n", "x", "o" }, desc = "Leap forward" },
      { "S",  mode = { "n", "x", "o" }, desc = "Leap backward" },
    },
    config = function() require("leap").add_default_mappings() end,
  },

  -- Multiple cursors for quick multi-edit
  {
    "mg979/vim-visual-multi",
    keys = { "<C-n>", "<C-Down>", "<C-Up>" },
  },

  -- Better f/t with highlight
  {
    "unblevable/quick-scope",
    event = "BufReadPost",
    init  = function()
      vim.g.qs_highlight_on_keys = { "f", "F", "t", "T" }
    end,
  },

  -- Auto detect indent
  {
    "nmac427/guess-indent.nvim",
    event = "BufReadPre",
    opts  = {},
  },

  -- Rainbow delimiters (colored brackets)
  {
    "HiPhish/rainbow-delimiters.nvim",
    event = "BufReadPost",
    config = function()
      require("rainbow-delimiters.setup").setup({
        strategy = { [""] = require("rainbow-delimiters").strategy["global"] },
        query    = { [""] = "rainbow-delimiters", lua = "rainbow-blocks" },
        highlight = {
          "RainbowDelimiterRed",
          "RainbowDelimiterYellow",
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
          "RainbowDelimiterGreen",
          "RainbowDelimiterViolet",
          "RainbowDelimiterCyan",
        },
      })
    end,
  },

  -- Todo comments: highlight TODO FIXME HACK NOTE BUG
  {
    "folke/todo-comments.nvim",
    event        = "BufReadPost",
    dependencies = "nvim-lua/plenary.nvim",
    keys = {
      { "]t", function() require("todo-comments").jump_next() end, desc = "Next todo" },
      { "[t", function() require("todo-comments").jump_prev() end, desc = "Prev todo" },
      { "<leader>ft", "<cmd>TodoTelescope<CR>", desc = "Find TODOs" },
    },
    opts = {},
  },

  -- Markdown preview
  {
    "iamcco/markdown-preview.nvim",
    cmd   = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = "cd app && yarn install",
    ft    = { "markdown" },
    init  = function() vim.g.mkdp_filetypes = { "markdown" } end,
    keys  = { { "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", desc = "Markdown preview" } },
  },
}
