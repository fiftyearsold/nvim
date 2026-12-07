-- ~/.config/nvim/lua/plugins/mini.lua

return {
  -- auto close brackets and quotes
  {
    "echasnovski/mini.pairs",
    event = "InsertEnter",
    opts = {},
  },

  -- add, delete, replace surroundings
  {
    "echasnovski/mini.surround",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      -- use the `gs` prefix so it does not conflict with the native `s` command
      mappings = {
        add = "gsa",
        delete = "gsd",
        replace = "gsr",
        find = "gsf",
        find_left = "gsF",
        highlight = "gsh",
        update_n_lines = "gsn",
      },
    },
  },

  -- better text objects (around/inside function arguments, quotes, brackets...)
  {
    "echasnovski/mini.ai",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
  },
}
