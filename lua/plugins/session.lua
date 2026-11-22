-- ============================================================
--  plugins/session.lua — persistence.nvim (Auto-Save & Restore Sessions)
-- ============================================================
return {
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts = {},
    keys = {
      {
        "<leader>Ss",
        function()
          require("persistence").load()
        end,
        desc = "Session: Restore directory session",
      },
      {
        "<leader>Sl",
        function()
          require("persistence").load({ last = true })
        end,
        desc = "Session: Restore last session",
      },
      {
        "<leader>Sd",
        function()
          require("persistence").stop()
        end,
        desc = "Session: Don't save current session",
      },
    },
  },

  -- ── Undotree: Visual infinite undo history ────────────────────
  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
    keys = {
      { "<leader>U", "<cmd>UndotreeToggle<CR>", desc = "Toggle UndoTree" },
    },
  },
}
