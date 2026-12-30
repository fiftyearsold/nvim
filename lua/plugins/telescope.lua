return {
  "nvim-telescope/telescope.nvim",
  version = "*", -- latest stable tag; the 0.1.x branch breaks with nvim-treesitter main
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = "Telescope", -- also lazy-load when the command is used directly
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Open buffers" },
    { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
  },
  opts = {},
}
