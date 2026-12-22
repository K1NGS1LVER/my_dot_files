-- Distraction-free mode: floats the current buffer centered at a fixed measure,
-- dims everything behind it, and strips per-window chrome inside the float only.
-- Nothing here is global, so leaving zen restores your normal editing setup.
return {
  "folke/zen-mode.nvim",
  dependencies = {
    { "folke/twilight.nvim", opts = { dimming = { alpha = 0.4 } } }, -- upstream 0.25 is barely readable
  },
  keys = {
    { "<leader>z", "<cmd>ZenMode<cr>", desc = "Zen Mode" },
  },
  opts = {
    plugins = {
      options = {
        enabled = true,
        ruler = false,
        showcmd = false,
        -- Strip the remaining chrome while zen is open. These are global vim.o
        -- options, but zen-mode saves the old values and restores them on close.
        laststatus = 0, -- no statusline (NvChad pins laststatus=3)
        showtabline = 0, -- no tabufline at the top
      },
    },
    window = {
      width = 100,
      options = {
        -- Absolute line number only: keeps a visual anchor without the relative
        -- number noise. Flip relativenumber back on if you miss 5j.
        number = true,
        relativenumber = false,
        signcolumn = "no",
        foldcolumn = "0",
        cursorline = false,
        list = false, -- options.lua enables listchars globally; they are noise here
        wrap = true,
        linebreak = true,
      },
    },
  },
}
