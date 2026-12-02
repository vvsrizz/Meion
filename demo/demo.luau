local REPO = "https://raw.githubusercontent.com/vvsrizz/Meion/main/"
local Meion = loadstring(game:HttpGet(REPO .. "src/Meion.luau"))()

local FOLDER = "Meion/"

local function asset(path)
	local file = FOLDER .. path
	if isfile and not isfile(file) and writefile and makefolder then
		local folder = string.match(file, "^(.*)/")
		local built = ""
		for part in string.gmatch(folder, "[^/]+") do
			built = if built == "" then part else built .. "/" .. part
			if not isfolder(built) then
				makefolder(built)
			end
		end
		local ok, data = pcall(game.HttpGet, game, REPO .. "assets/" .. path)
		if ok then
			writefile(file, data)
		end
	end
	return file
end

local function icon(name)
	return asset("icons/" .. name .. ".png")
end

Meion:UseFont("SpaceGrotesk", {
	Regular = asset("fonts/SpaceGrotesk-Regular.ttf"),
	Medium = asset("fonts/SpaceGrotesk-Medium.ttf"),
	SemiBold = asset("fonts/SpaceGrotesk-SemiBold.ttf"),
	Bold = asset("fonts/SpaceGrotesk-Bold.ttf"),
})

if _G.MeionDemo then
	_G.MeionDemo:Destroy()
end

local window = Meion:CreateWindow({
	Name = "MeionDemo",
	Title = "MEION",
	Badges = {
		{ Text = "DEMO", Style = "Solid" },
		{ Text = "v" .. Meion.Version, Style = "Outline" },
	},
	Welcome = {
		Message = "This is the Meion demo. Every tab shows a different part of the library.",
		Games = {
			[game.PlaceId] = { Version = game.PlaceVersion - 2 },
		},
		OnContinue = function()
			Meion:Notify({ Title = "Welcome back", Type = "Success" })
		end,
	},
})
_G.MeionDemo = window

local function log(...)
	print("[Meion demo]", ...)
end

local main = window:AddSection("Main")

local general = main:AddTab({ Name = "General", Icon = icon("home") })

local tools = general:AddGroup({ Name = "Tools", Icon = icon("sliders") })
tools:AddButton({ Name = "Panic", Callback = function() log("Panic") end })
tools:AddButton({ Name = "Rejoin Server", Description = "Hops back into this server", Callback = function() log("Rejoin") end })
tools:AddToggle({ Name = "Auto Claim Rewards", Callback = function(on) log("Auto Claim", on) end })
tools:AddToggle({ Name = "Announce Death Counter", Default = true, Callback = function(on) log("Announce", on) end })

local about = general:AddGroup({ Name = "About", Icon = icon("user") })
about:AddLabel("Meion is a UI library for Roblox. This demo uses every component it ships with.")
about:AddButton({ Name = "Print Version", Callback = function() log("Meion", Meion.Version) end })

local combat = main:AddTab({ Name = "Combat", Icon = icon("crosshair") })

local aim = combat:AddGroup({ Name = "Aim", Icon = icon("crosshair") })
aim:AddToggle({ Name = "Enabled", Callback = function(on) log("Aim", on) end })
aim:AddToggle({ Name = "Prediction", Description = "Leads moving targets", Default = true, Callback = function(on) log("Prediction", on) end })
aim:AddSlider({ Name = "Smoothness", Min = 0, Max = 100, Default = 65, Callback = function(value) log("Smoothness", value) end })
aim:AddDropdown({
	Name = "Mode",
	Options = { "Hold", "Always", "Toggle" },
	Default = "Hold",
	Callback = function(mode) log("Mode", mode) end,
})
aim:AddMultiDropdown({
	Name = "Target Parts",
	Options = { "Head", "Torso", "Arms", "Legs" },
	Default = { "Head", "Torso" },
	Callback = function(parts) log("Target Parts", table.concat(parts, ", ")) end,
})

local lock = combat:AddGroup({ Name = "Lock On", Icon = icon("eye") })
lock:AddToggle({ Name = "Enabled", Callback = function(on) log("Lock On", on) end })
lock:AddSlider({
	Name = "Speed",
	Min = 0.1,
	Max = 2,
	Increment = 0.05,
	Default = 0.6,
	Suffix = "s",
	Callback = function(value) log("Speed", value) end,
})
lock:AddDropdown({
	Name = "Priority",
	Options = { "Closest", "Lowest Health", "Cursor" },
	Placeholder = "Pick a priority",
	Callback = function(priority) log("Priority", priority) end,
})
lock:AddInput({ Name = "Whitelist", Placeholder = "Usernames, comma separated", Callback = function(text) log("Whitelist", text) end })

local visuals = window:AddSection("Visuals")

local esp = visuals:AddTab({ Name = "ESP", Icon = icon("eye") })
local players = esp:AddGroup({ Name = "Players", Icon = icon("user") })
players:AddToggle({ Name = "Boxes", Callback = function(on) log("Boxes", on) end })
players:AddToggle({ Name = "Names", Default = true, Callback = function(on) log("Names", on) end })
players:AddToggle({ Name = "Distance", Callback = function(on) log("Distance", on) end })

local player = visuals:AddTab({ Name = "Player", Icon = icon("user") })
local movement = player:AddGroup({ Name = "Movement", Icon = icon("user") })
movement:AddToggle({ Name = "Infinite Jump", Callback = function(on) log("Infinite Jump", on) end })
movement:AddSlider({ Name = "Walk Speed", Min = 16, Max = 120, Default = 16, Callback = function(value) log("Walk Speed", value) end })
movement:AddInput({ Name = "Jump Power", Default = "50", Placeholder = "50", Numeric = true, Callback = function(value) log("Jump Power", value) end })
movement:AddDropdown({
	Name = "Teleport To",
	Options = { "Spawn", "Shop", "Arena", "Boss Room", "Lobby", "Secret Base", "Docks", "Tower" },
	Placeholder = "Choose a place",
	Callback = function(place) log("Teleport To", place) end,
})
movement:AddButton({ Name = "Reset Character", Callback = function() log("Reset") end })

local settings = window:AddSection("Settings")

local interface = settings:AddTab({ Name = "Interface", Icon = icon("sliders") })

local notifications = interface:AddGroup({ Name = "Notifications", Icon = icon("eye") })
notifications:AddButton({
	Name = "Info",
	Callback = function()
		Meion:Notify({ Title = "Config loaded", Text = "Your settings for this game were restored.", Type = "Info" })
	end,
})
notifications:AddButton({
	Name = "Success",
	Callback = function()
		Meion:Notify({ Title = "Saved", Type = "Success" })
	end,
})
notifications:AddButton({
	Name = "Warning",
	Callback = function()
		Meion:Notify({ Title = "Game updated", Text = "This place changed since the script was built.", Type = "Warning" })
	end,
})
notifications:AddButton({
	Name = "Alert",
	Callback = function()
		Meion:Notify({ Title = "Heads up", Text = "Alerts stay until you dismiss them.", Type = "Alert" })
	end,
})

local windowGroup = interface:AddGroup({ Name = "Window", Icon = icon("sliders") })
windowGroup:AddButton({ Name = "Toggle Sidebar", Callback = function() window:ToggleSidebar() end })
windowGroup:AddButton({
	Name = "Reset Settings",
	Description = "Shows a confirmation dialog",
	Callback = function()
		window:Confirm({
			Title = "Reset all settings?",
			Text = "Every toggle, slider and dropdown goes back to its default.",
			ConfirmText = "Reset",
			Danger = true,
			Callback = function(confirmed)
				Meion:Notify({ Title = if confirmed then "Settings reset" else "Nothing changed" })
			end,
		})
	end,
})
