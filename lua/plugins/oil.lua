-- ~/.config/nvim/lua/plugins/oil.lua

return {
  "stevearc/oil.nvim",
  lazy = false, -- recommended by the author: lazy loading can break opening a directory directly
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- file icons, already installed
  keys = {
    { "-", "<cmd>Oil<cr>", desc = "Open parent directory" },
  },
  opts = {
    default_file_explorer = true, -- replace netrw, so `nvim .` opens oil
    columns = { "icon" }, -- minimal: only icon and name
    delete_to_trash = false, -- true requires trash-cli to be installed
    skip_confirm_for_simple_edits = true, -- no confirmation for simple renames or creates
    view_options = {
      show_hidden = true, -- show dotfiles
    },
  },
}
