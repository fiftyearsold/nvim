--~/.config/nvim/lua/plugins/treesitter.lua

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- the plugin does not support lazy-loading
  build = ":TSUpdate",
  config = function()
    -- parsers to install, add more languages you use
    local parsers = { "lua", "vim", "vimdoc", "query", "bash", "markdown", "markdown_inline", "python", "json" }
    require("nvim-treesitter").install(parsers)

    -- enable highlighting and indentation when a matching filetype is opened
    vim.api.nvim_create_autocmd("FileType", {
      desc = "Start treesitter highlight and indent",
      callback = function(args)
        local ok = pcall(vim.treesitter.start, args.buf)
        if ok then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
