-- ============================================================
--  plugins/git.lua — gitsigns + fugitive + diffview + blame
-- ============================================================
return {
  -- ── Gitsigns: inline git diff decorations (like VSCode gutter) ──
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
        untracked    = { text = "▎" },
      },
      signs_staged = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
      },
      signs_staged_enable = true,   -- show STAGED changes differently from unstaged
      numhl = true,                  -- also highlight the line number
      linehl = false,
      word_diff = false,
      current_line_blame = true,     -- inline blame (like GitLens)
      current_line_blame_opts = {
        virt_text         = true,
        virt_text_pos     = "eol",   -- end of line
        delay             = 400,
        ignore_whitespace = false,
      },
      current_line_blame_formatter = " <author>, <author_time:%Y-%m-%d> • <summary>",
      preview_config = { border = "rounded" },

      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local map = function(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
        end

        -- Navigate hunks
        map("n", "]h", function()
          if vim.wo.diff then return "]h" end
          vim.schedule(function() gs.next_hunk() end)
          return "<Ignore>"
        end, "Next hunk")

        map("n", "[h", function()
          if vim.wo.diff then return "[h" end
          vim.schedule(function() gs.prev_hunk() end)
          return "<Ignore>"
        end, "Prev hunk")

        -- Stage / reset
        map({ "n", "v" }, "<leader>hs", ":Gitsigns stage_hunk<CR>",        "Stage hunk")
        map({ "n", "v" }, "<leader>hr", ":Gitsigns reset_hunk<CR>",        "Reset hunk")
        map("n",          "<leader>hS", gs.stage_buffer,                    "Stage buffer")
        map("n",          "<leader>hR", gs.reset_buffer,                    "Reset buffer")
        map("n",          "<leader>hu", gs.undo_stage_hunk,                 "Undo stage hunk")

        -- Preview / diff
        map("n", "<leader>hp", gs.preview_hunk,                             "Preview hunk")
        map("n", "<leader>hd", gs.diffthis,                                 "Diff this")
        map("n", "<leader>hD", function() gs.diffthis("~") end,             "Diff this ~")
        map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line (full)")
        map("n", "<leader>tb", gs.toggle_current_line_blame,                "Toggle inline blame")
        map("n", "<leader>tw", gs.toggle_word_diff,                         "Toggle word diff")

        -- Text object: select hunk
        map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>",          "Select hunk")
      end,
    },
  },

  -- ── Fugitive: full git integration inside nvim ───────────────
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "GBrowse", "Gread", "Gwrite", "Gdiffsplit" },
    keys = {
      { "<leader>gs", "<cmd>Git<CR>",           desc = "Git status" },
      { "<leader>gP", "<cmd>Git push<CR>",      desc = "Git push" },
      { "<leader>gp", "<cmd>Git pull<CR>",      desc = "Git pull" },
      { "<leader>gl", "<cmd>Git log --oneline<CR>", desc = "Git log" },
    },
  },

  -- ── Diffview: beautiful multi-file diff + file history ───────
  {
    "sindrets/diffview.nvim",
    dependencies = "nvim-lua/plenary.nvim",
    cmd  = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    opts = {
      enhanced_diff_hl = true,
      view = {
        default = { layout = "diff2_horizontal" },
        merge_tool = { layout = "diff3_horizontal", disable_diagnostics = true },
      },
      file_panel = { win_config = { width = 35 } },
    },
  },

  -- ── Git-blame: full-file blame view (toggle with <leader>gb) ─
  {
    "f-person/git-blame.nvim",
    event = "BufReadPre",
    keys  = { { "<leader>gb", "<cmd>GitBlameToggle<CR>", desc = "Toggle git blame" } },
    opts  = {
      enabled              = false, -- don't enable on start (use gitsigns inline blame instead)
      date_format          = "%Y-%m-%d",
      message_template     = " <author> • <date> • <summary>",
      highlight_group      = "Comment",
      virtual_text_column  = 1,
      display_virtual_text = 1,
    },
  },
}
