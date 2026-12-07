-- ~/.config/nvim/lua/plugins/indent.lua

return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl", -- the module name differs from the plugin name
  event = { "BufReadPost", "BufNewFile" },
  opts = {
    indent = {
      char = "│", -- thin line for every indent level
    },
    scope = {
      enabled = true, -- highlight the block the cursor is in (uses treesitter)
      show_start = false, -- no underline at the first line of the block
      show_end = false, -- no underline at the last line of the block
    },
  },
  config = function(_, opts)
    -- make the current scope line stand out, and keep other lines dim
    vim.api.nvim_set_hl(0, "IblIndent", { fg = "#44475a" }) -- Dracula "current line" gray
    vim.api.nvim_set_hl(0, "IblScope", { fg = "#ff79c6" }) -- Dracula purple
    require("ibl").setup(opts)
  end,
}
