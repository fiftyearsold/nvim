return {
  -- mason itself: installs and manages external tools
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    build = ":MasonUpdate",
    opts = {},
  },

  -- bridge between mason and vim.lsp.enable
  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      -- servers to install; add more here when you pick up new languages
      ensure_installed = { "lua_ls", "pyright", "ruff" },
      -- automatically call vim.lsp.enable() for installed servers;
      -- stylua is only used as a formatter through conform.nvim
      automatic_enable = { exclude = { "stylua" } },
    },
  },

  -- install non-LSP tools (formatters, linters)
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    lazy = false, -- it checks for missing tools on VimEnter, which fires before VeryLazy
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = { "stylua" },
    },
  },
}
