-- ============================================================
--  plugins/ui.lua — statusline, bufferline, indent guides, notifications, etc.
-- ============================================================
return {
  -- ── Lualine: beautiful status bar ────────────────────────────
  {
    "nvim-lualine/lualine.nvim",
    dependencies = "nvim-tree/nvim-web-devicons",
    event = "VeryLazy",
    opts = {
      options = {
        theme                = "auto",
        globalstatus         = true,
        disabled_filetypes   = { statusline = { "neo-tree" } },
        component_separators = { left = "", right = "" },
        section_separators   = { left = "", right = "" },
      },
      sections = {
        lualine_a = { { "mode", icon = "" } },
        lualine_b = {
          { "branch", icon = "" },
          {
            "diff",
            symbols = { added = " ", modified = " ", removed = " " },
            colored = true,
          },
        },
        lualine_c = {
          { "filename", path = 1 },     -- relative path
          {
            "diagnostics",
            symbols = { error = " ", warn = " ", info = " ", hint = " " },
          },
        },
        lualine_x = {
          { "encoding" },
          { "fileformat" },
          { "filetype", icon_only = false },
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },

  -- ── Bufferline: VSCode-style tabs ────────────────────────────
  {
    "akinsho/bufferline.nvim",
    version      = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    event        = "VeryLazy",
    keys = {
      { "<leader>bp", "<cmd>BufferLineTogglePin<CR>",             desc = "Pin buffer" },
      { "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<CR>",  desc = "Delete non-pinned" },
      { "<leader>bo", "<cmd>BufferLineCloseOthers<CR>",           desc = "Close others" },
      { "<leader>bL", "<cmd>BufferLineCloseLeft<CR>",             desc = "Close to left" },
      { "<leader>bR", "<cmd>BufferLineCloseRight<CR>",            desc = "Close to right" },
      { "[b",         "<cmd>BufferLineCyclePrev<CR>",             desc = "Prev buffer" },
      { "]b",         "<cmd>BufferLineCycleNext<CR>",             desc = "Next buffer" },
    },
    opts = {
      options = {
        close_command      = "bd! %d",
        diagnostics        = "nvim_lsp",
        diagnostics_indicator = function(_, _, diag)
          local icons = { error = " ", warning = " " }
          return (diag.error and icons.error .. diag.error or "")
              .. (diag.warning and icons.warning .. diag.warning or "")
        end,
        offsets = {
          { filetype = "neo-tree", text = "File Explorer", highlight = "Directory", text_align = "left" },
        },
        separator_style = "slant",
        show_buffer_close_icons = true,
        show_close_icon         = false,
      },
    },
  },

  -- ── Indent-blankline: rainbow indent guides ───────────────────
  {
    "lukas-reineke/indent-blankline.nvim",
    main  = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts  = {
      indent   = { char = "│", tab_char = "│" },
      scope    = { enabled = true, show_start = true },
      exclude  = { filetypes = { "help", "neo-tree", "lazy", "mason" } },
    },
  },

  -- ── Noice: fancy cmdline / messages / popups ─────────────────
  {
    "folke/noice.nvim",
    event        = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
    opts = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"]   = true,
        },
        progress = { enabled = true },
        signature = { enabled = true },
      },
      routes = {
        { filter = { event = "msg_show", any = { { find = "%d+L, %d+B" }, { find = "; after #%d+" }, { find = "; before #%d+" } } }, view = "mini" },
        { filter = { any = { { find = "deprecated" }, { find = "lspconfig" } } }, opts = { skip = true } },
      },
      presets = {
        bottom_search        = true,   -- classic search bar at bottom
        command_palette      = true,   -- cmdline in center popup
        long_message_to_split = true,
        inc_rename           = false,
        lsp_doc_border       = true,
      },
    },
  },

  -- ── Notify: toast notifications ──────────────────────────────
  {
    "rcarriga/nvim-notify",
    opts = {
      timeout  = 3000,
      max_height = function() return math.floor(vim.o.lines * 0.75) end,
      max_width  = function() return math.floor(vim.o.columns * 0.75) end,
      render   = "wrapped-compact",
      stages   = "fade_in_slide_out",
    },
    init = function()
      vim.notify = require("notify")
    end,
  },

  -- ── Dashboard (startup screen) ───────────────────────────────
  {
    "nvimdev/dashboard-nvim",
    event        = "VimEnter",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {
      theme = "doom",
      config = {
        header = {
          "",
          "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗  ",
          "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║  ",
          "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║  ",
          "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║  ",
          "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║  ",
          "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝  ",
          "",
        },
        center = {
          { action = "Telescope find_files",   desc = "  Find File",        key = "f" },
          { action = "ene | startinsert",       desc = "  New File",         key = "n" },
          { action = "Telescope oldfiles",      desc = "  Recent Files",     key = "r" },
          { action = "Telescope live_grep",     desc = "  Find Text",        key = "g" },
          { action = "Lazy",                    desc = "  Lazy Plugins",     key = "l" },
          { action = "Mason",                   desc = "  Mason LSP",        key = "m" },
          { action = "qa",                      desc = "  Quit",             key = "q" },
        },
        footer = function()
          local stats = require("lazy").stats()
          return { "⚡ " .. stats.loaded .. "/" .. stats.count .. " plugins loaded" }
        end,
      },
    },
  },

  -- ── Which-key: popup showing available keybindings ───────────
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      win    = { border = "rounded" },
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)
      -- Group labels
      wk.add({
        { "<leader>g",  group = "Git" },
        { "<leader>h",  group = "Git Hunks / Harpoon" },
        { "<leader>f",  group = "Find / Telescope" },
        { "<leader>l",  group = "LSP" },
        { "<leader>b",  group = "Buffers" },
        { "<leader>e",  group = "Explorer" },
        { "<leader>s",  group = "Search / Replace" },
        { "<leader>t",  group = "Toggle / Term" },
        { "<leader>u",  group = "Themes / UI" },
        { "<leader>d",  group = "Debug (DAP)" },
        { "<leader>r",  group = "Run / Tests" },
        { "<leader>S",  group = "Session (Persistence)" },
      })
    end,
  },

  -- ── Trouble: pretty diagnostics panel ────────────────────────
  {
    "folke/trouble.nvim",
    dependencies = "nvim-tree/nvim-web-devicons",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>",           desc = "Diagnostics (Trouble)" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Buffer diagnostics" },
      { "<leader>xs", "<cmd>Trouble symbols toggle<CR>",               desc = "Symbols (Trouble)" },
      { "<leader>xL", "<cmd>Trouble loclist toggle<CR>",               desc = "Location list" },
      { "<leader>xQ", "<cmd>Trouble qflist toggle<CR>",                desc = "Quickfix list" },
    },
    opts = { use_diagnostic_signs = true },
  },

  -- ── Zen mode: distraction-free focus ─────────────────────────
  {
    "folke/zen-mode.nvim",
    keys = { { "<leader>z", "<cmd>ZenMode<CR>", desc = "Zen Mode" } },
    opts = {
      window = { width = 100 },
      plugins = { gitsigns = { enabled = true } },
    },
  },
}
