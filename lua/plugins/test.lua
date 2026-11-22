-- ============================================================
--  plugins/test.lua — Neotest (Interactive Test Runner)
-- ============================================================
return {
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-neotest/neotest-go",
      "nvim-neotest/neotest-python",
    },
    keys = {
      {
        "<leader>rt",
        function()
          require("neotest").run.run()
        end,
        desc = "Test: Run nearest",
      },
      {
        "<leader>rf",
        function()
          require("neotest").run.run(vim.fn.expand("%"))
        end,
        desc = "Test: Run file",
      },
      {
        "<leader>rs",
        function()
          require("neotest").summary.toggle()
        end,
        desc = "Test: Toggle summary",
      },
      {
        "<leader>ro",
        function()
          require("neotest").output.open({ enter = true, auto_close = true })
        end,
        desc = "Test: Output popup",
      },
      {
        "<leader>rS",
        function()
          require("neotest").run.stop()
        end,
        desc = "Test: Stop running",
      },
      {
        "<leader>rd",
        function()
          require("neotest").run.run({ strategy = "dap" })
        end,
        desc = "Test: Debug nearest test",
      },
    },
    config = function()
      require("neotest").setup({
        adapters = {
          require("neotest-go")({
            experimental = { test_table = true },
            args = { "-count=1", "-timeout=60s" },
          }),
          require("neotest-python")({
            dap = { justMyCode = false },
          }),
        },
        status = { virtual_text = true },
        output = { open_on_run = false },
        quickfix = { open = false },
      })
    end,
  },
}
