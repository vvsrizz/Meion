local REPO = "https://raw.githubusercontent.com/vvsrizz/Meion/main/"
local Meion = loadstring(game:HttpGet(REPO .. "src/Meion.luau"))()

local function asset(path)
	local file = "Meion/" .. path
	local ok, message = pcall(function()
		if type(isfile) == "function" and isfile(file) then
			return
		end
		assert(type(writefile) == "function" and type(makefolder) == "function", "file APIs unavailable")
		local folder = ""
		for part in string.gmatch(string.match(file, "^(.*)/"), "[^/]+") do
			folder = if folder == "" then part else folder .. "/" .. part
			if type(isfolder) ~= "function" or not isfolder(folder) then
				pcall(makefolder, folder)
			end
		end
		local data = game:HttpGet(REPO .. "assets/" .. path)
		assert(type(data) == "string" and #data > 0, "empty response")
		writefile(file, data)
	end)
	if not ok then
		warn("[Meion playground] " .. path .. ": " .. tostring(message))
	end
	return file
end

local function icon(name)
	return asset("icons/" .. name .. ".png")
end

if _G.MeionDemo then
	_G.MeionDemo:Destroy()
end

local alive = true
local sampling = false
local sampleConnection
local notices = {}
local window = Meion:CreateWindow({
	OnClose = function()
		alive = false
		if sampleConnection then
			sampleConnection:Disconnect()
			sampleConnection = nil
		end
		for _, notice in notices do
			notice:Dismiss()
		end
	end,
})
_G.MeionDemo = window

local function notify(title, text, tier)
	local notice = Meion:Notify({ Title = title, Text = text, Type = tier or "Info" })
	table.insert(notices, notice)
end

local playground = window:AddSection("Playground")
local home = playground:AddTab({ Name = "Start here", Icon = icon("home") })
local controls = playground:AddTab({ Name = "Controls", Icon = icon("sliders") })
local feedback = playground:AddTab({ Name = "Feedback", Icon = icon("eye") })
local diagnostics = window:AddSection("Testing")
local checks = diagnostics:AddTab({ Name = "Runtime checks", Icon = icon("crosshair") })
local icons = diagnostics:AddTab({ Name = "Icon packs", Icon = "solar:widget-2-linear" })

local lucide = icons:AddGroup({ Name = "Lucide / house", Icon = "lucide:house" })
lucide:AddLabel('Use Icon = "lucide:house" on a tab or a group. Named icons load in the background and reuse their PNG cache.')
local lucideSettings = icons:AddGroup({ Name = "Lucide / settings-2", Icon = "lucide:settings-2" })
lucideSettings:AddLabel('Try other Lucide names such as "lucide:shield-check". Register your own Roblox asset IDs for Studio or private hosting.')
local solar = icons:AddGroup({ Name = "Solar / home-2-linear", Icon = "solar:home-2-linear" })
solar:AddLabel('Use Icon = "solar:home-2-linear". Solar names include their style suffix: linear, bold, outline and others.')
local solarKey = icons:AddGroup({ Name = "Solar / key-linear", Icon = "solar:key-linear" })
solarKey:AddLabel("The offline bundle includes this gallery's icons. Other names need internet on first use, then load from the executor workspace.")

local intro = home:AddGroup({ Name = "Your test bench", Icon = icon("home") })
intro:AddLabel("A clean playground for Meion. Every control is interactive, but nothing here changes your character or the game.")
intro:AddButton({ Name = "Try the controls", Callback = function() controls:Select() end })
intro:AddButton({ Name = "Check performance", Callback = function() checks:Select() end })

local guide = home:AddGroup({ Name = "Try these gestures", Icon = icon("user") })
guide:AddLabel("Drag the title bar, resize from an edge, and fold a card by tapping its heading. Collapse the sidebar to check icon alignment.")
guide:AddLabel("Use the title controls to maximize, minimize and restore. Test both taps and drags on the minimized bar.")
guide:AddButton({ Name = "Toggle sidebar", Callback = function() window:ToggleSidebar() end })
guide:AddButton({ Name = "Minimize now", Callback = function() window:SetMinimized(true) end })

local state = {
	Enabled = false,
	Strength = 35,
	Delay = 0.25,
	Mode = "Balanced",
	Layers = { "Labels" },
	Nickname = "Explorer",
	Limit = 12,
}
local output = home:AddGroup({ Name = "Live values", Icon = icon("sliders") })
local summary = output:AddLabel("")
local events = output:AddLabel("No interactions yet.")
local eventCount = 0

local function render()
	summary:SetText(string.format(
		"%s | %s\nStrength: %s%% | Delay: %ss\nMode: %s | Limit: %s\nLayers: %s",
		state.Nickname, if state.Enabled then "Enabled" else "Disabled",
		tostring(state.Strength), tostring(state.Delay), state.Mode,
		tostring(state.Limit), if #state.Layers > 0 then table.concat(state.Layers, ", ") else "None"
	))
end

local function changed(key, value)
	if not alive then
		return
	end
	state[key] = value
	eventCount += 1
	events:SetText("Callbacks: " .. eventCount .. " | Last changed: " .. key)
	render()
end
render()
output:AddButton({ Name = "Print values", Callback = function() print("[Meion playground]", state) end })

local switches = controls:AddGroup({ Name = "Switches & sliders", Icon = icon("sliders") })
local enabled = switches:AddToggle({
	Name = "Preview enabled", Description = "Updates the live values on Start here",
	Default = state.Enabled, Callback = function(value) changed("Enabled", value) end,
})
local strength = switches:AddSlider({
	Name = "Strength", Min = 0, Max = 100, Default = state.Strength, Suffix = "%",
	Callback = function(value) changed("Strength", value) end,
})
local delay = switches:AddSlider({
	Name = "Delay", Min = 0.05, Max = 2, Increment = 0.05, Default = state.Delay, Suffix = "s",
	Callback = function(value) changed("Delay", value) end,
})

local selections = controls:AddGroup({ Name = "Lists & fields", Icon = icon("user") })
local mode = selections:AddDropdown({
	Name = "Preset", Options = { "Quiet", "Balanced", "Detailed", "Compact", "Wide", "Custom", "Experimental" },
	Default = state.Mode, Callback = function(value) changed("Mode", value) end,
})
local layers = selections:AddMultiDropdown({
	Name = "Visible layers", Options = { "Labels", "Markers", "Guides", "Distances", "Highlights", "Bounds" },
	Default = table.clone(state.Layers), Callback = function(value) changed("Layers", value) end,
})
selections:AddInput({
	Name = "Nickname", Default = state.Nickname, Placeholder = "Enter any name", Live = true,
	Callback = function(value) changed("Nickname", value) end,
})
selections:AddInput({
	Name = "Item limit", Default = tostring(state.Limit), Numeric = true,
	Callback = function(value) changed("Limit", value) end,
})

local actions = controls:AddGroup({ Name = "Handle methods", Icon = icon("crosshair") })
actions:AddButton({
	Name = "Apply a sample preset",
	Description = "Tests Set on toggles, sliders and dropdowns",
	Callback = function()
		enabled:Set(true)
		strength:Set(80)
		delay:Set(0.5)
		mode:Set("Detailed")
		layers:Set({ "Labels", "Guides", "Bounds" })
	end,
})
actions:AddButton({ Name = "Open preset list", Callback = function() mode:Open() end })
actions:AddButton({ Name = "Show live values", Callback = function() home:Select() end })

local toasts = feedback:AddGroup({ Name = "Notification gallery", Icon = icon("eye") })
for _, tier in { "Info", "Success", "Warning", "Alert" } do
	local notificationTier = tier
	toasts:AddButton({
		Name = notificationTier .. " notification",
		Callback = function()
			notify(notificationTier .. " preview", if notificationTier == "Alert" then "This stays until dismissed. Tap its close control." else "Tap, dismiss, or let the timer finish.", notificationTier)
		end,
	})
end

local dialogs = feedback:AddGroup({ Name = "Confirmation flow", Icon = icon("user") })
local result = dialogs:AddLabel("Waiting for a decision.")
dialogs:AddButton({
	Name = "Open confirmation",
	Callback = function()
		window:Confirm({
			Title = "Apply this preview?", Text = "No game settings will be changed. Choose either action to test the result.",
			ConfirmText = "Apply", CancelText = "Keep current",
			Callback = function(confirmed)
				if alive then
					result:SetText(if confirmed then "Confirmed: preview applied." else "Canceled: nothing changed.")
				end
			end,
		})
	end,
})

local performance = checks:AddGroup({ Name = "Frame-rate sample", Icon = icon("crosshair") })
local sampleResult = performance:AddLabel("Idle. No demo frame listener is running.")
performance:AddLabel("Take a five-second sample, then repeat with the same game and camera after obfuscation. This measures the whole client, not just the UI.")
performance:AddButton({
	Name = "Sample FPS for 5 seconds",
	Callback = function()
		if sampling or not alive then
			return
		end
		sampling = true
		local frames, elapsed, worst = 0, 0, 0
		sampleResult:SetText("Sampling... keep your camera and scene consistent.")
		sampleConnection = game:GetService("RunService").RenderStepped:Connect(function(dt)
			frames += 1
			elapsed += dt
			worst = math.max(worst, dt)
			if elapsed >= 5 then
				sampleConnection:Disconnect()
				sampleConnection = nil
				sampling = false
				if alive then
					sampleResult:SetText(string.format("Average: %.1f fps\nSlowest frame: %.1f ms\nSample complete. Listener disconnected.", frames / elapsed, worst * 1000))
				end
			end
		end)
	end,
})

local assets = checks:AddGroup({ Name = "Asset & layout checks", Icon = icon("home") })
assets:AddLabel("You should see home, sliders, eye, crosshair and user icons across these tabs and cards. The repeated home icon also exercises cached asset registration.")
assets:AddLabel("Blank local icons? Check Meion/icons in the executor workspace and support for getcustomasset or getsynasset. The offline build includes the files.")
assets:AddLabel("This demo uses the library's default window settings and font. Continue past the welcome page, then minimize to check the rolling FPS/ping counters.")
assets:AddButton({ Name = "Toggle maximized", Callback = function() window:ToggleMaximized() end })

home:Select()
