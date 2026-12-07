--~/.config/nvim/lua/plugins/lualine.lua

return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- file icons, needs a Nerd Font
  opts = {
    options = {
      theme = "dracula",
      globalstatus = true, -- one statusline for all windows
      component_separators = { left = "", right = "" }, -- no separators between components
      section_separators = { left = "", right = "" }, -- no separators between sections
    },
    sections = {
      lualine_a = { "mode" },
      lualine_b = { "branch" },
      lualine_c = {
        { "filename", symbols = { modified = "●" } }, -- show a dot when the file is modified
      },
      lualine_x = { "diagnostics" }, -- only shows when there are errors or warnings
      lualine_y = {},
      lualine_z = { "location" },
    },
  },
}
