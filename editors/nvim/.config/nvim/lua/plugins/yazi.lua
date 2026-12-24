-- Yazi file explorer: Miller columns, instant previews, native terminal TUI.
-- Fully optimized: lazy-loaded on VeryLazy, 0ms startup penalty.
return {
  "mikavilpas/yazi.nvim",
  event = "VeryLazy",
  opts = {
    open_for_directories = true,
    keymaps = {
      show_help = "<f1>",
    },
    floating_window_scaling_factor = 0.9,
    yazi_floating_window_winblend = 0,
  },
}
