-- ~/.config/nvim/lua/plugins/oil.lua

return {
  "stevearc/oil.nvim",
  lazy = false, -- recommended by the author: lazy loading can break opening a directory directly
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "-", "<cmd>Oil<cr>", desc = "Open parent directory" },
  },
  opts = {
    default_file_explorer = true,
    columns = { "icon" },
    delete_to_trash = false,
    skip_confirm_for_simple_edits = true,
    view_options = {
      show_hidden = true,
    },
    keymaps = {
      -- free Ctrl+h/l for window navigation
      ["<C-h>"] = false,
      ["<C-l>"] = false,
    },
  },
}
