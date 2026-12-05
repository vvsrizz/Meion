# Getting started

## Loading

From an executor:

```lua
local Meion = loadstring(game:HttpGet("https://raw.githubusercontent.com/vvsrizz/Meion/main/src/Meion.luau"))()
```

In Studio, put `src/Meion.luau` in a ModuleScript and `require` it from a LocalScript.

## A window

```lua
local window = Meion:CreateWindow({
	Title = "My Hub",
})
```

All options are optional.

| Option | Default | Notes |
| --- | --- | --- |
| `Title` | `""` | Shown in the title bar, the loader and the minimized bar. |
| `Badges` | none | Up to three, see below. |
| `Breadcrumbs` | `true` | Shows `/ <current tab>` after the title. |
| `Size` | fits the screen | `Vector2`. Clamped to the screen. |
| `Position` | centered | `Vector2`, top-left corner in pixels. |
| `SidebarCollapsed` | `true` | Start with the sidebar showing icons only. |
| `Loading` | `true` | Loader before the window opens. `false` skips it, `{ Duration = 2 }` retimes it. |
| `Welcome` | `{}` | Required welcome screen configuration, see [welcome-screen.md](welcome-screen.md). It cannot be skipped with `false`. |
| `Footer` | `{}` | `{ Discord = "discord.gg/…", Executor = "name" }`. `false` hides the footer. |
| `PillStats` | `true` | Show fps and ping on the minimized bar. |
| `ConfirmClose` | `true` | Ask before closing from the × button. |
| `Theme` | | Theme overrides, see [customization.md](customization.md). |
| `Text` | | Wording overrides, see [customization.md](customization.md). |
| `Name` | `"Meion"` | Name of the ScreenGui. |
| `DisplayOrder` | `100` | ScreenGui display order. |
| `OnClose` | | Called once after the window is gone. |
| `KeySystem` | none | Optional key gate before window creation; see [key-system.md](key-system.md). `CreateWindow` yields and returns `nil` on cancel. |

### Badges

```lua
Badges = {
	{ Text = "BETA", Style = "Solid" },
	{ Text = "v1.0", Style = "Outline" },
	{ Text = "FREE", Style = "Soft", Color = Color3.fromRGB(130, 220, 170) },
}
```

`Style` is `"Solid"`, `"Outline"` or `"Soft"` (default). `Color` is optional. Change them later with `window:SetBadges(list)`.

## Sections and tabs

```lua
local main = window:AddSection("Main")
local general = main:AddTab({ Name = "General", Icon = "rbxassetid://..." })
```

`window:AddTab` adds a tab without a section header. The first tab is selected automatically. Icons can be Roblox content URLs, numeric asset IDs (numbers or strings), or file paths relative to the executor workspace. Local files require `getcustomasset` or `getsynasset`; successful registrations are cached. Copy the actual files too: a path alone does not download an icon. HTTP URLs are passed to Roblox, which may not support arbitrary image hosts.

Lucide and Solar names are also supported, for example `Icon = "lucide:house"` or `Icon = "solar:home-2-linear"`. They load PNGs asynchronously and cache them locally. See [icons.md](icons.md) for requirements, offline/Studio overrides and licensing.

A tab has `tab.Content` (its page) and `tab:Select()`. Most things go into groups, see [components.md](components.md).

## Obfuscation and performance

Prefer leaving the UI library outside heavy VM obfuscation and protecting only your application logic. Virtualizing input callbacks, graph calculations and animation helpers can multiply their cost; no UI can guarantee a frame rate under every obfuscator. Preserve Roblox method names, executor API globals and public table keys such as `Icon`, `AddTab` and `Set` across the library/caller boundary. Obfuscator-specific macros are not required by Meion.

Every window starts with the welcome screen. The default graph uses 32 samples at two updates per second, pauses while loading or minimized, and stops after Continue. `PillStats = false` disables minimized statistics. Input movement/release listeners run only during an active interaction.

Animations keep one interruptible tween per property. Repeated requests for the same target and timing reuse the running tween instead of restarting it. Glow updates are coalesced, and unchanged gradient sections, digit animations and rounded window/sidebar geometry are skipped without reducing animation frame rate.

Build an offline test with `bash tools/bundle-delta.sh`. It writes `/sdcard/delta/Scripts/Meion Demo.luau` and copies assets into `/sdcard/Delta/Workspace/Meion`. Run that script in Delta to compare normal and obfuscated builds in the same game. Check the welcome graph, icons, sidebar, dragging/resizing, controls, notifications, minimize/restore and repeated destroy/reload. The playground uses default window settings and fonts; its controls update demo values without changing gameplay.

## Window methods

| Method | |
| --- | --- |
| `SetTitle(text)` | |
| `SetBadges(list)` | |
| `SelectTab(tab)` | |
| `SetMinimized(bool)`, `ToggleMinimized()`, `IsMinimized()` | Minimized windows become a small bar. Tap it to restore, drag it to move. |
| `SetMaximized(bool)`, `ToggleMaximized()`, `IsMaximized()` | |
| `SetSidebarCollapsed(bool)`, `ToggleSidebar()`, `IsSidebarCollapsed()` | |
| `Notify(options)` | Same as `Meion:Notify`. |
| `Confirm(options)` | See [notifications-and-dialogs.md](notifications-and-dialogs.md). |
| `Close()` | Fades out, then destroys. |
| `Destroy()` | Removes the window immediately. |
