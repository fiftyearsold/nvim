-- ~/.config/nvim/lua/plugins/which-key.lua

return {
  "folke/which-key.nvim",
  event = "VeryLazy", -- start after the UI is ready, keeps startup fast
  opts = {
    spec = {
      -- group names shown in the which-key popup
      { "<leader>f", group = "Find" },
      { "<leader>c", group = "Code" },
      { "<leader>h", group = "Git hunks" },
      { "gs", group = "Surround" },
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
