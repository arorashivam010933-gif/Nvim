-- ============================================================
--  plugins/colorscheme.lua — Dual Theme Setup
--  Theme 1: Catppuccin Mocha (Soft, rich dark palette)
--  Theme 2: TokyoNight Night (Pure Black #000000 OLED Dark Universe)
-- ============================================================
return {
  -- ── Theme 1: Catppuccin ──────────────────────────────────────
  {
    "catppuccin/nvim",
    name     = "catppuccin",
    priority = 1000,
    opts = {
      flavour         = "mocha",
      transparent_background = false,
      dim_inactive    = { enabled = true, shade = "dark", percentage = 0.15 },
      integrations = {
        neo_tree         = true,
        gitsigns         = true,
        telescope        = { enabled = true },
        treesitter       = true,
        cmp              = true,
        indent_blankline = { enabled = true },
        which_key        = true,
        lsp_trouble      = true,
        mason            = true,
        noice            = true,
        notify           = true,
        bufferline       = true,
      },
    },
  },

  -- ── Theme 2: TokyoNight (Pure Black OLED Dark Universe) ──────
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    opts = {
      style = "night",
      transparent = false,
      styles = {
        sidebars = "dark",
        floats   = "dark",
      },
      on_colors = function(colors)
        -- Pure black OLED universe background
        colors.bg             = "#000000"
        colors.bg_dark        = "#000000"
        colors.bg_float       = "#000000"
        colors.bg_sidebar     = "#000000"
        colors.bg_statusline  = "#000000"
        colors.bg_popup       = "#080808"
        colors.bg_highlight   = "#141414"
        colors.bg_search      = "#252525"
        colors.terminal_black = "#000000"
        -- Dark universe celestial accents
        colors.cyan           = "#7dcfff"
        colors.blue           = "#7aa2f7"
        colors.magenta        = "#bb9af7"
        colors.purple         = "#9d7cd8"
        colors.green          = "#73daca"
      end,
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)

      -- Persistence file path
      local theme_file = vim.fn.stdpath("data") .. "/selected_theme.txt"

      -- Function: Switch to Theme 1 (Catppuccin Mocha)
      local function apply_theme_one(notify)
        vim.cmd.colorscheme("catppuccin")
        vim.fn.writefile({ "themeone" }, theme_file)
        if notify ~= false then
          vim.notify("🎨 Theme 1: Catppuccin Mocha Active", vim.log.levels.INFO, { title = "Colorscheme" })
        end
      end

      -- Function: Switch to Theme 2 (Pure Black Universe)
      local function apply_theme_two(notify)
        vim.cmd.colorscheme("tokyonight")
        vim.fn.writefile({ "themetwo" }, theme_file)
        if notify ~= false then
          vim.notify("🌌 Theme 2: Pure Black Dark Universe Active (#000000)", vim.log.levels.INFO, { title = "Colorscheme" })
        end
      end

      -- User Commands
      vim.api.nvim_create_user_command("ThemeOne", function() apply_theme_one(true) end, { desc = "Switch to Theme 1 (Catppuccin Mocha)" })
      vim.api.nvim_create_user_command("ThemeTwo", function() apply_theme_two(true) end, { desc = "Switch to Theme 2 (Dark Universe Pure Black)" })
      vim.api.nvim_create_user_command("ThemeToggle", function()
        if vim.g.colors_name == "tokyonight" then
          apply_theme_one(true)
        else
          apply_theme_two(true)
        end
      end, { desc = "Toggle between Theme 1 and Theme 2" })

      -- Command-line abbreviations so both `:themeone` and `:ThemeOne` work seamlessly
      vim.cmd([[
        cnoreabbrev themeone ThemeOne
        cnoreabbrev themetwo ThemeTwo
        cnoreabbrev themetoggle ThemeToggle
        cabbrev <expr> themeone (getcmdtype() ==# ':' && getcmdline() ==# 'themeone') ? 'ThemeOne' : 'themeone'
        cabbrev <expr> themetwo (getcmdtype() ==# ':' && getcmdline() ==# 'themetwo') ? 'ThemeTwo' : 'themetwo'
        cabbrev <expr> themetoggle (getcmdtype() ==# ':' && getcmdline() ==# 'themetoggle') ? 'ThemeToggle' : 'themetoggle'
      ]])

      -- Quick keymaps
      vim.keymap.set("n", "<leader>u1", function() apply_theme_one(true) end, { desc = "Theme 1 (Catppuccin)" })
      vim.keymap.set("n", "<leader>u2", function() apply_theme_two(true) end, { desc = "Theme 2 (Pure Black Universe)" })
      vim.keymap.set("n", "<leader>ut", function()
        if vim.g.colors_name == "tokyonight" then
          apply_theme_one(true)
        else
          apply_theme_two(true)
        end
      end, { desc = "Toggle Theme 1 ↔ Theme 2" })

      -- Load previously saved theme on start (default: themeone)
      local saved = "themeone"
      if vim.fn.filereadable(theme_file) == 1 then
        local lines = vim.fn.readfile(theme_file)
        if #lines > 0 and lines[1] == "themetwo" then
          saved = "themetwo"
        end
      end

      if saved == "themetwo" then
        apply_theme_two(false)
      else
        apply_theme_one(false)
      end
    end,
  },
}
