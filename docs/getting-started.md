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
| `Welcome` | `{}` | Welcome screen, see [welcome-screen.md](welcome-screen.md). `false` skips it. |
| `Footer` | `{}` | `{ Discord = "discord.gg/…", Executor = "name" }`. `false` hides the footer. |
| `PillStats` | `true` | Show fps and ping on the minimized bar. |
| `ConfirmClose` | `true` | Ask before closing from the × button. |
| `Theme` | | Theme overrides, see [customization.md](customization.md). |
| `Text` | | Wording overrides, see [customization.md](customization.md). |
| `Name` | `"Meion"` | Name of the ScreenGui. |
| `DisplayOrder` | `100` | ScreenGui display order. |
| `OnClose` | | Called once after the window is gone. |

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

`window:AddTab` adds a tab without a section header. The first tab is selected automatically. Icons can be Roblox asset ids or file paths in the executor workspace.

A tab has `tab.Content` (its page) and `tab:Select()`. Most things go into groups, see [components.md](components.md).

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
