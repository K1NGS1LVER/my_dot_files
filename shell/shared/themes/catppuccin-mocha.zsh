# Catppuccin Mocha — Zsh color palette + FZF theme + syntax highlighting
# Identical palette to catppuccin-mocha.nu — do not edit one without the other.

export BAT_THEME="Catppuccin Mocha"

# --- Palette Exports ---
export CATPPUCCIN_ROSEWATER="#f5e0dc"
export CATPPUCCIN_FLAMINGO="#f2cdcd"
export CATPPUCCIN_PINK="#f5c2e7"
export CATPPUCCIN_MAUVE="#cba6f7"
export CATPPUCCIN_RED="#f38ba8"
export CATPPUCCIN_MAROON="#eba0ac"
export CATPPUCCIN_PEACH="#fab387"
export CATPPUCCIN_YELLOW="#f9e2af"
export CATPPUCCIN_GREEN="#a6e3a1"
export CATPPUCCIN_TEAL="#94e2d5"
export CATPPUCCIN_SKY="#89dceb"
export CATPPUCCIN_SAPPHIRE="#74c7ec"
export CATPPUCCIN_BLUE="#89b4fa"
export CATPPUCCIN_LAVENDER="#b4befe"
export CATPPUCCIN_TEXT="#cdd6f4"
export CATPPUCCIN_SUBTEXT1="#bac2de"
export CATPPUCCIN_SUBTEXT0="#a6adc8"
export CATPPUCCIN_OVERLAY2="#9399b2"
export CATPPUCCIN_OVERLAY1="#7f849c"
export CATPPUCCIN_OVERLAY0="#6c7086"
export CATPPUCCIN_SURFACE2="#585b70"
export CATPPUCCIN_SURFACE1="#45475a"
export CATPPUCCIN_SURFACE0="#313244"
export CATPPUCCIN_BASE="#1e1e2e"
export CATPPUCCIN_MANTLE="#181825"
export CATPPUCCIN_CRUST="#11111b"

# --- FZF Theme (Catppuccin Mocha) ---
export FZF_DEFAULT_OPTS=" \
--color=bg+:$CATPPUCCIN_SURFACE0,bg:$CATPPUCCIN_BASE,spinner:$CATPPUCCIN_ROSEWATER,hl:$CATPPUCCIN_RED \
--color=fg:$CATPPUCCIN_TEXT,header:$CATPPUCCIN_RED,info:$CATPPUCCIN_MAUVE,pointer:$CATPPUCCIN_ROSEWATER \
--color=marker:$CATPPUCCIN_ROSEWATER,fg+:$CATPPUCCIN_TEXT,prompt:$CATPPUCCIN_MAUVE,hl+:$CATPPUCCIN_RED"

# --- Zsh Syntax Highlighting Styles ---
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#94e2d5'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[function]='fg=#89b4fa'
ZSH_HIGHLIGHT_STYLES[keyword]='fg=#cba6f7'
ZSH_HIGHLIGHT_STYLES[string]='fg=#a6e3a1'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[path]='fg=#f5e0dc'
ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=#f5e0dc'
ZSH_HIGHLIGHT_STYLES[path_approx]='fg=#f5e0dc'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#f5c2e7'
