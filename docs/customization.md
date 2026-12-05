# Customization

## Theme

```lua
Meion:SetTheme({
	Accent = Color3.fromRGB(255, 170, 120),
	Background = Color3.fromRGB(10, 10, 12),
	Radius = 12,
})
```

Or pass the same table as `Theme` to `CreateWindow`. Theme changes apply to windows created afterwards. Anything left out keeps its default.

| Keys | |
| --- | --- |
| `Background`, `Surface`, `SurfaceHover`, `SurfacePressed`, `SurfaceActive` | Window, cards and row states. |
| `TextPrimary`, `TextHeader`, `TextMuted` | Text, from strongest to quietest. |
| `Accent`, `Success`, `Warning`, `Danger`, `DangerText` | Highlights and notification colors. |
| `Border` | Scrollbars. |
| `Hairline`, `HairlineTransparency`, `HairlineActiveTransparency` | The outline around the window. |
| `Shadow`, `ShadowLayers`, `ShadowStep`, `ShadowLayerTransparency`, `ShadowOffsetY` | The drop shadow. |
| `Radius`, `ControlRadius`, `BadgeRadius` | Corner radii in pixels. |
| `FontRegular`, `FontMedium`, `FontSemiBold`, `FontBold` | `Font` objects. |
| `FontFamily` | Shortcut that sets all four fonts from one family. |

`Meion.Theme` holds the current values.

## Fonts

To use a font file from the executor workspace:

```lua
Meion:UseFont("SpaceGrotesk", {
	Regular = "MyHub/fonts/SpaceGrotesk-Regular.ttf",
	Medium = "MyHub/fonts/SpaceGrotesk-Medium.ttf",
	SemiBold = "MyHub/fonts/SpaceGrotesk-SemiBold.ttf",
	Bold = "MyHub/fonts/SpaceGrotesk-Bold.ttf",
})
```

Call it before `CreateWindow`. It needs `writefile` and either `getcustomasset` or `getsynasset`. It returns `false` and keeps the default font if these APIs are unavailable or loading fails. The playground uses the default font; the included Space Grotesk files are optional.

## Text

Every built-in word can be changed per window:

```lua
Meion:CreateWindow({
	Text = {
		Collapse = "Hide",
		Continue = "Let's go",
		CloseTitle = "Leave %s?",
	},
})
```

`Meion.Text` lists every key with its default. Keys containing `%s` or `%d` are format strings.

Key-gate wording can be set in `KeySystem.Text`; see [key-system.md](key-system.md). Tab and group icon colors follow the theme, including [Lucide and Solar icons](icons.md).
