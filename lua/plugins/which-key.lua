-- ~/.config/nvim/lua/plugins/which-key.lua

return {
  "folke/which-key.nvim",
  event = "VeryLazy", -- start after the UI is ready, keeps startup fast
  opts = {
    spec = {
      -- groups
      { "<leader>f", group = "Find" },
      { "<leader>c", group = "Code" },
      { "<leader>h", group = "Git hunks" },
      { "<leader>n", group = "Noice", icon = { icon = "\u{f0f3}", color = "yellow" } },
      { "gs", group = "Surround" },

      -- single keymaps: only set the icon, descriptions come from keymaps.lua
      { "<leader>|", icon = { icon = "\u{f0bd}", color = "blue" } }, -- vertical split
      { "<leader>-", icon = { icon = "\u{f0c9}", color = "blue" } }, -- horizontal split
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer local keymaps",
    },
  },
}
