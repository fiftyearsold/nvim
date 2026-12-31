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
      -- Tab/S-Tab: select, Enter: accept the selected item, or run the command when nothing is selected
      keymap = {
        preset = "cmdline",
        ["<CR>"] = { "accept", "fallback" },
        -- keep the arrow keys for moving the cursor while the menu is open
        ["<Left>"] = false,
        ["<Right>"] = false,
      },
      completion = {
        menu = { auto_show = true }, -- show the menu while typing
        list = { selection = { preselect = false } }, -- otherwise Enter turns :w into :wall
      },
    },
  },
}
