#!/usr/bin/env bash
# test-rift.sh - config and alias tests for the Rift window manager.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
config="$root/desktop/rift/config.toml"

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

[[ -f "$config" ]] || fail "missing rift config: $config"
command -v rift >/dev/null 2>&1 || fail "rift CLI not found on PATH"

# Parse the config with Rift's own parser in an isolated HOME. A valid config
# then only fails on the missing layout snapshot, which is expected here.
tmp_home="$(mktemp -d)"
trap 'rm -rf "$tmp_home"' EXIT

set +e
validate_out="$(HOME="$tmp_home" rift --config "$config" --validate 2>&1)"
validate_rc=$?
set -e

if grep -qE "TOML parse error|Could not read .*config" <<<"$validate_out"; then
  fail "rift rejected config: $validate_out"
fi
if (( validate_rc != 0 )) && ! grep -q "Could not load master file" <<<"$validate_out"; then
  fail "unexpected rift --validate failure: $validate_out"
fi
echo "rift config: accepted by rift $(rift --version 2>/dev/null | awk '{print $2}')"

python3 - "$config" <<'EOF'
import sys
import tomllib

try:
    with open(sys.argv[1], "rb") as f:
        cfg = tomllib.load(f)
except tomllib.TOMLDecodeError as e:
    raise SystemExit(f"FAIL: invalid TOML: {e}")

settings = cfg.get("settings", {})
layout = settings.get("layout", {})
gaps = layout.get("gaps", {})
workspaces = cfg.get("virtual_workspaces", {})
keys = cfg.get("keys", {})
app_rules = workspaces.get("app_rules", [])

assert settings.get("default_disable") is False, "expected default_disable = false"
assert layout.get("mode") == "scrolling", "expected scrolling layout mode"
assert gaps.get("inner") == {"horizontal": 4, "vertical": 4}, "expected 4px inner gaps"
assert gaps.get("outer") == {"top": 0, "left": 0, "bottom": 0, "right": 0}, "expected 0px outer gaps"
assert workspaces.get("enabled") is True, "expected virtual workspaces enabled"
assert workspaces.get("auto_assign_windows") is True, "expected auto_assign_windows = true"

names = workspaces.get("workspace_names", [])
assert names, "workspace_names must not be empty"
assert len(names) == len(set(names)), "workspace_names must be unique"

expected_keys = {
    "Alt + H": {"move_focus": "left"},
    "Alt + J": {"move_focus": "down"},
    "Alt + K": {"move_focus": "up"},
    "Alt + L": {"move_focus": "right"},
    "comb1 + H": {"move_node": "left"},
    "comb1 + J": {"move_node": "down"},
    "comb1 + K": {"move_node": "up"},
    "comb1 + L": {"move_node": "right"},
    "Alt + Tab": "switch_to_last_workspace",
    "Alt + Space": "toggle_window_floating",
    "comb1 + 0": "close_window",
}
for key, want in expected_keys.items():
    got = keys.get(key)
    assert got == want, f"{key}: expected {want!r}, got {got!r}"

orion = [
    r for r in app_rules
    if r.get("app_id") == "com.kagi.kagimacOS" and r.get("title_regex") == "Orion Preview"
]
assert orion, "missing Orion Preview quarantine app rule"
assert orion[0].get("workspace") == "3", "Orion Preview should go to workspace 3"

print(f"rift config semantics: {len(keys)} keybindings, {len(app_rules)} app rules OK")
EOF

bash "$root/scripts/test-rift-aliases.sh"
echo "rift tests: OK"
