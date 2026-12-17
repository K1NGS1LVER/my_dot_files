# Firefox Auto-Hide Preset Design

## Summary

Add a separate, optional Firefox stylesheet preset for a minimal layout that hides the navigation toolbar and right-side vertical-tab sidebar until hover or keyboard focus. Preserve the existing Firefox style presets and current default stylesheet.

## Scope

- Add `mozilla/firefox/chrome/style-autohide.css`.
- Update `mozilla/firefox/chrome/README.md` with the preset description, required Firefox preferences, and installation notes.
- Preserve existing styles and unrelated worktree changes.
- Do not add Firefox files to `scripts/lib/manifest.sh`; this package uses Firefox's existing manual copy/select workflow.

## Behavior

- Keep Firefox's native vertical tabs enabled and positioned on the right.
- Leave a narrow target at the right edge to reveal vertical tabs on hover.
- Hide the sidebar off-screen while it is not hovered, and restore it during native hover expansion.
- Hide the navigation toolbar while idle; show it on top-edge hover or keyboard focus so macOS `Cmd+L` remains usable.
- Keep the preset separate from the current `userChrome.css`; selecting it remains an explicit user action.

## Compatibility and Recovery

- Require `toolkit.legacyUserProfileCustomizations.stylesheets=true`.
- Require native vertical tabs, right-side position, and expand-on-hover settings.
- Document that `userChrome.css` selectors are unsupported and can need adjustment after Firefox updates.
- To revert, select a prior stylesheet preset or remove the added CSS overrides and restart Firefox.

## Verification

1. Review the stylesheet selectors and their ordering for hover/focus reveal behavior.
2. Verify README installation and preference instructions match the preset.
3. Check Git changes are limited to the spec, the new preset, and Firefox README; commit only those paths.
4. Leave the live profile and unrelated uncommitted changes unchanged.
