-- Official Catppuccin Mocha palette mapped onto base46's theme slots.
-- Matches the palette used by the rest of the stack (Ghostty, Yazi, shell).
-- Distinct from base46's bundled "catppuccin" theme, which is a custom palette.
local M = {}

M.base_30 = {
  white = "#cdd6f4", -- text
  darker_black = "#181825", -- mantle
  black = "#1e1e2e", -- base (nvim bg)
  black2 = "#313244", -- surface0
  one_bg = "#313244", -- surface0
  one_bg2 = "#45475a", -- surface1
  one_bg3 = "#585b70", -- surface2
  grey = "#6c7086", -- overlay0
  grey_fg = "#9399b2", -- overlay2 (comments)
  grey_fg2 = "#a6adc8", -- subtext0
  light_grey = "#bac2de", -- subtext1
  red = "#f38ba8",
  baby_pink = "#f2cdcd", -- flamingo
  pink = "#f5c2e7",
  line = "#45475a", -- surface1
  green = "#a6e3a1",
  vibrant_green = "#a6e3a1",
  nord_blue = "#74c7ec", -- sapphire
  blue = "#89b4fa",
  yellow = "#f9e2af",
  sun = "#f9e2af",
  purple = "#cba6f7", -- mauve
  dark_purple = "#cba6f7", -- mauve
  teal = "#94e2d5",
  orange = "#fab387", -- peach
  cyan = "#89dceb", -- sky
  statusline_bg = "#181825", -- mantle
  lightbg = "#313244", -- surface0
  pmenu_bg = "#a6e3a1", -- green
  folder_bg = "#89b4fa", -- blue
  lavender = "#b4befe",
}

M.base_16 = {
  base00 = "#1e1e2e", -- base
  base01 = "#313244", -- surface0
  base02 = "#45475a", -- surface1
  base03 = "#585b70", -- surface2
  base04 = "#7f849c", -- overlay1
  base05 = "#cdd6f4", -- text
  base06 = "#f5e0dc", -- rosewater
  base07 = "#b4befe", -- lavender
  base08 = "#f38ba8", -- red
  base09 = "#fab387", -- peach
  base0A = "#f9e2af", -- yellow
  base0B = "#a6e3a1", -- green
  base0C = "#89dceb", -- sky
  base0D = "#89b4fa", -- blue
  base0E = "#cba6f7", -- mauve
  base0F = "#eba0ac", -- maroon
}

-- Override base46's generic slate-toned syntax mapping with official
-- Catppuccin role colors (same roles as Yazi's Catppuccin Mocha tmTheme).
M.polish_hl = {
  syntax = {
    Character = { fg = M.base_30.teal },
    Comment = { fg = M.base_30.grey_fg },
    Conditional = { fg = M.base_30.purple },
    Delimiter = { fg = M.base_30.grey_fg },
    Exception = { fg = M.base_30.purple },
    Identifier = { fg = M.base_30.white },
    Include = { fg = M.base_30.purple },
    Label = { fg = M.base_30.nord_blue },
    Macro = { fg = M.base_30.purple },
    Operator = { fg = M.base_30.teal },
    PreProc = { fg = M.base_30.yellow },
    Repeat = { fg = M.base_30.purple },
    Special = { fg = M.base_30.pink },
    SpecialChar = { fg = M.base_30.pink },
    Statement = { fg = M.base_30.purple },
    Structure = { fg = M.base_30.yellow },
  },

  treesitter = {
    ["@variable"] = { fg = M.base_30.white },
    ["@variable.builtin"] = { fg = M.base_30.red },
    ["@variable.parameter"] = { fg = M.base_16.base0F },
    ["@variable.member"] = { fg = M.base_30.lavender },
    ["@property"] = { fg = M.base_30.lavender },
    ["@module"] = { fg = M.base_30.yellow },
    ["@label"] = { fg = M.base_30.nord_blue },

    ["@constant"] = { fg = M.base_30.orange },
    ["@constant.builtin"] = { fg = M.base_30.orange },
    ["@constant.macro"] = { fg = M.base_30.purple },

    ["@function.builtin"] = { fg = M.base_30.orange },
    ["@function.macro"] = { fg = M.base_30.pink },
    ["@constructor"] = { fg = M.base_30.yellow },

    ["@operator"] = { fg = M.base_30.teal },
    ["@keyword.repeat"] = { fg = M.base_30.purple },
    ["@keyword.storage"] = { fg = M.base_30.purple },
    ["@keyword.exception"] = { fg = M.base_30.purple },

    ["@punctuation.bracket"] = { fg = M.base_30.grey_fg },
    ["@punctuation.delimiter"] = { fg = M.base_30.grey_fg },
    ["@punctuation.special"] = { fg = M.base_30.grey_fg },

    ["@comment"] = { fg = M.base_30.grey_fg },
    ["@comment.documentation"] = { fg = M.base_30.grey_fg },

    ["@string.escape"] = { fg = M.base_30.pink },
    ["@string.regex"] = { fg = M.base_30.pink },
    ["@string.regexp"] = { fg = M.base_30.pink },

    ["@type.builtin"] = { fg = M.base_30.purple },

    ["@tag"] = { fg = M.base_30.blue },
    ["@tag.attribute"] = { fg = M.base_30.yellow },
    ["@tag.delimiter"] = { fg = M.base_30.teal },

    ["@markup"] = { fg = M.base_30.white },
    ["@markup.strong"] = { fg = M.base_30.red, bold = true },
    ["@markup.italic"] = { fg = M.base_30.red, italic = true },
    ["@markup.strikethrough"] = { fg = M.base_30.white, strikethrough = true },
    ["@markup.heading"] = { fg = M.base_30.blue },
    ["@markup.quote"] = { fg = M.base_30.pink },
    ["@markup.link"] = { fg = M.base_30.lavender },
    ["@markup.link.label"] = { fg = M.base_30.lavender },
    ["@markup.link.url"] = { fg = M.base_30.blue, italic = true, underline = true },
    ["@markup.raw"] = { fg = M.base_30.green },
    ["@markup.list"] = { fg = M.base_30.teal },
    ["@diff.plus"] = { fg = M.base_30.green },
    ["@diff.minus"] = { fg = M.base_30.red },
    ["@diff.delta"] = { fg = M.base_30.blue },
  },
}

M.type = "dark"

M = require("base46").override_theme(M, "catppuccin-mocha")

return M
