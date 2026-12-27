local M = {}

function M.is_large(bufnr)
  -- Count unsaved edits as well as the original file contents.
  local lines = vim.api.nvim_buf_line_count(bufnr)
  return vim.api.nvim_buf_get_offset(bufnr, lines) > 1024 * 1024
end

return M
