-- ~/.config/nvim/lua/config/autocmds.lua

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "复制后高亮",
  callback = function() vim.hl.on_yank() end,
})
