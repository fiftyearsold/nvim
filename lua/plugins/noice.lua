-- ~/.config/nvim/lua/plugins/noice.lua

return {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = { "MunifTanjim/nui.nvim" }, -- UI component library used by noice
  opts = {
    cmdline = {
      view = "cmdline_popup", -- floating command line in the center of the screen
    },
    presets = {
      command_palette = true, -- put the completion menu right under the cmdline popup
      long_message_to_split = true, -- send long messages to a split instead of "Press ENTER"
      lsp_doc_border = true, -- rounded border for hover and signature windows
    },
    -- keep it minimal: leave LSP hover, signature and progress to Neovim itself
    lsp = {
      progress = { enabled = false },
      hover = { enabled = false },
      signature = { enabled = false },
    },
  },
  keys = {
    { "<leader>nh", "<cmd>Noice history<cr>", desc = "Message history" },
    { "<leader>nd", "<cmd>Noice dismiss<cr>", desc = "Dismiss messages" },
  },
}
