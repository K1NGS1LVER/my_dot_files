# cache.nu — builds the combined external-tool init cache sourced by config.nu.

def nu-cache-build [] {
    let cache_dir = ("~/.cache/nushell" | path expand)
    let cache_file = ([$cache_dir "init.nu"] | path join)
    mkdir $cache_dir
    let parts = [
        (if not (which carapace | is-empty) { ^carapace _carapace nushell } else { "" })
        (if not (which fzf | is-empty) { ^fzf --nushell } else { "" })
        (if not (which starship | is-empty) { ^starship init nu } else { "" })
        (if not (which zoxide | is-empty) { ^zoxide init nushell --cmd cd } else { "" })
    ]
    ($parts | str join (char nl)) | save --force $cache_file
    $cache_file
}
