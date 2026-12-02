<div align="center">

# ❄️ Meion

A dark, quiet UI library for Roblox, written in Luau.

[![Version](https://img.shields.io/badge/version-1.0.0-94d4f2?style=flat-square)](https://github.com/vvsrizz/Meion/releases)
[![Luau](https://img.shields.io/badge/Luau-00A2FF?style=flat-square&logo=lua&logoColor=white)](https://luau.org)
[![Roblox](https://img.shields.io/badge/Roblox-0b0d10?style=flat-square&logo=roblox&logoColor=white)](https://www.roblox.com)
[![Mobile](https://img.shields.io/badge/mobile-supported-78dcaa?style=flat-square)](#)
[![License](https://img.shields.io/badge/license-MIT-8a96a8?style=flat-square)](LICENSE)

[Docs](docs/getting-started.md) · [Components](docs/components.md) · [Customization](docs/customization.md) · [Demo](demo/demo.luau)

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
- 🧩 Toggles, buttons, labels, sliders, inputs, dropdowns and multi-select dropdowns
- 🗂️ Collapsible groups that sit in two columns and reflow on small screens
- 👋 Welcome screen with the current game, version checks and a live performance graph
- 🔔 Notifications in four tiers, plus confirmation dialogs
- 💊 Minimized bar with live fps and ping
- 🎨 Theme and wording you can override, with the defaults shown here
- 📱 Works with touch and mouse, with larger targets on phones
- 🌫️ Every state is animated: hover, press, select, open, fold

## 🎮 Demo

Runs every component in one window. It downloads the demo icons and font into your workspace on first run.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/vvsrizz/Meion/main/demo/demo.luau"))()
```

## 📚 Docs

| | |
| --- | --- |
| [Getting started](docs/getting-started.md) | Loading, window options, sections and tabs |
| [Components](docs/components.md) | Groups and everything that goes in them |
| [Notifications and dialogs](docs/notifications-and-dialogs.md) | `Meion:Notify` and `window:Confirm` |
| [Welcome screen](docs/welcome-screen.md) | Supported games, versions, support link |
| [Customization](docs/customization.md) | Theme, fonts and text |

## 📝 Changelog

**1.0.0**: first release.

## 🙏 Credits

- [Space Grotesk](https://github.com/floriankarsten/space-grotesk) by Florian Karsten, under the [SIL Open Font License](assets/fonts/OFL.txt), used by the demo.

## 📄 License

[MIT](LICENSE)
