# Firefox Auto-Hide Dotfiles Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add an optional Firefox preset that hides the navigation toolbar and right-side vertical tabs until hover or keyboard focus.

**Architecture:** Add one standalone stylesheet to the existing manual-copy Firefox styles package and update its README. Keep `userChrome.css`, the deployment manifest, the live Firefox profile, and unrelated worktree changes untouched.

**Tech Stack:** Firefox `userChrome.css`, Firefox vertical-tab preferences, Markdown, Git.

## Global Constraints

- Add `mozilla/firefox/chrome/style-autohide.css`.
- Preserve existing styles and unrelated worktree changes.
- Do not add Firefox files to `scripts/lib/manifest.sh`; this package uses Firefox's existing manual copy/select workflow.
- Require `toolkit.legacyUserProfileCustomizations.stylesheets=true`.
- Require native vertical tabs, right-side position, and expand-on-hover settings.
- Leave a narrow target at the right edge to reveal vertical tabs on hover.
- Hide the navigation toolbar while idle; show it on top-edge hover or keyboard focus so macOS `Cmd+L` remains usable.
- Leave the live Firefox profile and browsing data unchanged.

---

### Task 1: Add The Optional Auto-Hide Preset

**Files:**
- Create: `mozilla/firefox/chrome/style-autohide.css`

**Interfaces:**
- Consumes: Firefox's native vertical-tab and expand-on-hover behavior.
- Produces: a drop-in stylesheet named `style-autohide.css` selectable as `userChrome.css`.

- [ ] **Step 1: Add the minimal toolbar reveal rules**

Add these rules to `style-autohide.css`:

```css
#navigator-toolbox {
  max-height: 2px !important;
  overflow: hidden !important;
  transition: max-height 120ms ease !important;
}

#navigator-toolbox:hover,
#navigator-toolbox:focus-within {
  max-height: 200px !important;
}
```

The 2px collapsed strip is the hover target. `:focus-within` reveals the toolbar when `Cmd+L` focuses the URL field.

- [ ] **Step 2: Add right-edge sidebar reveal rules**

Add these rules in the stylesheet:

```css
:root[sidebar-expand-on-hover] {
  #sidebar-container {
    position: absolute !important;
    view-transition-name: none !important;
  }

  #tabbrowser-tabbox {
    margin: 0 !important;
  }

  box:not([sidebar-launcher-expanded]) sidebar-main {
    width: 20px !important;
  }

  #sidebar-container,
  #vertical-tabs {
    transform: translateX(100%) !important;
    transition: transform var(--sidebar-expand-on-hover-duration, 190ms) ease !important;
  }

  sidebar-main {
    transform: translateX(-100%) !important;
    transition: transform var(--sidebar-expand-on-hover-duration, 190ms) ease !important;
  }

  #sidebar-container[sidebar-launcher-expanded] {
    transform: translateX(0) !important;
  }

  #sidebar-container[sidebar-launcher-expanded] #vertical-tabs,
  #sidebar-container[sidebar-launcher-expanded] sidebar-main {
    transform: translateX(0) !important;
  }
}
```

The container transforms rightward while the native launcher is collapsed; the narrow translated launcher remains reachable at the right window edge. Preserve native expanded state rather than replacing Firefox's tab widths.

- [ ] **Step 3: Verify stylesheet selectors**

Run:

```bash
grep -nE '#navigator-toolbox|focus-within|sidebar-expand-on-hover|sidebar-launcher-expanded|translateX\\(100%\\)|translateX\\(-100%\\)' \
mozilla/firefox/chrome/style-autohide.css
```

Expected: both toolbar reveal selectors and right-side sidebar selectors are present.

### Task 2: Document Installation And Commit Only Intended Files

**Files:**
- Modify: `mozilla/firefox/chrome/README.md`
- Read: `mozilla/firefox/chrome/style-autohide.css`

**Interfaces:**
- Consumes: the new stylesheet from Task 1.
- Produces: accurate setup instructions and a focused commit containing the stylesheet and README only.

- [ ] **Step 1: Document the new preset and preferences**

Update the README to list `style-autohide.css` as an optional minimal preset and document:

1. Enable `toolkit.legacyUserProfileCustomizations.stylesheets=true`.
2. Enable Firefox vertical tabs, move the sidebar to the right, and turn on expand-on-hover.
3. Copy the preset to the active profile's `chrome/userChrome.css`.
4. Restart Firefox; use the right edge for tabs, top edge or `Cmd+L` for the toolbar.
5. Custom browser-chrome CSS is unsupported and can require updates after Firefox upgrades.

- [ ] **Step 2: Review intended Git changes**

Run:

```bash
git status --short -- mozilla/firefox/chrome/style-autohide.css mozilla/firefox/chrome/README.md
git diff -- mozilla/firefox/chrome/README.md
```

Expected: only the new preset and the README update are part of this feature.

- [ ] **Step 3: Commit only the two feature files**

Run:

```bash
git add mozilla/firefox/chrome/style-autohide.css mozilla/firefox/chrome/README.md
git commit -m "feat(firefox): add auto-hide style preset" \
  -m "Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>"
```

Expected: the commit contains only the stylesheet and README update; pre-existing unrelated changes remain uncommitted.
