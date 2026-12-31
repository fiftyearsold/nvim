return {
  "neovim/nvim-lspconfig", -- ships default configs for each server
  event = { "BufReadPre", "BufNewFile" },
  dependencies = { "saghen/blink.cmp" },
  config = function()
    -- let every server know about the completion capabilities of blink.cmp
    vim.lsp.config("*", {
      capabilities = require("blink.cmp").get_lsp_capabilities(),
    })

    -- Lua: teach lua_ls about the Neovim runtime so `vim` is not reported as undefined
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          diagnostics = { globals = { "vim" } },
          workspace = {
            checkThirdParty = false,
            library = { vim.env.VIMRUNTIME },
          },
          telemetry = { enable = false },
        },
      },
    })

    -- Python: ruff handles lint and formatting; turn off its hover so it does not clash with pyright
    vim.lsp.config("ruff", {
      on_attach = function(client)
        client.server_capabilities.hoverProvider = false
      end,
    })

    -- diagnostics display
    vim.diagnostic.config({
      virtual_text = true,
      severity_sort = true,
      float = { border = "rounded" },
    })

    -- buffer-local keymaps, only created when a server attaches
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
      callback = function(args)
        local function map(keys, func, desc, mode)
          vim.keymap.set(mode or "n", keys, func, { buffer = args.buf, desc = "LSP: " .. desc })
        end
        map("gd", vim.lsp.buf.definition, "Go to definition")
        map("gD", vim.lsp.buf.declaration, "Go to declaration")
        map("<leader>e", vim.diagnostic.open_float, "Show diagnostics")
        -- same keys as the Neovim defaults, with a rounded border
        map("K", function()
          vim.lsp.buf.hover({ border = "rounded" })
        end, "Show documentation")
        map("<C-s>", function()
          vim.lsp.buf.signature_help({ border = "rounded" })
        end, "Show signature", { "i", "s" })
      end,
    })
  end,
}
