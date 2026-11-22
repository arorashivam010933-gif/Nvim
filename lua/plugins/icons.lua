-- ============================================================
--  plugins/icons.lua
--  Closest Neovim equivalent to Antigravity's "Flow Icons (flow-deep)"
--  Strategy:
--    • mini.icons  → modern flat icon engine (replaces nvim-web-devicons internally)
--    • nvim-web-devicons → kept as compat shim (many plugins call it directly)
--    • Custom palette tweak → maps icon colors to Catppuccin Mocha tones
--      matching the duotone dark style of Flow Deep
-- ============================================================
return {
  -- ── mini.icons: flat, modern icon provider ───────────────────
  {
    "echasnovski/mini.icons",
    version = false,
    lazy    = false,         -- must load early so other plugins pick it up
    priority = 900,
    opts = {
      -- Style: "glyph" = Nerd Font glyph  |  "ascii" = fallback
      style = "glyph",

      -- File extension overrides (flat / minimal — closest to Flow's duotone look)
      extension = {
        lua    = { glyph = "󰢱", hl = "MiniIconsAzure"  },
        js     = { glyph = "", hl = "MiniIconsYellow" },
        ts     = { glyph = "󰛦", hl = "MiniIconsAzure"  },
        tsx    = { glyph = "", hl = "MiniIconsAzure"  },
        jsx    = { glyph = "", hl = "MiniIconsYellow" },
        py     = { glyph = "󰌠", hl = "MiniIconsYellow" },
        rs     = { glyph = "", hl = "MiniIconsOrange" },
        go     = { glyph = "󰟓", hl = "MiniIconsAzure"  },
        c      = { glyph = "", hl = "MiniIconsAzure"  },
        cpp    = { glyph = "", hl = "MiniIconsAzure"  },
        html   = { glyph = "", hl = "MiniIconsOrange" },
        css    = { glyph = "", hl = "MiniIconsAzure"  },
        scss   = { glyph = "", hl = "MiniIconsPurple" },
        json   = { glyph = "", hl = "MiniIconsYellow" },
        yaml   = { glyph = "", hl = "MiniIconsPurple" },
        toml   = { glyph = "", hl = "MiniIconsOrange" },
        md     = { glyph = "", hl = "MiniIconsAzure"  },
        sh     = { glyph = "", hl = "MiniIconsGrey"   },
        zsh    = { glyph = "", hl = "MiniIconsGrey"   },
        vim    = { glyph = "", hl = "MiniIconsGreen"  },
        docker = { glyph = "󰡨", hl = "MiniIconsAzure"  },
        sql    = { glyph = "", hl = "MiniIconsAzure"  },
        svelte = { glyph = "", hl = "MiniIconsOrange" },
        vue    = { glyph = "󰡄", hl = "MiniIconsGreen"  },
        env    = { glyph = "", hl = "MiniIconsYellow" },
        lock   = { glyph = "󰌾", hl = "MiniIconsGrey"   },
        log    = { glyph = "󰌱", hl = "MiniIconsGrey"   },
        png    = { glyph = "󰸭", hl = "MiniIconsPurple" },
        jpg    = { glyph = "󰸭", hl = "MiniIconsPurple" },
        svg    = { glyph = "󰜡", hl = "MiniIconsYellow" },
        pdf    = { glyph = "", hl = "MiniIconsRed"    },
      },

      -- Special file names
      file = {
        [".gitignore"]      = { glyph = "󰊢", hl = "MiniIconsOrange" },
        [".gitattributes"]  = { glyph = "󰊢", hl = "MiniIconsOrange" },
        ["Makefile"]        = { glyph = "", hl = "MiniIconsGrey"   },
        ["Dockerfile"]      = { glyph = "󰡨", hl = "MiniIconsAzure"  },
        ["package.json"]    = { glyph = "", hl = "MiniIconsGreen"  },
        ["package-lock.json"] = { glyph = "", hl = "MiniIconsRed"   },
        ["tsconfig.json"]   = { glyph = "", hl = "MiniIconsAzure"  },
        ["README.md"]       = { glyph = "", hl = "MiniIconsAzure"  },
        [".env"]            = { glyph = "", hl = "MiniIconsYellow" },
        [".env.local"]      = { glyph = "", hl = "MiniIconsYellow" },
        ["init.lua"]        = { glyph = "", hl = "MiniIconsGreen"  },
      },

      -- Directory icons — flat folder style like Flow Icons
      directory = {
        [".git"]        = { glyph = "", hl = "MiniIconsOrange" },
        ["node_modules"] = { glyph = "", hl = "MiniIconsGreen" },
        ["src"]         = { glyph = "", hl = "MiniIconsAzure"  },
        ["dist"]        = { glyph = "", hl = "MiniIconsYellow" },
        ["build"]       = { glyph = "", hl = "MiniIconsOrange" },
        ["docs"]        = { glyph = "", hl = "MiniIconsAzure"  },
        ["test"]        = { glyph = "󰙨", hl = "MiniIconsGreen"  },
        ["tests"]       = { glyph = "󰙨", hl = "MiniIconsGreen"  },
        ["public"]      = { glyph = "", hl = "MiniIconsGreen"  },
        ["assets"]      = { glyph = "", hl = "MiniIconsPurple" },
        ["components"]  = { glyph = "", hl = "MiniIconsAzure"  },
        ["pages"]       = { glyph = "", hl = "MiniIconsPurple" },
        ["api"]         = { glyph = "", hl = "MiniIconsOrange" },
        ["hooks"]       = { glyph = "", hl = "MiniIconsPurple" },
        ["utils"]       = { glyph = "󱁤", hl = "MiniIconsYellow" },
        ["styles"]      = { glyph = "", hl = "MiniIconsAzure"  },
        ["config"]      = { glyph = "", hl = "MiniIconsGrey"   },
        ["scripts"]     = { glyph = "", hl = "MiniIconsGrey"   },
      },
    },
    config = function(_, opts)
      require("mini.icons").setup(opts)
      -- Make mini.icons the default provider so nvim-web-devicons calls
      -- are transparently forwarded to mini.icons
      require("mini.icons").mock_nvim_web_devicons()
    end,
  },

  -- ── nvim-web-devicons: kept as compat shim ───────────────────
  -- (mini.icons mocks its API — plugins that require() it still work)
  {
    "nvim-tree/nvim-web-devicons",
    lazy = true,  -- loaded on demand by other plugins
  },
}
