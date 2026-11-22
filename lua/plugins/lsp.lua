-- ============================================================
--  plugins/lsp.lua — LSP + Mason (auto-install servers) + diagnostics
-- ============================================================
return {
  -- Mason: GUI installer for LSPs, formatters, linters
  {
    "williamboman/mason.nvim",
    cmd  = "Mason",
    opts = { ui = { border = "rounded", icons = { package_installed = "✓", package_pending = "➜", package_uninstalled = "✗" } } },
  },

  -- Bridge mason ↔ lspconfig
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "lua_ls", "ts_ls", "pyright", "rust_analyzer",
        "html", "cssls", "jsonls", "yamlls", "bashls",
        "gopls", "clangd", "tailwindcss",
      },
      automatic_installation = true,
    },
  },

  -- Core LSP config
  {
    "neovim/nvim-lspconfig",
    event        = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
      { "folke/neodev.nvim", opts = {} }, -- Neovim Lua API types
    },
    config = function()
      local lspconfig    = require("lspconfig")
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Diagnostic UI
      vim.diagnostic.config({
        virtual_text   = { prefix = "●", source = "if_many" },
        signs          = true,
        update_in_insert = false,
        severity_sort  = true,
        float          = { border = "rounded", source = "always" },
      })

      -- Diagnostic signs in gutter
      local signs = { Error = " ", Warn = " ", Hint = "󰌵 ", Info = " " }
      for type, icon in pairs(signs) do
        local hl = "DiagnosticSign" .. type
        vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
      end

      -- Per-buffer keymaps when LSP attaches
      local on_attach = function(_, bufnr)
        local map = function(keys, func, desc)
          vim.keymap.set("n", keys, func, { buffer = bufnr, desc = "LSP: " .. desc })
        end
        local tb = require("telescope.builtin")
        map("gd",  tb.lsp_definitions,      "Go to definition")
        map("gD",  vim.lsp.buf.declaration, "Go to declaration")
        map("gr",  tb.lsp_references,       "Go to references")
        map("gI",  tb.lsp_implementations,  "Go to implementation")
        map("gt",  tb.lsp_type_definitions, "Go to type definition")
        map("K",   vim.lsp.buf.hover,       "Hover docs")
        map("<C-k>", vim.lsp.buf.signature_help, "Signature help")
        map("<leader>rn", vim.lsp.buf.rename,       "Rename")
        map("<leader>ca", vim.lsp.buf.code_action,  "Code action")
        map("<leader>fm", function()
          vim.lsp.buf.format({ async = true })
        end, "Format buffer")
      end

      -- Setup each server
      local servers = {
        lua_ls     = { settings = { Lua = { workspace = { checkThirdParty = false }, telemetry = { enable = false } } } },
        ts_ls      = {},
        pyright    = {},
        rust_analyzer = {},
        gopls      = {},
        clangd     = {},
        html       = {},
        cssls      = {},
        jsonls     = {},
        yamlls     = {},
        bashls     = {},
        tailwindcss = {},
      }

      for server, config in pairs(servers) do
        config.on_attach    = on_attach
        config.capabilities = capabilities
        if vim.lsp.config and vim.lsp.enable then
          vim.lsp.config[server] = config
          vim.lsp.enable(server)
        else
          lspconfig[server].setup(config)
        end
      end
    end,
  },

  -- Prettier LSP hover / signature windows
  {
    "nvimdev/lspsaga.nvim",
    event = "LspAttach",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    keys = {
      { "gh",          "<cmd>Lspsaga finder<CR>",             desc = "LSP Finder" },
      { "<leader>ca",  "<cmd>Lspsaga code_action<CR>",        desc = "Code action (saga)" },
      { "<leader>rn",  "<cmd>Lspsaga rename<CR>",             desc = "Rename (saga)" },
      { "<leader>pd",  "<cmd>Lspsaga peek_definition<CR>",    desc = "Peek definition" },
      { "<leader>pt",  "<cmd>Lspsaga peek_type_definition<CR>", desc = "Peek type" },
      { "K",           "<cmd>Lspsaga hover_doc<CR>",          desc = "Hover doc (saga)" },
      { "<leader>o",   "<cmd>Lspsaga outline<CR>",            desc = "Code outline" },
    },
    opts = {
      ui = { border = "rounded", code_action = "💡" },
      lightbulb = { enable = true, sign = true, virtual_text = true },
      symbol_in_winbar = { enable = true }, -- breadcrumbs in winbar
    },
  },
}
