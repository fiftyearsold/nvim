--~/.config/nvim/lua/plugins/blink.lua

return {
  "saghen/blink.cmp",
  version = "1.*", -- use a release tag so the prebuilt fuzzy-matching binary is downloaded
  event = { "InsertEnter", "CmdlineEnter" },
  opts = {
    keymap = { preset = "enter" }, -- C-space: open, C-n/C-p: select, C-y: accept, C-e: close
    appearance = { nerd_font_variant = "mono" },
    completion = {
      documentation = { auto_show = true }, -- show docs next to the menu
    },
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
    cmdline = {
      enabled = true,
      keymap = { preset = "cmdline" }, -- Tab to select, Right/Left to accept
      completion = { menu = { auto_show = true } }, -- show the menu while typing
    },
  },
}
