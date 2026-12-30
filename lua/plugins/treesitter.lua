local indent = { lua = true, json = true }

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- the plugin does not support lazy-loading
  build = {
    ":TSUpdate",
    ":TSInstall lua vim vimdoc query bash markdown markdown_inline python json yaml",
  },
  config = function()
    vim.api.nvim_create_autocmd("FileType", {
      desc = "Enable Tree-sitter highlighting and selected indentation rules",
      callback = function(args)
        if require("config.buffer").is_large(args.buf) then
          -- Built-in ftplugins can start highlighting before this callback.
          vim.treesitter.stop(args.buf)
          return
        end
        local ok = pcall(vim.treesitter.start, args.buf)
        if ok and indent[args.match] then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
