-- Official Catppuccin Macchiato palette mapped onto base46's theme slots.
-- Matches the palette used by the rest of the stack (Ghostty, Yazi, shell).
-- Distinct from base46's bundled "catppuccin" theme, which is a custom palette.
local M = {}

M.base_30 = {
  white = "#cad3f5", -- text
  darker_black = "#1e2030", -- mantle
  black = "#24273a", -- base (nvim bg)
  black2 = "#363a4f", -- surface0
  one_bg = "#363a4f", -- surface0
  one_bg2 = "#494d64", -- surface1
  one_bg3 = "#5b6078", -- surface2
  grey = "#6e738d", -- overlay0
  grey_fg = "#939ab7", -- overlay2 (comments)
  grey_fg2 = "#a5adcb", -- subtext0
  light_grey = "#b8c0e0", -- subtext1
  red = "#ed8796",
  baby_pink = "#f0c1ce", -- flamingo
  pink = "#f5bde6",
  line = "#494d64", -- surface1
  green = "#a6da95",
  vibrant_green = "#a6da95",
  nord_blue = "#7dc4e4", -- sapphire
  blue = "#8aadf4",
  yellow = "#eed49f",
  sun = "#eed49f",
  purple = "#c6a0f6", -- mauve
  dark_purple = "#c6a0f6", -- mauve
  teal = "#8bd5ca",
  orange = "#f5a97f", -- peach
  cyan = "#91d7e3", -- sky
  statusline_bg = "#1e2030", -- mantle
  lightbg = "#363a4f", -- surface0
  pmenu_bg = "#a6da95", -- green
  folder_bg = "#8aadf4", -- blue
  lavender = "#b7bdf8",
}

M.base_16 = {
  base00 = "#24273a", -- base
  base01 = "#363a4f", -- surface0
  base02 = "#494d64", -- surface1
  base03 = "#5b6078", -- surface2
  base04 = "#8087a2", -- overlay1
  base05 = "#cad3f5", -- text
  base06 = "#f4dbd6", -- rosewater
  base07 = "#b7bdf8", -- lavender
  base08 = "#ed8796", -- red
  base09 = "#f5a97f", -- peach
  base0A = "#eed49f", -- yellow
  base0B = "#a6da95", -- green
  base0C = "#91d7e3", -- sky
  base0D = "#8aadf4", -- blue
  base0E = "#c6a0f6", -- mauve
  base0F = "#ee99a0", -- maroon
}

-- Override base46's generic slate-toned syntax mapping with official
-- Catppuccin role colors (same roles as Yazi's Catppuccin Macchiato tmTheme).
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

M = require("base46").override_theme(M, "catppuccin-macchiato")

return M
