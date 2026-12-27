local formatters = {
  lua = { "stylua" },
  python = { "ruff_organize_imports", "ruff_format" },
}

local function toggle(scope, label)
  scope.disable_autoformat = not scope.disable_autoformat
  vim.notify(label .. " format on save " .. (scope.disable_autoformat and "disabled" or "enabled"))
end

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
    {
      "<leader>uf",
      function()
        toggle(vim.g, "Global")
      end,
      desc = "Toggle format on save globally",
    },
    {
      "<leader>uF",
      function()
        toggle(vim.b, "Buffer")
      end,
      desc = "Toggle format on save for this buffer",
    },
  },
  opts = {
    formatters_by_ft = formatters,
    format_on_save = function(bufnr)
      if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
        return
      end
      if not formatters[vim.bo[bufnr].filetype] or require("config.buffer").is_large(bufnr) then
        return
      end
      return { timeout_ms = 500, lsp_format = "fallback" }
    end,
  },
}
