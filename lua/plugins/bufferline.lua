return {
  "akinsho/bufferline.nvim",
  version = "*",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- file icons, needs a Nerd Font
  keys = function()
    local keys = {
      { "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "Pin buffer" },
      { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
      { "<leader>bd", "<cmd>bdelete<cr>", desc = "Close buffer" },
      { "<leader>bb", "<cmd>BufferLinePick<cr>", desc = "Pick buffer" },
    }
    -- <leader>1..9: jump to the Nth buffer in the bar
    for i = 1, 9 do
      table.insert(keys, {
        "<leader>" .. i,
        "<cmd>BufferLineGoToBuffer " .. i .. "<cr>",
        desc = "Go to buffer " .. i,
      })
    end
    return keys
  end,
  opts = {
    options = {
      mode = "buffers", -- show buffers, not Vim tabpages
      indicator = { style = "none" }, -- remove the purple bar on the active tab
      numbers = "ordinal", -- show 1, 2, 3... matching <leader>1..9
      modified_icon = "●", -- same dot as the lualine filename
      show_close_icon = false, -- no global close button on the right
      show_buffer_close_icons = false, -- no per-tab close button
      separator_style = { "", "" }, -- no separator between tabs
      always_show_bufferline = false, -- hide the bar when only one buffer is open
    },
  },
}
