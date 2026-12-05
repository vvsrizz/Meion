<div align="center">

# ❄️ Meion

A dark, quiet UI library for Roblox, written in Luau.

[![Version](https://img.shields.io/badge/version-1.0.0-94d4f2?style=flat-square)](https://github.com/vvsrizz/Meion/releases)
[![Luau](https://img.shields.io/badge/Luau-00A2FF?style=flat-square&logo=lua&logoColor=white)](https://luau.org)
[![Roblox](https://img.shields.io/badge/Roblox-0b0d10?style=flat-square&logo=roblox&logoColor=white)](https://www.roblox.com)
[![Mobile](https://img.shields.io/badge/mobile-supported-78dcaa?style=flat-square)](#)
[![License](https://img.shields.io/badge/license-MIT-8a96a8?style=flat-square)](LICENSE)

[Docs](docs/getting-started.md) · [Components](docs/components.md) · [Key system](docs/key-system.md) · [Icons](docs/icons.md) · [Demo](demo/demo.luau)

</div>

---

## 📦 Install

```lua
local Meion = loadstring(game:HttpGet("https://raw.githubusercontent.com/vvsrizz/Meion/main/src/Meion.luau"))()
```

Using Studio instead? Put [`src/Meion.luau`](src/Meion.luau) in a ModuleScript and `require` it.

## 🚀 Quick start

```lua
local Meion = loadstring(game:HttpGet("https://raw.githubusercontent.com/vvsrizz/Meion/main/src/Meion.luau"))()

local window = Meion:CreateWindow({
	Title = "MY HUB",
	Badges = { { Text = "BETA", Style = "Solid" } },
	Footer = { Discord = "discord.gg/your-invite" },
})

local main = window:AddSection("Main")
local home = main:AddTab({ Name = "Home" })

local farm = home:AddGroup({ Name = "Farming" })
farm:AddToggle({ Name = "Auto Farm", Callback = function(on) print(on) end })
farm:AddSlider({ Name = "Range", Min = 10, Max = 100, Default = 40 })
farm:AddDropdown({ Name = "Target", Options = { "Nearest", "Strongest" }, Default = "Nearest" })

Meion:Notify({ Title = "Loaded", Type = "Success" })
```

## ✨ What's in it

- 🪟 Draggable, resizable window with minimize, maximize and close
- 🧭 Collapsible sidebar with sections, icons and breadcrumbs
- Lucide and Solar icons by name, with PNG caching and offline overrides
- 🧩 Toggles, buttons, labels, sliders, inputs, dropdowns and multi-select dropdowns
- 🗂️ Collapsible groups that sit in two columns and reflow on small screens
- 👋 Welcome screen with the current game, version checks and a live performance graph
- 🔔 Notifications in four tiers, plus confirmation dialogs
- 🔑 Optional key gate with fixed keys, custom boolean validators, server error messages and a copy-link button
- 💊 Minimized bar with live fps and ping
- 🎨 Theme and wording you can override, with the defaults shown here
- 📱 Works with touch and mouse, with larger targets on phones
- 🌫️ Every state is animated: hover, press, select, open, fold

## 🎮 Demo

A UI-only playground with live control values, notifications, confirmation dialogs, window gestures and an on-demand five-second FPS sample. It uses the library's default window settings and font, including the required welcome page, and downloads demo icons into your workspace on first run.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/vvsrizz/Meion/main/demo/demo.luau"))()
```

The **Icon packs** tab shows Lucide and Solar examples. Use names such as `Icon = "lucide:house"` and `Icon = "solar:home-2-linear"` on tabs or groups. Uncached pack icons need internet and executor file APIs; [register Roblox image IDs](docs/icons.md#studio-private-hosting-and-offline-overrides) for Studio.

For the key-gate demo:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/vvsrizz/Meion/main/demo/key-system.luau"))()
```

Unlock with `MEION-DEMO` or `SECOND-DEMO`. Try `bound`, `expired` or `offline` to check error messages. The gate uses the main window's title-bar close control and supports mouse/touch dragging. Your own validator can return `true` or `false, message, code`; see [Key system](docs/key-system.md).

For offline Delta builds and local checks, see [tools/README.md](tools/README.md).

## 📚 Docs

| | |
| --- | --- |
| [Getting started](docs/getting-started.md) | Loading, window options, sections and tabs |
| [Components](docs/components.md) | Groups and everything that goes in them |
| [Notifications and dialogs](docs/notifications-and-dialogs.md) | `Meion:Notify` and `window:Confirm` |
| [Welcome screen](docs/welcome-screen.md) | Supported games, versions, support link |
| [Customization](docs/customization.md) | Theme, fonts and text |
| [Key system](docs/key-system.md) | Fixed keys, custom validators, server errors and copy-link buttons |
| [Icons](docs/icons.md) | Lucide/Solar names, PNG caching and offline/Studio overrides |

## 📝 Changelog

**Unreleased**

- Input listeners run only during active interactions; the welcome graph uses fewer segments and pauses while hidden.
- Animations reuse running targets, combine glow updates, and skip unchanged geometry and digits.
- Every window opens with the welcome page after any configured key gate.
- Optional draggable key gate: fixed keys, custom boolean validators, error messages, clipboard links, timeouts and cancellation.
- Lucide/Solar named icons: asynchronous PNG loading, local caching, bounded requests and developer overrides.
- Numeric image IDs, cached local assets and `getsynasset` fallback.
- New default-settings playground, key-gate demo, offline icon gallery and mocked regression checks.

**1.0.0**: first release.

## 🙏 Credits

- [Space Grotesk](https://github.com/floriankarsten/space-grotesk) by Florian Karsten, under the [SIL Open Font License](assets/fonts/OFL.txt), included as an optional font.
- [Lucide](https://lucide.dev/) and Solar by [480 Design](https://www.figma.com/community/file/1166831539721848736); see [icon notices](assets/icons/NOTICE.md) for licenses and attribution.

## 📄 License

[MIT](LICENSE)
