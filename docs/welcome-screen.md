# Welcome screen

After the loader, the window shows a welcome screen before the tabs. It greets the player, shows the current game and live performance, and links to support. Continue opens the hub.

```lua
Meion:CreateWindow({
	Title = "My Hub",
	Welcome = {
		Message = "Thanks for using My Hub.",
		Games = {
			[1234567890] = { Name = "Some Game", Version = 1520 },
		},
		MaxVersionDrift = 0,
		Discord = "discord.gg/your-invite",
		ContinueText = "Continue",
		UnsupportedText = "This game isn't supported yet.",
		OnContinue = function() end,
	},
})
```

| Field | Notes |
| --- | --- |
| `Message` | Shown under the player's name. |
| `Games` | Keyed by place id or universe id. `Name` is optional; without it the place name is looked up. `Version` is the place version the script was built for. |
| `MaxVersionDrift` | How many place updates past `Version` are fine before a warning shows. Defaults to 0. |
| `Discord` | Support invite. Defaults to `Footer.Discord`. Tapping it copies the link. |
| `ContinueText`, `UnsupportedText` | Wording for those two spots. Everything else is in `Text`, see [customization.md](customization.md). |
| `OnContinue` | Called when the player continues. |

Every window opens with the welcome page. `Welcome` accepts a configuration table; omitting it (or passing `false`) uses the defaults rather than skipping the page. Continue opens the tabs.
