-- ============================================================
--  plugins/harpoon.lua — ThePrimeagen's Harpoon 2 (Instant Teleport)
-- ============================================================
return {
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      {
        "<leader>ha",
        function()
          require("harpoon"):list():add()
          vim.notify("📌 Harpoon: File added", vim.log.levels.INFO)
        end,
        desc = "Harpoon: Add file",
      },
      {
        "<leader>hh",
        function()
          local harpoon = require("harpoon")
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end,
        desc = "Harpoon: Menu",
      },
      -- Direct 1-keystroke jump to pinned files
      { "<leader>1", function() require("harpoon"):list():select(1) end, desc = "Harpoon file 1" },
      { "<leader>2", function() require("harpoon"):list():select(2) end, desc = "Harpoon file 2" },
      { "<leader>3", function() require("harpoon"):list():select(3) end, desc = "Harpoon file 3" },
      { "<leader>4", function() require("harpoon"):list():select(4) end, desc = "Harpoon file 4" },
      -- Also mapped with h prefix
      { "<leader>h1", function() require("harpoon"):list():select(1) end, desc = "Harpoon file 1" },
      { "<leader>h2", function() require("harpoon"):list():select(2) end, desc = "Harpoon file 2" },
      { "<leader>h3", function() require("harpoon"):list():select(3) end, desc = "Harpoon file 3" },
      { "<leader>h4", function() require("harpoon"):list():select(4) end, desc = "Harpoon file 4" },
      -- Cycle through harpoon list
      { "<leader>hn", function() require("harpoon"):list():next() end, desc = "Harpoon next" },
      { "<leader>hp", function() require("harpoon"):list():prev() end, desc = "Harpoon prev" },
    },
    opts = {},
  },
}
