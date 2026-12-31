local api = vim.api

local function interpreter(file)
  for dir in vim.fs.parents(file) do
    for _, name in ipairs({ ".venv", "venv" }) do
      local python = vim.fs.joinpath(dir, name, "bin", "python")
      if vim.fn.executable(python) == 1 then
        return python
      end
    end
    if vim.uv.fs_stat(vim.fs.joinpath(dir, ".git")) then
      break
    end
  end

  if vim.env.VIRTUAL_ENV then
    local python = vim.fs.joinpath(vim.env.VIRTUAL_ENV, "bin", "python")
    if vim.fn.executable(python) == 1 then
      return python
    end
  end
  return vim.fn.exepath("python3")
end

local function run_python()
  local file = api.nvim_buf_get_name(0)
  if file == "" or vim.bo.buftype ~= "" then
    vim.notify("Save the Python script to a file first", vim.log.levels.WARN)
    return
  end

  local python = interpreter(file)
  if python == "" then
    vim.notify("Python interpreter not found", vim.log.levels.ERROR)
    return
  end

  -- Reuse only our own terminal in this tab, and never interrupt a running script.
  local previous = vim.t.python_terminal
  local win = -1
  if previous and api.nvim_buf_is_valid(previous) then
    if vim.fn.jobwait({ vim.bo[previous].channel }, 0)[1] == -1 then
      if vim.fn.bufwinid(previous) == -1 then
        api.nvim_open_win(previous, false, { split = "below" })
      end
      vim.notify("A Python script is still running in this tab", vim.log.levels.WARN)
      return
    end
    win = vim.fn.bufwinid(previous)
  end

  vim.cmd.write()
  local cwd = vim.fn.getcwd()
  local buf = api.nvim_create_buf(false, true)
  if win == -1 then
    win = api.nvim_open_win(buf, false, { split = "below" })
  else
    api.nvim_win_set_buf(win, buf)
  end

  local function on_exit(_, code)
    if not api.nvim_buf_is_loaded(buf) then
      return
    end
    if #vim.fn.win_findbuf(buf) > 0 then
      vim.bo[buf].bufhidden = "wipe" -- keep the output until its window is closed
    else
      api.nvim_buf_delete(buf, { force = true })
      vim.notify("Background Python script finished with exit code " .. code)
    end
  end

  local job = api.nvim_win_call(win, function()
    return vim.fn.jobstart({ python, file }, { term = true, cwd = cwd, on_exit = on_exit })
  end)
  if job <= 0 then
    api.nvim_buf_delete(buf, { force = true })
    vim.notify("Failed to start " .. python, vim.log.levels.ERROR)
    return
  end
  vim.t.python_terminal = buf

  -- Closing the window hides a running script instead of killing it.
  api.nvim_create_autocmd("BufHidden", {
    buffer = buf,
    callback = function()
      vim.notify("The Python script keeps running, run it again to show its terminal")
    end,
  })
end

vim.keymap.set("n", "<leader>rp", run_python, { buffer = true, desc = "Run Python file" })
vim.b.undo_ftplugin = (vim.b.undo_ftplugin or "") .. "\nsilent! nunmap <buffer> <leader>rp"
