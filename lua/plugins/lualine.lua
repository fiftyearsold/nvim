-- ~/.config/nvim/lua/plugins/lualine.lua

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
      lualine_y = {
        {
          function()
            local cur = vim.fn.line(".")
            local total = vim.fn.line("$")
            return string.format("%d%%%%", math.floor(cur / total * 100)) -- cursor position as a percentage (%%%% renders a literal %)
          end,
          color = { fg = "#282a36", bg = "#8be9fd", gui = "bold" }, -- dark text on Dracula cyan, distinct from the git block
        },
      },
      lualine_z = { "location" },
    },
  },
}
