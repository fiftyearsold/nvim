--~/.config/nvim/lua/plugins/conform.lua

return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = true, lsp_format = "fallback" })
      end,
      mode = { "n", "v" },
      desc = "Format buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "ruff_organize_imports", "ruff_format" },
      -- add more languages here later
    },
    -- format automatically on save; fall back to the LSP formatter if none is configured
    format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
  },
}
