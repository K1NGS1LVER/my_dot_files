-- Telescope FZF native sorter. Telescope core is provided by NvChad.
-- Declared as a Telescope dependency so lazy.nvim loads it with Telescope;
-- a standalone spec without a load trigger never registers the extension.
return {
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-telescope/telescope-fzf-native.nvim",
    },
    opts = function()
      local opts = require "nvchad.configs.telescope"
      opts.extensions = opts.extensions or {}
      opts.extensions.fzf = {
        fuzzy = true,
        override_generic_sorter = true,
        override_file_sorter = true,
        case_mode = "smart_case",
      }
      return opts
    end,
  },
  {
    "nvim-telescope/telescope-fzf-native.nvim",
    build = "make",
  },
}
