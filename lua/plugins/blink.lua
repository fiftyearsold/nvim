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
      -- Tab/S-Tab: select, Enter: run the command line as shown
      keymap = {
        preset = "cmdline",
        -- keep the arrow keys for moving the cursor while the menu is open
        ["<Left>"] = false,
        ["<Right>"] = false,
      },
      completion = { menu = { auto_show = true } }, -- show the menu while typing
    },
  },
}
