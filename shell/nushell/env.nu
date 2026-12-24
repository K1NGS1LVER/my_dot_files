# env.nu — Nushell Environment Configuration
# Sources shared paths and environment variables.
# Loaded before config.nu on every Nushell launch.

# Shared source of truth
source ~/dotfiles/shell/shared/paths.nu
source ~/dotfiles/shell/shared/env.nu

# Ensure child processes (agents, fzf, make, multiplexers) use a POSIX shell
$env.SHELL = "/bin/zsh"

# ─── Self-healing cache regeneration ───────────────────────────
# config.nu sources ~/.cache/nushell/init.nu (one combined script for
# carapace/fzf/starship/zoxide) at parse time, which cannot be guarded with
# `if`. Build it here in env.nu, which always runs first — so a wiped
# ~/.cache cannot brick Nushell startup.
source ~/dotfiles/shell/nushell/modules/cache.nu
if not ("~/.cache/nushell/init.nu" | path expand | path exists) {
    nu-cache-build | ignore
}

# Machine-local overrides: ensure the file exists so config.nu can source it
# at parse time (Nushell's `source` cannot be guarded with `if`).
let local_override = ("~/.extra.nu" | path expand)
if not ($local_override | path exists) { "" | save --force $local_override }
