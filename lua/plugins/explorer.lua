-- ============================================================
--  plugins/explorer.lua — neo-tree (VSCode-style sidebar)
-- ============================================================
return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch       = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- colored file icons (requires Nerd Font)
      "MunifTanjim/nui.nvim",
    },
    opts = {
      close_if_last_window = true,   -- auto-close when it's the last window
      popup_border_style   = "rounded",
      enable_git_status    = true,
      enable_diagnostics   = true,

      window = {
        position = "left",
        width    = 35,
        mappings = {
          ["<space>"] = "none",      -- don't conflict with leader
          ["l"]       = "open",
          ["h"]       = "close_node",
          ["v"]       = "open_vsplit",
          ["s"]       = "open_split",
          ["t"]       = "open_tabnew",
          ["<cr>"]    = "open",
          ["P"]       = { "toggle_preview", config = { use_float = true } },
          ["z"]       = "close_all_nodes",
          ["Z"]       = "expand_all_nodes",
          ["a"]       = { "add", config = { show_path = "relative" } },
          ["d"]       = "delete",
          ["r"]       = "rename",
          ["y"]       = "copy_to_clipboard",
          ["x"]       = "cut_to_clipboard",
          ["p"]       = "paste_from_clipboard",
          ["c"]       = "copy",
          ["m"]       = "move",
          ["q"]       = "close_window",
          ["R"]       = "refresh",
          ["?"]       = "show_help",
        },
      },

      filesystem = {
        filtered_items = {
          visible        = false,
          hide_dotfiles  = false,  -- show dotfiles
          hide_gitignored = true,
          hide_by_name   = { "node_modules", ".git" },
        },
        follow_current_file = { enabled = true }, -- auto-reveal current file
        use_libuv_file_watcher = true,            -- auto-refresh on disk changes
        hijack_netrw_behavior = "open_current",
      },

      git_status = {
        window = {
          position = "float",
          mappings = {
            ["A"]  = "git_add_all",
            ["ga"] = "git_add_file",
            ["gr"] = "git_revert_file",
            ["gc"] = "git_commit",
            ["gp"] = "git_push",
            ["gg"] = "git_commit_and_push",
          },
        },
      },

      -- Git status coloring in the tree
      default_component_configs = {
        icon = {
          folder_closed = "",
          folder_open   = "",
          folder_empty  = "",
        },
        git_status = {
          symbols = {
            added     = "✚",
            modified  = "",
            deleted   = "✖",
            renamed   = "󰁕",
            untracked = "",
            ignored   = "",
            unstaged  = "󰄱",
            staged    = "",
            conflict  = "",
          },
        },
        diagnostics = {
          symbols = {
            hint  = "󰌵",
            info  = "",
            warn  = "",
            error = "",
          },
        },
      },
    },
  },
}
