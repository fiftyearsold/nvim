local M = {}

function M.is_large(bufnr)
  -- Count unsaved edits as well as the original file contents.
  local lines = vim.api.nvim_buf_line_count(bufnr)
  return vim.api.nvim_buf_get_offset(bufnr, lines) > 1024 * 1024
end

-- Close the current buffer but keep every window that shows it.
function M.close()
  local buf = vim.api.nvim_get_current_buf()
  if vim.bo[buf].modified then
    vim.notify("Save or discard changes before closing this buffer", vim.log.levels.WARN)
    return
  end
  if vim.bo[buf].buftype == "terminal" and vim.fn.jobwait({ vim.bo[buf].channel }, 0)[1] == -1 then
    vim.notify("A program is still running in this terminal", vim.log.levels.WARN)
    return
  end

  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    vim.api.nvim_win_call(win, function()
      local previous = vim.fn.bufnr("#")
      if previous > 0 and previous ~= buf and vim.bo[previous].buflisted then
        vim.cmd.buffer(previous)
      else
        pcall(vim.cmd.bprevious) -- fails when no listed buffer is left
      end
      if vim.api.nvim_get_current_buf() == buf then
        vim.cmd.enew()
      end
    end)
  end

  -- Buffers with bufhidden=wipe are already gone at this point.
  if vim.api.nvim_buf_is_valid(buf) then
    vim.cmd.bdelete(buf)
  end
end

return M
