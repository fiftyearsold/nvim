local M = {}

function M.is_large(bufnr)
  -- Count unsaved edits as well as the original file contents.
  local lines = vim.api.nvim_buf_line_count(bufnr)
  return vim.api.nvim_buf_get_offset(bufnr, lines) > 1024 * 1024
end

-- Warn and return false when closing the buffer would lose work.
local function can_close(buf)
  local reason
  if vim.bo[buf].modified then
    reason = "it has unsaved changes"
  elseif vim.bo[buf].buftype == "terminal" and vim.fn.jobwait({ vim.bo[buf].channel }, 0)[1] == -1 then
    reason = "a program is still running in it"
  else
    return true
  end
  local name = vim.fn.fnamemodify(vim.fn.bufname(buf), ":t")
  vim.notify(("Kept %s open: %s"):format(name ~= "" and name or "[No Name]", reason), vim.log.levels.WARN)
  return false
end

-- Delete any buffer unless that would lose work.
function M.delete(buf)
  if can_close(buf) then
    vim.cmd.bdelete(buf)
  end
end

-- Close the current buffer but keep every window that shows it.
function M.close()
  local buf = vim.api.nvim_get_current_buf()
  if not can_close(buf) then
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
