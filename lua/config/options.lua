local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.ignorecase = true
opt.smartcase = true
opt.termguicolors = true
opt.scrolloff = 8
opt.undofile = true

-- WSLg shares the Windows clipboard but has no separate primary selection.
if
  vim.fn.has("wsl") == 1
  and (vim.env.WAYLAND_DISPLAY or "") ~= ""
  and vim.fn.executable("wl-copy") == 1
  and vim.fn.executable("wl-paste") == 1
  and vim.g.clipboard == nil
then
  local copy = { "wl-copy", "--type", "text/plain" }
  local paste = { "wl-paste", "--no-newline" }
  vim.g.clipboard = {
    name = "WSLg (wl-clipboard)",
    copy = { ["+"] = copy, ["*"] = copy },
    paste = { ["+"] = paste, ["*"] = paste },
    cache_enabled = 1,
  }
end
opt.clipboard = "unnamedplus"
