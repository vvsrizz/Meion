# Components

Components live in groups. A group is a card with a header that folds it.

```lua
local group = tab:AddGroup({ Name = "Combat", Icon = "rbxassetid://..." })
```

`Side` (`"Left"` or `"Right"`) picks a column. By default groups alternate. Narrow pages use a single column.

Group `Icon` also accepts Lucide and Solar names, such as `"lucide:settings-2"` or `"solar:key-linear"`; see [icons.md](icons.md).

Callbacks run in their own thread, so an error in one doesn't affect the UI.

## Toggle

```lua
local toggle = group:AddToggle({
	Name = "Auto Farm",
	Description = "Optional second line",
	Default = false,
	Callback = function(value) end,
})

toggle:Set(true)
toggle:Get()
```

## Button

```lua
local button = group:AddButton({
	Name = "Rejoin",
	Description = "Optional second line",
	Callback = function() end,
})

button:SetName("Rejoining…")
```

## Label

```lua
local label = group:AddLabel("Some text. Long text wraps.")
label:SetText("New text")
```

## Slider

```lua
local slider = group:AddSlider({
	Name = "Walk Speed",
	Min = 16,
	Max = 120,
	Default = 16,
	Increment = 1,
	Suffix = "",
	Callback = function(value) end,
})

slider:Set(50)
slider:Get()
```

The number of decimals follows `Increment` (`0.05` shows two).

## Input

```lua
local input = group:AddInput({
	Name = "Target",
	Default = "",
	Placeholder = "Username",
	Numeric = false,
	ClearOnFocus = false,
	Live = false,
	Callback = function(text) end,
})
```

The callback runs when editing ends, or on every change with `Live = true`. With `Numeric = true` the callback gets a number, and anything that isn't one is reverted.

## Dropdown

```lua
local dropdown = group:AddDropdown({
	Name = "Mode",
	Options = { "Hold", "Always", "Toggle" },
	Default = "Hold",
	Placeholder = "Pick one",
	Callback = function(value) end,
})

dropdown:Set("Always")
dropdown:SetOptions({ "A", "B" })
dropdown:Open()
dropdown:Close()
```

The list opens inside the group. More than five options scroll.

## Multi dropdown

```lua
local parts = group:AddMultiDropdown({
	Name = "Parts",
	Options = { "Head", "Torso", "Legs" },
	Default = { "Head" },
	Callback = function(list) end,
})
```

Same as a dropdown, but values are lists, kept in the order of `Options`. `group:AddDropdown({ Multi = true, ... })` does the same.
