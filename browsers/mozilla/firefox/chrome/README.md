# Minimal Firefox CSS

This is a small collection of custom stylesheets for Firefox. I built these because I wanted a browsing experience that gets out of the way—no extra padding, no distracting borders, just the web.

It’s not a complete overhaul that will break with every update. It’s just enough CSS to strip away the visual noise while keeping the browser functional.

## What's Included

This repo contains a few different "flavors" I've tweaked:

*   **`style-reddit.css` (Default):** My daily driver. Translucent background, centered tabs, and auto-hiding UI. It feels native on macOS but cleaner.
*   **`style-gwfox.css`:** A port of the [GWFox theme](https://github.com/tahfizhabib/gwfox-css) layout (URL bar on the left, Tabs on the right) but modified to be translucent.
*   **`style-original.css`:** A bare-bones, stripped-down setup.
*   **`style-autohide.css`:** Centred URL until the toolbar is hovered, plus right-side vertical tabs collapsed to a 38 px strip that expands to 200 px on hover. Navbar CSS is the upstream [firefox-minimal-navbar](https://github.com/luutuankiet/firefox-minimal-navbar); it is tab- and sidebar-neutral, so it composes with native vertical tabs.

## How to Use

1.  Go to `about:support` in Firefox and find the **"Profile Directory"** row. Click "Show in Finder/Explorer".
2.  Open the `chrome` folder there (create one if it’s missing).
3.  Copy the files from this repo into that folder.
4.  Rename the style you want to use to **`userChrome.css`**.
    *   *Example:* If you want the default look, rename `style-reddit.css` -> `userChrome.css`.
5.  Restart Firefox.

### Auto-Hide Preset

`style-autohide.css` combines two pieces:

1. **Minimal navbar** — the upstream [firefox-minimal-navbar](https://github.com/luutuankiet/firefox-minimal-navbar) stylesheet. Idle, the toolbar shows only the centred URL as plain text; hovering the toolbar (or the URL results dropdown) brings the buttons back.
2. **Right-side vertical tabs** — collapsed to a 38 px hover strip, expanding to 200 px on pointer over.

1. In `about:config`, set `toolkit.legacyUserProfileCustomizations.stylesheets` to `true`.
2. In Firefox's sidebar settings, enable **Vertical tabs**, move the sidebar to the **right**, and enable **Expand sidebar on hover**.
3. Copy `style-autohide.css` into the active profile's `chrome` folder as `userChrome.css`.
4. Restart Firefox. Hover the right edge to reveal tabs; hover the toolbar to reveal the URL bar buttons.

This browser-chrome CSS is unsupported by Firefox and may need adjustments after browser updates. To restore the previous appearance, select another stylesheet preset and restart Firefox.

## Switching Themes

I use a simple naming convention. If you want to switch styles, just rename the files.

- Want the side-by-side layout? Rename `style-gwfox.css` to `userChrome.css`.
- Want to go back? Rename `style-reddit.css` to `userChrome.css`.

## A Note on Transparency

If you use the translucent themes (`style-reddit.css`), they work best if your OS supports window transparency. On macOS, this usually "just works" if you have `widget.macos.vibrancy` enabled in `about:config`.

---

*This is a personal project. Use it, break it, modify it. If Firefox updates and something looks weird, it probably just needs a small CSS tweak.*
