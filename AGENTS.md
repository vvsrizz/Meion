# AGENTS.md

Notes for anyone (person or coding agent) working on Meion. The source has no comments, so this file is where the reasoning lives.

## Layout

| Path | What it is |
| --- | --- |
| `src/Meion.luau` | The whole library, one file. Returns the `Meion` table. |
| `demo/demo.luau` | Demo that loads Meion from GitHub and uses every component. |
| `docs/` | User-facing documentation. |
| `assets/icons/` | Tab and group icons used by the demo (white PNGs, tinted in game). |
| `assets/fonts/` | Optional Space Grotesk (OFL), loaded with `Meion:UseFont`. |
| `tools/` | Asset scripts and a local test bundler (see below). |

Meion ships as a single file so it can be loaded with `loadstring(game:HttpGet(...))()` as well as `require` in Studio. Keep it that way unless a bundling step is added.

## Testing

Visual changes are checked by running the demos in an executor. The optional key-system and icon harnesses test logic and lifecycle with mocked Roblox services; they do not render the UI. See `tools/README.md` for commands.

- `bash tools/bundle-delta.sh [output]` copies `assets/` into the executor workspace and writes the demo with the library inlined, so it runs offline. Defaults target the Delta executor on Android; pass an output path and set `DELTA_ASSETS` for other setups.
- `python3 tools/make_icons.py assets/icons [size]` renders the line icons. Icons are defined as segments and arcs in `ICONS`.
- After moving code around, check that no top-level local is used above its definition. In Luau that silently becomes a nil global and fails at runtime.
- `node tools/test-key-system.mjs` compiles the library/demos and tests key-gate behavior using `luau-web`. Install that optional package separately; `LUAU_WEB_MODULE=/absolute/path/to/luau-web/src/index.js` lets the harness use an external install without adding a project dependency.
- `node tools/test-icons.mjs` uses the same optional runtime to check named-icon caching, async assignment, throttling and cleanup. `python3 tools/fetch-icon-packs.py [pack:name ...]` downloads PNGs for offline builds; preserve the icon license notices.

## Design rules

These are deliberate. Changing one is a design decision, not a cleanup.

**Look**
- Dark, flat, cool backgrounds. No background gradients.
- One faint white hairline around the window. The title and footer separators run edge to edge into it in the same color. No other outlines or separators; the sidebar has none.
- Shadows are concentric rounded frames, never images, and stay faint.
- Badges are squircles (radius about a third of their height). One solid badge leads; the rest are outlined.
- The selected tab gets a short accent underline, not a background block.
- No logos or decorative icons in chrome. Notifications carry no icons; their tier shows as the color of the timer bar.
- The minimized window is a small squircle bar, not a full pill.

**Motion**
- Every state change animates (hover, press, select, open, fold). Use the named `Motion` timings.
- Animations are interruptible. A new state retargets cleanly and never queues.
- Press feedback is color or tint only. No scale-down "squish" anywhere.
- Entrances rise a few pixels and fade, with small staggers. Nothing bounces on press.

**Platforms**
- Mouse and touch share one input path (`bindStates`, `bindGesture`). Hover is never required.
- Compact mode (touch-first or a small screen) uses larger hit targets and keeps groups in two columns where they fit.
- Notifications sit along the bottom: bottom-right on PC, bottom-center on phones.
- The window never exceeds `MaxFraction` of the screen, including when maximized.

**Customization**
- Branding and wording are never hardcoded. Visible text comes from `DefaultText` and can be overridden per window with `options.Text`.
- Colors, fonts and radii live in `Theme`. Style tables copy theme values, so `syncLooks()` must cover any new style field that reads from `Theme`. `Meion:SetTheme` calls it.

## Architecture

The file is ordered: services, theme and style tables, utilities, `Maid`, interaction helpers, the `Window` class (title bar, sidebar, pages, components, welcome screen, loader, pill), notifications, then the public API.

**Tweens.** `tween()` keeps one tween per instance and property, so a hover tween can interrupt a fade without freezing other properties. Use it (or `setNow()`) instead of `TweenService` directly.

**Fades are snapshots.** `snapshotTransparency()` records every visible transparency under an instance so a whole tree can fade together. Anything invisible at rest should sit at transparency 1 so snapshots skip it. Snapshots taken mid-fade read the wrong values; the welcome entrance records its resting values at creation for that reason.

**Window geometry.** Drag, resize, minimize and maximize only call `_commit()`, which clamps and stores the target. A `RenderStepped` follower eases the visible frame toward it and rounds to whole pixels. Resizing commits instantly. While minimized, `_targetFrame()` returns the pill bounds.

**Hairlines and drag glow.** The outline's look lives in a UIGradient on the `UIStroke` (the stroke's own transparency stays 0 for fades). NumberValues for base brightness, separator glow and outline glow are rendered into gradients by `_renderHairlines()`.

**Sizing inside groups.** Nothing inside the groups area uses `AutomaticSize`. It counts clipped descendants, which breaks folding and inline dropdowns. Rows register with `group._track()`, and `relayout()` sums their pixel heights. Labels size from `TextBounds`, and columns size from their cards in `_sizeColumns()`. Anything clipped away must also be set `Visible = false`.

**Sidebar.** Width animates through a NumberValue handled by `_layoutSidebar()`. Sections and rows are positioned by hand in `_layoutRows()`, which lets folding and the icon column animate. The tab list shifts in icon mode so the first icon centers on the first page row.

**Welcome screen.** It sits under the title bar and stands in for the body (`_chromeParts()`) until Continue. Its entrance waits for the window to stop growing, because the layout re-runs every frame while it grows.

**Key gate.** `CreateWindow` runs `runKeyGate` before `Window.new` when `KeySystem` is configured. It yields until a strict boolean validation succeeds or the gate is canceled; cancellation returns nil. Keep it isolated from main-window construction, with a separate Maid and no persistent frame loop. Its title-bar control reuses `_createControl`; a geometry adapter reuses `_commit`, `_constrain` and the interruptible follower. Attempt tokens invalidate late validator results after timeout/cancel. `Validate` takes precedence over local keys and never falls back on failure. No automatic HWID collection, key persistence or validation HTTP requests; the caller owns server validation and sensitive context.

**Assets.** `resolveAsset()` passes Roblox content ids through and loads anything else with `getcustomasset`. `Meion:UseFont` writes a font-family JSON next to the font files. Both fall back quietly in Studio.

**Named icons.** `lucide:name` and `solar:name` are resolved to white PNGs through wsrv/Iconify, never SVG content IDs. `bindIcon` performs work off the UI-construction path, deduplicates names, caps HTTP concurrency at three, and skips updates after window/image destruction. PNGs live at `Meion/icons/<pack>/<name>.png`. `RegisterIcons` overrides pack names with developer-owned Roblox IDs or paths for Studio/private/offline use; register before loading. Failures are cached per library instance. Keep pack names validated, preserve license attribution and never send key-system data to icon services.

## Adding a component

1. Write `Window:_addThing(group, options)`. Build the row with `_createRow(group, height)`, or `_createRow(group, height, true)` for rows whose controls handle input themselves. Use `_rowText` or `_fieldName`/`_fieldBox` for labels and boxes.
2. Drive states with `bindStates`, animate every state with `tween`, and size everything in pixels.
3. Run callbacks through `safeCallback` and return a small handle (`Set`, `Get`, and so on).
4. Expose it on the group in `_addGroup`, document it in `docs/`, and add it to the demo.

## Releases

Bump `Meion.Version`, update the changelog section in `README.md`, then tag the commit (`vX.Y.Z`).
