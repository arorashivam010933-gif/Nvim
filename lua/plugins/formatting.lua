-- ============================================================
--  plugins/formatting.lua — conform.nvim (auto-format on save)
-- ============================================================
return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd   = { "ConformInfo" },
    keys  = {
      { "<leader>cf", function() require("conform").format({ async = true, lsp_fallback = true }) end, desc = "Format buffer" },
    },
    opts = {
      formatters_by_ft = {
        lua        = { "stylua" },
        python     = { "isort", "black" },
        javascript = { "prettierd", "prettier" },
        typescript = { "prettierd", "prettier" },
        javascriptreact = { "prettierd", "prettier" },
        typescriptreact = { "prettierd", "prettier" },
        json       = { "prettierd", "prettier" },
        yaml       = { "prettierd", "prettier" },
        markdown   = { "prettierd", "prettier" },
        html       = { "prettierd", "prettier" },
        css        = { "prettierd", "prettier" },
        sh         = { "shfmt" },
        go         = { "gofmt" },
        rust       = { "rustfmt" },
      },
      format_on_save = {
        timeout_ms   = 1000,
        lsp_fallback = true,
      },
    },
  },

  -- Linting
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPost", "BufWritePost", "BufNewFile" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        javascript = { "eslint_d" },
        typescript = { "eslint_d" },
        python     = { "pylint" },
        lua        = { "luacheck" },
      }
      vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
        callback = function() lint.try_lint() end,
      })
    end,
  },
}
