-- Neovim 0.12 exposes the yank highlighter under its old name.
local highlight_yank = vim.hl.hl_op or rawget(vim.hl, "on_yank")

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight yanked text",
  callback = function()
    highlight_yank()
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "Set indentation by file type",
  pattern = { "lua", "json", "yaml", "python" },
  callback = function(args)
    local width = args.match == "python" and 4 or 2
    local opt = vim.bo[args.buf]
    opt.expandtab = true
    opt.shiftwidth = width
    opt.tabstop = width
    opt.softtabstop = width
    local buf = vim.b[args.buf]
    buf.undo_ftplugin = (buf.undo_ftplugin or "") .. "\nsetlocal expandtab< shiftwidth< tabstop< softtabstop<"
  end,
})
