local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local FONT_FAMILY = "rbxasset://fonts/families/BuilderSans.json"

local Theme = {
	Background = Color3.fromRGB(6, 7, 10),
	Surface = Color3.fromRGB(13, 15, 19),
	SurfaceHover = Color3.fromRGB(18, 21, 26),
	SurfacePressed = Color3.fromRGB(15, 18, 22),
	SurfaceActive = Color3.fromRGB(24, 28, 35),
	Border = Color3.fromRGB(30, 35, 42),
	TextPrimary = Color3.fromRGB(230, 238, 246),
	TextHeader = Color3.fromRGB(140, 152, 168),
	TextMuted = Color3.fromRGB(98, 110, 126),
	Accent = Color3.fromRGB(148, 212, 242),
	Danger = Color3.fromRGB(240, 116, 128),
	DangerText = Color3.fromRGB(255, 200, 205),
	Warning = Color3.fromRGB(240, 190, 110),
	Success = Color3.fromRGB(120, 220, 170),
	Shadow = Color3.fromRGB(0, 0, 0),

	Hairline = Color3.fromRGB(255, 255, 255),
	HairlineTransparency = 0.92,
	HairlineActiveTransparency = 0.8,

	FontRegular = Font.new(FONT_FAMILY, Enum.FontWeight.Regular),
	FontMedium = Font.new(FONT_FAMILY, Enum.FontWeight.Medium),
	FontSemiBold = Font.new(FONT_FAMILY, Enum.FontWeight.SemiBold),
	FontBold = Font.new(FONT_FAMILY, Enum.FontWeight.Bold),

	Radius = 10,
	ControlRadius = 6,
	BadgeRadius = 5,

	ShadowLayers = 12,
	ShadowStep = 2,
	ShadowLayerTransparency = 0.98,
	ShadowOffsetY = 3,
}

local Motion = {
	Fast = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Base = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
	Slow = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	Pop = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
	Morph = TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
	Exit = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In),

	LoaderSheen = TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1),
	LoaderOut = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In),

	GlowSpread = TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
	GlowOutline = TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0.18),
	GlowRetract = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	GlowRetractLine = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.12),

	FollowSpeed = 24,
}

local COMPACT_BREAKPOINT = Vector2.new(720, 480)
local Metrics = {
	Regular = {
		TitleHeight = 40,
		TitleTextSize = 16,
		BadgeHeight = 16,
		BadgeTextSize = 10,
		ControlSize = 26,
		ControlGap = 4,
		ControlsRight = 8,
		GlyphScale = 1,
		EdgeHandle = 8,
		CornerHandle = 20,
		MinSize = Vector2.new(420, 240),
		Margin = 8,
		MaxFraction = 0.75,
		DefaultSize = Vector2.new(620, 400),
		DefaultFraction = 0.62,
		GripScale = 1,
		GripIdleTransparency = 0.55,

		SidebarWidth = 188,
		SidebarPadding = 10,
		SectionHeaderHeight = 24,
		SectionTextSize = 11,
		SectionGap = 10,
		TabHeight = 28,
		TabGap = 2,
		TabInset = 10,
		IconSize = 14,
		IconGap = 9,
		TabTextSize = 13,
		IndicatorOffset = 8,
		FooterGap = 6,

		FooterHeight = 26,
		FooterTextSize = 11,

		ItemHeight = 36,
		RowTextSize = 13,
		DescriptionTextSize = 11,
		CheckboxSize = 18,
		ControlHeight = 30,
		OptionHeight = 28,
		PillHeight = 34,
		PillTextSize = 14,
		MinColumnWidth = 250,
	},
	Compact = {
		TitleHeight = 46,
		TitleTextSize = 16,
		BadgeHeight = 16,
		BadgeTextSize = 10,
		ControlSize = 32,
		ControlGap = 4,
		ControlsRight = 6,
		GlyphScale = 1.15,
		EdgeHandle = 16,
		CornerHandle = 40,
		MinSize = Vector2.new(340, 210),
		Margin = 6,
		MaxFraction = 0.86,

		DefaultSize = Vector2.new(640, 380),
		DefaultFraction = 0.78,
		GripScale = 1.3,
		GripIdleTransparency = 0.25,

		SidebarWidth = 164,
		SidebarPadding = 8,
		SectionHeaderHeight = 28,
		SectionTextSize = 11,
		SectionGap = 10,
		TabHeight = 34,
		TabGap = 2,
		TabInset = 10,
		IconSize = 15,
		IconGap = 9,
		TabTextSize = 13,
		IndicatorOffset = 10,
		FooterGap = 6,

		FooterHeight = 30,
		FooterTextSize = 11,

		ItemHeight = 40,
		RowTextSize = 13,
		DescriptionTextSize = 11,
		CheckboxSize = 20,
		ControlHeight = 34,
		OptionHeight = 34,
		PillHeight = 40,
		PillTextSize = 15,
		MinColumnWidth = 170,
	},
}

local CONTENT_TOP = 10
local CONTENT_PADDING = 14
local PAGE_INSET_LEFT = 4
local PAGE_SLIDE = 10
local GLYPH_SIZE = 12
local GLYPH_STROKE = 1.5
local MAX_BADGES = 3
local BADGE_GAP = 6
local TITLE_BADGE_GAP = 10
local BADGE_PADDING = 6

local ControlLooks = {
	Idle = { Glyph = Theme.TextMuted, GlyphScale = 1 },
	Hover = { Glyph = Theme.TextPrimary, GlyphScale = 1 },
	Pressed = { Glyph = Theme.TextPrimary, GlyphScale = 1 },
}

local CloseLooks = {
	Idle = { Glyph = Theme.TextMuted, GlyphScale = 1 },
	Hover = { Glyph = Theme.Danger, GlyphScale = 1 },
	Pressed = { Glyph = Theme.Danger, GlyphScale = 1 },
}

local CONTROL_DIVIDER = { Width = 1, Height = 14, Transparency = 0.86 }

local CrumbLooks = {
	Gap = 8,
	Slide = 6,
}

local GroupLooks = {
	Background = Theme.Surface,
	Radius = 8,
	EdgeTransparency = 0.94,
	DividerTransparency = 0.95,
	HeaderInset = 14,
	IconSize = 14,
	IconGap = 8,
	TitleSize = 13,
	BodyPadding = 6,
	RowGap = 2,
	Gap = 10,
}

local RowLooks = {
	Radius = 6,
	Inset = 8,
	HoverBackground = Theme.SurfaceHover,
	PressedBackground = Theme.SurfaceActive,
	ChevronNudge = 3,
}

local ToggleLooks = {
	Radius = 5,
	EdgeOff = Theme.Hairline,
	EdgeOffTransparency = 0.8,
	EdgeHoverTransparency = 0.6,
	Check = Theme.Background,
}

local FieldLooks = {
	Background = Theme.Background,
	Radius = 6,
	Edge = Theme.Hairline,
	EdgeTransparency = 0.9,
	EdgeHoverTransparency = 0.8,
	EdgeFocus = Theme.Accent,
	EdgeFocusTransparency = 0.35,
	TextInset = 10,
	LabelGap = 4,
}

local SliderLooks = {
	TrackHeight = 4,
	TrackTransparency = 0.9,
	KnobSize = 12,
	HaloSize = 22,
	HaloHoverTransparency = 0.86,
	HaloDragTransparency = 0.72,
	HitHeight = 22,
	ValueWidth = 64,
}

local DropdownLooks = {
	ListGap = 4,
	ListPadding = 4,
	MaxVisible = 5,
	OptionRadius = 5,
	OptionInset = 8,
	CheckSize = 14,
}

local PillLooks = {
	Padding = 14,
	Gap = 7,
	MenuWidth = 14,
	DragThreshold = 6,
	RadiusRatio = 0.32,
	StatsInterval = 0.5,
	ContentDelay = 0.12,
}

local WelcomeLooks = {
	Padding = 18,
	Gap = 12,
	HeroHeight = 64,
	AvatarSize = 52,
	AvatarRadius = 14,
	CardHeight = 176,
	CardPadding = 14,
	SupportHeight = 62,
	TwoColumnWidth = 520,
	StackHeroWidth = 440,
	ContinueWidth = 128,
	ContinueHeight = 34,
	GraphTop = 70,
}

local GraphLooks = {
	Samples = 32,
	Interval = 0.5,
	Subdivide = 1,
	Smoothing = 0.5,
	FpsLine = 2,
	GlowLine = 6,
	GlowTransparency = 0.88,
	PingLine = 1.5,
	PingTransparency = 0.35,
	FillTop = 0.74,
	GuideTransparency = 0.95,
	RangeEase = 0.3,
	HeadInset = 7,
	HeadSize = 6,
	HaloSize = 14,
}

local NotifyLooks = {
	Width = 300,
	CompactWidth = 272,
	Margin = 16,
	Gap = 8,
	Radius = 10,
	Pad = 14,
	TitleSize = 13,
	BodySize = 12,
	MaxVisible = 5,
	Slide = 28,
	ShadowLayers = 6,
	Tiers = {
		Info = { Color = Theme.Accent, Duration = 5 },
		Success = { Color = Theme.Success, Duration = 3 },
		Warning = { Color = Theme.Warning, Duration = 7 },
		Alert = { Color = Theme.Danger, Duration = math.huge },
	},
	Aliases = { Normal = "Info", Error = "Alert", Danger = "Alert", Ok = "Success" },
}

local DialogLooks = {
	ScrimTransparency = 0.45,
	Width = 320,
	Inset = 16,
	Pad = 18,
	TitleSize = 15,
	BodySize = 12,
	ButtonGap = 8,
	Rise = 8,
}

local IntroLooks = {
	Rise = 10,
	Stagger = 0.05,
	Item = 0.55,
	GraphDelay = 0.3,
	GraphDraw = 1.0,
}

local FIELD_TOP = 6
local FIELD_NAME_HEIGHT = 18
local FIELD_BOTTOM = 8

local GlowLooks = {
	SeparatorLayers = {
		{ Height = 1, Peak = 0.75 },
		{ Height = 3, Peak = 0.16 },
		{ Height = 7, Peak = 0.06 },
	},
	OutlineTransparency = 0.45,
	Soft = 0.35,
	Samples = 17,
}

local FooterLooks = {
	ItemGap = 6,
	GripClearance = 8,
	CopiedHold = 1.6,
}

local LoaderLooks = {
	CardSize = Vector2.new(280, 78),
	Padding = 18,
	TitleSize = 15,
	PercentSize = 11,
	TrackHeight = 3,
	TrackTransparency = 0.9,
	SheenWidth = 0.45,
	DefaultDuration = 1.7,
	Stages = {
		{ To = 0.34, Time = 0.5, Style = Enum.EasingStyle.Quint, Direction = Enum.EasingDirection.Out },
		{ To = 0.62, Time = 0.45, Style = Enum.EasingStyle.Quad, Direction = Enum.EasingDirection.InOut },
		{ To = 0.88, Time = 0.42, Style = Enum.EasingStyle.Quart, Direction = Enum.EasingDirection.Out },
		{ To = 1, Time = 0.33, Style = Enum.EasingStyle.Quad, Direction = Enum.EasingDirection.InOut },
	},
	ExpandDelay = 0.08,
	RevealDelay = 0.26,
}

local BadgeStyles = {
	Solid = { DefaultColor = Theme.Accent, Fill = 0, Edge = 1 },
	Outline = { DefaultColor = Theme.TextMuted, Fill = 1, Edge = 0.45 },
	Soft = { DefaultColor = Theme.Accent, Fill = 0.82, Edge = 0.72 },
}

local TabLooks = {
	HoverBackground = Theme.Surface,
	HoverTransparency = 0.5,
	PressedTransparency = 0.25,
	ActiveShift = 2,
	SelectPopScale = 0.8,
	IndicatorWidth = 14,
	IndicatorHeight = 3,
	IndicatorStartWidth = 4,
}

local function syncLooks()
	ControlLooks.Idle.Glyph = Theme.TextMuted
	ControlLooks.Hover.Glyph = Theme.TextPrimary
	ControlLooks.Pressed.Glyph = Theme.TextPrimary
	CloseLooks.Idle.Glyph = Theme.TextMuted
	CloseLooks.Hover.Glyph = Theme.Danger
	CloseLooks.Pressed.Glyph = Theme.Danger
	GroupLooks.Background = Theme.Surface
	RowLooks.HoverBackground = Theme.SurfaceHover
	RowLooks.PressedBackground = Theme.SurfaceActive
	ToggleLooks.EdgeOff = Theme.Hairline
	ToggleLooks.Check = Theme.Background
	FieldLooks.Background = Theme.Background
	FieldLooks.Edge = Theme.Hairline
	FieldLooks.EdgeFocus = Theme.Accent
	NotifyLooks.Tiers.Info.Color = Theme.Accent
	NotifyLooks.Tiers.Success.Color = Theme.Success
	NotifyLooks.Tiers.Warning.Color = Theme.Warning
	NotifyLooks.Tiers.Alert.Color = Theme.Danger
	BadgeStyles.Solid.DefaultColor = Theme.Accent
	BadgeStyles.Outline.DefaultColor = Theme.TextMuted
	BadgeStyles.Soft.DefaultColor = Theme.Accent
	TabLooks.HoverBackground = Theme.Surface
end

local DefaultText = {
	Collapse = "Collapse",
	WelcomeCrumb = "Welcome",
	Continue = "Continue",
	Morning = "Good morning",
	Afternoon = "Good afternoon",
	Evening = "Good evening",
	CurrentGame = "Current game",
	Performance = "Performance",
	Supported = "SUPPORTED",
	NotSupported = "NOT SUPPORTED",
	BuiltFor = "Built for",
	CurrentVersion = "Current",
	GameIds = "Place %d  ·  Universe %d",
	LoadingGame = "Loading…",
	UnknownGame = "Unknown game",
	Unsupported = "This game isn't on the supported list, so most features may not work here.",
	OutdatedOne = "This game has updated once since the script was built for it. Some features may break.",
	OutdatedMany = "This game has updated %d times since the script was built for it. Some features may break.",
	UpToDate = "Up to date: built for this game's current version.",
	SupportedGame = "Supported game.",
	SupportTitle = "Need help?",
	SupportText = "Join the Discord for support and updates.",
	Copied = "Copied invite",
	CloseTitle = "Close %s?",
	CloseFallback = "the window",
	CloseText = "The window will close. Run the script again to bring it back.",
	CloseConfirm = "Close",
	Confirm = "Confirm",
	Cancel = "Cancel",
	DialogTitle = "Are you sure?",
	Select = "Select…",
	SelectMany = "None selected",
	UnknownExecutor = "Unknown executor",
	Fps = "fps",
	Ms = "ms",
	Ping = "ping",
	KeyTitle = "Key required",
	KeyDescription = "Enter your key to continue.",
	KeyPlaceholder = "Enter key",
	KeyLabel = "Access key",
	KeySubmit = "Unlock",
	KeyGet = "Get key",
	KeyChecking = "Checking key…",
	KeyAccepted = "Key accepted.",
	KeyInvalid = "That key is invalid. Try again.",
	KeyRequired = "Enter a key first.",
	KeyHWIDMismatch = "This key is bound to another device.",
	KeyExpired = "This key has expired.",
	KeyRevoked = "This key has been revoked.",
	KeyValidationError = "Unable to check the key. Please try again.",
	KeyTimeout = "The key check timed out. Please try again.",
	KeyCopied = "Key link copied to clipboard.",
	KeyCopyFailed = "Could not copy the key link on this executor.",
	KeyFooter = "Access verification",
}

local function create(className, props, children)
	local instance = Instance.new(className)
	for key, value in props do
		if key ~= "Parent" then
			instance[key] = value
		end
	end
	if children then
		for _, child in children do
			child.Parent = instance
		end
	end
	if props.Parent then
		instance.Parent = props.Parent
	end
	return instance
end

local activeTweens = setmetatable({}, { __mode = "k" })

local function tween(instance, info, goals)
	local slots = activeTweens[instance]
	if not slots then
		slots = {}
		activeTweens[instance] = slots
	end
	for property, value in goals do
		local previous = slots[property]
		if previous and previous.Value == value and previous.Info == info then
			continue
		end
		if not previous and instance[property] == value then
			continue
		end
		if previous then
			slots[property] = nil
			previous.Connection:Disconnect()
			previous.Tween:Cancel()
		end
		if instance[property] == value then
			continue
		end
		local playing = TweenService:Create(instance, info, { [property] = value })
		local record = { Tween = playing, Value = value, Info = info }
		slots[property] = record
		record.Connection = playing.Completed:Connect(function()
			record.Connection:Disconnect()
			if slots[property] == record then
				slots[property] = nil
			end
		end)
		playing:Play()
	end
end

local function setNow(instance, property, value)
	local slots = activeTweens[instance]
	local playing = slots and slots[property]
	if playing then
		slots[property] = nil
		playing.Connection:Disconnect()
		playing.Tween:Cancel()
	end
	if instance[property] ~= value then
		instance[property] = value
	end
end

local function mount(gui)
	local containers = {}
	if typeof(gethui) == "function" then
		table.insert(containers, gethui)
	end
	table.insert(containers, function()
		return game:GetService("CoreGui")
	end)
	table.insert(containers, function()
		return Players.LocalPlayer:WaitForChild("PlayerGui")
	end)

	for _, getContainer in containers do
		local ok = pcall(function()
			gui.Parent = getContainer()
		end)
		if ok and gui.Parent then
			return
		end
	end
	error("[Meion] no container available for the GUI", 2)
end

local assetCache = {}
local iconLoads = {}
local iconFailures = {}
local registeredIcons = { lucide = {}, solar = {} }
local iconActive = 0
local iconWaiters = {}

local function iconName(source)
	if type(source) ~= "string" then
		return nil
	end
	local pack, name = string.match(source, "^([a-z]+):([a-z0-9%-]+)$")
	if pack == "lucide" or pack == "solar" then
		return pack, name
	end
	return nil
end

local function customAsset(source)
	for _, loader in { getcustomasset or false, getsynasset or false } do
		if type(loader) == "function" then
			local ok, id = pcall(loader, source)
			if ok and type(id) == "string" and id ~= "" then
				return id
			end
		end
	end
	return nil
end

local function resolvePackIcon(pack, name)
	local key = pack .. ":" .. name
	if assetCache[key] then
		return assetCache[key]
	end
	if iconLoads[key] then
		iconLoads[key].Event:Wait()
		return assetCache[key] or ""
	end
	if iconFailures[key] then
		return ""
	end
	local pending = Instance.new("BindableEvent")
	iconLoads[key] = pending
	local hasSlot = false
	local ok, id = pcall(function()
		local override = registeredIcons[pack][name]
		if override ~= nil then
			local source = tostring(override)
			if string.match(source, "^%d+$") then
				return "rbxassetid://" .. source
			end
			if string.find(source, "^rbx") or string.find(source, "^https?://") then
				return source
			end
			return assert(customAsset(source), "local icon registration failed")
		end
		assert(type(getcustomasset) == "function" or type(getsynasset) == "function", "custom asset API unavailable; register Roblox IDs with Meion:RegisterIcons")
		local folder = "Meion/icons/" .. pack
		local path = folder .. "/" .. name .. ".png"
		local exists = type(isfile) == "function" and isfile(path)
		if exists and type(readfile) == "function" then
			local data = readfile(path)
			exists = type(data) == "string" and #data >= 24 and #data <= 262144
				and string.sub(data, 1, 8) == "\137PNG\r\n\26\n"
		end
		if not exists then
			assert(type(writefile) == "function" and type(makefolder) == "function", "file APIs unavailable")
			pcall(makefolder, "Meion")
			pcall(makefolder, "Meion/icons")
			pcall(makefolder, folder)
			local svg = "https://api.iconify.design/" .. pack .. "/" .. name .. ".svg?color=%23ffffff&width=64&height=64"
			local url = "https://wsrv.nl/?url=" .. HttpService:UrlEncode(svg) .. "&output=png"
			if iconActive >= 3 then
				local waiter = Instance.new("BindableEvent")
				table.insert(iconWaiters, waiter)
				waiter.Event:Wait()
				waiter:Destroy()
			else
				iconActive += 1
			end
			hasSlot = true
			local data = game:HttpGet(url)
			assert(type(data) == "string" and #data >= 24 and #data <= 262144
				and string.sub(data, 1, 8) == "\137PNG\r\n\26\n", "icon service did not return a valid PNG")
			writefile(path, data)
		end
		return assert(customAsset(path), "PNG registration failed")
	end)
	if hasSlot then
		local waiter = table.remove(iconWaiters, 1)
		if waiter then waiter:Fire() else iconActive -= 1 end
	end
	if ok and type(id) == "string" and id ~= "" then
		assetCache[key] = id
	else
		iconFailures[key] = true
		warn("[Meion] could not load " .. key .. ": " .. tostring(id))
	end
	iconLoads[key] = nil
	pending:Fire()
	task.defer(function() pending:Destroy() end)
	return assetCache[key] or ""
end

local function resolveAsset(source)
	if not source or source == "" then
		return ""
	end
	local pack, name = iconName(source)
	if pack then
		return resolvePackIcon(pack, name)
	end
	source = tostring(source)
	if string.match(source, "^%d+$") then
		return "rbxassetid://" .. source
	end
	if string.find(source, "^rbx") or string.find(source, "^https?://") then
		return source
	end
	source = string.gsub(source, "\\", "/")
	if assetCache[source] then
		return assetCache[source]
	end
	local id = customAsset(source)
	if id then
		assetCache[source] = id
		return id
	end
	warn("[Meion] could not load asset: " .. source)
	return ""
end

local function bindIcon(maid, image, source)
	local pack, name = iconName(source)
	if not pack or assetCache[source] then
		image.Image = resolveAsset(source)
		return
	end
	local alive = true
	local destroying = image.Destroying:Connect(function() alive = false end)
	maid:give(function()
		alive = false
		destroying:Disconnect()
	end)
	task.spawn(function()
		if not alive then
			destroying:Disconnect()
			return
		end
		local id = resolvePackIcon(pack, name)
		destroying:Disconnect()
		if alive and id ~= "" then
			image.Image = id
		end
	end)
end

local function glyphBar(props)
	props.BackgroundColor3 = props.BackgroundColor3 or Theme.TextMuted
	props.BorderSizePixel = 0
	return create("Frame", props, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
end

local function chevronGlyph(parent, size, rotation)
	local box = create("Frame", {
		Name = "Chevron",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(size, size),
		Rotation = rotation,
		BackgroundTransparency = 1,
		Parent = parent,
	})
	local arm = size * 0.56
	local bars = {
		glyphBar({
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(size / 2, size * 0.3),
			Size = UDim2.fromOffset(arm, GLYPH_STROKE),
			Rotation = -45,
			Parent = box,
		}),
		glyphBar({
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(size / 2, size * 0.7),
			Size = UDim2.fromOffset(arm, GLYPH_STROKE),
			Rotation = 45,
			Parent = box,
		}),
	}
	return box, bars
end

local function smoothstep(x)
	x = math.clamp(x, 0, 1)
	return x * x * (3 - 2 * x)
end

local function litSequence(lit, base, peak)
	local keypoints = {}
	for index = 0, GlowLooks.Samples - 1 do
		local position = index / (GlowLooks.Samples - 1)
		keypoints[index + 1] = NumberSequenceKeypoint.new(position, base + (peak - base) * lit(position))
	end
	return NumberSequence.new(keypoints)
end

local function detectExecutor()
	if typeof(identifyexecutor) == "function" then
		local ok, name, version = pcall(identifyexecutor)
		if ok and name then
			return tostring(name), if version then tostring(version) else nil
		end
	end
	if typeof(getexecutorname) == "function" then
		local ok, name = pcall(getexecutorname)
		if ok and name then
			return tostring(name), nil
		end
	end
	if RunService:IsStudio() then
		return "Roblox Studio", nil
	end
	return nil, nil
end

local function safeCallback(callback, ...)
	if type(callback) == "function" then
		task.spawn(callback, ...)
	end
end

local function withDefaults(defaults, overrides)
	local merged = table.clone(defaults)
	if type(overrides) == "table" then
		for key, value in overrides do
			merged[key] = value
		end
	end
	return merged
end

local function copyToClipboard(text)
	local copy = if typeof(setclipboard) == "function"
		then setclipboard
		elseif typeof(toclipboard) == "function" then toclipboard
		else nil
	return copy ~= nil and (pcall(copy, text))
end

local function checkKey(config, key, context)
	if key == "" then
		return false, nil, "Required"
	end
	if type(config.Validate) == "function" then
		local accepted, message, code = config.Validate(key, context)
		if type(accepted) ~= "boolean" then
			return false, nil, "ValidationError"
		end
		return accepted, message, code
	end
	if type(config.Key) == "string" and key == config.Key then
		return true
	end
	if type(config.Keys) == "table" then
		for _, candidate in config.Keys do
			if type(candidate) == "string" and key == candidate then
				return true
			end
		end
	end
	return false, nil, "InvalidKey"
end

local KEY_ERROR_TEXT = {
	Required = "KeyRequired",
	InvalidKey = "KeyInvalid",
	HWIDMismatch = "KeyHWIDMismatch",
	Expired = "KeyExpired",
	Revoked = "KeyRevoked",
	ValidationError = "KeyValidationError",
	NetworkError = "KeyValidationError",
	Timeout = "KeyTimeout",
}

local function keyError(config, text, message, code)
	if type(code) ~= "string" then
		code = "InvalidKey"
	end
	local custom = type(config.Messages) == "table" and config.Messages[code or "InvalidKey"]
	if type(custom) == "string" then
		return custom
	end
	if type(message) == "string" and message ~= "" then
		return message
	end
	return text[KEY_ERROR_TEXT[code or "InvalidKey"] or "KeyInvalid"]
end

local CHECK_STROKE = 2
local CHECK_DRAW = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local CHECK_STROKE_DELAY = 0.06

local function createCheck(parent, size, color)
	local glyph = create("Frame", {
		Name = "Check",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(18, 18),
		BackgroundTransparency = 1,
		Parent = parent,
	})
	create("UIScale", { Scale = size / 18, Parent = glyph })

	local strokes = {}
	for index, points in { { Vector2.new(4.5, 9.5), Vector2.new(7.5, 12.5) }, { Vector2.new(7.5, 12.5), Vector2.new(13.5, 6.5) } } do
		local from, to = points[1], points[2]
		local delta = to - from
		strokes[index] = {
			From = from,
			Middle = (from + to) / 2,
			Length = delta.Magnitude,
			Bar = glyphBar({
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(from.X, from.Y),
				Size = UDim2.fromOffset(0, CHECK_STROKE),
				Rotation = math.deg(math.atan2(delta.Y, delta.X)),
				BackgroundColor3 = color,
				Parent = glyph,
			}),
		}
	end
	return strokes
end

local function drawCheck(strokes, on, animate)
	for index, stroke in strokes do
		local goals = if on
			then { Size = UDim2.fromOffset(stroke.Length, CHECK_STROKE), Position = UDim2.fromOffset(stroke.Middle.X, stroke.Middle.Y) }
			else { Size = UDim2.fromOffset(0, CHECK_STROKE), Position = UDim2.fromOffset(stroke.From.X, stroke.From.Y) }
		if not animate then
			for property, value in goals do
				setNow(stroke.Bar, property, value)
			end
		else
			local info = if on
				then TweenInfo.new(CHECK_DRAW.Time, CHECK_DRAW.EasingStyle, CHECK_DRAW.EasingDirection, 0, false, (index - 1) * CHECK_STROKE_DELAY)
				else Motion.Fast
			tween(stroke.Bar, info, goals)
		end
	end
end

local function createRollingNumber(parent, props)
	local maxDigits = props.Digits
	local digitWidth = math.ceil(props.TextSize * 0.62)
	local lineHeight = props.TextSize + 4

	local frame = create("Frame", {
		Name = props.Name or "Number",
		LayoutOrder = props.LayoutOrder or 0,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, lineHeight),
		BackgroundTransparency = 1,
		Parent = parent,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	local slots = {}
	for index = 1, maxDigits do
		local slot = create("Frame", {
			Name = "Digit" .. index,
			LayoutOrder = index,
			Size = UDim2.fromOffset(if index == maxDigits then digitWidth else 0, lineHeight),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			Parent = frame,
		})
		local strip = create("Frame", {
			Name = "Strip",
			Size = UDim2.new(1, 0, 0, lineHeight * 10),
			BackgroundTransparency = 1,
			Parent = slot,
		})
		for digit = 0, 9 do
			create("TextLabel", {
				Name = tostring(digit),
				Position = UDim2.fromOffset(0, digit * lineHeight),
				Size = UDim2.new(1, 0, 0, lineHeight),
				BackgroundTransparency = 1,
				FontFace = props.Font,
				Text = tostring(digit),
				TextSize = props.TextSize,
				TextColor3 = props.Color,
				Parent = strip,
			})
		end
		slots[index] = { Slot = slot, Strip = strip, Digit = 0, Active = index == maxDigits }
	end

	local counter = { Frame = frame }
	function counter.Set(_, value, animate)
		local text = tostring(math.clamp(math.floor(tonumber(value) or 0), 0, 10 ^ maxDigits - 1))
		local first = maxDigits - #text + 1
		for index, slot in slots do
			local active = index >= first
			local digit = if active then tonumber(string.sub(text, index - first + 1, index - first + 1)) else slot.Digit
			if animate ~= false and digit == slot.Digit and active == slot.Active then
				continue
			end
			local goals = {
				Strip = UDim2.fromOffset(0, -digit * lineHeight),
				Slot = UDim2.fromOffset(if active then digitWidth else 0, lineHeight),
			}
			if animate ~= false then
				tween(slot.Strip, Motion.Base, { Position = goals.Strip })
				tween(slot.Slot, Motion.Base, { Size = goals.Slot })
			else
				setNow(slot.Strip, "Position", goals.Strip)
				setNow(slot.Slot, "Size", goals.Slot)
			end
			slot.Digit, slot.Active = digit, active
		end
	end
	return counter
end

local function readPing()
	local ok, value = pcall(function()
		return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
	end)
	if ok and type(value) == "number" then
		return math.round(value)
	end
	local okPlayer, seconds = pcall(function()
		return Players.LocalPlayer:GetNetworkPing()
	end)
	return if okPlayer and type(seconds) == "number" then math.round(seconds * 2000) else 0
end

local function timeGreeting(text)
	local hour = tonumber(os.date("%H")) or 12
	if hour >= 5 and hour < 12 then
		return text.Morning
	elseif hour >= 12 and hour < 17 then
		return text.Afternoon
	end
	return text.Evening
end

local function splinePoints(points, subdivide)
	local out = {}
	local count = #points
	for index = 1, count - 1 do
		local p0 = points[math.max(index - 1, 1)]
		local p1 = points[index]
		local p2 = points[index + 1]
		local p3 = points[math.min(index + 2, count)]
		for step = 0, subdivide - 1 do
			local t = step / subdivide
			local t2, t3 = t * t, t * t * t
			out[#out + 1] = (p1 * 2 + (p2 - p0) * t + (p0 * 2 - p1 * 5 + p2 * 4 - p3) * t2 + (p1 * 3 - p0 - p2 * 3 + p3) * t3) * 0.5
		end
	end
	out[#out + 1] = points[count]
	return out
end

local function contrastText(color)
	local luminance = 0.2126 * color.R + 0.7152 * color.G + 0.0722 * color.B
	return if luminance > 0.55 then Theme.Background else Color3.new(1, 1, 1)
end

local Maid = {}
Maid.__index = Maid

function Maid.new()
	return setmetatable({ _jobs = {} }, Maid)
end

function Maid:give(job)
	table.insert(self._jobs, job)
	return job
end

function Maid:clean()
	local jobs = self._jobs
	self._jobs = {}
	for index = #jobs, 1, -1 do
		local job = jobs[index]
		local kind = typeof(job)
		if kind == "RBXScriptConnection" then
			job:Disconnect()
		elseif kind == "Instance" then
			job:Destroy()
		elseif kind == "function" then
			job()
		end
	end
end

local function isPointerDown(input)
	local kind = input.UserInputType
	return kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch
end

local function isSameGesture(started, input)
	return input == started
		or (
			started.UserInputType == Enum.UserInputType.MouseButton1
			and input.UserInputType == Enum.UserInputType.MouseButton1
		)
end

local function pointerIsTouch()
	return UserInputService:GetLastInputType() == Enum.UserInputType.Touch
end

local function bindStates(maid, target, render, trackPress)
	local hovered, held = false, false
	local pressInput = nil
	local releaseConnection = nil
	local focusConnection = nil
	local current = "Idle"

	local function update()
		local state = if held or pressInput then "Pressed" elseif hovered then "Hover" else "Idle"
		if state ~= current then
			current = state
			render(state)
		end
	end

	maid:give(target.MouseEnter:Connect(function()
		if pointerIsTouch() then
			return
		end
		hovered = true
		update()
	end))
	maid:give(target.MouseLeave:Connect(function()
		hovered = false
		update()
	end))

	if trackPress then
		local function release()
			pressInput = nil
			if releaseConnection then
				releaseConnection:Disconnect()
				releaseConnection = nil
			end
			if focusConnection then
				focusConnection:Disconnect()
				focusConnection = nil
			end
		end
		maid:give(release)
		maid:give(target.InputBegan:Connect(function(input)
			if isPointerDown(input) then
				release()
				pressInput = input
				releaseConnection = UserInputService.InputEnded:Connect(function(ended)
					if pressInput and isSameGesture(pressInput, ended) then
						release()
						update()
					end
				end)
				focusConnection = UserInputService.WindowFocusReleased:Connect(function()
					release()
					update()
				end)
				update()
			end
		end))
	end

	return function(isHeld)
		held = isHeld
		update()
	end
end

local function bindGesture(maid, handle, callbacks)
	local activeInput = nil
	local origin = nil
	local connections = {}

	local function disconnect()
		for _, connection in connections do
			connection:Disconnect()
		end
		table.clear(connections)
	end
	maid:give(disconnect)

	local function finish()
		if not activeInput then
			return
		end
		activeInput = nil
		disconnect()
		callbacks.Ended()
	end

	maid:give(handle.InputBegan:Connect(function(input)
		if activeInput or not isPointerDown(input) then
			return
		end
		if callbacks.CanBegin and not callbacks.CanBegin() then
			return
		end
		activeInput = input
		origin = input.Position
		callbacks.Began(input)
		connections[1] = UserInputService.InputChanged:Connect(function(changed)
			if not activeInput then
				return
			end
			local mouseDrag = activeInput.UserInputType == Enum.UserInputType.MouseButton1
				and changed.UserInputType == Enum.UserInputType.MouseMovement
			if changed == activeInput or mouseDrag then
				local delta = changed.Position - origin
				callbacks.Moved(Vector2.new(delta.X, delta.Y))
			end
		end)
		connections[2] = UserInputService.InputEnded:Connect(function(ended)
			if activeInput and isSameGesture(activeInput, ended) then
				finish()
			end
		end)
		connections[3] = UserInputService.WindowFocusReleased:Connect(finish)
	end))
end

local FADE_PROPERTIES = {
	TextLabel = { "TextTransparency" },
	TextButton = { "TextTransparency" },
	TextBox = { "TextTransparency" },
	ImageLabel = { "ImageTransparency" },
	ImageButton = { "ImageTransparency" },
	ScrollingFrame = { "ScrollBarImageTransparency" },
	UIStroke = { "Transparency" },
}

local function snapshotTransparency(root)
	local snapshot = {}
	local function visit(instance)
		if instance:IsA("GuiObject") and instance.BackgroundTransparency < 1 then
			table.insert(snapshot, { instance, "BackgroundTransparency", instance.BackgroundTransparency })
		end
		local properties = FADE_PROPERTIES[instance.ClassName]
		if properties then
			for _, property in properties do
				local value = instance[property]
				if value < 1 then
					table.insert(snapshot, { instance, property, value })
				end
			end
		end
	end
	visit(root)
	for _, descendant in root:GetDescendants() do
		visit(descendant)
	end
	return snapshot
end

local function fadeIn(snapshot, info)
	for _, entry in snapshot do
		setNow(entry[1], entry[2], 1)
		tween(entry[1], info, { [entry[2]] = entry[3] })
	end
end

local function isCompactViewport(viewport)
	local touchFirst = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
	return touchFirst or viewport.X < COMPACT_BREAKPOINT.X or viewport.Y < COMPACT_BREAKPOINT.Y
end

local notify

local Window = {}
Window.__index = Window

function Window.new(options)
	options = options or {}
	local self = setmetatable({}, Window)
	local maid = Maid.new()

	self._maid = maid
	self._closing = false
	self._destroyed = false
	self._opened = false
	self._minimized = false
	self._maximized = false
	self._restoreBounds = nil
	self._collapsed = options.SidebarCollapsed ~= false
	self._loading = false
	self._confirmClose = options.ConfirmClose ~= false
	self._glowCenter = 0.5
	self._follow = nil
	self._sections = {}
	self._tabs = {}
	self._selected = nil
	self._badges = {}
	self._controlButtons = {}
	self._glyphScales = {}
	self._handleStates = {}
	self._onClose = options.OnClose
	self._text = withDefaults(DefaultText, options.Text)

	local gui = create("ScreenGui", {
		Name = options.Name or "Meion",
		Enabled = false,
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = options.DisplayOrder or 100,
	})

	pcall(function()
		gui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
	end)
	mount(gui)
	maid:give(gui)
	maid:give(function()
		if self._follow then
			self._follow:Disconnect()
			self._follow = nil
		end
	end)
	self._gui = gui
	self.Gui = gui

	self._compact = isCompactViewport(self:_viewportSize())
	self._metrics = if self._compact then Metrics.Compact else Metrics.Regular

	local root = create("Frame", {
		Name = "Root",
		BackgroundTransparency = 1,
		Parent = gui,
	})
	self._root = root

	local shadow = create("Frame", {
		Name = "Shadow",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 0,
		Parent = root,
	})

	self._shadowCorners = {}
	for layer = 1, Theme.ShadowLayers do
		local spread = layer * Theme.ShadowStep

		local corner = create("UICorner", { CornerRadius = UDim.new(0, Theme.Radius + spread) })
		create("Frame", {
			Name = "Layer" .. layer,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, Theme.ShadowOffsetY),
			Size = UDim2.new(1, spread * 2, 1, spread * 2),
			BackgroundColor3 = Theme.Shadow,
			BackgroundTransparency = Theme.ShadowLayerTransparency,
			BorderSizePixel = 0,
			Parent = shadow,
		}, {
			corner,
		})
		self._shadowCorners[layer] = { Corner = corner, Spread = spread }
	end

	self._scale = create("UIScale", { Scale = 1 })

	self._outlineGradient = create("UIGradient", { Rotation = 90 })
	self._outline = create("UIStroke", {
		Color = Color3.new(1, 1, 1),
		Transparency = 0,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, {
		self._outlineGradient,
	})

	self._panelCorner = create("UICorner", { CornerRadius = UDim.new(0, Theme.Radius) })
	local panel = create("Frame", {
		Name = "Window",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Theme.Background,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Active = true,
		ZIndex = 1,
		Parent = root,
	}, {
		self._panelCorner,
		self._outline,
		self._scale,
	})
	self._panel = panel

	self._titleBar = create("Frame", {
		Name = "TitleBar",
		BackgroundTransparency = 1,
		Parent = panel,
	})

	self._dragRegion = create("Frame", {
		Name = "DragRegion",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Active = true,
		Parent = self._titleBar,
	})

	self._titleRow = create("Frame", {
		Name = "TitleRow",
		BackgroundTransparency = 1,
		Parent = self._dragRegion,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, BADGE_GAP),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	self._title = create("TextLabel", {
		Name = "Title",
		LayoutOrder = 0,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromScale(0, 1),
		BackgroundTransparency = 1,
		FontFace = Theme.FontBold,
		Text = options.Title or "",
		TextColor3 = Theme.TextPrimary,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = self._titleRow,
	}, {
		create("UIPadding", { PaddingRight = UDim.new(0, TITLE_BADGE_GAP - BADGE_GAP) }),
	})

	if options.Breadcrumbs ~= false then
		self:_createCrumb()
	end

	self._controls = create("Frame", {
		Name = "Controls",
		AnchorPoint = Vector2.new(1, 0),
		BackgroundTransparency = 1,
		Parent = self._titleBar,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	self:_createMinimizeControl()
	self:_createMaximizeControl()
	self:_createCloseControl()

	self._separator = create("Frame", {
		Name = "Separator",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Theme.Hairline,
		BackgroundTransparency = Theme.HairlineTransparency,
		BorderSizePixel = 0,
		Parent = self._titleBar,
	})

	self._glowGradients = {}
	for index, layer in GlowLooks.SeparatorLayers do
		local gradient = create("UIGradient", { Transparency = NumberSequence.new(1) })
		create("Frame", {
			Name = "Glow" .. index,
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.fromScale(0, 0.5),
			Size = UDim2.new(1, 0, 0, layer.Height),
			BackgroundColor3 = Theme.Accent,
			BorderSizePixel = 0,
			ZIndex = 2,
			Parent = self._separator,
		}, {
			gradient,
		})
		self._glowGradients[index] = { Gradient = gradient, Peak = layer.Peak }
	end

	self._body = create("Frame", {
		Name = "Body",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = panel,
	})

	self._sidebar = create("Frame", {
		Name = "Sidebar",
		BackgroundTransparency = 1,
		Parent = self._body,
	})

	self._tabList = create("ScrollingFrame", {
		Name = "Tabs",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 0,
		ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
		Parent = self._sidebar,
	})

	self._indicator = create("Frame", {
		Name = "Indicator",
		BackgroundColor3 = Theme.Accent,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromOffset(TabLooks.IndicatorWidth, TabLooks.IndicatorHeight),
		ZIndex = 5,
		Parent = self._tabList,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	self:_createCollapseButton()

	self._pages = create("Frame", {
		Name = "Pages",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = self._body,
	})

	maid:give(self._pages:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		for _, tab in self._tabs do
			self:_layoutColumns(tab)
		end
	end))

	if options.Footer ~= false then
		self:_createFooter(if type(options.Footer) == "table" then options.Footer else {})
	end

	self:_createPill(panel, options)

	do
		local config = if type(options.Welcome) == "table" then options.Welcome else {}
		local footer = if type(options.Footer) == "table" then options.Footer else {}
		self:_createWelcome(panel, config, config.Discord or footer.Discord)
		self._body.Visible = false
	end

	if options.Loading ~= false then
		local loading = if type(options.Loading) == "table" then options.Loading else {}
		self:_createLoader(panel, options.Title or "", loading.Duration or LoaderLooks.DefaultDuration)
	end

	self._rightHandle = self:_createEdgeHandle("RightHandle", Vector2.new(1, 0))
	self._bottomHandle = self:_createEdgeHandle("BottomHandle", Vector2.new(0, 1))
	self._cornerHandle = self:_createCornerHandle()

	self._sidebarWidth = create("NumberValue", { Value = 0 })
	maid:give(self._sidebarWidth)
	maid:give(self._sidebarWidth.Changed:Connect(function(width)
		self:_layoutSidebar(width)
	end))

	self._hairBase = create("NumberValue", { Value = Theme.HairlineTransparency })
	self._separatorGlow = create("NumberValue", { Value = 0 })
	self._outlineGlow = create("NumberValue", { Value = 0 })

	self._separatorFade = create("NumberValue", { Value = 0 })
	for _, value in { self._hairBase, self._separatorGlow, self._outlineGlow, self._separatorFade } do
		maid:give(value)
		maid:give(value.Changed:Connect(function()
			self:_queueHairlines()
		end))
	end
	self:_renderHairlines()

	self:_applyMetrics()
	self:SetBadges(options.Badges or {})

	local viewport = self:_viewportSize()
	local requested = options.Size
	if not requested then
		local default = self._metrics.DefaultSize
		local cap = viewport * self._metrics.DefaultFraction
		requested = Vector2.new(math.min(default.X, cap.X), math.min(default.Y, cap.Y))
	end
	local _, initialSize = self:_constrain(Vector2.zero, requested, false)
	local initialPos = options.Position or (viewport - initialSize) / 2
	self:_commit(initialPos, initialSize, false, true)

	maid:give(gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		self:_onViewportChanged()
	end))

	local dragOrigin
	bindGesture(maid, self._dragRegion, {
		CanBegin = function()
			return not self._closing
		end,
		Began = function(input)
			dragOrigin = self._pos
			self:_startDragGlow(input.Position.X)
		end,
		Moved = function(delta)
			self:_leaveMaximized()
			self:_commit(dragOrigin + delta, self._size, false)
		end,
		Ended = function()
			self:_endDragGlow()
		end,
	})

	task.defer(function()
		if self._closing then
			return
		end
		if self._loaderOverlay then
			self:_playLoading()
		else
			self:_playOpen()
			if self._welcomeActive then
				self:_revealWelcome()
			end
		end
	end)
	return self
end

function Window:_createPill(panel, options)
	local looks = PillLooks
	local m = self._metrics
	local textSize = m.PillTextSize

	local content = create("Frame", {
		Name = "Pill",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromOffset(looks.Padding, m.PillHeight / 2),
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, m.PillHeight),
		BackgroundTransparency = 1,
		ZIndex = 6,
		Parent = panel,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, looks.Gap),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	local menu = create("Frame", {
		Name = "Menu",
		LayoutOrder = 1,
		Size = UDim2.fromOffset(looks.MenuWidth, 10),
		BackgroundTransparency = 1,
		Parent = content,
	})
	self._pillMenuBars = {}
	for index, y in { 1, 5, 9 } do
		self._pillMenuBars[index] = glyphBar({
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.fromOffset(0, y),
			Size = UDim2.new(1, 0, 0, GLYPH_STROKE),
			BackgroundColor3 = Theme.TextMuted,
			Parent = menu,
		})
	end

	local function text(name, value, font, color, order)
		return create("TextLabel", {
			Name = name,
			LayoutOrder = order,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, textSize + 4),
			BackgroundTransparency = 1,
			FontFace = font,
			Text = value,
			TextSize = textSize,
			TextColor3 = color,
			Parent = content,
		})
	end

	self._pillTitle = text("Title", options.Title or "", Theme.FontBold, Theme.TextPrimary, 2)

	if options.PillStats ~= false then
		local numberProps = { TextSize = textSize, Font = Theme.FontMedium, Color = Theme.TextPrimary }
		text("Dot1", "·", Theme.FontRegular, Theme.TextMuted, 3)
		numberProps.Digits, numberProps.LayoutOrder, numberProps.Name = 3, 4, "Fps"
		self._fpsCounter = createRollingNumber(content, numberProps)
		text("FpsUnit", self._text.Fps, Theme.FontRegular, Theme.TextMuted, 5)
		text("Dot2", "·", Theme.FontRegular, Theme.TextMuted, 6)
		numberProps.Digits, numberProps.LayoutOrder, numberProps.Name = 4, 7, "Ping"
		self._pingCounter = createRollingNumber(content, numberProps)
		text("PingUnit", self._text.Ms, Theme.FontRegular, Theme.TextMuted, 8)
	end

	self._pillSnapshot = snapshotTransparency(content)
	for _, entry in self._pillSnapshot do
		entry[1][entry[2]] = 1
	end

	self._pillWidth = 200
	self._maid:give(content:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		local width = math.round(content.AbsoluteSize.X / math.max(self._scale.Scale, 0.01)) + looks.Padding * 2
		if width ~= self._pillWidth and width > looks.Padding * 2 then
			self._pillWidth = width
			if self._minimized then
				self._pillPos = self:_clampPill(self._pillPos)
				self:_startFollowing()
			end
		end
	end))

	local button = create("TextButton", {
		Name = "PillButton",
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 7,
		Visible = false,
		Parent = panel,
	})
	self._pillButton = button

	bindStates(self._maid, button, function(state)
		if self._closing then
			return
		end
		self._handleStates.Pill = state
		self:_renderOutline()
		for _, bar in self._pillMenuBars do
			tween(bar, Motion.Base, { BackgroundColor3 = if state == "Idle" then Theme.TextMuted else Theme.TextPrimary })
		end
	end, false)

	local origin, dragged
	bindGesture(self._maid, button, {
		CanBegin = function()
			return self._minimized and not self._closing
		end,
		Began = function()
			origin, dragged = self._pillPos, false
		end,
		Moved = function(delta)
			if not dragged and delta.Magnitude < looks.DragThreshold then
				return
			end
			dragged = true
			self._pillPos = self:_clampPill(origin + delta)
			self:_startFollowing()
		end,
		Ended = function()
			if not dragged then
				self:SetMinimized(false)
			end
		end,
	})

	self._maid:give(function()
		self:_stopStats()
	end)
end

function Window:_clampPill(pos)
	local viewport = self:_viewportSize()
	local m = self._metrics
	return Vector2.new(
		math.clamp(pos.X, m.Margin, math.max(m.Margin, viewport.X - m.Margin - self._pillWidth)),
		math.clamp(pos.Y, m.Margin, math.max(m.Margin, viewport.Y - m.Margin - m.PillHeight))
	)
end

function Window:_showPillContent(show)
	for _, entry in self._pillSnapshot do
		tween(entry[1], if show then Motion.Slow else Motion.Fast, { [entry[2]] = if show then entry[3] else 1 })
	end
end

function Window:_roundCorners(radius)
	tween(self._panelCorner, Motion.Slow, { CornerRadius = UDim.new(0, radius) })
	for _, layer in self._shadowCorners do
		tween(layer.Corner, Motion.Slow, { CornerRadius = UDim.new(0, radius + layer.Spread) })
	end
end

function Window:_fadeChrome(show)
	self._chromeToken = (self._chromeToken or 0) + 1
	local token = self._chromeToken
	local parts = self:_chromeParts()

	if show then
		for _, part in parts do
			part.Visible = true
		end
		if self._chromeSnapshot then
			for _, entry in self._chromeSnapshot do
				tween(entry[1], Motion.Slow, { [entry[2]] = entry[3] })
			end
			self._chromeSnapshot = nil
		end
		return
	end

	if not self._chromeSnapshot then
		local snapshot = {}
		for _, part in parts do
			for _, entry in snapshotTransparency(part) do
				table.insert(snapshot, entry)
			end
		end
		self._chromeSnapshot = snapshot
	end
	for _, entry in self._chromeSnapshot do
		tween(entry[1], Motion.Fast, { [entry[2]] = 1 })
	end
	task.delay(Motion.Fast.Time, function()
		if token == self._chromeToken then
			for _, part in parts do
				part.Visible = false
			end
		end
	end)
end

function Window:_startStats()
	if self._statsConnection or not self._fpsCounter then
		return
	end
	self._pingCounter:Set(readPing())
	local frames, elapsed, sincePing = 0, 0, 0
	self._statsConnection = RunService.RenderStepped:Connect(function(dt)
		frames += 1
		elapsed += dt
		sincePing += dt
		if elapsed >= PillLooks.StatsInterval then
			self._fpsCounter:Set(math.round(frames / elapsed))
			frames, elapsed = 0, 0
		end
		if sincePing >= PillLooks.StatsInterval * 4 then
			sincePing = 0
			self._pingCounter:Set(readPing())
		end
	end)
end

function Window:_stopStats()
	if self._statsConnection then
		self._statsConnection:Disconnect()
		self._statsConnection = nil
	end
end

function Window:_createCrumb()
	local crumb = create("Frame", {
		Name = "Breadcrumb",
		LayoutOrder = 10,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromScale(0, 1),
		BackgroundTransparency = 1,
		Parent = self._titleRow,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, CrumbLooks.Gap),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
		create("UIPadding", { PaddingLeft = UDim.new(0, CrumbLooks.Gap - BADGE_GAP) }),
	})

	self._crumbSlash = create("TextLabel", {
		Name = "Slash",
		LayoutOrder = 1,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromScale(0, 1),
		BackgroundTransparency = 1,
		FontFace = Theme.FontRegular,
		Text = "/",
		TextColor3 = Theme.TextMuted,
		Parent = crumb,
	})

	local holder = create("Frame", {
		Name = "Page",
		LayoutOrder = 2,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromScale(0, 1),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = crumb,
	})
	self._crumbLabel = create("TextLabel", {
		Name = "Label",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromScale(0, 1),
		BackgroundTransparency = 1,
		FontFace = Theme.FontMedium,
		Text = "",
		TextColor3 = Theme.TextHeader,
		Parent = holder,
	})
	self._crumb = crumb
	self._crumbToken = 0
end

function Window:_setCrumb(text)
	local label = self._crumbLabel
	if not label then
		return
	end
	self._crumbToken += 1
	local token = self._crumbToken
	if not self._opened then
		label.Text = text
		return
	end

	tween(label, Motion.Fast, {
		TextTransparency = 1,
		Position = UDim2.fromOffset(0, -CrumbLooks.Slide),
	})
	task.delay(Motion.Fast.Time, function()
		if token ~= self._crumbToken or self._closing then
			return
		end
		label.Text = text
		setNow(label, "Position", UDim2.fromOffset(0, CrumbLooks.Slide))
		tween(label, Motion.Slow, {
			TextTransparency = 0,
			Position = UDim2.fromOffset(0, 0),
		})
	end)
end

function Window:_createFooter(config)
	local looks = FooterLooks
	local footer = create("Frame", {
		Name = "Footer",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		BackgroundTransparency = 1,
		Parent = self._body,
	})

	self._footerSeparator = create("Frame", {
		Name = "Separator",
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Theme.Hairline,
		BackgroundTransparency = Theme.HairlineTransparency,
		BorderSizePixel = 0,
		Parent = footer,
	})

	local left = create("Frame", {
		Name = "Executor",
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.new(0, 0, 1, -1),
		BackgroundTransparency = 1,
		Parent = footer,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, looks.ItemGap),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	local name, version = detectExecutor()
	if config.Executor then
		name, version = tostring(config.Executor), nil
	end
	self._footerTexts = {}
	local function footerText(text, order, transparency)
		local label = create("TextLabel", {
			LayoutOrder = order,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromScale(0, 1),
			BackgroundTransparency = 1,
			FontFace = Theme.FontRegular,
			Text = text,
			TextColor3 = Theme.TextMuted,
			TextTransparency = transparency,
			Parent = left,
		})
		table.insert(self._footerTexts, label)
		return label
	end
	footerText(name or self._text.UnknownExecutor, 2, 0)
	if version then
		footerText(version, 3, 0.45)
	end

	if config.Discord then
		local invite = tostring(config.Discord)
		local display = string.gsub(invite, "^https?://", "")
		local link = if string.find(invite, "^https?://") then invite else "https://" .. invite

		local button = create("TextButton", {
			Name = "Discord",
			AnchorPoint = Vector2.new(1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 1, -1),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			Parent = footer,
		}, {
			create("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, looks.ItemGap),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})

		local label = create("TextLabel", {
			Name = "Label",
			LayoutOrder = 1,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromScale(0, 1),
			BackgroundTransparency = 1,
			FontFace = Theme.FontRegular,
			Text = display,
			TextColor3 = Theme.TextMuted,
			Parent = button,
		})
		table.insert(self._footerTexts, label)

		local glyph = create("Frame", {
			Name = "Glyph",
			LayoutOrder = 2,
			Size = UDim2.fromOffset(8, 8),
			BackgroundTransparency = 1,
			Parent = button,
		})
		local bars = {
			glyphBar({ AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromOffset(8, 0), Size = UDim2.fromOffset(5, GLYPH_STROKE), Parent = glyph }),
			glyphBar({ AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromOffset(8, 0), Size = UDim2.fromOffset(GLYPH_STROKE, 5), Parent = glyph }),
			glyphBar({
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(4.4, 3.6),
				Size = UDim2.fromOffset(7.5, GLYPH_STROKE),
				Rotation = -45,
				Parent = glyph,
			}),
		}

		local copiedUntil = 0
		local function render(state)
			if self._closing then
				return
			end
			local copied = os.clock() < copiedUntil
			local active = state ~= "Idle"
			tween(label, Motion.Base, {
				TextColor3 = if copied then Theme.Accent elseif active then Theme.TextPrimary else Theme.TextMuted,
			})
			for _, bar in bars do
				tween(bar, Motion.Base, {
					BackgroundColor3 = if active or copied then Theme.Accent else Theme.TextMuted,
				})
			end
		end
		local currentState = "Idle"
		bindStates(self._maid, button, function(state)
			currentState = state
			render(state)
		end, true)

		local function swapText(text)
			tween(label, Motion.Fast, { TextTransparency = 1 })
			task.delay(Motion.Fast.Time, function()
				if self._closing then
					return
				end
				label.Text = text
				tween(label, Motion.Base, { TextTransparency = 0 })
				render(currentState)
			end)
		end

		self._maid:give(button.Activated:Connect(function()
			if self._closing or not copyToClipboard(link) then
				return
			end
			copiedUntil = os.clock() + looks.CopiedHold
			swapText(self._text.Copied)
			task.delay(looks.CopiedHold, function()
				if not self._closing and os.clock() >= copiedUntil then
					swapText(display)
				end
			end)
		end))

		self._footerLink = button
	end

	self._footer = footer
	self._footerLeft = left
end

function Window:_footerHeight()
	return if self._footer then self._metrics.FooterHeight else 0
end

local function createGraph(parent)
	local looks = GraphLooks
	local frame = create("Frame", {
		Name = "Graph",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = parent,
	})

	for index, ratio in { 0.25, 0.5, 0.75, 1 } do
		create("Frame", {
			Name = "Guide" .. index,
			AnchorPoint = Vector2.new(0, if ratio == 1 then 1 else 0.5),
			Position = UDim2.fromScale(0, ratio),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundColor3 = Theme.Hairline,
			BackgroundTransparency = if ratio == 1 then 0.9 else looks.GuideTransparency,
			BorderSizePixel = 0,
			Parent = frame,
		})
	end

	local canvas = create("Frame", {
		Name = "Canvas",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Parent = frame,
	})
	local fillGroup = create("CanvasGroup", {
		Name = "Fill",
		BackgroundTransparency = 1,
		ZIndex = 1,
		Parent = canvas,
	}, {
		create("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new(looks.FillTop, 1),
		}),
	})

	local maxPoints = (looks.Samples - 1) * looks.Subdivide + 1
	local function pool(name, parentFrame, color, thickness, transparency, zIndex, rounded)
		local items = {}
		for index = 1, maxPoints - 1 do
			local item = create("Frame", {
				Name = name .. index,
				AnchorPoint = if rounded then Vector2.new(0.5, 0.5) else Vector2.zero,
				Size = UDim2.fromOffset(0, thickness),
				BackgroundColor3 = color,
				BackgroundTransparency = transparency,
				BorderSizePixel = 0,
				Visible = false,
				ZIndex = zIndex,
				Parent = parentFrame,
			})
			if rounded then
				create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = item })
			end
			items[index] = item
		end
		return items
	end
	local fill = pool("Column", fillGroup, Theme.Accent, 0, 0, 1, false)
	local glow = pool("Glow", canvas, Theme.Accent, looks.GlowLine, looks.GlowTransparency, 2, true)
	local pingLine = pool("Ping", canvas, Theme.TextMuted, looks.PingLine, looks.PingTransparency, 3, true)
	local fpsLine = pool("Fps", canvas, Theme.Accent, looks.FpsLine, 0, 4, true)

	local head = create("Frame", {
		Name = "Head",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(looks.HaloSize, looks.HaloSize),
		BackgroundColor3 = Theme.Accent,
		BackgroundTransparency = 0.82,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 5,
		Parent = frame,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		create("Frame", {
			Name = "Dot",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(looks.HeadSize, looks.HeadSize),
			BackgroundColor3 = Theme.Accent,
			BorderSizePixel = 0,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		}),
	})

	local graph = { Fps = {}, Ping = {}, Width = 0, Height = 0, FpsHigh = 60, PingHigh = 100, Frame = frame }

	local function drawLine(points, segments, thickness, columns)
		for index, segment in segments do
			local a, b = points[index], points[index + 1]
			if a and b then
				local delta = b - a
				local middle = (a + b) / 2
				segment.Position = UDim2.fromOffset(middle.X, middle.Y)
				segment.Size = UDim2.fromOffset(delta.Magnitude + thickness * 0.5, thickness)
				segment.Rotation = math.deg(math.atan2(delta.Y, delta.X))
				segment.Visible = true
				if columns then
					local top = math.min(a.Y, b.Y)
					local column = columns[index]
					column.Position = UDim2.fromOffset(a.X, top)
					column.Size = UDim2.fromOffset(math.max(delta.X, 0) + 1, math.max(graph.Height - top, 0))
					column.Visible = true
				end
			else
				segment.Visible = false
				if columns then
					columns[index].Visible = false
				end
			end
		end
	end

	local function toPoints(values, high, step, offset)
		local height = graph.Height
		local raw = {}
		for index, value in values do
			local ratio = math.clamp(value / math.max(high, 1), 0, 1)
			raw[index] = Vector2.new(offset + (index - 1) * step, (height - 3) - ratio * (height - 10))
		end
		if #raw < 2 then
			return raw, raw
		end
		local smooth = splinePoints(raw, looks.Subdivide)
		for index, point in smooth do
			smooth[index] = Vector2.new(point.X, math.clamp(point.Y, 1, height - 1))
		end
		return smooth, raw
	end

	local function usableWidth()
		return graph.Width - looks.HeadInset
	end

	local function redraw()
		if graph.Width <= 0 or graph.Height <= 0 then
			return nil
		end

		local step = usableWidth() / (looks.Samples - 2)
		local offset = (looks.Samples - #graph.Fps) * step
		fillGroup.Size = UDim2.fromOffset(graph.Width + step * 2, graph.Height)

		local fpsPoints, fpsRaw = toPoints(graph.Fps, graph.FpsHigh, step, offset)
		drawLine(fpsPoints, fpsLine, looks.FpsLine, fill)
		drawLine(fpsPoints, glow, looks.GlowLine, nil)
		drawLine((toPoints(graph.Ping, graph.PingHigh, step, offset)), pingLine, looks.PingLine, nil)
		return step, fpsRaw[#fpsRaw]
	end

	function graph.Push(_, fps, ping)
		local lastFps, lastPing = graph.Fps[#graph.Fps], graph.Ping[#graph.Ping]
		table.insert(graph.Fps, if lastFps then lastFps + (fps - lastFps) * looks.Smoothing else fps)
		table.insert(graph.Ping, if lastPing then lastPing + (ping - lastPing) * looks.Smoothing else ping)
		if #graph.Fps > looks.Samples then
			table.remove(graph.Fps, 1)
			table.remove(graph.Ping, 1)
		end

		local fpsPeak, pingPeak = 60, 100
		for index, value in graph.Fps do
			fpsPeak = math.max(fpsPeak, value)
			pingPeak = math.max(pingPeak, graph.Ping[index])
		end
		graph.FpsHigh += (fpsPeak * 1.1 - graph.FpsHigh) * looks.RangeEase
		graph.PingHigh += (pingPeak * 1.2 - graph.PingHigh) * looks.RangeEase

		local step, newest = redraw()
		if step then
			local scroll = TweenInfo.new(looks.Interval, Enum.EasingStyle.Linear)
			setNow(canvas, "Position", UDim2.fromOffset(0, 0))
			tween(canvas, scroll, { Position = UDim2.fromOffset(-step, 0) })
			if newest then
				local target = UDim2.fromOffset(usableWidth(), newest.Y)
				if head.Visible then
					tween(head, scroll, { Position = target })
				else
					head.Position = target
					head.Visible = true
				end
			end
		end
	end

	function graph.Resize(_, width, height)
		if width ~= graph.Width or height ~= graph.Height then
			frame.Size = UDim2.fromOffset(width, height)
			graph.Width, graph.Height = width, height
			redraw()
		end
	end

	return graph
end

function Window:_createWelcome(panel, config, discord)
	local looks = WelcomeLooks
	local player = Players.LocalPlayer
	local pad = looks.CardPadding

	local welcome = create("ScrollingFrame", {
		Name = "Welcome",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Theme.Border,
		ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
		ZIndex = 2,
		Parent = panel,
	})
	local parts = {}

	local function label(props)
		props.BackgroundTransparency = 1
		props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
		props.TextTruncate = props.TextTruncate or Enum.TextTruncate.AtEnd
		return create("TextLabel", props)
	end

	local hero = create("Frame", { Name = "Hero", BackgroundTransparency = 1, Parent = welcome })
	parts.Hero = hero
	parts.Avatar = create("ImageLabel", {
		Name = "Avatar",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromOffset(0, looks.HeroHeight / 2),
		Size = UDim2.fromOffset(looks.AvatarSize, looks.AvatarSize),
		BackgroundColor3 = Theme.Surface,
		Image = if player
			then string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", player.UserId)
			else "",
		Parent = hero,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, looks.AvatarRadius) }),
		create("UIStroke", {
			Color = Theme.Hairline,
			Transparency = 0.88,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
	})

	local textLeft = looks.AvatarSize + 14
	parts.TextLeft = textLeft
	parts.Greeting = label({
		Name = "Greeting",
		Position = UDim2.fromOffset(textLeft, 6),
		FontFace = Theme.FontRegular,
		Text = timeGreeting(self._text) .. ",",
		TextSize = 13,
		TextColor3 = Theme.TextMuted,
		Parent = hero,
	})
	parts.NameRow = create("Frame", {
		Name = "NameRow",
		Position = UDim2.fromOffset(textLeft, 21),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = hero,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	label({
		Name = "DisplayName",
		LayoutOrder = 1,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 26),
		FontFace = Theme.FontBold,
		Text = if player then player.DisplayName else "Player",
		TextSize = 20,
		TextColor3 = Theme.TextPrimary,
		TextTruncate = Enum.TextTruncate.None,
		Parent = parts.NameRow,
	})
	label({
		Name = "Username",
		LayoutOrder = 2,
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 22),
		FontFace = Theme.FontRegular,
		Text = if player then "@" .. player.Name else "",
		TextSize = 13,
		TextColor3 = Theme.TextMuted,
		TextTruncate = Enum.TextTruncate.None,
		Parent = parts.NameRow,
	})
	parts.Message = label({
		Name = "Message",
		Position = UDim2.fromOffset(textLeft, 47),
		FontFace = Theme.FontRegular,
		Text = tostring(config.Message or ""),
		TextSize = 12,
		TextColor3 = Theme.TextMuted,
		Parent = hero,
	})

	local continue = create("TextButton", {
		Name = "Continue",
		Text = "",
		AutoButtonColor = false,
		BackgroundColor3 = Theme.Accent,
		BorderSizePixel = 0,
		Parent = hero,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, 8) }),
	})
	parts.Continue = continue
	local ink = contrastText(Theme.Accent)
	label({
		Name = "Label",
		Position = UDim2.fromOffset(14, 0),
		Size = UDim2.new(1, -40, 1, 0),
		FontFace = Theme.FontSemiBold,
		Text = tostring(config.ContinueText or self._text.Continue),
		TextSize = 14,
		TextColor3 = ink,
		Parent = continue,
	})
	local arrow, arrowBars = chevronGlyph(continue, 9, 180)
	local arrowRest = UDim2.new(1, -18, 0.5, 0)
	arrow.Position = arrowRest
	for _, bar in arrowBars do
		bar.BackgroundColor3 = ink
	end
	bindStates(self._maid, continue, function(state)
		if self._closing then
			return
		end
		tween(continue, Motion.Fast, {
			BackgroundColor3 = if state == "Pressed"
				then Theme.Accent:Lerp(Color3.new(0, 0, 0), 0.12)
				elseif state == "Hover" then Theme.Accent:Lerp(Color3.new(1, 1, 1), 0.14)
				else Theme.Accent,
		})
		tween(arrow, Motion.Base, { Position = arrowRest + UDim2.fromOffset(if state == "Idle" then 0 else 3, 0) })
	end, true)
	self._maid:give(continue.Activated:Connect(function()
		self:_continueFromWelcome()
	end))

	local function card(name, title)
		local frame = create("Frame", {
			Name = name,
			BackgroundColor3 = GroupLooks.Background,
			BorderSizePixel = 0,
			Parent = welcome,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, GroupLooks.Radius) }),
			create("UIStroke", {
				Color = Theme.Hairline,
				Transparency = GroupLooks.EdgeTransparency,
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			}),
		})
		if title then
			label({
				Name = "Header",
				Position = UDim2.fromOffset(pad, 12),
				Size = UDim2.new(1, -pad * 2, 0, 14),
				FontFace = Theme.FontSemiBold,
				Text = string.upper(title),
				TextSize = 11,
				TextColor3 = Theme.TextHeader,
				Parent = frame,
			})
		end
		return frame
	end

	local gameCard = card("Game", self._text.CurrentGame)
	parts.Game = gameCard
	local games = config.Games or {}
	local entry = games[game.PlaceId] or games[game.GameId]
	local supported = entry ~= nil
	local built = entry and tonumber(entry.Version)
	local current = game.PlaceVersion
	local drift = if built then current - built else 0
	local outdated = supported and built ~= nil and drift > (tonumber(config.MaxVersionDrift) or 0)

	local statusColor = if supported then Theme.Accent else Theme.Danger
	create("Frame", {
		Name = "Status",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -pad, 0, 10),
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 18),
		BackgroundColor3 = statusColor,
		BackgroundTransparency = BadgeStyles.Soft.Fill,
		BorderSizePixel = 0,
		Parent = gameCard,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, Theme.BadgeRadius) }),
		create("UIStroke", {
			Color = statusColor,
			Transparency = BadgeStyles.Soft.Edge,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
		create("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) }),
		label({
			Name = "Text",
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromScale(0, 1),
			FontFace = Theme.FontBold,
			Text = if supported then self._text.Supported else self._text.NotSupported,
			TextSize = 10,
			TextColor3 = statusColor:Lerp(Color3.new(1, 1, 1), 0.45),
			TextTruncate = Enum.TextTruncate.None,
		}),
	})

	local gameName = label({
		Name = "GameName",
		Position = UDim2.fromOffset(pad, 32),
		Size = UDim2.new(1, -pad * 2, 0, 22),
		FontFace = Theme.FontBold,
		Text = if entry and entry.Name then tostring(entry.Name) else self._text.LoadingGame,
		TextSize = 16,
		TextColor3 = Theme.TextPrimary,
		Parent = gameCard,
	})
	if not (entry and entry.Name) then
		task.spawn(function()
			local ok, info = pcall(function()
				return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
			end)
			if not self._destroyed then
				gameName.Text = if ok and info and info.Name then info.Name else self._text.UnknownGame
			end
		end)
	end
	label({
		Name = "Ids",
		Position = UDim2.fromOffset(pad, 55),
		Size = UDim2.new(1, -pad * 2, 0, 14),
		FontFace = Theme.FontRegular,
		Text = string.format(self._text.GameIds, game.PlaceId, game.GameId),
		TextSize = 11,
		TextColor3 = Theme.TextMuted,
		Parent = gameCard,
	})

	local function stat(name, value, column, color)
		local x = if column == 1 then UDim.new(0, pad) else UDim.new(0.5, pad / 2)
		label({
			Name = name .. "Label",
			Position = UDim2.new(x.Scale, x.Offset, 0, 82),
			Size = UDim2.new(0.5, -pad * 1.5, 0, 14),
			FontFace = Theme.FontSemiBold,
			Text = string.upper(name),
			TextSize = 10,
			TextColor3 = Theme.TextMuted,
			Parent = gameCard,
		})
		label({
			Name = name .. "Value",
			Position = UDim2.new(x.Scale, x.Offset, 0, 97),
			Size = UDim2.new(0.5, -pad * 1.5, 0, 20),
			FontFace = Theme.FontMedium,
			Text = value,
			TextSize = 16,
			TextColor3 = color,
			Parent = gameCard,
		})
	end
	stat(self._text.BuiltFor, if built then "v" .. built else "—", 1, Theme.TextPrimary)
	stat(self._text.CurrentVersion, "v" .. current, 2, if outdated then Theme.Warning else Theme.TextPrimary)

	local note, noteColor
	if not supported then
		note = config.UnsupportedText or self._text.Unsupported
		noteColor = Theme.Warning
	elseif outdated then
		note = if drift == 1 then self._text.OutdatedOne else string.format(self._text.OutdatedMany, drift)
		noteColor = Theme.Warning
	elseif built then
		note = self._text.UpToDate
		noteColor = Theme.TextMuted
	else
		note = self._text.SupportedGame
		noteColor = Theme.TextMuted
	end
	label({
		Name = "Note",
		Position = UDim2.fromOffset(pad, 126),
		Size = UDim2.new(1, -pad * 2, 0, looks.CardHeight - 126 - 10),
		FontFace = Theme.FontRegular,
		Text = note,
		TextSize = 12,
		TextColor3 = noteColor,
		TextWrapped = true,
		TextTruncate = Enum.TextTruncate.AtEnd,
		TextYAlignment = Enum.TextYAlignment.Top,
		Parent = gameCard,
	})

	local perfCard = card("Performance", self._text.Performance)
	parts.Performance = perfCard

	local legend = create("Frame", {
		Name = "Legend",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -pad, 0, 12),
		AutomaticSize = Enum.AutomaticSize.X,
		Size = UDim2.fromOffset(0, 14),
		BackgroundTransparency = 1,
		Parent = perfCard,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 5),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	for index, item in { { self._text.Fps, Theme.Accent }, { self._text.Ping, Theme.TextMuted } } do
		create("Frame", {
			Name = "Dot" .. index,
			LayoutOrder = index * 2 - 1,
			Size = UDim2.fromOffset(6, 6),
			BackgroundColor3 = item[2],
			BorderSizePixel = 0,
			Parent = legend,
		}, {
			create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})
		label({
			Name = "Key" .. index,
			LayoutOrder = index * 2,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 14),
			FontFace = Theme.FontRegular,
			Text = item[1] .. (if index == 1 then "   " else ""),
			TextSize = 11,
			TextColor3 = Theme.TextMuted,
			TextTruncate = Enum.TextTruncate.None,
			Parent = legend,
		})
	end

	local numbers = create("Frame", {
		Name = "Numbers",
		Position = UDim2.fromOffset(pad, 32),
		Size = UDim2.new(1, -pad * 2, 0, 28),
		BackgroundTransparency = 1,
		Parent = perfCard,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			Padding = UDim.new(0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	local numberProps = { TextSize = 22, Font = Theme.FontBold, Color = Theme.TextPrimary }
	numberProps.Digits, numberProps.LayoutOrder, numberProps.Name = 3, 1, "Fps"
	local fpsCounter = createRollingNumber(numbers, numberProps)
	local function unit(text, order)
		label({
			Name = "Unit" .. order,
			LayoutOrder = order,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 20),
			FontFace = Theme.FontRegular,
			Text = text,
			TextSize = 12,
			TextColor3 = Theme.TextMuted,
			TextTruncate = Enum.TextTruncate.None,
			Parent = numbers,
		})
	end
	unit(self._text.Fps .. "     ", 2)
	numberProps.Digits, numberProps.LayoutOrder, numberProps.Name = 4, 3, "Ping"
	local pingCounter = createRollingNumber(numbers, numberProps)
	unit(self._text.Ms, 4)

	local graph = createGraph(perfCard)
	graph.Frame.Position = UDim2.fromOffset(pad, looks.GraphTop)
	parts.Graph = graph
	parts.FpsCounter = fpsCounter
	parts.PingCounter = pingCounter

	if discord then
		local invite = tostring(discord)
		local display = string.gsub(invite, "^https?://", "")
		local link = if string.find(invite, "^https?://") then invite else "https://" .. invite

		local supportCard = card("Support", nil)
		parts.Support = supportCard
		label({
			Name = "Title",
			Position = UDim2.fromOffset(pad, 12),
			Size = UDim2.new(1, -(pad * 2 + 200), 0, 18),
			FontFace = Theme.FontSemiBold,
			Text = self._text.SupportTitle,
			TextSize = 14,
			TextColor3 = Theme.TextPrimary,
			Parent = supportCard,
		})
		label({
			Name = "Subtitle",
			Position = UDim2.fromOffset(pad, 32),
			Size = UDim2.new(1, -(pad * 2 + 200), 0, 16),
			FontFace = Theme.FontRegular,
			Text = self._text.SupportText,
			TextSize = 12,
			TextColor3 = Theme.TextMuted,
			Parent = supportCard,
		})

		local button = create("TextButton", {
			Name = "Invite",
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -pad, 0.5, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 32),
			BackgroundColor3 = FieldLooks.Background,
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			Parent = supportCard,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, FieldLooks.Radius) }),
			create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }),
			create("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 8),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})
		local edge = create("UIStroke", {
			Color = FieldLooks.Edge,
			Transparency = FieldLooks.EdgeTransparency,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = button,
		})
		local inviteLabel = label({
			Name = "Label",
			LayoutOrder = 1,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromScale(0, 1),
			FontFace = Theme.FontMedium,
			Text = display,
			TextSize = 13,
			TextColor3 = Theme.TextPrimary,
			TextTruncate = Enum.TextTruncate.None,
			Parent = button,
		})
		local copyGlyph = create("Frame", {
			Name = "Glyph",
			LayoutOrder = 2,
			Size = UDim2.fromOffset(8, 8),
			BackgroundTransparency = 1,
			Parent = button,
		})
		local glyphBars = {
			glyphBar({ AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromOffset(8, 0), Size = UDim2.fromOffset(5, GLYPH_STROKE), Parent = copyGlyph }),
			glyphBar({ AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromOffset(8, 0), Size = UDim2.fromOffset(GLYPH_STROKE, 5), Parent = copyGlyph }),
			glyphBar({
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(4.4, 3.6),
				Size = UDim2.fromOffset(7.5, GLYPH_STROKE),
				Rotation = -45,
				Parent = copyGlyph,
			}),
		}

		local copiedUntil = 0
		local hovered = false
		local function renderInvite()
			if self._closing then
				return
			end
			local copied = os.clock() < copiedUntil
			tween(edge, Motion.Base, {
				Color = if copied or hovered then FieldLooks.EdgeFocus else FieldLooks.Edge,
				Transparency = if copied or hovered then FieldLooks.EdgeFocusTransparency else FieldLooks.EdgeTransparency,
			})
			tween(inviteLabel, Motion.Base, { TextColor3 = if copied then Theme.Accent else Theme.TextPrimary })
			for _, bar in glyphBars do
				tween(bar, Motion.Base, { BackgroundColor3 = if copied or hovered then Theme.Accent else Theme.TextMuted })
			end
		end
		bindStates(self._maid, button, function(state)
			hovered = state ~= "Idle"
			renderInvite()
		end, true)
		self._maid:give(button.Activated:Connect(function()
			if self._closing or not copyToClipboard(link) then
				return
			end
			copiedUntil = os.clock() + FooterLooks.CopiedHold
			inviteLabel.Text = self._text.Copied
			renderInvite()
			task.delay(FooterLooks.CopiedHold, function()
				if not self._closing and os.clock() >= copiedUntil then
					inviteLabel.Text = display
					renderInvite()
				end
			end)
		end))
		renderInvite()
	end

	local frames, elapsed, sincePing, ping = 0, 0, 1, readPing()
	pingCounter:Set(ping, false)
	self._welcomeStats = RunService.RenderStepped:Connect(function(dt)
		if self._minimized or self._loading or not self._gui.Enabled then
			return
		end
		frames += 1
		elapsed += dt
		sincePing += dt
		if sincePing >= 1 then
			sincePing = 0
			ping = readPing()
			pingCounter:Set(ping)
		end
		if elapsed >= GraphLooks.Interval then
			local fps = frames / elapsed
			frames, elapsed = 0, 0
			fpsCounter:Set(math.round(fps))
			graph:Push(fps, ping)
		end
	end)
	self._maid:give(function()
		self:_stopWelcomeStats()
	end)

	self._maid:give(welcome:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		self:_layoutWelcome()
	end))

	parts.Intro = {}
	for _, item in { parts.Avatar, parts.Greeting, parts.NameRow, parts.Message, parts.Continue, parts.Game, parts.Performance, parts.Support } do
		table.insert(parts.Intro, { Item = item, Snapshot = snapshotTransparency(item) })
	end

	self._welcome = welcome
	self._welcomeParts = parts
	self._welcomeConfig = config
	self._welcomeActive = true
	self:_layoutWelcome()
end

function Window:_prepareWelcomeIntro()
	local parts = self._welcomeParts
	if not parts or parts.IntroPlayed then
		return
	end
	for _, intro in parts.Intro do
		for _, entry in intro.Snapshot do
			setNow(entry[1], entry[2], 1)
		end
	end
end

function Window:_revealWelcome()
	self:_prepareWelcomeIntro()
	task.spawn(function()
		local started = os.clock()
		while self._follow and os.clock() - started < 1 do
			task.wait()
		end
		if not self._closing then
			self:_playWelcomeIntro()
		end
	end)
end

function Window:_playWelcomeIntro()
	local parts = self._welcomeParts
	if not parts or parts.IntroPlayed or self._closing then
		return
	end
	parts.IntroPlayed = true
	self:_layoutWelcome()

	for index, intro in parts.Intro do
		local info = TweenInfo.new(
			IntroLooks.Item,
			Enum.EasingStyle.Quint,
			Enum.EasingDirection.Out,
			0,
			false,
			(index - 1) * IntroLooks.Stagger
		)
		local item = intro.Item
		local rest = item.Position
		setNow(item, "Position", rest + UDim2.fromOffset(0, IntroLooks.Rise))
		tween(item, info, { Position = rest })
		for _, entry in intro.Snapshot do
			setNow(entry[1], entry[2], 1)
			tween(entry[1], info, { [entry[2]] = entry[3] })
		end
	end

	parts.FpsCounter:Set(0, false)
	parts.PingCounter:Set(0, false)

	local graphFrame = parts.Graph.Frame
	local full = graphFrame.Size
	setNow(graphFrame, "Size", UDim2.fromOffset(0, full.Y.Offset))
	tween(graphFrame, TweenInfo.new(
		IntroLooks.GraphDraw,
		Enum.EasingStyle.Quint,
		Enum.EasingDirection.Out,
		0,
		false,
		IntroLooks.GraphDelay
	), { Size = full })
end

function Window:_stopWelcomeStats()
	if self._welcomeStats then
		self._welcomeStats:Disconnect()
		self._welcomeStats = nil
	end
end

function Window:_layoutWelcome()
	local parts = self._welcomeParts
	if not parts then
		return
	end
	local looks = WelcomeLooks
	local outer = looks.Padding
	local width = math.floor(self._welcome.AbsoluteSize.X / math.max(self._scale.Scale, 0.01)) - outer * 2
	if width <= 0 then
		return
	end

	local y = outer
	local stacked = width < looks.StackHeroWidth
	local heroHeight = looks.HeroHeight + (if stacked then looks.Gap + looks.ContinueHeight else 0)
	parts.Hero.Position = UDim2.fromOffset(outer, y)
	parts.Hero.Size = UDim2.fromOffset(width, heroHeight)
	local textRight = if stacked then 0 else looks.ContinueWidth + 12
	local textWidth = UDim2.new(1, -(parts.TextLeft + textRight), 0, 0)
	parts.Greeting.Size = textWidth + UDim2.fromOffset(0, 16)
	parts.NameRow.Size = textWidth + UDim2.fromOffset(0, 26)
	parts.Message.Size = textWidth + UDim2.fromOffset(0, 15)
	if stacked then
		parts.Continue.AnchorPoint = Vector2.new(0, 1)
		parts.Continue.Position = UDim2.fromScale(0, 1)
		parts.Continue.Size = UDim2.new(1, 0, 0, looks.ContinueHeight)
	else
		parts.Continue.AnchorPoint = Vector2.new(1, 0.5)
		parts.Continue.Position = UDim2.new(1, 0, 0, looks.HeroHeight / 2)
		parts.Continue.Size = UDim2.fromOffset(looks.ContinueWidth, looks.ContinueHeight)
	end
	y += heroHeight + looks.Gap

	local graphWidth
	if width >= looks.TwoColumnWidth then
		local half = math.floor((width - looks.Gap) / 2)
		parts.Game.Position = UDim2.fromOffset(outer, y)
		parts.Game.Size = UDim2.fromOffset(half, looks.CardHeight)
		parts.Performance.Position = UDim2.fromOffset(outer + half + looks.Gap, y)
		parts.Performance.Size = UDim2.fromOffset(width - half - looks.Gap, looks.CardHeight)
		graphWidth = width - half - looks.Gap
		y += looks.CardHeight + looks.Gap
	else
		parts.Game.Position = UDim2.fromOffset(outer, y)
		parts.Game.Size = UDim2.fromOffset(width, looks.CardHeight)
		y += looks.CardHeight + looks.Gap
		parts.Performance.Position = UDim2.fromOffset(outer, y)
		parts.Performance.Size = UDim2.fromOffset(width, looks.CardHeight)
		graphWidth = width
		y += looks.CardHeight + looks.Gap
	end
	if parts.Support then
		parts.Support.Position = UDim2.fromOffset(outer, y)
		parts.Support.Size = UDim2.fromOffset(width, looks.SupportHeight)
		y += looks.SupportHeight + looks.Gap
	end

	self._welcome.CanvasSize = UDim2.fromOffset(0, y - looks.Gap + outer)
	parts.Graph:Resize(
		graphWidth - looks.CardPadding * 2,
		looks.CardHeight - looks.GraphTop - looks.CardPadding
	)
end

function Window:_continueFromWelcome()
	if not self._welcomeActive or self._closing then
		return
	end
	self._welcomeActive = false
	self:_stopWelcomeStats()

	local welcome = self._welcome
	for _, entry in snapshotTransparency(welcome) do
		tween(entry[1], Motion.Fast, { [entry[2]] = 1 })
	end
	task.delay(Motion.Fast.Time, function()
		welcome.Visible = false
	end)

	self._body.Visible = true
	fadeIn(snapshotTransparency(self._body), Motion.Slow)
	if self._selected then
		local page = self._selected.Content
		setNow(page, "Position", UDim2.fromOffset(0, PAGE_SLIDE))
		tween(page, Motion.Slow, { Position = UDim2.fromOffset(0, 0) })
		self:_renderTab(self._selected, true)
		self:_setCrumb(self._selected.Name)
	end
	safeCallback(self._welcomeConfig.OnContinue)
end

function Window:_createLoader(panel, title, duration)
	local looks = LoaderLooks
	self._loadDuration = duration

	local overlay = create("Frame", {
		Name = "Loader",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 5,
		Parent = panel,
	}, {
		create("UIPadding", {
			PaddingLeft = UDim.new(0, looks.Padding),
			PaddingRight = UDim.new(0, looks.Padding),
			PaddingTop = UDim.new(0, looks.Padding),
			PaddingBottom = UDim.new(0, looks.Padding),
		}),
	})

	create("TextLabel", {
		Name = "Title",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -48, 0, looks.TitleSize + 4),
		FontFace = Theme.FontBold,
		Text = title,
		TextSize = looks.TitleSize,
		TextColor3 = Theme.TextPrimary,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = overlay,
	})

	local percent = create("TextLabel", {
		Name = "Percent",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		BackgroundTransparency = 1,
		Size = UDim2.new(0, 48, 0, looks.TitleSize + 4),
		FontFace = Theme.FontMedium,
		Text = "0%",
		TextSize = looks.PercentSize,
		TextColor3 = Theme.TextMuted,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = overlay,
	})

	local track = create("Frame", {
		Name = "Track",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, looks.TrackHeight),
		BackgroundColor3 = Theme.Hairline,
		BackgroundTransparency = looks.TrackTransparency,
		BorderSizePixel = 0,
		Parent = overlay,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	local fill = create("Frame", {
		Name = "Fill",
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = Theme.Accent,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = track,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
		create("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.7),
				NumberSequenceKeypoint.new(0.75, 0.2),
				NumberSequenceKeypoint.new(1, 0),
			}),
		}),
	})

	local sheen = create("Frame", {
		Name = "Sheen",
		Position = UDim2.fromScale(-looks.SheenWidth, 0),
		Size = UDim2.fromScale(looks.SheenWidth, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0,
		Parent = fill,
	}, {
		create("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.5, 0.45),
				NumberSequenceKeypoint.new(1, 1),
			}),
		}),
	})

	local progress = create("NumberValue", { Value = 0 })
	self._maid:give(progress)
	self._maid:give(progress.Changed:Connect(function(value)
		fill.Size = UDim2.fromScale(value, 1)
		percent.Text = string.format("%d%%", math.floor(value * 100 + 0.5))
	end))

	self._loaderOverlay = overlay
	self._loaderPercent = percent
	self._loaderSheen = sheen
	self._loadProgress = progress
end

function Window:_chromeParts()
	return {
		self._titleBar,

		if self._welcomeActive then self._welcome else self._body,
		self._rightHandle,
		self._bottomHandle,
		self._cornerHandle,
	}
end

function Window:_playLoading()
	self._loading = true
	for _, part in self:_chromeParts() do
		part.Visible = false
	end

	local card = LoaderLooks.CardSize
	self._shownSize = card
	self._shownPos = self._pos + self._size / 2 - card / 2
	self:_applyFrame()

	self:_playOpen()
	tween(self._loaderSheen, Motion.LoaderSheen, { Position = UDim2.fromScale(1, 0) })

	local stages = LoaderLooks.Stages
	local total = 0
	for _, stage in stages do
		total += stage.Time
	end
	local timeScale = self._loadDuration / total

	local function runStage(index)
		if self._closing then
			return
		end
		local stage = stages[index]
		if not stage then
			self:_finishLoading()
			return
		end
		local info = TweenInfo.new(stage.Time * timeScale, stage.Style, stage.Direction)
		tween(self._loadProgress, info, { Value = stage.To })
		task.delay(info.Time, runStage, index + 1)
	end
	runStage(1)
end

function Window:_finishLoading()
	tween(self._loaderPercent, Motion.Base, { TextColor3 = Theme.Accent })
	task.delay(Motion.Base.Time, function()
		if self._closing then
			return
		end
		for _, entry in snapshotTransparency(self._loaderOverlay) do
			tween(entry[1], Motion.LoaderOut, { [entry[2]] = 1 })
		end

		task.delay(Motion.LoaderOut.Time + LoaderLooks.ExpandDelay, function()
			if self._closing then
				return
			end
			setNow(self._loaderSheen, "Position", UDim2.fromScale(-LoaderLooks.SheenWidth, 0))
			self._loaderOverlay.Visible = false
			self._loading = false
			self:_startFollowing()

			task.delay(LoaderLooks.RevealDelay, function()
				if not self._closing then
					self:_revealChrome()
				end
			end)
		end)
	end)
end

function Window:_revealChrome()
	local snapshot = {}
	for _, part in self:_chromeParts() do
		part.Visible = true
		for _, entry in snapshotTransparency(part) do
			table.insert(snapshot, entry)
		end
	end

	self._bottomHandle.Visible = not self._minimized
	self._cornerHandle.Visible = not self._minimized

	fadeIn(snapshot, Motion.Slow)
	if self._welcomeActive then
		self:_revealWelcome()
	elseif self._selected then
		local page = self._selected.Content
		setNow(page, "Position", UDim2.fromOffset(0, PAGE_SLIDE))
		tween(page, Motion.Slow, { Position = UDim2.fromOffset(0, 0) })
		self:_renderTab(self._selected, true)
	end
end

function Window:_createControl(name, layoutOrder, looks, onActivated)
	local button = create("TextButton", {
		Name = name,
		LayoutOrder = layoutOrder,
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = self._controls,
	})

	local glyph = create("Frame", {
		Name = "Glyph",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(GLYPH_SIZE, GLYPH_SIZE),
		BackgroundTransparency = 1,
		Parent = button,
	})
	local glyphScale = create("UIScale", { Parent = glyph })
	local bars = {}

	bindStates(self._maid, button, function(state)
		if self._closing then
			return
		end
		local look = looks[state]

		tween(glyphScale, if state == "Pressed" then Motion.Fast else Motion.Pop, {
			Scale = self._metrics.GlyphScale * look.GlyphScale,
		})
		for _, bar in bars do
			tween(bar, Motion.Fast, { BackgroundColor3 = look.Glyph })
		end
	end, true)

	self._maid:give(button.Activated:Connect(function()
		if not self._closing then
			onActivated()
		end
	end))

	table.insert(self._controlButtons, button)
	table.insert(self._glyphScales, glyphScale)
	return glyph, bars
end

local function centeredBar(parent, size, rotation)
	return glyphBar({
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = size,
		Rotation = rotation or 0,
		Parent = parent,
	})
end

function Window:_createMinimizeControl()
	local glyph, bars = self:_createControl("Minimize", 1, ControlLooks, function()
		self:ToggleMinimized()
	end)
	bars[1] = centeredBar(glyph, UDim2.fromOffset(GLYPH_SIZE, GLYPH_STROKE))
end

function Window:_createMaximizeControl()
	local glyph, bars = self:_createControl("Maximize", 2, ControlLooks, function()
		self:ToggleMaximized()
	end)
	local arm = 4
	local far = GLYPH_SIZE - arm / 2
	local near = arm / 2

	local corners = {
		{ X = far, Y = near, Rotation = 0 },
		{ X = near, Y = near, Rotation = -90 },
		{ X = near, Y = far, Rotation = 180 },
		{ X = far, Y = far, Rotation = 90 },
	}
	self._brackets = {}
	for index, spec in corners do
		local bracket = create("Frame", {
			Name = "Bracket" .. index,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(spec.X, spec.Y),
			Size = UDim2.fromOffset(arm, arm),
			Rotation = spec.Rotation,
			BackgroundTransparency = 1,
			Parent = glyph,
		})

		table.insert(bars, glyphBar({ Size = UDim2.new(1, 0, 0, GLYPH_STROKE), Parent = bracket }))
		table.insert(bars, glyphBar({
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.fromScale(1, 0),
			Size = UDim2.new(0, GLYPH_STROKE, 1, 0),
			Parent = bracket,
		}))
		self._brackets[index] = { Frame = bracket, Rotation = spec.Rotation }
	end
end

function Window:_createCloseControl()
	self._controlDivider = create("Frame", {
		Name = "Divider",
		LayoutOrder = 3,
		Size = UDim2.fromOffset(CONTROL_DIVIDER.Width, CONTROL_DIVIDER.Height),
		BackgroundColor3 = Theme.Hairline,
		BackgroundTransparency = CONTROL_DIVIDER.Transparency,
		BorderSizePixel = 0,
		Parent = self._controls,
	})

	local glyph, bars = self:_createControl("Close", 4, CloseLooks, function()
		self:_requestClose()
	end)
	local length = math.round(GLYPH_SIZE * 1.2)
	bars[1] = centeredBar(glyph, UDim2.fromOffset(length, GLYPH_STROKE), 45)
	bars[2] = centeredBar(glyph, UDim2.fromOffset(length, GLYPH_STROKE), -45)
end

function Window:_renderMaximizeGlyph()
	for _, bracket in self._brackets do
		tween(bracket.Frame, Motion.Morph, {
			Rotation = bracket.Rotation + (if self._maximized then 180 else 0),
		})
	end
end

function Window:_queueHairlines()
	if self._hairlinesQueued or self._closing then
		return
	end
	self._hairlinesQueued = true
	task.defer(function()
		self._hairlinesQueued = false
		self:_renderHairlines()
	end)
end

function Window:_renderHairlines()
	if self._closing then
		return
	end
	local base = self._hairBase.Value
	local separatorFade = self._separatorFade.Value
	local separatorGlow = self._separatorGlow.Value
	local outlineGlow = self._outlineGlow.Value
	local height = self._shownSize and self._shownSize.Y
	local footerHeight = self:_footerHeight()
	local cached = self._hairlineCache or {}
	local soft = GlowLooks.Soft
	local center = self._glowCenter
	if cached.Base ~= base or cached.Fade ~= separatorFade
		or cached.Separator ~= separatorGlow or cached.Center ~= center then
		local shown = 1 - separatorFade
		self._separator.BackgroundTransparency = 1 - (1 - base) * shown
		local reach = (math.max(center, 1 - center) + soft) * separatorGlow
		local function separatorLit(position)
			return smoothstep((reach - math.abs(position - center)) / soft)
		end
		for _, layer in self._glowGradients do
			layer.Gradient.Transparency = litSequence(separatorLit, 1, 1 - layer.Peak * shown)
		end
	end

	local outlineChanged = cached.Base ~= base or cached.Outline ~= outlineGlow
		or cached.Accent ~= Theme.Accent or cached.Hairline ~= Theme.Hairline
	local front = outlineGlow * (1 + soft)
	local function outlineLit(position)
		return smoothstep((front - position) / soft)
	end
	if outlineChanged then
		local colors = {}
		for index = 0, GlowLooks.Samples - 1 do
			local position = index / (GlowLooks.Samples - 1)
			colors[index + 1] = ColorSequenceKeypoint.new(position, Theme.Hairline:Lerp(Theme.Accent, outlineLit(position)))
		end
		self._outlineGradient.Color = ColorSequence.new(colors)
		self._outlineGradient.Transparency = litSequence(outlineLit, base, GlowLooks.OutlineTransparency)
	end

	if self._footerSeparator and height and (outlineChanged or cached.Height ~= height or cached.FooterHeight ~= footerHeight) then
		local position = if height > 0 then math.clamp((height - footerHeight) / height, 0, 1) else 1
		local lit = outlineLit(position)
		self._footerSeparator.BackgroundColor3 = Theme.Hairline:Lerp(Theme.Accent, lit)
		self._footerSeparator.BackgroundTransparency = base + (GlowLooks.OutlineTransparency - base) * lit
	end
	cached.Base, cached.Fade, cached.Separator, cached.Outline = base, separatorFade, separatorGlow, outlineGlow
	cached.Center, cached.Height, cached.FooterHeight = center, height, footerHeight
	cached.Accent, cached.Hairline = Theme.Accent, Theme.Hairline
	self._hairlineCache = cached
end

function Window:_startDragGlow(screenX)
	local separator = self._separator
	if separator.AbsoluteSize.X > 0 then
		self._glowCenter = math.clamp((screenX - separator.AbsolutePosition.X) / separator.AbsoluteSize.X, 0, 1)
	end
	tween(self._separatorGlow, Motion.GlowSpread, { Value = 1 })
	tween(self._outlineGlow, Motion.GlowOutline, { Value = 1 })
end

function Window:_endDragGlow()
	tween(self._outlineGlow, Motion.GlowRetract, { Value = 0 })
	tween(self._separatorGlow, Motion.GlowRetractLine, { Value = 0 })
end

function Window:SetBadges(list)
	for _, badge in self._badges do
		badge:Destroy()
	end
	self._badges = {}

	list = list or {}
	if #list > MAX_BADGES then
		warn(string.format("[Meion] %d badges given; only the first %d are shown", #list, MAX_BADGES))
	end

	local m = self._metrics
	for index = 1, math.min(#list, MAX_BADGES) do
		local spec = list[index]
		local style = BadgeStyles[spec.Style or "Soft"] or BadgeStyles.Soft
		local color = spec.Color or style.DefaultColor
		local textColor = if style == BadgeStyles.Solid
			then contrastText(color)
			elseif style == BadgeStyles.Outline then color:Lerp(Color3.new(1, 1, 1), 0.15)
			else color:Lerp(Color3.new(1, 1, 1), 0.45)

		local badge = create("Frame", {
			Name = "Badge" .. index,
			LayoutOrder = index,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, m.BadgeHeight),
			BackgroundColor3 = color,
			BackgroundTransparency = style.Fill,
			BorderSizePixel = 0,
			Parent = self._titleRow,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, Theme.BadgeRadius) }),
			create("UIStroke", {
				Color = color,
				Transparency = style.Edge,
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			}),
			create("UIPadding", {
				PaddingLeft = UDim.new(0, BADGE_PADDING),
				PaddingRight = UDim.new(0, BADGE_PADDING),
			}),
			create("TextLabel", {
				Name = "Text",
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromScale(0, 1),
				BackgroundTransparency = 1,
				FontFace = Theme.FontBold,
				Text = tostring(spec.Text or ""),
				TextSize = m.BadgeTextSize,
				TextColor3 = textColor,
			}),
		})
		table.insert(self._badges, badge)

		if self._opened then
			fadeIn(snapshotTransparency(badge), Motion.Slow)
		end
	end
end

function Window:_createCollapseButton()
	local button = create("TextButton", {
		Name = "Collapse",
		Text = "",
		AutoButtonColor = false,
		BackgroundColor3 = TabLooks.HoverBackground,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = self._sidebar,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, Theme.ControlRadius) }),
	})
	local chevron, bars = chevronGlyph(button, 10, if self._collapsed then 180 else 0)

	local label = create("TextLabel", {
		Name = "Label",
		BackgroundTransparency = 1,
		FontFace = Theme.FontRegular,
		Text = self._text.Collapse,
		TextColor3 = Theme.TextMuted,
		TextTransparency = if self._collapsed then 1 else 0,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = button,
	})

	bindStates(self._maid, button, function(state)
		if self._closing then
			return
		end
		local active = state ~= "Idle"
		tween(button, Motion.Fast, {
			BackgroundTransparency = if state == "Pressed"
				then TabLooks.PressedTransparency
				elseif state == "Hover" then TabLooks.HoverTransparency
				else 1,
		})
		tween(label, Motion.Base, { TextColor3 = if active then Theme.TextPrimary else Theme.TextMuted })
		for _, bar in bars do
			tween(bar, Motion.Base, { BackgroundColor3 = if active then Theme.TextPrimary else Theme.TextMuted })
		end
	end, true)

	self._maid:give(button.Activated:Connect(function()
		self:ToggleSidebar()
	end))

	self._collapseButton = button
	self._collapseChevron = chevron
	self._collapseLabel = label
end

function Window:_sidebarTargetWidth()
	local m = self._metrics
	if self._collapsed then
		return m.SidebarPadding * 2 + m.TabInset * 2 + m.IconSize
	end
	return m.SidebarWidth
end

function Window:_layoutSidebar(width)
	local m = self._metrics
	width = math.round(width)
	local footer = self:_footerHeight()
	if self._sidebarLayoutWidth == width and self._sidebarLayoutFooter == footer and self._sidebarLayoutMetrics == m then
		return
	end
	self._sidebarLayoutWidth, self._sidebarLayoutFooter, self._sidebarLayoutMetrics = width, footer, m
	local inner = width - m.SidebarPadding * 2
	local collapseArea = m.TabHeight + m.SidebarPadding

	self._sidebar.Size = UDim2.new(0, width, 1, -footer)
	self._tabList.Size = UDim2.new(0, inner, 1, -(CONTENT_TOP + collapseArea + m.FooterGap))
	self._collapseButton.Size = UDim2.fromOffset(inner, m.TabHeight)
	self._pages.Position = UDim2.fromOffset(width, 0)
	self._pages.Size = UDim2.new(1, -width, 1, -footer)
end

function Window:_tabListTop()
	local m = self._metrics
	if self._collapsed then
		return CONTENT_TOP + math.floor((m.ItemHeight - m.TabHeight) / 2)
	end
	return CONTENT_TOP
end

function Window:IsSidebarCollapsed()
	return self._collapsed
end

function Window:SetSidebarCollapsed(collapsed)
	collapsed = collapsed == true
	if self._collapsed == collapsed or self._closing then
		return
	end
	self._collapsed = collapsed

	tween(self._sidebarWidth, Motion.Slow, { Value = self:_sidebarTargetWidth() })
	tween(self._tabList, Motion.Slow, {
		Position = UDim2.fromOffset(self._metrics.SidebarPadding, self:_tabListTop()),
	})
	tween(self._collapseChevron, Motion.Morph, { Rotation = if collapsed then 180 else 0 })

	local info = if collapsed then Motion.Fast else Motion.Slow
	local transparency = if collapsed then 1 else 0
	tween(self._collapseLabel, info, { TextTransparency = transparency })
	for _, tab in self._tabs do
		tween(tab._label, info, { TextTransparency = transparency })
	end
	for _, section in self._sections do
		if section._header then
			tween(section._headerLabel, info, { TextTransparency = transparency })
			for _, bar in section._chevronBars do
				tween(bar, info, { BackgroundTransparency = transparency })
			end
		end
	end

	self:_layoutRows(true)
end

function Window:ToggleSidebar()
	self:SetSidebarCollapsed(not self._collapsed)
end

function Window:_createSection(name)
	local index = #self._sections + 1
	local section = {
		Name = name,
		_tabs = {},
		_collapsed = false,
		_y = 0,
		_headerHeight = 0,
		_expanded = true,
	}

	section._container = create("Frame", {
		Name = "Section_" .. tostring(name or index),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Size = UDim2.new(1, 0, 0, 0),
		Parent = self._tabList,
	})

	if name then
		local header = create("TextButton", {
			Name = "Header",
			Text = "",
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			Size = UDim2.new(1, 0, 0, 0),
			Parent = section._container,
		})
		section._header = header
		section._headerLabel = create("TextLabel", {
			Name = "Label",
			BackgroundTransparency = 1,
			FontFace = Theme.FontSemiBold,
			Text = string.upper(name),
			TextColor3 = Theme.TextHeader,
			TextTransparency = if self._collapsed then 1 else 0,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = header,
		})

		section._chevron, section._chevronBars = chevronGlyph(header, 8, 90)
		for _, bar in section._chevronBars do
			bar.BackgroundColor3 = Theme.TextHeader
			bar.BackgroundTransparency = if self._collapsed then 1 else 0
		end
		bindStates(self._maid, header, function(state)
			if self._closing then
				return
			end
			local color = if state == "Idle" then Theme.TextHeader else Theme.TextPrimary
			tween(section._headerLabel, Motion.Base, { TextColor3 = color })
			for _, bar in section._chevronBars do
				tween(bar, Motion.Base, { BackgroundColor3 = color })
			end
		end, true)

		self._maid:give(header.Activated:Connect(function()
			self:_toggleSection(section)
		end))
	end

	function section.AddTab(_, options)
		return self:_addTab(section, options)
	end

	table.insert(self._sections, section)
	self:_layoutTabs()
	return section
end

function Window:AddSection(name)
	return self:_createSection(tostring(name))
end

function Window:_toggleSection(section)
	if self._collapsed or self._closing then
		return
	end
	section._collapsed = not section._collapsed
	tween(section._chevron, Motion.Morph, { Rotation = if section._collapsed then 270 else 90 })
	self:_layoutRows(true)
end

function Window:_layoutRows(animate)
	local m = self._metrics
	local smooth = animate and self._opened
	local function place(instance, property, value)
		if smooth then
			tween(instance, Motion.Slow, { [property] = value })
		else
			setNow(instance, property, value)
		end
	end

	local y = 0
	for index, section in self._sections do
		if index > 1 then
			y += m.SectionGap
		end
		local headerHeight = if section._header and not self._collapsed then m.SectionHeaderHeight else 0
		local expanded = self._collapsed or not section._collapsed
		local count = #section._tabs
		local rowsHeight = if count > 0 then count * m.TabHeight + (count - 1) * m.TabGap else 0
		local height = headerHeight + (if expanded then rowsHeight else 0)

		section._y = y
		section._headerHeight = headerHeight
		section._expanded = expanded
		place(section._container, "Position", UDim2.fromOffset(0, y))
		place(section._container, "Size", UDim2.new(1, 0, 0, height))
		if section._header then
			place(section._header, "Size", UDim2.new(1, 0, 0, headerHeight))
		end
		for row, tab in section._tabs do
			place(tab._button, "Position", UDim2.fromOffset(0, headerHeight + (row - 1) * (m.TabHeight + m.TabGap)))
		end
		y += height
	end

	self._tabList.CanvasSize = UDim2.fromOffset(0, y)
	self:_placeIndicator(animate)
end

function Window:_placeIndicator(animate)
	local tab = self._selected
	if not tab then
		return
	end
	local m = self._metrics
	local section = tab._section
	local row = table.find(section._tabs, tab)
	local y = section._y + section._headerHeight + (row - 1) * (m.TabHeight + m.TabGap)
		+ math.floor(m.TabHeight / 2) + m.IndicatorOffset
	local x = if self._collapsed
		then m.TabInset + (m.IconSize - TabLooks.IndicatorWidth) / 2
		else self:_labelOffset(tab, true)
	local position = UDim2.fromOffset(math.round(x), y)
	local transparency = if section._expanded then 0 else 1

	if animate and self._opened then
		tween(self._indicator, Motion.Slow, { Position = position })
		tween(self._indicator, Motion.Base, { BackgroundTransparency = transparency })
	else
		setNow(self._indicator, "Position", position)
		setNow(self._indicator, "BackgroundTransparency", transparency)
	end
end

function Window:_renderOutline()
	if self._closing then
		return
	end
	local hot = false
	for _, state in self._handleStates do
		if state ~= "Idle" then
			hot = true
			break
		end
	end

	tween(self._hairBase, Motion.Base, {
		Value = if hot then Theme.HairlineActiveTransparency else Theme.HairlineTransparency,
	})
end

function Window:_createEdgeHandle(name, axis)
	local handle = create("Frame", {
		Name = name,
		BackgroundTransparency = 1,
		Active = true,
		ZIndex = 3,
		Parent = self._root,
	})
	local setHeld = bindStates(self._maid, handle, function(state)
		self._handleStates[name] = state
		self:_renderOutline()
	end, false)
	self:_bindResize(handle, axis, setHeld)
	return handle
end

function Window:_createCornerHandle()
	local handle = create("Frame", {
		Name = "CornerHandle",
		AnchorPoint = Vector2.new(1, 1),
		BackgroundTransparency = 1,
		Active = true,
		ZIndex = 4,
		Parent = self._root,
	})

	local grip = create("Frame", {
		Name = "Grip",
		AnchorPoint = Vector2.new(1, 1),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
		Parent = handle,
	})
	self._grip = grip
	self._gripScale = create("UIScale", { Parent = grip })

	self._gripLines = {}
	for index, spec in { { Center = 8, Length = 11 }, { Center = 10, Length = 5.5 } } do
		self._gripLines[index] = glyphBar({
			Name = "Line" .. index,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(spec.Center, spec.Center),
			Size = UDim2.fromOffset(spec.Length, GLYPH_STROKE),
			Rotation = -45,
			Parent = grip,
		})
	end

	local setHeld = bindStates(self._maid, handle, function(state)
		if self._closing then
			return
		end
		self._handleStates.Corner = state
		self:_renderOutline()

		local m = self._metrics
		local color = if state == "Idle" then Theme.TextMuted else Theme.Accent
		local transparency = if state == "Idle"
			then m.GripIdleTransparency
			elseif state == "Hover" then 0.1
			else 0
		local scale = if state == "Idle" then 1 elseif state == "Hover" then 1.08 else 1.16

		tween(self._gripScale, Motion.Pop, { Scale = m.GripScale * scale })
		for _, line in self._gripLines do
			tween(line, Motion.Base, { BackgroundColor3 = color, BackgroundTransparency = transparency })
		end
	end, false)

	self:_bindResize(handle, Vector2.new(1, 1), setHeld)
	return handle
end

function Window:_bindResize(handle, axis, setHeld)
	local originSize
	bindGesture(self._maid, handle, {
		CanBegin = function()
			return not self._closing
		end,
		Began = function()
			originSize = self._size
			setHeld(true)
		end,
		Moved = function(delta)
			self:_leaveMaximized()

			self:_commit(self._pos, originSize + delta * axis, true, true)
		end,
		Ended = function()
			setHeld(false)
		end,
	})
end

function Window:AddTab(options)
	local last = self._sections[#self._sections]
	if not last or last.Name then
		last = self:_createSection(nil)
	end
	return self:_addTab(last, options)
end

function Window:_addTab(section, options)
	options = options or {}
	local index = #self._tabs + 1
	local hasIcon = options.Icon ~= nil

	local button = create("TextButton", {
		Name = "Tab_" .. tostring(options.Name or index),
		Text = "",
		AutoButtonColor = false,
		BackgroundColor3 = TabLooks.HoverBackground,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = section._container,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, Theme.ControlRadius) }),
	})

	local tab = {
		Name = options.Name or ("Tab " .. index),
		_section = section,
		_state = "Idle",
		_button = button,
		_hasIcon = hasIcon,
	}

	tab._icon = create("ImageLabel", {
		Name = "Icon",
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 1,
		Image = "",
		ImageColor3 = Theme.TextMuted,
		Visible = hasIcon,
		Parent = button,
	})
	bindIcon(self._maid, tab._icon, options.Icon)
	tab._iconScale = create("UIScale", { Parent = tab._icon })

	tab._label = create("TextLabel", {
		Name = "Label",
		BackgroundTransparency = 1,
		FontFace = Theme.FontRegular,
		Text = tab.Name,
		TextColor3 = Theme.TextMuted,
		TextTransparency = if self._collapsed then 1 else 0,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = button,
	})

	tab.Content = create("ScrollingFrame", {
		Name = "Page_" .. tab.Name,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Theme.Border,
		ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
		Visible = false,
		Parent = self._pages,
	}, {
		create("UIPadding", {
			PaddingTop = UDim.new(0, CONTENT_TOP),
			PaddingBottom = UDim.new(0, CONTENT_PADDING),
			PaddingLeft = UDim.new(0, PAGE_INSET_LEFT),
			PaddingRight = UDim.new(0, CONTENT_PADDING),
		}),
		create("UIListLayout", {
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	function tab.Select()
		self:SelectTab(tab)
	end
	function tab.AddGroup(_, groupOptions)
		return self:_addGroup(tab, groupOptions)
	end

	bindStates(self._maid, button, function(state)
		tab._state = state
		self:_renderTab(tab, false)
	end, true)
	self._maid:give(button.Activated:Connect(function()
		self:SelectTab(tab)
	end))

	table.insert(section._tabs, tab)
	table.insert(self._tabs, tab)
	self:_layoutTabs()
	if not self._selected then
		self:SelectTab(tab)
	end
	return tab
end

function Window:SelectTab(tab)
	if self._selected == tab or self._closing then
		return
	end
	local previous = self._selected
	self._selected = tab

	if tab._section._collapsed then
		self:_toggleSection(tab._section)
	end

	if previous then
		self:_renderTab(previous, false)
		self:_hidePage(previous)
	end
	self:_renderTab(tab, self._opened)
	self:_showPage(tab)
	self:_setCrumb(if self._welcomeActive then self._text.WelcomeCrumb else tab.Name)

	self:_placeIndicator(previous ~= nil)
	if self._opened then
		setNow(self._indicator, "Size", UDim2.fromOffset(TabLooks.IndicatorStartWidth, TabLooks.IndicatorHeight))
		tween(self._indicator, Motion.Pop, {
			Size = UDim2.fromOffset(TabLooks.IndicatorWidth, TabLooks.IndicatorHeight),
		})
	end
end

function Window:_labelOffset(tab, active)
	local m = self._metrics
	local x = if tab._hasIcon then m.TabInset + m.IconSize + m.IconGap else m.TabInset + 2
	return x + (if active then TabLooks.ActiveShift else 0)
end

function Window:_layoutTabs()
	local m = self._metrics
	for _, tab in self._tabs do
		local active = self._selected == tab or tab._state ~= "Idle"
		tab._button.Size = UDim2.new(1, 0, 0, m.TabHeight)
		tab._icon.Position = UDim2.new(0, m.TabInset, 0.5, 0)
		tab._icon.Size = UDim2.fromOffset(m.IconSize, m.IconSize)
		tab._label.TextSize = m.TabTextSize
		setNow(tab._label, "Position", UDim2.fromOffset(self:_labelOffset(tab, active), 0))

		tab._label.Size = UDim2.new(0, m.SidebarWidth - m.SidebarPadding * 2 - self:_labelOffset(tab, false) - 8, 1, 0)
	end

	for _, section in self._sections do
		if section._header then
			section._headerLabel.Position = UDim2.fromOffset(m.TabInset, 0)
			section._headerLabel.Size = UDim2.new(1, -(m.TabInset * 2 + 12), 1, 0)
			section._headerLabel.TextSize = m.SectionTextSize

			section._chevron.Position = UDim2.new(0, m.SidebarWidth - m.SidebarPadding * 2 - m.TabInset - 4, 0.5, 0)
		end
	end

	self:_layoutRows(false)
end

function Window:_renderTab(tab, popIcon)
	if self._closing then
		return
	end
	local selected = self._selected == tab
	local state = tab._state
	local active = selected or state ~= "Idle"

	local background = if state == "Pressed"
		then TabLooks.PressedTransparency
		elseif state == "Hover" then TabLooks.HoverTransparency
		else 1
	tween(tab._button, Motion.Fast, { BackgroundTransparency = background })

	tween(tab._label, Motion.Base, {
		TextColor3 = if active then Theme.TextPrimary else Theme.TextMuted,
		Position = UDim2.fromOffset(self:_labelOffset(tab, active), 0),
	})
	tween(tab._icon, Motion.Base, {
		ImageColor3 = if active then Theme.TextPrimary else Theme.TextMuted,
	})

	if popIcon then
		setNow(tab._iconScale, "Scale", TabLooks.SelectPopScale)
		tween(tab._iconScale, Motion.Pop, { Scale = 1 })
	end
end

function Window:_showPage(tab)
	local page = tab.Content
	page.Visible = true
	page.ScrollingEnabled = true
	if not self._opened then
		return
	end
	tab._fade = snapshotTransparency(page)
	setNow(page, "Position", UDim2.fromOffset(0, PAGE_SLIDE))
	tween(page, Motion.Slow, { Position = UDim2.fromOffset(0, 0) })
	fadeIn(tab._fade, Motion.Slow)
end

function Window:_hidePage(tab)
	local page = tab.Content
	page.Visible = false
	setNow(page, "Position", UDim2.fromOffset(0, 0))

	if tab._fade then
		for _, entry in tab._fade do
			setNow(entry[1], entry[2], entry[3])
		end
		tab._fade = nil
	end
end

function Window:_columnsFor(tab)
	if tab._columns then
		return tab._columns
	end

	local holder = create("Frame", {
		Name = "Groups",
		LayoutOrder = -1,
		Size = UDim2.fromScale(1, 0),
		BackgroundTransparency = 1,
		Parent = tab.Content,
	})
	local function column(name)
		return create("Frame", {
			Name = name,
			BackgroundTransparency = 1,
			Parent = holder,
		}, {
			create("UIListLayout", {
				Padding = UDim.new(0, GroupLooks.Gap),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})
	end
	tab._columns = { Holder = holder, Left = column("Left"), Right = column("Right"), Groups = {}, Split = nil }
	return tab._columns
end

function Window:_sizeColumns(tab)
	local columns = tab._columns
	if not columns then
		return
	end
	local tallest = 0
	for _, column in { columns.Left, columns.Right } do
		local height, count = 0, 0
		for _, group in columns.Groups do
			if group.Frame.Parent == column then
				height += group.Frame.Size.Y.Offset
				count += 1
			end
		end
		height += GroupLooks.Gap * math.max(count - 1, 0)
		column.Size = UDim2.new(column.Size.X.Scale, column.Size.X.Offset, 0, height)
		tallest = math.max(tallest, height)
	end
	columns.Holder.Size = UDim2.new(1, 0, 0, tallest)
end

function Window:_layoutColumns(tab, force)
	local columns = tab._columns
	if not columns then
		return
	end
	local m = self._metrics
	local width = self._pages.AbsoluteSize.X - PAGE_INSET_LEFT - CONTENT_PADDING
	local split = width >= m.MinColumnWidth * 2 + GroupLooks.Gap
	if split == columns.Split and not force then
		return
	end
	columns.Split = split

	local half = GroupLooks.Gap / 2
	if split then
		columns.Left.Size = UDim2.new(0.5, -half, 0, 0)
		columns.Right.Position = UDim2.new(0.5, half, 0, 0)
		columns.Right.Size = UDim2.new(0.5, -half, 0, 0)
		columns.Right.Visible = true
	else
		columns.Left.Size = UDim2.fromScale(1, 0)
		columns.Right.Visible = false
	end
	for _, group in columns.Groups do
		group.Frame.Parent = if split and group.Side == "Right" then columns.Right else columns.Left
	end
	self:_sizeColumns(tab)
end

function Window:_addGroup(tab, options)
	options = options or {}
	local columns = self:_columnsFor(tab)
	local m = self._metrics
	local index = #columns.Groups + 1
	local name = tostring(options.Name or ("Group " .. index))
	local group = {
		Name = name,
		Side = if options.Side == "Left" or options.Side == "Right"
			then options.Side
			elseif index % 2 == 0 then "Right"
			else "Left",
		_rows = 0,
		_collapsed = false,
		_page = tab.Content,
	}

	local headerHeight = m.ItemHeight + 1
	local frame = create("Frame", {
		Name = "Group_" .. name,
		LayoutOrder = index,
		Size = UDim2.new(1, 0, 0, headerHeight),
		BackgroundColor3 = GroupLooks.Background,
		BorderSizePixel = 0,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, GroupLooks.Radius) }),
		create("UIStroke", {
			Color = Theme.Hairline,
			Transparency = GroupLooks.EdgeTransparency,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
	})
	group.Frame = frame

	local header = create("TextButton", {
		Name = "Header",
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, m.ItemHeight),
		Parent = frame,
	})
	local textLeft = GroupLooks.HeaderInset
	local icon
	if options.Icon then
		icon = create("ImageLabel", {
			Name = "Icon",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, textLeft, 0.5, 0),
			Size = UDim2.fromOffset(GroupLooks.IconSize, GroupLooks.IconSize),
			BackgroundTransparency = 1,
			Image = "",
			ImageColor3 = Theme.TextMuted,
			Parent = header,
		})
		bindIcon(self._maid, icon, options.Icon)
		textLeft += GroupLooks.IconSize + GroupLooks.IconGap
	end
	create("TextLabel", {
		Name = "Title",
		Position = UDim2.fromOffset(textLeft, 0),
		Size = UDim2.new(1, -(textLeft + GroupLooks.HeaderInset + 16), 1, 0),
		BackgroundTransparency = 1,
		FontFace = Theme.FontSemiBold,
		Text = name,
		TextSize = GroupLooks.TitleSize,
		TextColor3 = Theme.TextPrimary,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = header,
	})

	local chevron, chevronBars = chevronGlyph(header, 8, -90)
	chevron.Position = UDim2.new(1, -(GroupLooks.HeaderInset + 4), 0.5, 0)

	local divider = create("Frame", {
		Name = "Divider",
		Position = UDim2.fromOffset(0, m.ItemHeight),
		Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = Theme.Hairline,
		BackgroundTransparency = GroupLooks.DividerTransparency,
		BorderSizePixel = 0,
		Parent = frame,
	})

	local holder = create("Frame", {
		Name = "Body",
		Position = UDim2.fromOffset(0, m.ItemHeight + 1),
		Size = UDim2.fromScale(1, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Parent = frame,
	})

	local content = create("Frame", {
		Name = "Rows",
		Size = UDim2.fromScale(1, 0),
		BackgroundTransparency = 1,
		Parent = holder,
	}, {
		create("UIPadding", {
			PaddingTop = UDim.new(0, GroupLooks.BodyPadding),
			PaddingBottom = UDim.new(0, GroupLooks.BodyPadding),
			PaddingLeft = UDim.new(0, GroupLooks.BodyPadding),
			PaddingRight = UDim.new(0, GroupLooks.BodyPadding),
		}),
		create("UIListLayout", {
			Padding = UDim.new(0, GroupLooks.RowGap),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	group._content = content

	local rowsHeight = GroupLooks.BodyPadding * 2
	local foldToken = 0
	local tracked = {}

	local function fitBody(animate)
		local bodyHeight = if group._collapsed then 0 else rowsHeight
		local goals = {
			Holder = UDim2.new(1, 0, 0, bodyHeight),
			Frame = UDim2.new(1, 0, 0, headerHeight + bodyHeight),
		}
		if animate then
			tween(holder, Motion.Slow, { Size = goals.Holder })
			tween(frame, Motion.Slow, { Size = goals.Frame })
		else
			setNow(holder, "Size", goals.Holder)
			setNow(frame, "Size", goals.Frame)
		end
	end

	local function relayout()
		local total, count = GroupLooks.BodyPadding * 2, 0
		for _, row in tracked do
			if row.Parent and row.Visible then
				total += row.Size.Y.Offset
				count += 1
			end
		end
		total += GroupLooks.RowGap * math.max(count - 1, 0)
		rowsHeight = total
		content.Size = UDim2.new(1, 0, 0, total)
		if not group._collapsed then
			fitBody(false)
		end
	end

	function group._track(row)
		table.insert(tracked, row)
		self._maid:give(row:GetPropertyChangedSignal("Size"):Connect(relayout))
		self._maid:give(row:GetPropertyChangedSignal("Visible"):Connect(relayout))
		relayout()
	end

	bindStates(self._maid, header, function(state)
		if self._closing then
			return
		end
		local color = if state == "Idle" then Theme.TextMuted else Theme.TextPrimary
		for _, bar in chevronBars do
			tween(bar, Motion.Base, { BackgroundColor3 = color })
		end
		if icon then
			tween(icon, Motion.Base, { ImageColor3 = color })
		end
	end, true)

	self._maid:give(header.Activated:Connect(function()
		if self._closing then
			return
		end
		group._collapsed = not group._collapsed
		foldToken += 1
		local token = foldToken
		tween(chevron, Motion.Morph, { Rotation = if group._collapsed then -180 else -90 })
		tween(divider, Motion.Base, {
			BackgroundTransparency = if group._collapsed then 1 else GroupLooks.DividerTransparency,
		})

		if group._collapsed then
			fitBody(true)

			task.delay(Motion.Slow.Time, function()
				if token == foldToken and group._collapsed then
					content.Visible = false
				end
			end)
		else
			content.Visible = true
			fitBody(true)
		end
	end))

	function group.AddToggle(_, toggleOptions)
		return self:_addToggle(group, toggleOptions or {})
	end
	function group.AddButton(_, buttonOptions)
		return self:_addButton(group, buttonOptions or {})
	end
	function group.AddLabel(_, labelOptions)
		return self:_addLabel(group, labelOptions)
	end
	function group.AddSlider(_, sliderOptions)
		return self:_addSlider(group, sliderOptions or {})
	end
	function group.AddInput(_, inputOptions)
		return self:_addInput(group, inputOptions or {})
	end
	function group.AddDropdown(_, dropdownOptions)
		dropdownOptions = dropdownOptions or {}
		return self:_addDropdown(group, dropdownOptions, dropdownOptions.Multi == true)
	end
	function group.AddMultiDropdown(_, dropdownOptions)
		return self:_addDropdown(group, dropdownOptions or {}, true)
	end

	self._maid:give(frame:GetPropertyChangedSignal("Size"):Connect(function()
		self:_sizeColumns(tab)
	end))

	table.insert(columns.Groups, group)
	self:_layoutColumns(tab, true)
	fitBody(false)
	if self._opened and self._selected == tab then
		fadeIn(snapshotTransparency(frame), Motion.Slow)
	end
	return group
end

function Window:_createRow(group, height, passive)
	group._rows += 1
	local props = {
		Name = "Row" .. group._rows,
		LayoutOrder = group._rows,
		BackgroundColor3 = RowLooks.HoverBackground,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, height),
		Parent = group._content,
	}
	if not passive then
		props.Text = ""
		props.AutoButtonColor = false
	end
	local row = create(if passive then "Frame" else "TextButton", props, {
		create("UICorner", { CornerRadius = UDim.new(0, RowLooks.Radius) }),
	})
	group._track(row)
	return row
end

local function renderRowBackground(row, state)
	tween(row, Motion.Fast, {
		BackgroundColor3 = if state == "Pressed" then RowLooks.PressedBackground else RowLooks.HoverBackground,
		BackgroundTransparency = if state == "Idle" then 1 else 0,
	})
end

function Window:_rowHeight(options)
	return self._metrics.ItemHeight + (if options.Description then 12 else 0)
end

function Window:_rowText(row, left, right, options, height)
	local m = self._metrics
	local nameHeight = m.RowTextSize + 4
	local descriptionHeight = m.DescriptionTextSize + 4
	local hasDescription = options.Description ~= nil
	local top = if hasDescription
		then math.floor((height - (nameHeight + 2 + descriptionHeight)) / 2)
		else math.floor((height - nameHeight) / 2)

	local name = create("TextLabel", {
		Name = "Name",
		Position = UDim2.fromOffset(left, top),
		Size = UDim2.new(1, -(left + right), 0, nameHeight),
		BackgroundTransparency = 1,
		FontFace = Theme.FontMedium,
		Text = tostring(options.Name or ""),
		TextSize = m.RowTextSize,
		TextColor3 = Theme.TextPrimary,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = row,
	})
	if hasDescription then
		create("TextLabel", {
			Name = "Description",
			Position = UDim2.fromOffset(left, top + nameHeight + 2),
			Size = UDim2.new(1, -(left + right), 0, descriptionHeight),
			BackgroundTransparency = 1,
			FontFace = Theme.FontRegular,
			Text = tostring(options.Description),
			TextSize = m.DescriptionTextSize,
			TextColor3 = Theme.TextMuted,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = row,
		})
	end
	return name
end

function Window:_addToggle(group, options)
	local m = self._metrics
	local height = self:_rowHeight(options)
	local row = self:_createRow(group, height)
	local size = m.CheckboxSize

	local box = create("Frame", {
		Name = "Box",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, RowLooks.Inset, 0.5, 0),
		Size = UDim2.fromOffset(size, size),
		BackgroundColor3 = Theme.Accent,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = row,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, ToggleLooks.Radius) }),
	})
	local edge = create("UIStroke", {
		Color = ToggleLooks.EdgeOff,
		Transparency = ToggleLooks.EdgeOffTransparency,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = box,
	})

	local check = createCheck(box, size, ToggleLooks.Check)
	local name = self:_rowText(row, RowLooks.Inset + size + 10, RowLooks.Inset, options, height)

	local toggle = { Value = options.Default == true }
	local state = "Idle"

	local function apply(instance, goals, info)
		if info then
			tween(instance, info, goals)
		else
			for property, value in goals do
				setNow(instance, property, value)
			end
		end
	end

	local function render(animate, switched)
		if self._closing then
			return
		end
		local on = toggle.Value
		local hot = state ~= "Idle"
		local info = if animate then Motion.Base else nil

		if animate then
			renderRowBackground(row, state)
		end
		apply(box, { BackgroundTransparency = if on then 0 else 1 }, info)
		apply(edge, {
			Color = if on then Theme.Accent else ToggleLooks.EdgeOff,
			Transparency = if on then 0 elseif hot then ToggleLooks.EdgeHoverTransparency else ToggleLooks.EdgeOffTransparency,
		}, info)
		apply(name, { TextColor3 = if on or hot then Theme.TextPrimary else Theme.TextHeader }, info)

		if switched or not animate then
			drawCheck(check, on, animate)
		end
	end

	function toggle.Set(_, value)
		value = value == true
		if toggle.Value == value then
			return
		end
		toggle.Value = value
		render(true, true)
		safeCallback(options.Callback, value)
	end
	function toggle.Get()
		return toggle.Value
	end

	bindStates(self._maid, row, function(newState)
		state = newState
		render(true, false)
	end, true)
	self._maid:give(row.Activated:Connect(function()
		if not self._closing then
			toggle:Set(not toggle.Value)
		end
	end))

	render(false, false)
	return toggle
end

function Window:_addButton(group, options)
	local height = self:_rowHeight(options)
	local row = self:_createRow(group, height)
	local name = self:_rowText(row, RowLooks.Inset, RowLooks.Inset + 18, options, height)

	local chevron, bars = chevronGlyph(row, 8, 180)
	local rest = UDim2.new(1, -(RowLooks.Inset + 6), 0.5, 0)
	chevron.Position = rest

	local state = "Idle"
	local function render()
		if self._closing then
			return
		end
		local hot = state ~= "Idle"
		renderRowBackground(row, state)
		tween(chevron, Motion.Base, { Position = rest + UDim2.fromOffset(if hot then RowLooks.ChevronNudge else 0, 0) })
		for _, bar in bars do
			tween(bar, Motion.Base, {
				BackgroundColor3 = if state == "Pressed" then Theme.Accent elseif hot then Theme.TextPrimary else Theme.TextMuted,
			})
		end
	end

	bindStates(self._maid, row, function(newState)
		state = newState
		render()
	end, true)
	self._maid:give(row.Activated:Connect(function()
		if self._closing then
			return
		end

		setNow(chevron, "Position", rest + UDim2.fromOffset(RowLooks.ChevronNudge * 3, 0))
		render()
		safeCallback(options.Callback)
	end))

	local button = {}
	function button.SetName(_, text)
		name.Text = tostring(text)
	end
	return button
end

function Window:_addLabel(group, options)
	if type(options) ~= "table" then
		options = { Text = options }
	end
	local m = self._metrics
	local textSize = m.DescriptionTextSize + 1
	local verticalPadding = 6
	group._rows += 1
	local text = create("TextLabel", {
		Name = "Label" .. group._rows,
		LayoutOrder = group._rows,

		Size = UDim2.new(1, 0, 0, textSize + verticalPadding * 2),
		BackgroundTransparency = 1,
		FontFace = Theme.FontRegular,
		Text = tostring(options.Text or ""),
		TextSize = textSize,
		TextColor3 = Theme.TextMuted,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		Parent = group._content,
	}, {
		create("UIPadding", {
			PaddingLeft = UDim.new(0, RowLooks.Inset),
			PaddingRight = UDim.new(0, RowLooks.Inset),
			PaddingTop = UDim.new(0, verticalPadding),
			PaddingBottom = UDim.new(0, verticalPadding),
		}),
	})
	local function fitText()
		local lines = math.max(text.TextBounds.Y, textSize)
		local height = math.ceil(lines) + verticalPadding * 2
		if text.Size.Y.Offset ~= height then
			text.Size = UDim2.new(1, 0, 0, height)
		end
	end
	self._maid:give(text:GetPropertyChangedSignal("TextBounds"):Connect(fitText))
	group._track(text)
	fitText()

	local label = {}
	function label.SetText(_, value)
		text.Text = tostring(value)
	end
	return label
end

function Window:_fieldRowHeight()
	return FIELD_TOP + FIELD_NAME_HEIGHT + FieldLooks.LabelGap + self._metrics.ControlHeight + FIELD_BOTTOM
end

function Window:_fieldName(row, text, rightInset)
	return create("TextLabel", {
		Name = "Name",
		Position = UDim2.fromOffset(RowLooks.Inset, FIELD_TOP),
		Size = UDim2.new(1, -(RowLooks.Inset + (rightInset or RowLooks.Inset)), 0, FIELD_NAME_HEIGHT),
		BackgroundTransparency = 1,
		FontFace = Theme.FontMedium,
		Text = tostring(text or ""),
		TextSize = self._metrics.RowTextSize,
		TextColor3 = Theme.TextHeader,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = row,
	})
end

function Window:_fieldBox(row, className)
	local props = {
		Name = "Field",
		Position = UDim2.fromOffset(RowLooks.Inset, FIELD_TOP + FIELD_NAME_HEIGHT + FieldLooks.LabelGap),
		Size = UDim2.new(1, -RowLooks.Inset * 2, 0, self._metrics.ControlHeight),
		BackgroundColor3 = FieldLooks.Background,
		BorderSizePixel = 0,
		Parent = row,
	}
	if className == "TextButton" then
		props.Text = ""
		props.AutoButtonColor = false
	end
	local box = create(className, props, {
		create("UICorner", { CornerRadius = UDim.new(0, FieldLooks.Radius) }),
	})
	local edge = create("UIStroke", {
		Color = FieldLooks.Edge,
		Transparency = FieldLooks.EdgeTransparency,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = box,
	})
	return box, edge
end

local function renderField(edge, name, hovered, focused)
	tween(edge, Motion.Base, {
		Color = if focused then FieldLooks.EdgeFocus else FieldLooks.Edge,
		Transparency = if focused
			then FieldLooks.EdgeFocusTransparency
			elseif hovered then FieldLooks.EdgeHoverTransparency
			else FieldLooks.EdgeTransparency,
	})
	tween(name, Motion.Base, { TextColor3 = if focused or hovered then Theme.TextPrimary else Theme.TextHeader })
end

function Window:_addSlider(group, options)
	local m = self._metrics
	local looks = SliderLooks
	local min = tonumber(options.Min) or 0
	local max = tonumber(options.Max) or 100
	if max <= min then
		max = min + 1
	end
	local increment = math.abs(tonumber(options.Increment) or 1)
	if increment == 0 then
		increment = 1
	end
	local decimals = string.match(tostring(increment), "%.(%d+)")
	decimals = if decimals then #decimals else 0
	local suffix = tostring(options.Suffix or "")

	local function snap(value)
		local steps = math.floor((value - min) / increment + 0.5)
		value = math.clamp(min + steps * increment, min, max)
		return tonumber(string.format("%." .. decimals .. "f", value))
	end
	local function format(value)
		return string.format("%." .. decimals .. "f", value) .. suffix
	end

	local height = FIELD_TOP + FIELD_NAME_HEIGHT + looks.HitHeight + FIELD_BOTTOM - 2
	local row = self:_createRow(group, height, true)
	local name = self:_fieldName(row, options.Name, RowLooks.Inset + looks.ValueWidth)
	local valueLabel = create("TextLabel", {
		Name = "Value",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -RowLooks.Inset, 0, FIELD_TOP),
		Size = UDim2.fromOffset(looks.ValueWidth, FIELD_NAME_HEIGHT),
		BackgroundTransparency = 1,
		FontFace = Theme.FontMedium,
		TextSize = m.RowTextSize,
		TextColor3 = Theme.TextHeader,
		TextXAlignment = Enum.TextXAlignment.Right,
		Parent = row,
	})

	local hit = create("Frame", {
		Name = "Track",
		Position = UDim2.fromOffset(RowLooks.Inset, FIELD_TOP + FIELD_NAME_HEIGHT),
		Size = UDim2.new(1, -RowLooks.Inset * 2, 0, looks.HitHeight),
		BackgroundTransparency = 1,
		Active = true,
		Parent = row,
	})
	local track = create("Frame", {
		Name = "Rail",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.new(1, 0, 0, looks.TrackHeight),
		BackgroundColor3 = Theme.Hairline,
		BackgroundTransparency = looks.TrackTransparency,
		BorderSizePixel = 0,
		Parent = hit,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	local fill = create("Frame", {
		Name = "Fill",
		BackgroundColor3 = Theme.Accent,
		BorderSizePixel = 0,
		Parent = track,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	local halo = create("Frame", {
		Name = "Halo",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(looks.HaloSize, looks.HaloSize),
		BackgroundColor3 = Theme.Accent,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Parent = hit,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	local knob = create("Frame", {
		Name = "Knob",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Size = UDim2.fromOffset(looks.KnobSize, looks.KnobSize),
		BackgroundColor3 = Theme.TextPrimary,
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = hit,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	local slider = { Value = snap(tonumber(options.Default) or min) }
	local hovered, dragging = false, false

	local function show(animate)
		local alpha = (slider.Value - min) / (max - min)
		local goals = {
			Fill = UDim2.fromScale(alpha, 1),
			Knob = UDim2.fromScale(alpha, 0.5),
		}
		if animate and self._opened then
			tween(fill, Motion.Base, { Size = goals.Fill })
			tween(knob, Motion.Base, { Position = goals.Knob })
			tween(halo, Motion.Base, { Position = goals.Knob })
		else
			setNow(fill, "Size", goals.Fill)
			setNow(knob, "Position", goals.Knob)
			setNow(halo, "Position", goals.Knob)
		end
		valueLabel.Text = format(slider.Value)
	end

	local function renderState()
		if self._closing then
			return
		end
		tween(halo, Motion.Base, {
			BackgroundTransparency = if dragging
				then looks.HaloDragTransparency
				elseif hovered then looks.HaloHoverTransparency
				else 1,
		})
		tween(valueLabel, Motion.Base, { TextColor3 = if dragging then Theme.Accent else Theme.TextHeader })
		tween(name, Motion.Base, { TextColor3 = if dragging or hovered then Theme.TextPrimary else Theme.TextHeader })
	end

	local function setValue(value, animate)
		value = snap(value)
		if value == slider.Value then
			return
		end
		slider.Value = value
		show(animate)
		safeCallback(options.Callback, value)
	end

	local function valueAt(screenX)
		local width = math.max(track.AbsoluteSize.X, 1)
		local alpha = math.clamp((screenX - track.AbsolutePosition.X) / width, 0, 1)
		return min + (max - min) * alpha
	end

	bindStates(self._maid, hit, function(state)
		hovered = state ~= "Idle"
		renderState()
	end, false)

	local startX
	bindGesture(self._maid, hit, {
		CanBegin = function()
			return not self._closing
		end,
		Began = function(input)
			startX = input.Position.X
			dragging = true
			group._page.ScrollingEnabled = false
			renderState()
			setValue(valueAt(startX), true)
		end,
		Moved = function(delta)
			setValue(valueAt(startX + delta.X), false)
		end,
		Ended = function()
			dragging = false
			group._page.ScrollingEnabled = true
			renderState()
		end,
	})

	function slider.Set(_, value)
		setValue(tonumber(value) or slider.Value, true)
	end
	function slider.Get()
		return slider.Value
	end

	show(false)
	return slider
end

function Window:_addInput(group, options)
	local m = self._metrics
	local row = self:_createRow(group, self:_fieldRowHeight(), true)
	local name = self:_fieldName(row, options.Name)
	local field, edge = self:_fieldBox(row, "Frame")
	field.ClipsDescendants = true

	local box = create("TextBox", {
		Name = "Input",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ClearTextOnFocus = options.ClearOnFocus == true,
		FontFace = Theme.FontRegular,
		Text = tostring(options.Default or ""),
		PlaceholderText = tostring(options.Placeholder or ""),
		PlaceholderColor3 = Theme.TextMuted,
		TextColor3 = Theme.TextPrimary,
		TextSize = m.RowTextSize,
		TextXAlignment = Enum.TextXAlignment.Left,
		Parent = field,
	}, {
		create("UIPadding", {
			PaddingLeft = UDim.new(0, FieldLooks.TextInset),
			PaddingRight = UDim.new(0, FieldLooks.TextInset),
		}),
	})

	local input = { Value = box.Text }
	local hovered, focused = false, false
	local function render()
		if not self._closing then
			renderField(edge, name, hovered, focused)
		end
	end

	bindStates(self._maid, field, function(state)
		hovered = state ~= "Idle"
		render()
	end, false)

	if options.Numeric then
		self._maid:give(box:GetPropertyChangedSignal("Text"):Connect(function()
			local cleaned = string.gsub(box.Text, "[^%d%.%-]", "")
			if cleaned ~= box.Text then
				box.Text = cleaned
			end
		end))
	end

	local function commit()
		local text = box.Text
		if options.Numeric and text ~= "" and tonumber(text) == nil then
			box.Text = input.Value
			return
		end
		if text ~= input.Value then
			input.Value = text
			safeCallback(options.Callback, if options.Numeric then tonumber(text) else text)
		end
	end

	self._maid:give(box.Focused:Connect(function()
		focused = true
		render()
	end))
	self._maid:give(box.FocusLost:Connect(function()
		focused = false
		render()
		commit()
	end))
	if options.Live then
		self._maid:give(box:GetPropertyChangedSignal("Text"):Connect(function()
			if focused then
				commit()
			end
		end))
	end

	function input.Set(_, text)
		box.Text = tostring(text or "")
		input.Value = box.Text
	end
	function input.Get()
		return input.Value
	end
	return input
end

function Window:_addDropdown(group, options, multi)
	local m = self._metrics
	local looks = DropdownLooks
	local closedHeight = self:_fieldRowHeight()
	local row = self:_createRow(group, closedHeight, true)
	row.ClipsDescendants = true

	local name = self:_fieldName(row, options.Name)
	local field, edge = self:_fieldBox(row, "TextButton")
	local display = create("TextLabel", {
		Name = "Display",
		Position = UDim2.fromOffset(FieldLooks.TextInset, 0),
		Size = UDim2.new(1, -(FieldLooks.TextInset * 2 + 14), 1, 0),
		BackgroundTransparency = 1,
		FontFace = Theme.FontRegular,
		TextSize = m.RowTextSize,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = field,
	})

	local chevron, chevronBars = chevronGlyph(field, 8, -90)
	chevron.Position = UDim2.new(1, -(FieldLooks.TextInset + 4), 0.5, 0)

	local listTop = closedHeight - FIELD_BOTTOM + looks.ListGap
	local list = create("ScrollingFrame", {
		Name = "Options",
		Position = UDim2.fromOffset(RowLooks.Inset, listTop),
		BackgroundColor3 = FieldLooks.Background,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Theme.Border,
		ElasticBehavior = Enum.ElasticBehavior.Never,
		Visible = false,
		Parent = row,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, FieldLooks.Radius) }),
		create("UIStroke", {
			Color = FieldLooks.Edge,
			Transparency = FieldLooks.EdgeTransparency,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
		create("UIPadding", {
			PaddingTop = UDim.new(0, looks.ListPadding),
			PaddingBottom = UDim.new(0, looks.ListPadding),
			PaddingLeft = UDim.new(0, looks.ListPadding),
			PaddingRight = UDim.new(0, looks.ListPadding),
		}),
		create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
	})

	local dropdown = {}
	local choices = {}
	local selected = {}
	local optionRows = {}
	local opened, hovered = false, false

	local function isChosen(value)
		if multi then
			return table.find(selected, value) ~= nil
		end
		return dropdown.Value == value
	end

	local function openHeight()
		local visible = math.min(math.max(#choices, 1), looks.MaxVisible)
		local listHeight = visible * m.OptionHeight + looks.ListPadding * 2
		return listTop + listHeight + FIELD_BOTTOM, listHeight
	end

	local function renderDisplay()
		local text, empty
		if multi then
			empty = #selected == 0
			text = if empty then tostring(options.Placeholder or self._text.SelectMany) else table.concat(selected, ", ")
		else
			empty = dropdown.Value == nil
			text = if empty then tostring(options.Placeholder or self._text.Select) else dropdown.Value
		end
		display.Text = text
		tween(display, Motion.Base, { TextColor3 = if empty then Theme.TextMuted else Theme.TextPrimary })
	end

	local function renderOptions(animate)
		for _, option in optionRows do
			local chosen = isChosen(option.Value)
			drawCheck(option.Check, chosen, animate)
			tween(option.Label, Motion.Base, { TextColor3 = if chosen then Theme.TextPrimary else Theme.TextHeader })
		end
	end

	local function renderFieldState()
		if self._closing then
			return
		end
		renderField(edge, name, hovered, opened)
		for _, bar in chevronBars do
			tween(bar, Motion.Base, { BackgroundColor3 = if opened or hovered then Theme.TextPrimary else Theme.TextMuted })
		end
	end

	local openToken = 0
	local function setOpen(open)
		if opened == open or self._closing then
			return
		end
		opened = open
		openToken += 1
		local token = openToken
		if open then
			list.Visible = true
			list.CanvasPosition = Vector2.zero
		else
			task.delay(Motion.Slow.Time, function()
				if token == openToken and not opened then
					list.Visible = false
				end
			end)
		end
		local height = if open then (openHeight()) else closedHeight
		tween(row, Motion.Slow, { Size = UDim2.new(1, 0, 0, height) })
		tween(chevron, Motion.Morph, { Rotation = if open then 90 else -90 })
		renderFieldState()
	end

	local function sortSelected()
		table.sort(selected, function(a, b)
			return (table.find(choices, a) or 0) < (table.find(choices, b) or 0)
		end)
	end

	local function emit()
		if multi then
			safeCallback(options.Callback, table.clone(selected))
		else
			safeCallback(options.Callback, dropdown.Value)
		end
	end

	local function choose(value)
		if multi then
			local index = table.find(selected, value)
			if index then
				table.remove(selected, index)
			else
				table.insert(selected, value)
				sortSelected()
			end
			dropdown.Value = table.clone(selected)
		else
			dropdown.Value = value
			setOpen(false)
		end
		renderDisplay()
		renderOptions(true)
		emit()
	end

	local function buildOptions()
		for _, option in optionRows do
			option.Button:Destroy()
		end
		optionRows = {}
		for index, value in choices do
			local button = create("TextButton", {
				Name = "Option" .. index,
				LayoutOrder = index,
				Text = "",
				AutoButtonColor = false,
				BackgroundColor3 = RowLooks.HoverBackground,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, m.OptionHeight),
				Parent = list,
			}, {
				create("UICorner", { CornerRadius = UDim.new(0, looks.OptionRadius) }),
			})
			local label = create("TextLabel", {
				Name = "Label",
				Position = UDim2.fromOffset(looks.OptionInset, 0),
				Size = UDim2.new(1, -(looks.OptionInset * 2 + looks.CheckSize + 6), 1, 0),
				BackgroundTransparency = 1,
				FontFace = Theme.FontRegular,
				Text = value,
				TextSize = m.RowTextSize,
				TextColor3 = Theme.TextHeader,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = button,
			})
			local checkHolder = create("Frame", {
				Name = "CheckHolder",
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -looks.OptionInset, 0.5, 0),
				Size = UDim2.fromOffset(looks.CheckSize, looks.CheckSize),
				BackgroundTransparency = 1,
				Parent = button,
			})
			local check = createCheck(checkHolder, looks.CheckSize, Theme.Accent)

			bindStates(self._maid, button, function(state)
				if not self._closing then
					renderRowBackground(button, state)
				end
			end, true)
			self._maid:give(button.Activated:Connect(function()
				if opened and not self._closing then
					choose(value)
				end
			end))
			optionRows[index] = { Button = button, Label = label, Check = check, Value = value }
		end

		local height, listHeight = openHeight()
		list.Size = UDim2.new(1, -RowLooks.Inset * 2, 0, listHeight)

		list.CanvasSize = UDim2.fromOffset(0, #choices * m.OptionHeight + looks.ListPadding * 2)
		list.ScrollingEnabled = #choices > looks.MaxVisible
		if opened then
			tween(row, Motion.Slow, { Size = UDim2.new(1, 0, 0, height) })
		end
		renderOptions(false)
	end

	local function setChoices(values)
		choices = {}
		for _, value in values or {} do
			table.insert(choices, tostring(value))
		end
	end

	local function applyValue(value)
		if multi then
			selected = {}
			for _, item in (if type(value) == "table" then value else {}) do
				item = tostring(item)
				if table.find(choices, item) and not table.find(selected, item) then
					table.insert(selected, item)
				end
			end
			sortSelected()
			dropdown.Value = table.clone(selected)
		else
			local item = if value ~= nil then tostring(value) else nil
			dropdown.Value = if item and table.find(choices, item) then item else nil
		end
	end

	bindStates(self._maid, field, function(state)
		hovered = state ~= "Idle"
		renderFieldState()
	end, true)
	self._maid:give(field.Activated:Connect(function()
		setOpen(not opened)
	end))

	function dropdown.Set(_, value)
		applyValue(value)
		renderDisplay()
		renderOptions(true)
		emit()
	end
	function dropdown.Get()
		return if multi then table.clone(selected) else dropdown.Value
	end
	function dropdown.SetOptions(_, values)
		local previous = if multi then table.clone(selected) else dropdown.Value
		setChoices(values)
		buildOptions()
		applyValue(previous)
		renderDisplay()
		renderOptions(false)
	end
	function dropdown.Open()
		setOpen(true)
	end
	function dropdown.Close()
		setOpen(false)
	end

	setChoices(options.Options)
	buildOptions()
	applyValue(options.Default)
	renderDisplay()
	renderOptions(false)
	return dropdown
end

function Window:_viewportSize()
	local size = self._gui.AbsoluteSize
	if size.X < 1 or size.Y < 1 then
		local camera = workspace.CurrentCamera
		size = if camera then camera.ViewportSize else Vector2.new(1280, 720)
	end
	return size
end

function Window:_applyMetrics()
	local m = self._metrics

	local controlCount = #self._controlButtons
	local controlsWidth = m.ControlSize * controlCount + CONTROL_DIVIDER.Width + m.ControlGap * controlCount

	self._titleBar.Size = UDim2.new(1, 0, 0, m.TitleHeight)
	self._dragRegion.Size = UDim2.new(1, -(controlsWidth + m.ControlsRight + 8), 1, 0)
	local titleLeft = m.SidebarPadding + m.TabInset
	self._titleRow.Position = UDim2.fromOffset(titleLeft, 0)
	self._titleRow.Size = UDim2.new(1, -titleLeft, 1, 0)
	self._title.TextSize = m.TitleTextSize
	if self._crumb then
		self._crumbSlash.TextSize = m.TitleTextSize
		self._crumbLabel.TextSize = m.TitleTextSize - 1
	end
	for _, badge in self._badges do
		badge.Size = UDim2.fromOffset(0, m.BadgeHeight)
		badge.Text.TextSize = m.BadgeTextSize
	end

	self._controls.Position = UDim2.new(1, -m.ControlsRight, 0, 0)
	self._controls.Size = UDim2.new(0, controlsWidth, 1, 0)
	self._controls:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, m.ControlGap)
	for _, button in self._controlButtons do
		button.Size = UDim2.fromOffset(m.ControlSize, m.ControlSize)
	end
	for _, glyphScale in self._glyphScales do
		glyphScale.Scale = m.GlyphScale
	end

	self._body.Position = UDim2.fromOffset(0, m.TitleHeight)
	if self._welcome then
		self._welcome.Position = UDim2.fromOffset(0, m.TitleHeight)
		self._welcome.Size = UDim2.new(1, 0, 1, -m.TitleHeight)
	end
	if self._footer then
		local inset = m.SidebarPadding + m.TabInset
		self._footer.Size = UDim2.new(1, 0, 0, m.FooterHeight)

		self._footerLeft.Position = UDim2.fromOffset(inset, 1)
		if self._footerLink then
			local gripReach = m.CornerHandle - math.floor(m.CornerHandle / 3)
			local right = math.max(inset, gripReach + FooterLooks.GripClearance)
			self._footerLink.Position = UDim2.new(1, -right, 0, 1)
		end
		for _, label in self._footerTexts do
			label.TextSize = m.FooterTextSize
		end
	end

	self._sidebar.Position = UDim2.fromOffset(0, 0)
	setNow(self._tabList, "Position", UDim2.fromOffset(m.SidebarPadding, self:_tabListTop()))
	self._collapseButton.Position = UDim2.new(0, m.SidebarPadding, 1, -(m.SidebarPadding + m.TabHeight))
	self._collapseChevron.Position = UDim2.new(0, m.TabInset + m.IconSize / 2, 0.5, 0)
	local labelLeft = m.TabInset + m.IconSize + m.IconGap
	self._collapseLabel.Position = UDim2.fromOffset(labelLeft, 0)
	self._collapseLabel.Size = UDim2.new(0, m.SidebarWidth - m.SidebarPadding * 2 - labelLeft - 8, 1, 0)
	self._collapseLabel.TextSize = m.TabTextSize
	setNow(self._sidebarWidth, "Value", self:_sidebarTargetWidth())
	self:_layoutSidebar(self._sidebarWidth.Value)

	local overhang = math.floor(m.CornerHandle / 3)
	local inset = m.CornerHandle - overhang

	self._rightHandle.Position = UDim2.new(1, -2, 0, Theme.Radius)
	self._rightHandle.Size = UDim2.new(0, m.EdgeHandle, 1, -(Theme.Radius + inset))
	self._bottomHandle.Position = UDim2.new(0, Theme.Radius, 1, -2)
	self._bottomHandle.Size = UDim2.new(1, -(Theme.Radius + inset), 0, m.EdgeHandle)

	self._cornerHandle.Position = UDim2.new(1, overhang, 1, overhang)
	self._cornerHandle.Size = UDim2.fromOffset(m.CornerHandle, m.CornerHandle)
	self._grip.Position = UDim2.fromOffset(inset - 4, inset - 4)
	self._gripScale.Scale = m.GripScale
	for _, line in self._gripLines do
		line.BackgroundTransparency = m.GripIdleTransparency
	end

	self:_layoutTabs()
end

function Window:_onViewportChanged()
	if self._closing then
		return
	end
	local compact = isCompactViewport(self:_viewportSize())
	if compact ~= self._compact then
		self._compact = compact
		self._metrics = if compact then Metrics.Compact else Metrics.Regular
		self:_applyMetrics()
	end
	if self._minimized then
		self._pillPos = self:_clampPill(self._pillPos)
	end
	if self._maximized then
		local pos, size = self:_maximizedBounds()
		self:_commit(pos, size, false)
	else
		self:_commit(self._pos, self._size, false)
	end
end

function Window:_constrain(pos, size, keepPosition)
	local viewport = self:_viewportSize()
	local m = self._metrics
	local margin = m.Margin

	local maxWidth = viewport.X * m.MaxFraction
	local maxHeight = viewport.Y * m.MaxFraction
	if keepPosition then
		maxWidth = math.min(maxWidth, viewport.X - margin - pos.X)
		maxHeight = math.min(maxHeight, viewport.Y - margin - pos.Y)
	end

	local width = math.clamp(size.X, m.MinSize.X, math.max(m.MinSize.X, maxWidth))
	local height = math.clamp(size.Y, m.MinSize.Y, math.max(m.MinSize.Y, maxHeight))

	local x = math.clamp(pos.X, margin, math.max(margin, viewport.X - margin - width))
	local y = math.clamp(pos.Y, margin, math.max(margin, viewport.Y - margin - height))
	return Vector2.new(x, y), Vector2.new(width, height)
end

function Window:_targetFrame()
	if self._minimized then
		return self._pillPos, Vector2.new(self._pillWidth, self._metrics.PillHeight)
	end
	return self._pos, self._size
end

function Window:_commit(pos, size, keepPosition, instant)
	self._pos, self._size = self:_constrain(pos, size, keepPosition)
	if instant then
		self._shownPos, self._shownSize = self:_targetFrame()
		self:_applyFrame()
	else
		self:_startFollowing()
	end
end

function Window:_startFollowing()
	if self._follow or self._loading then
		return
	end
	self._follow = RunService.RenderStepped:Connect(function(dt)
		local targetPos, targetSize = self:_targetFrame()
		local alpha = 1 - math.exp(-Motion.FollowSpeed * dt)
		self._shownPos = self._shownPos:Lerp(targetPos, alpha)
		self._shownSize = self._shownSize:Lerp(targetSize, alpha)

		if (targetPos - self._shownPos).Magnitude < 0.5 and (targetSize - self._shownSize).Magnitude < 0.5 then
			self._shownPos, self._shownSize = targetPos, targetSize
			self._follow:Disconnect()
			self._follow = nil
		end
		self:_applyFrame()
	end)
end

function Window:_applyFrame()
	local x, y = math.round(self._shownPos.X), math.round(self._shownPos.Y)
	local width, height = math.round(self._shownSize.X), math.round(self._shownSize.Y)
	if self._frameX ~= x or self._frameY ~= y then
		self._root.Position = UDim2.fromOffset(x, y)
		self._frameX, self._frameY = x, y
	end
	if self._frameWidth ~= width or self._frameHeight ~= height then
		self._root.Size = UDim2.fromOffset(width, height)
		self._frameWidth, self._frameHeight = width, height
	end

	local bodyHeight = if self._minimized then self._size.Y else self._shownSize.Y
	bodyHeight = math.max(0, math.round(bodyHeight) - self._metrics.TitleHeight)
	if self._frameBodyHeight ~= bodyHeight then
		self._body.Size = UDim2.new(1, 0, 0, bodyHeight)
		self._frameBodyHeight = bodyHeight
	end

	if self._footer and self._outlineGlow and self._outlineGlow.Value > 0 then
		self:_queueHairlines()
	end
end

function Window:_maximizedBounds()
	local viewport = self:_viewportSize()
	local size = viewport * self._metrics.MaxFraction
	return (viewport - size) / 2, size
end

function Window:_leaveMaximized()
	if self._maximized then
		self._maximized = false
		self._restoreBounds = nil
		self:_renderMaximizeGlyph()
	end
end

function Window:_playOpen()
	local snapshot = snapshotTransparency(self._root)
	for _, entry in snapshot do
		entry[1][entry[2]] = 1
	end
	self._scale.Scale = 0.96
	self._gui.Enabled = true
	self._opened = true
	tween(self._scale, Motion.Slow, { Scale = 1 })
	for _, entry in snapshot do
		tween(entry[1], Motion.Slow, { [entry[2]] = entry[3] })
	end
end

function Window:SetTitle(text)
	self._title.Text = tostring(text)
	self._pillTitle.Text = tostring(text)
end

function Window:IsMinimized()
	return self._minimized
end

function Window:SetMinimized(minimized)
	minimized = minimized == true
	if self._minimized == minimized or self._closing or self._loading then
		return
	end
	local m = self._metrics
	local titleToPill = (m.TitleHeight - m.PillHeight) / 2

	if minimized then
		self._pillPos = self:_clampPill(Vector2.new(
			self._pos.X + (self._size.X - self._pillWidth) / 2,
			self._pos.Y + titleToPill
		))
		self._minimized = true
		self:_fadeChrome(false)
		self:_roundCorners(math.round(m.PillHeight * PillLooks.RadiusRatio))
		self._pillButton.Visible = true
		self:_startStats()
		task.delay(PillLooks.ContentDelay, function()
			if self._minimized and not self._closing then
				self:_showPillContent(true)
			end
		end)
		self:_startFollowing()
	else
		self._minimized = false
		self._pillButton.Visible = false
		self._handleStates.Pill = "Idle"
		self:_renderOutline()
		self:_stopStats()
		self:_showPillContent(false)
		self:_roundCorners(Theme.Radius)

		local center = self._pillPos.X + self._pillWidth / 2
		self:_commit(Vector2.new(center - self._size.X / 2, self._pillPos.Y - titleToPill), self._size, false)
		task.delay(PillLooks.ContentDelay, function()
			if not self._minimized and not self._closing then
				self:_fadeChrome(true)
			end
		end)
	end
end

function Window:ToggleMinimized()
	self:SetMinimized(not self._minimized)
end

function Window:IsMaximized()
	return self._maximized
end

function Window:SetMaximized(maximized)
	maximized = maximized == true
	if self._maximized == maximized or self._closing then
		return
	end
	if maximized then
		self._restoreBounds = { self._pos, self._size }
		self._maximized = true
		self:SetMinimized(false)
		local pos, size = self:_maximizedBounds()
		self:_commit(pos, size, false)
	else
		self._maximized = false
		local bounds = self._restoreBounds
		self._restoreBounds = nil
		if bounds then
			self:_commit(bounds[1], bounds[2], false)
		end
	end
	self:_renderMaximizeGlyph()
end

function Window:ToggleMaximized()
	self:SetMaximized(not self._maximized)
end

function Window:Notify(options)
	return notify(options)
end

function Window:Confirm(options)
	options = options or {}
	if self._dialog or self._closing then
		return
	end
	local looks = DialogLooks
	local m = self._metrics
	local panel = self._panel

	local scrim = create("TextButton", {
		Name = "Dialog",
		Text = "",
		AutoButtonColor = false,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 20,
		Parent = panel,
	}, {
		create("UICorner", { CornerRadius = self._panelCorner.CornerRadius }),
	})

	local width = math.min(looks.Width, math.floor(panel.AbsoluteSize.X / math.max(self._scale.Scale, 0.01)) - looks.Inset * 2)
	local card = create("Frame", {
		Name = "Card",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, looks.Rise),
		Size = UDim2.fromOffset(width, 140),
		BackgroundColor3 = Theme.Surface,
		BorderSizePixel = 0,
		Active = true,
		ZIndex = 21,
		Parent = scrim,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, Theme.Radius) }),
		create("UIStroke", {
			Color = Theme.Hairline,
			Transparency = 0.88,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
	})

	create("TextLabel", {
		Name = "Title",
		Position = UDim2.fromOffset(looks.Pad, looks.Pad),
		Size = UDim2.new(1, -looks.Pad * 2, 0, 20),
		BackgroundTransparency = 1,
		FontFace = Theme.FontSemiBold,
		Text = tostring(options.Title or self._text.DialogTitle),
		TextSize = looks.TitleSize,
		TextColor3 = Theme.TextPrimary,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 22,
		Parent = card,
	})
	local body = create("TextLabel", {
		Name = "Body",
		Position = UDim2.fromOffset(looks.Pad, looks.Pad + 26),
		Size = UDim2.new(1, -looks.Pad * 2, 0, looks.BodySize + 4),
		BackgroundTransparency = 1,
		FontFace = Theme.FontRegular,
		Text = tostring(options.Text or ""),
		TextSize = looks.BodySize,
		TextColor3 = Theme.TextMuted,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 22,
		Parent = card,
	})

	local buttonHeight = m.ControlHeight
	local buttons = create("Frame", {
		Name = "Buttons",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, looks.Pad, 1, -looks.Pad),
		Size = UDim2.new(1, -looks.Pad * 2, 0, buttonHeight),
		BackgroundTransparency = 1,
		ZIndex = 22,
		Parent = card,
	})

	local function fit()
		local textHeight = if body.Text == "" then 0 else math.ceil(math.max(body.TextBounds.Y, looks.BodySize))
		body.Size = UDim2.new(1, -looks.Pad * 2, 0, textHeight + 2)
		local height = looks.Pad + 26 + textHeight + (if textHeight > 0 then 18 else 6) + buttonHeight + looks.Pad
		card.Size = UDim2.fromOffset(width, height)
	end
	body:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	fit()

	local finished = false
	local function finish(confirmed)
		if finished then
			return
		end
		finished = true
		tween(scrim, Motion.Base, { BackgroundTransparency = 1 })
		tween(card, Motion.Base, { Position = UDim2.new(0.5, 0, 0.5, looks.Rise) })
		for _, entry in snapshotTransparency(card) do
			tween(entry[1], Motion.Exit, { [entry[2]] = 1 })
		end
		task.delay(Motion.Base.Time, function()
			scrim:Destroy()
			if self._dialog == scrim then
				self._dialog = nil
			end
		end)
		safeCallback(options.Callback, confirmed)
	end

	local accent = if options.Danger then Theme.Danger else Theme.Accent
	local function dialogButton(order, text, solid)
		local base = if solid then accent else FieldLooks.Background
		local button = create("TextButton", {
			Name = if solid then "Confirm" else "Cancel",
			Position = UDim2.new(if order == 1 then 0 else 0.5, if order == 1 then 0 else looks.ButtonGap / 2, 0, 0),
			Size = UDim2.new(0.5, -looks.ButtonGap / 2, 1, 0),
			BackgroundColor3 = base,
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
			ZIndex = 23,
			Parent = buttons,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, FieldLooks.Radius) }),
		})
		local edge
		if not solid then
			edge = create("UIStroke", {
				Color = FieldLooks.Edge,
				Transparency = FieldLooks.EdgeTransparency,
				Thickness = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Parent = button,
			})
		end
		create("TextLabel", {
			Name = "Label",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			FontFace = Theme.FontSemiBold,
			Text = text,
			TextSize = m.RowTextSize,
			TextColor3 = if solid then contrastText(accent) else Theme.TextPrimary,
			ZIndex = 24,
			Parent = button,
		})
		bindStates(self._maid, button, function(state)
			if finished then
				return
			end
			if solid then
				tween(button, Motion.Fast, {
					BackgroundColor3 = if state == "Pressed"
						then base:Lerp(Color3.new(0, 0, 0), 0.12)
						elseif state == "Hover" then base:Lerp(Color3.new(1, 1, 1), 0.14)
						else base,
				})
			else
				tween(button, Motion.Fast, {
					BackgroundColor3 = if state == "Pressed"
						then RowLooks.PressedBackground
						elseif state == "Hover" then RowLooks.HoverBackground
						else base,
				})
				tween(edge, Motion.Fast, {
					Transparency = if state == "Idle" then FieldLooks.EdgeTransparency else FieldLooks.EdgeHoverTransparency,
				})
			end
		end, true)
		button.Activated:Connect(function()
			finish(solid)
		end)
	end
	dialogButton(1, tostring(options.CancelText or self._text.Cancel), false)
	dialogButton(2, tostring(options.ConfirmText or self._text.Confirm), true)

	scrim.Activated:Connect(function()
		finish(false)
	end)

	self._dialog = scrim

	local snapshot = snapshotTransparency(card)
	for _, entry in snapshot do
		entry[1][entry[2]] = 1
	end
	tween(scrim, Motion.Base, { BackgroundTransparency = looks.ScrimTransparency })
	tween(card, Motion.Slow, { Position = UDim2.fromScale(0.5, 0.5) })
	for _, entry in snapshot do
		tween(entry[1], Motion.Slow, { [entry[2]] = entry[3] })
	end
end

function Window:_requestClose()
	if not self._confirmClose then
		self:Close()
		return
	end
	self:Confirm({
		Title = string.format(self._text.CloseTitle, if self._title.Text ~= "" then self._title.Text else self._text.CloseFallback),
		Text = self._text.CloseText,
		ConfirmText = self._text.CloseConfirm,
		Danger = true,
		Callback = function(confirmed)
			if confirmed then
				self:Close()
			end
		end,
	})
end

function Window:Close()
	if self._closing then
		return
	end
	self._closing = true
	for _, entry in snapshotTransparency(self._root) do
		tween(entry[1], Motion.Exit, { [entry[2]] = 1 })
	end
	tween(self._scale, Motion.Exit, { Scale = 0.96 })
	task.delay(Motion.Exit.Time, function()
		self:Destroy()
	end)
end

function Window:Destroy()
	if self._destroyed then
		return
	end
	self._destroyed = true
	self._closing = true
	self._maid:clean()
	if self._onClose then
		task.spawn(self._onClose)
	end
end

local function runKeyGate(options)
	local config = options.KeySystem
	assert(type(config) == "table", "[Meion] KeySystem must be a table")
	assert(type(config.Validate) == "function" or (type(config.Key) == "string" and config.Key ~= "")
		or (type(config.Keys) == "table" and next(config.Keys) ~= nil), "[Meion] configure KeySystem.Validate, Key or Keys")
	local text = withDefaults(withDefaults(DefaultText, options.Text), config.Text)
	local context = withDefaults({ UserId = Players.LocalPlayer.UserId, PlaceId = game.PlaceId }, config.Context)
	local maid = Maid.new()
	local done = create("BindableEvent", {})
	maid:give(done)
	local gui = create("ScreenGui", {
		Name = (options.Name or "Meion") .. "KeyGate",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = options.DisplayOrder or 100,
	})
	pcall(function() gui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets end)
	mount(gui)
	maid:give(gui)
	local closed, busy, attempt, nextAttempt = false, false, 0, 0
	local worker
	local timeout = tonumber(config.Timeout) or 15
	if timeout ~= timeout or timeout == math.huge or timeout <= 0 then timeout = 15 end
	local cooldown = tonumber(config.Cooldown) or 0.75
	if cooldown ~= cooldown or cooldown == math.huge or cooldown < 0 then cooldown = 0.75 end
	local maxLength = tonumber(config.MaxLength) or 512
	if maxLength ~= maxLength or maxLength == math.huge or maxLength < 1 then maxLength = 512 end
	local hasLink = type(config.GetKeyUrl) == "string" and config.GetKeyUrl ~= ""
	local root = create("Frame", {
		Name = "KeyGate", BackgroundTransparency = 1, Parent = gui,
	})
	local geometry = setmetatable({ _gui = gui, _minimized = false, _loading = false }, Window)
	function geometry:_applyFrame()
		local x, y = math.round(self._shownPos.X), math.round(self._shownPos.Y)
		local width, height = math.round(self._shownSize.X), math.round(self._shownSize.Y)
		if self._frameX ~= x or self._frameY ~= y then
			root.Position = UDim2.fromOffset(x, y)
			self._frameX, self._frameY = x, y
		end
		if self._frameWidth ~= width or self._frameHeight ~= height then
			root.Size = UDim2.fromOffset(width, height)
			self._frameWidth, self._frameHeight = width, height
		end
	end
	local function stopFollowing()
		if geometry._follow then
			geometry._follow:Disconnect()
			geometry._follow = nil
		end
	end
	maid:give(stopFollowing)
	for layer = 1, Theme.ShadowLayers do
		local spread = layer * Theme.ShadowStep
		create("Frame", {
			Name = "Shadow" .. layer, AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, Theme.ShadowOffsetY),
			Size = UDim2.new(1, spread * 2, 1, spread * 2),
			BackgroundColor3 = Theme.Shadow, BackgroundTransparency = Theme.ShadowLayerTransparency,
			BorderSizePixel = 0, ZIndex = 0, Parent = root,
		}, { create("UICorner", { CornerRadius = UDim.new(0, Theme.Radius + spread) }) })
	end
	local panel = create("Frame", {
		Name = "Panel", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Background,
		BorderSizePixel = 0, ClipsDescendants = true, Parent = root,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, Theme.Radius) }),
		create("UIStroke", { Color = Theme.Hairline, Transparency = Theme.HairlineTransparency, Thickness = 1 }),
	})
	local function label(parent, name, value, size, color)
		return create("TextLabel", {
			Name = name, BackgroundTransparency = 1, FontFace = Theme.FontRegular,
			Text = value, TextSize = size, TextColor3 = color, TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
			Parent = parent,
		})
	end
	local titleBar = create("Frame", { Name = "TitleBar", BackgroundTransparency = 1, Parent = panel })
	local dragRegion = create("Frame", { Name = "KeyDragRegion", BackgroundTransparency = 1, Active = true, ClipsDescendants = true, Parent = titleBar })
	local title = label(dragRegion, "Title", options.Title or text.KeyTitle, 16, Theme.TextPrimary)
	title.FontFace = Theme.FontBold
	title.TextWrapped = false
	title.TextTruncate = Enum.TextTruncate.AtEnd
	local chrome = {
		_maid = maid, _metrics = Metrics.Regular, _controlButtons = {}, _glyphScales = {},
		_controls = create("Frame", { Name = "Controls", AnchorPoint = Vector2.new(1, 0.5), BackgroundTransparency = 1, Parent = titleBar }),
	}
	local finish
	local closeGlyph, closeBars = Window._createControl(chrome, "Cancel", 1, CloseLooks, function() finish(false) end)
	local closeLength = math.round(GLYPH_SIZE * 1.2)
	closeBars[1] = centeredBar(closeGlyph, UDim2.fromOffset(closeLength, GLYPH_STROKE), 45)
	closeBars[2] = centeredBar(closeGlyph, UDim2.fromOffset(closeLength, GLYPH_STROKE), -45)
	local topLine = create("Frame", {
		Name = "TitleSeparator", BackgroundColor3 = Theme.Hairline,
		BackgroundTransparency = Theme.HairlineTransparency, BorderSizePixel = 0, Parent = panel,
	})
	local footer = label(panel, "Footer", text.KeyFooter, 11, Theme.TextMuted)
	local bottomLine = create("Frame", {
		Name = "FooterSeparator", BackgroundColor3 = Theme.Hairline,
		BackgroundTransparency = Theme.HairlineTransparency, BorderSizePixel = 0, Parent = panel,
	})
	local body = create("ScrollingFrame", {
		Name = "Body", BackgroundTransparency = 1, BorderSizePixel = 0,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 3,
		ScrollBarImageColor3 = Theme.Border, Parent = panel,
	}, {
		create("UIPadding", { PaddingTop = UDim.new(0, 14), PaddingBottom = UDim.new(0, 14),
			PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }),
		create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8) }),
	})
	local description = label(body, "Description", text.KeyDescription, 13, Theme.TextMuted)
	description.LayoutOrder = 1
	description.Size = UDim2.new(1, 0, 0, 20)
	description.AutomaticSize = Enum.AutomaticSize.Y
	local field = label(body, "FieldName", text.KeyLabel, 11, Theme.TextHeader)
	field.LayoutOrder = 2
	field.Size = UDim2.new(1, 0, 0, 16)
	local input = create("TextBox", {
		Name = "Key", LayoutOrder = 3, BackgroundColor3 = Theme.Surface,
		BorderSizePixel = 0, FontFace = Theme.FontRegular, Text = "",
		PlaceholderText = text.KeyPlaceholder, PlaceholderColor3 = Theme.TextMuted,
		TextColor3 = Theme.TextPrimary, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false, MultiLine = false, Parent = body,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, Theme.ControlRadius) }),
		create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
	})
	local buttons = create("Frame", { Name = "Actions", AnchorPoint = Vector2.new(0, 1), BackgroundTransparency = 1, Parent = panel })
	local function button(name, value, solid)
		local control = create("TextButton", {
			Name = name, BackgroundColor3 = if solid then Theme.Accent else Theme.Background,
			BorderSizePixel = 0, FontFace = Theme.FontSemiBold, Text = value, TextSize = 13,
			TextColor3 = if solid then contrastText(Theme.Accent) else Theme.TextMuted,
			AutoButtonColor = false, Parent = buttons,
		}, { create("UICorner", { CornerRadius = UDim.new(0, Theme.ControlRadius) }) })
		bindStates(maid, control, function(state)
			if closed or (solid and busy) then return end
			if solid then
				tween(control, Motion.Fast, { BackgroundColor3 = if state == "Pressed" then Theme.Accent:Lerp(Theme.Background, 0.18)
					elseif state == "Hover" then Theme.Accent:Lerp(Theme.TextPrimary, 0.1) else Theme.Accent })
			else
				tween(control, Motion.Fast, { TextColor3 = if state == "Idle" then Theme.TextMuted else Theme.TextPrimary })
			end
		end, true)
		return control
	end
	local submit = button("Submit", text.KeySubmit, true)
	local getKey = button("GetKey", text.KeyGet, false)
	getKey.Visible = hasLink
	getKey.TextXAlignment = Enum.TextXAlignment.Left
	local status = label(body, "Status", "", 12, Theme.TextMuted)
	status.LayoutOrder = 4
	status.Size = UDim2.new(1, 0, 0, 18)
	status.AutomaticSize = Enum.AutomaticSize.Y
	local function setStatus(message, color)
		status.Text = message
		tween(status, Motion.Fast, { TextColor3 = color })
	end
	local function layout()
		if closed then return end
		local viewport = gui.AbsoluteSize
		if viewport.X <= 0 or viewport.Y <= 0 then
			viewport = if workspace.CurrentCamera then workspace.CurrentCamera.ViewportSize else Vector2.new(800, 600)
		end
		local m = if isCompactViewport(viewport) then Metrics.Compact else Metrics.Regular
		local size = Vector2.new(math.min(460, math.floor(viewport.X * m.MaxFraction)), math.min(300, math.floor(viewport.Y * m.MaxFraction)))
		geometry._metrics = withDefaults(m, {
			MinSize = Vector2.new(math.min(m.MinSize.X, size.X), math.min(m.MinSize.Y, size.Y)),
		})
		stopFollowing()
		geometry:_commit(geometry._pos or (viewport - size) / 2, size, false, true)
		setNow(root, "Position", UDim2.fromOffset(math.round(geometry._pos.X), math.round(geometry._pos.Y)))
		titleBar.Size = UDim2.new(1, 0, 0, m.TitleHeight)
		dragRegion.Size = UDim2.new(1, -(m.ControlSize + m.ControlsRight + 8), 1, 0)
		title.Position = UDim2.fromOffset(14, 0)
		title.Size = UDim2.new(1, -14, 1, 0)
		chrome._metrics = m
		chrome._controls.Position = UDim2.new(1, -m.ControlsRight, 0.5, 0)
		chrome._controls.Size = UDim2.fromOffset(m.ControlSize, m.ControlSize)
		chrome._controlButtons[1].Size = UDim2.fromScale(1, 1)
		chrome._glyphScales[1].Scale = m.GlyphScale
		topLine.Position = UDim2.fromOffset(0, m.TitleHeight)
		topLine.Size = UDim2.new(1, 0, 0, 1)
		footer.Position = UDim2.new(0, 16, 1, -m.FooterHeight)
		footer.Size = UDim2.new(1, -32, 0, m.FooterHeight)
		bottomLine.Position = UDim2.new(0, 0, 1, -m.FooterHeight)
		bottomLine.Size = UDim2.new(1, 0, 0, 1)
		body.Position = UDim2.fromOffset(0, m.TitleHeight + 1)
		local actionHeight = math.max(m.ControlHeight, 34)
		body.Size = UDim2.new(1, 0, 1, -(m.TitleHeight + m.FooterHeight + actionHeight + 22))
		input.Size = UDim2.new(1, 0, 0, m.ControlHeight)
		buttons.Position = UDim2.new(0, 14, 1, -(m.FooterHeight + 14))
		buttons.Size = UDim2.new(1, -28, 0, actionHeight)
		submit.AnchorPoint = Vector2.new(1, 0)
		submit.Position = UDim2.fromScale(1, 0)
		submit.Size = UDim2.new(0.38, 0, 1, 0)
		getKey.Size = UDim2.new(0.58, 0, 1, 0)
	end
	local function stopWorker()
		if worker then pcall(task.cancel, worker) worker = nil end
	end
	finish = function(accepted, immediate)
		if closed then return end
		closed = true
		chrome._closing = true
		stopFollowing()
		attempt += 1
		stopWorker()
		input.Text = ""
		if immediate then
			done:Fire(accepted)
			return
		end
		for _, entry in snapshotTransparency(root) do
			tween(entry[1], Motion.Exit, { [entry[2]] = 1 })
		end
		tween(root, Motion.Exit, { Position = UDim2.fromOffset(math.round(geometry._shownPos.X), math.round(geometry._shownPos.Y) + 8) })
		task.delay(Motion.Exit.Time, function() done:Fire(accepted) end)
	end
	local function setBusy(value)
		busy = value
		input.TextEditable = not value
		submit.Text = if value then text.KeyChecking else text.KeySubmit
		tween(submit, Motion.Fast, { BackgroundColor3 = if value then Theme.Accent:Lerp(Theme.Background, 0.2) else Theme.Accent })
	end
	local function verify()
		if closed or busy or os.clock() < nextAttempt then return end
		local key = input.Text
		if config.Trim ~= false then key = string.match(key, "^%s*(.-)%s*$") end
		if key == "" or #key > maxLength then
			setStatus(keyError(config, text, nil, if key == "" then "Required" else "InvalidKey"), Theme.Danger)
			return
		end
		attempt += 1
		local token = attempt
		setBusy(true)
		setStatus(text.KeyChecking, Theme.TextMuted)
		local function complete(accepted, message, code)
			if closed or token ~= attempt then return end
			attempt += 1
			setBusy(false)
			nextAttempt = os.clock() + cooldown
			if accepted then
				setStatus(text.KeyAccepted, Theme.Success)
				finish(true)
			else
				setStatus(keyError(config, text, message, code), Theme.Danger)
			end
		end
		task.delay(timeout, function()
			if not closed and token == attempt then
				stopWorker()
				complete(false, nil, "Timeout")
			end
		end)
		worker = task.spawn(function()
			local ok, accepted, message, code = pcall(checkKey, config, key, table.clone(context))
			if token == attempt then worker = nil end
			if not ok then complete(false, nil, "ValidationError")
			else complete(accepted, message, code) end
		end)
	end
	maid:give(submit.Activated:Connect(verify))
	maid:give(input.FocusLost:Connect(function(enterPressed) if enterPressed then verify() end end))
	maid:give(gui.Destroying:Connect(function() finish(false, true) end))
	maid:give(getKey.Activated:Connect(function()
		if closed or not hasLink then return end
		local copied = copyToClipboard(config.GetKeyUrl)
		setStatus(if copied then text.KeyCopied else text.KeyCopyFailed, if copied then Theme.Success else Theme.Danger)
	end))
	bindStates(maid, input, function(state)
		if not closed then tween(input, Motion.Fast, { BackgroundColor3 = if state == "Idle" then Theme.Surface else Theme.SurfaceHover }) end
	end, false)
	local dragOrigin
	bindGesture(maid, dragRegion, {
		CanBegin = function() return not closed end,
		Began = function()
			dragOrigin = geometry._pos
			setNow(root, "Position", UDim2.fromOffset(math.round(geometry._shownPos.X), math.round(geometry._shownPos.Y)))
		end,
		Moved = function(delta) if not closed then geometry:_commit(dragOrigin + delta, geometry._size, false) end end,
		Ended = function() end,
	})
	maid:give(gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout))
	layout()
	setNow(root, "Position", UDim2.fromOffset(math.round(geometry._pos.X), math.round(geometry._pos.Y) + 8))
	fadeIn(snapshotTransparency(root), Motion.Slow)
	tween(root, Motion.Slow, { Position = UDim2.fromOffset(math.round(geometry._pos.X), math.round(geometry._pos.Y)) })
	local accepted = done.Event:Wait()
	stopWorker()
	maid:clean()
	return accepted == true
end

local notices = { Gui = nil, Items = {}, Ticker = nil }

local function noticesGui()
	if notices.Gui and notices.Gui.Parent then
		return notices.Gui
	end
	local gui = create("ScreenGui", {
		Name = "MeionNotifications",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 200,
	})
	pcall(function()
		gui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
	end)
	mount(gui)
	notices.Gui = gui
	return gui
end

local function noticesCompact()
	local gui = notices.Gui
	local size = if gui then gui.AbsoluteSize else Vector2.zero
	if size.X < 1 then
		local camera = workspace.CurrentCamera
		size = if camera then camera.ViewportSize else Vector2.new(1280, 720)
	end
	return isCompactViewport(size)
end

local function noticeSlide()
	return if noticesCompact()
		then UDim2.fromOffset(0, NotifyLooks.Slide)
		else UDim2.fromOffset(NotifyLooks.Slide, 0)
end

local function layoutNotices()
	local centered = noticesCompact()
	local offset = NotifyLooks.Margin
	for index = #notices.Items, 1, -1 do
		local item = notices.Items[index]
		item.Frame.AnchorPoint = if centered then Vector2.new(0.5, 1) else Vector2.new(1, 1)
		item.Target = if centered
			then UDim2.new(0.5, 0, 1, -offset)
			else UDim2.new(1, -NotifyLooks.Margin, 1, -offset)
		if item.Entered then
			tween(item.Frame, Motion.Slow, { Position = item.Target })
		end
		offset += item.Height + NotifyLooks.Gap
	end
end

local function dismissNotice(item)
	if item.Closing then
		return
	end
	item.Closing = true
	local index = table.find(notices.Items, item)
	if index then
		table.remove(notices.Items, index)
	end

	for _, entry in snapshotTransparency(item.Frame) do
		tween(entry[1], Motion.Exit, { [entry[2]] = 1 })
	end
	tween(item.Frame, Motion.Slow, { Position = item.Frame.Position + noticeSlide() })
	task.delay(Motion.Slow.Time, function()
		item.Frame:Destroy()
	end)
	layoutNotices()
	safeCallback(item.OnDismiss)
end

local function ensureNoticeTicker()
	if notices.Ticker then
		return
	end
	notices.Ticker = RunService.Heartbeat:Connect(function(dt)
		for index = #notices.Items, 1, -1 do
			local item = notices.Items[index]
			if not item.Hovered and item.Duration ~= math.huge and item.Entered then
				item.Remaining -= dt
				item.Progress.Size = UDim2.fromScale(math.clamp(item.Remaining / item.Duration, 0, 1), 1)
				if item.Remaining <= 0 then
					dismissNotice(item)
				end
			end
		end
		if #notices.Items == 0 then
			notices.Ticker:Disconnect()
			notices.Ticker = nil
		end
	end)
end

function notify(options)
	if type(options) == "string" then
		options = { Title = options }
	end
	options = options or {}
	local looks = NotifyLooks
	local tierName = tostring(options.Type or "Info")
	tierName = looks.Aliases[tierName] or tierName
	local tier = looks.Tiers[tierName] or looks.Tiers.Info
	if not looks.Tiers[tierName] then
		tierName = "Info"
	end
	local color = tier.Color
	local gui = noticesGui()
	local width = if noticesCompact() then looks.CompactWidth else looks.Width
	local hasText = options.Text ~= nil and tostring(options.Text) ~= ""
	local duration = tonumber(options.Duration) or tier.Duration

	local holder = create("Frame", {
		Name = "Notification",
		Size = UDim2.fromOffset(width, 50),
		BackgroundTransparency = 1,
		Parent = gui,
	})
	for layer = 1, looks.ShadowLayers do
		local spread = layer * 2
		create("Frame", {
			Name = "Shadow" .. layer,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 2),
			Size = UDim2.new(1, spread * 2, 1, spread * 2),
			BackgroundColor3 = Theme.Shadow,
			BackgroundTransparency = 0.97,
			BorderSizePixel = 0,
			ZIndex = 0,
			Parent = holder,
		}, {
			create("UICorner", { CornerRadius = UDim.new(0, looks.Radius + spread) }),
		})
	end
	local frame = create("Frame", {
		Name = "Card",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Theme.Surface,
		BorderSizePixel = 0,
		ZIndex = 1,
		Parent = holder,
	}, {
		create("UICorner", { CornerRadius = UDim.new(0, looks.Radius) }),
		create("UIStroke", {
			Color = Theme.Hairline,
			Transparency = 0.9,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
	})

	local title = create("TextLabel", {
		Name = "Title",
		Position = UDim2.fromOffset(looks.Pad, if hasText then 11 else 14),
		Size = UDim2.new(1, -(looks.Pad + 34), 0, 18),
		BackgroundTransparency = 1,
		FontFace = Theme.FontSemiBold,
		Text = tostring(options.Title or tierName),
		TextSize = looks.TitleSize,
		TextColor3 = Theme.TextPrimary,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		ZIndex = 2,
		Parent = frame,
	})
	local body
	if hasText then
		body = create("TextLabel", {
			Name = "Body",
			Position = UDim2.fromOffset(looks.Pad, 31),
			Size = UDim2.new(1, -looks.Pad * 2, 0, looks.BodySize + 4),
			BackgroundTransparency = 1,
			FontFace = Theme.FontRegular,
			Text = tostring(options.Text),
			TextSize = looks.BodySize,
			TextColor3 = Theme.TextMuted,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			ZIndex = 2,
			Parent = frame,
		})
	end

	local close = create("TextButton", {
		Name = "Dismiss",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -6, 0, 6),
		Size = UDim2.fromOffset(24, 24),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 3,
		Parent = frame,
	})
	local closeBars = {
		glyphBar({ AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(10, GLYPH_STROKE), Rotation = 45, Parent = close }),
		glyphBar({ AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(10, GLYPH_STROKE), Rotation = -45, Parent = close }),
	}

	local track = create("Frame", {
		Name = "Timer",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, looks.Pad, 1, -6),
		Size = UDim2.new(1, -looks.Pad * 2, 0, 2),
		BackgroundColor3 = Theme.Hairline,
		BackgroundTransparency = 0.93,
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = frame,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})
	local progress = create("Frame", {
		Name = "Left",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = color,
		BackgroundTransparency = if duration == math.huge then 0.15 else 0.3,
		BorderSizePixel = 0,
		Parent = track,
	}, {
		create("UICorner", { CornerRadius = UDim.new(1, 0) }),
	})

	local item = {
		Frame = holder,
		Height = 50,
		Duration = duration,
		Remaining = duration,
		Progress = progress,
		OnDismiss = options.OnDismiss,
	}

	local function fit()
		local height = if body
			then math.max(52, 31 + math.ceil(math.max(body.TextBounds.Y, looks.BodySize)) + 16)
			else 50
		if body then
			body.Size = UDim2.new(1, -looks.Pad * 2, 0, math.ceil(math.max(body.TextBounds.Y, looks.BodySize)) + 2)
		end
		if height ~= item.Height then
			item.Height = height
			holder.Size = UDim2.fromOffset(width, height)
			layoutNotices()
		end
	end
	if body then
		body:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	end
	fit()

	frame.MouseEnter:Connect(function()
		item.Hovered = true
	end)
	frame.MouseLeave:Connect(function()
		item.Hovered = false
	end)
	local closeState = Maid.new()
	holder.Destroying:Connect(function()
		closeState:clean()
	end)
	bindStates(closeState, close, function(state)
		for _, bar in closeBars do
			tween(bar, Motion.Fast, { BackgroundColor3 = if state == "Idle" then Theme.TextMuted else Theme.TextPrimary })
		end
	end, true)
	close.Activated:Connect(function()
		dismissNotice(item)
	end)
	if options.Callback then
		local hit = create("TextButton", {
			Name = "Hit",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 2,
			Parent = frame,
		})
		hit.Activated:Connect(function()
			safeCallback(options.Callback)
			dismissNotice(item)
		end)
	end

	table.insert(notices.Items, item)
	while #notices.Items > looks.MaxVisible do
		dismissNotice(notices.Items[1])
	end
	layoutNotices()
	local snapshot = snapshotTransparency(holder)
	for _, entry in snapshot do
		entry[1][entry[2]] = 1
	end
	holder.Position = item.Target + noticeSlide()
	item.Entered = true
	tween(holder, Motion.Slow, { Position = item.Target })
	for _, entry in snapshot do
		tween(entry[1], Motion.Slow, { [entry[2]] = entry[3] })
	end
	ensureNoticeTicker()

	return {
		Dismiss = function()
			dismissNotice(item)
		end,
	}
end

local Meion = {
	Version = "1.0.0",
	Theme = Theme,
	Motion = Motion,
	Text = DefaultText,
}

function Meion:RegisterIcons(pack, icons)
	assert(registeredIcons[pack] and type(icons) == "table", "[Meion] expected lucide or solar and an icon table")
	for name, source in icons do
		local key = pack .. ":" .. tostring(name)
		assert(type(name) == "string" and iconName(key)
			and ((type(source) == "string" and source ~= "") or type(source) == "number"), "[Meion] invalid icon registration")
		assert(not iconLoads[key], "[Meion] register icons before loading them")
		registeredIcons[pack][name] = source
		assetCache[key], iconFailures[key] = nil, nil
	end
	return self
end

function Meion:PreloadIcons(icons)
	local results = {}
	for _, name in icons do
		results[name] = resolveAsset(name)
	end
	return results
end

function Meion:CreateWindow(options)
	options = options or {}
	if options.Theme then
		self:SetTheme(options.Theme)
	end
	if options.KeySystem ~= nil and options.KeySystem ~= false and not runKeyGate(options) then
		return nil
	end
	return Window.new(options)
end

function Meion:SetTheme(overrides)
	for key, value in overrides or {} do
		if key == "FontFamily" then
			Theme.FontRegular = Font.new(value, Enum.FontWeight.Regular)
			Theme.FontMedium = Font.new(value, Enum.FontWeight.Medium)
			Theme.FontSemiBold = Font.new(value, Enum.FontWeight.SemiBold)
			Theme.FontBold = Font.new(value, Enum.FontWeight.Bold)
		elseif Theme[key] == nil then
			warn("[Meion] unknown theme key: " .. tostring(key))
		else
			Theme[key] = value
		end
	end
	syncLooks()
end

function Meion:Notify(options)
	return notify(options)
end

local FONT_WEIGHTS = {
	Thin = 100,
	ExtraLight = 200,
	Light = 300,
	Regular = 400,
	Medium = 500,
	SemiBold = 600,
	Bold = 700,
	ExtraBold = 800,
	Heavy = 900,
}

function Meion:UseFont(familyName, files)
	if (type(getcustomasset) ~= "function" and type(getsynasset) ~= "function") or typeof(writefile) ~= "function" then
		return false
	end

	local ok, familyId = pcall(function()
		local faces, folder = {}, nil
		for weightName, path in files do
			local weight = FONT_WEIGHTS[weightName]
			assert(weight, "unknown font weight " .. tostring(weightName))
			folder = folder or string.match(path, "^(.*)/") or ""
			table.insert(faces, {
				name = weightName,
				weight = weight,
				style = "normal",
				assetId = assert(customAsset(path), "could not load font " .. tostring(path)),
			})
		end
		local jsonPath = (if folder ~= "" then folder .. "/" else "") .. familyName .. ".json"
		writefile(jsonPath, HttpService:JSONEncode({ name = familyName, faces = faces }))
		return customAsset(jsonPath)
	end)
	if not ok or not familyId then
		warn("[Meion] custom font failed, keeping the default: " .. tostring(familyId))
		return false
	end

	Theme.FontRegular = Font.new(familyId, Enum.FontWeight.Regular)
	Theme.FontMedium = Font.new(familyId, Enum.FontWeight.Medium)
	Theme.FontSemiBold = Font.new(familyId, Enum.FontWeight.SemiBold)
	Theme.FontBold = Font.new(familyId, Enum.FontWeight.Bold)
	return true
end

return Meion
