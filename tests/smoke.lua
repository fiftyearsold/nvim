-- Run from the config root in a fresh headless Neovim process.
assert(#vim.api.nvim_list_uis() == 0, "Run this test with nvim --headless")

local function check()
  assert(vim.v.errmsg == "", vim.v.errmsg)
  assert(vim.g.mapleader == " " and vim.g.maplocalleader == "\\", "Unexpected leader keys")
  vim.opt.undofile = false
  -- This file runs before VimEnter, when the installer must already be waiting for it.
  assert(vim.v.vim_did_enter == 0, "Run this test with +luafile on the command line")
  assert(vim.fn.exists("#mti_start#VimEnter") == 1, "Mason tools are not checked on startup")
  for _, pattern in ipairs({ "init.lua", "lua/**/*.lua", "after/**/*.lua" }) do
    for _, path in ipairs(vim.fn.glob(pattern, false, true)) do
      assert(loadfile(path))
    end
  end

  local function open(ext, width)
    vim.cmd.edit(vim.fn.fnameescape(vim.fn.tempname() .. "." .. ext))
    assert(vim.bo.expandtab and vim.bo.shiftwidth == width and vim.bo.tabstop == width, ext .. " indentation")
  end

  local function save(line)
    vim.api.nvim_buf_set_lines(0, 0, -1, false, { line })
    vim.cmd("silent write")
    return vim.fn.readfile(vim.api.nvim_buf_get_name(0))[1]
  end

  local function press(keys)
    vim.api.nvim_feedkeys(vim.g.mapleader .. keys, "xt", false)
  end

  open("lua", 2)
  assert(vim.fn.maparg(" rp", "n") == "", "Python shortcut leaked into Lua")
  assert(save("local  a=1") == "local a = 1", "StyLua on first save")
  press("uf")
  assert(save("local  a=2") == "local  a=2", "global format toggle")
  press("uf")
  press("uF")
  assert(save("local  a=3") == "local  a=3", "buffer format toggle")

  open("py", 4)
  assert(vim.fn.maparg(" rp", "n", false, true).buffer == 1, "Python shortcut missing")
  assert(save("x=1") == "x = 1", "Ruff and buffer toggle isolation")
  assert(not vim.bo.indentexpr:find("nvim%-treesitter"), "Python should use native indentation")

  vim.api.nvim_buf_set_lines(0, 0, -1, false, { "import time", "time.sleep(60)" })
  press("rp")
  local script = vim.t.python_terminal
  vim.api.nvim_win_close(vim.fn.bufwinid(script), false)
  local job = vim.bo[script].channel
  assert(vim.fn.jobwait({ job }, 100)[1] == -1, "Closing the terminal window should not stop the script")
  press("rp")
  assert(vim.t.python_terminal == script and vim.fn.bufwinid(script) ~= -1, "Running script should be shown again")
  vim.fn.jobstop(job)
  vim.fn.jobwait({ job }, 5000)
  vim.cmd.only()

  assert(vim.lsp.is_enabled("lua_ls") and not vim.lsp.is_enabled("stylua"), "Enabled language servers")

  local preview = vim.api.nvim_create_buf(false, true)
  require("telescope.previewers.utils").highlighter(preview, "lua", { preview = { treesitter = true } })
  assert(vim.treesitter.highlighter.active[preview], "Telescope preview highlighting")
  local cmdline = require("blink.cmp.config").cmdline
  assert(cmdline.keymap["<CR>"][1] == "accept", "Enter should accept the selected command completion")
  assert(not cmdline.completion.list.selection.preselect, "Enter should run the typed command when nothing is selected")

  vim.cmd.split()
  local windows = #vim.api.nvim_tabpage_list_wins(0)
  local closing = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_lines(closing, 0, -1, false, { "unsaved" })
  press("bd")
  assert(vim.api.nvim_get_current_buf() == closing and vim.bo.modified, "Unsaved buffer should stay open")
  vim.bo.modified = false
  press("bd")
  assert(not vim.bo[closing].buflisted, "Buffer should be closed")
  assert(#vim.api.nvim_tabpage_list_wins(0) == windows, "Closing a buffer should keep its windows")
  vim.cmd.only()

  -- The unsaved buffer comes first, so it has been handled once the clean one is closed.
  open("lua", 2)
  local unsaved = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_lines(unsaved, 0, -1, false, { "unsaved" })
  open("lua", 2)
  local clean = vim.api.nvim_get_current_buf()
  open("lua", 2)
  vim.api.nvim_eval_statusline(vim.o.tabline, { use_tabline = true }) -- bufferline lists buffers when drawn
  press("bo")
  local closed = vim.wait(1000, function()
    return not vim.bo[clean].buflisted
  end)
  assert(closed, "Other buffers should be closed")
  assert(vim.bo[unsaved].buflisted and vim.bo[unsaved].modified, "Unsaved buffers should survive closing others")
  vim.bo[unsaved].modified = false

  open("json", 2)
  open("yaml", 2)

  local large = vim.fn.tempname() .. ".lua"
  vim.fn.writefile(vim.fn["repeat"]({ "--" .. string.rep("x", 1024) }, 1024), large)
  vim.cmd.edit(vim.fn.fnameescape(large))
  local buf = vim.api.nvim_get_current_buf()
  assert(not vim.treesitter.highlighter.active[buf], "Tree-sitter active on large file")
  assert(not require("plugins.conform").opts.format_on_save(buf), "Autoformat enabled on large file")
  assert(vim.v.errmsg == "", vim.v.errmsg)
end

local ok, err = xpcall(check, debug.traceback)
if not ok then
  vim.api.nvim_echo({ { tostring(err) } }, true, { err = true })
  vim.cmd.cquit(1)
end
print("Neovim smoke test passed")
