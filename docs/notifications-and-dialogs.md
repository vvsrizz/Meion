# Notifications and dialogs

## Notifications

```lua
Meion:Notify({
	Title = "Saved",
	Text = "Optional body text.",
	Type = "Success",
	Duration = 3,
	Callback = function() end,
	OnDismiss = function() end,
})
```

`Meion:Notify("Title only")` also works. It returns a handle with `:Dismiss()`.

| Type | Color | Default duration |
| --- | --- | --- |
| `Info` | accent | 5s |
| `Success` | green | 3s |
| `Warning` | amber | 7s |
| `Alert` | red | stays until dismissed |

Notifications stack along the bottom of the screen and work without a window. Hovering one pauses its timer. `Callback` runs when the card is tapped.

## Confirmation dialog

```lua
window:Confirm({
	Title = "Reset settings?",
	Text = "Everything goes back to its default.",
	ConfirmText = "Reset",
	CancelText = "Cancel",
	Danger = true,
	Callback = function(confirmed) end,
})
```

The window dims behind the dialog. Tapping outside it counts as cancel. `Danger` makes the confirm button red.

The × in the title bar uses the same dialog. Turn that off with `ConfirmClose = false`.
