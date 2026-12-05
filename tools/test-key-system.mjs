import { readFileSync } from "node:fs";

const { LuauState } = await import(process.env.LUAU_WEB_MODULE || "luau-web");
const root = new URL("../", import.meta.url);
const source = readFileSync(new URL("src/Meion.luau", root), "utf8");
const section = (start, end) => {
	const from = source.indexOf(start);
	const to = source.indexOf(end, from);
	if (from < 0 || to < 0) throw new Error(`Missing source section: ${start}`);
	return source.slice(from, to);
};
const state = await LuauState.createAsync();
try {
	for (const path of ["src/Meion.luau", "demo/demo.luau", "demo/key-system.luau"]) {
		state.loadstring(readFileSync(new URL(path, root), "utf8"), path, true);
		console.log(`Compiled: ${path}`);
	}
	const tests = `
local now, queue, canceled = 0, {}, {}
local cancelWorks = true
local objects, result, finished, windowCount = {}, nil, false, 0
local gestures = {}
local clipboard
local setclipboard = function(value) clipboard = value end
local function schedule(at, thread, args)
	table.insert(queue, {At = at, Thread = thread, Args = args or {}})
end
local task = {}
function task.spawn(fn, ...)
	local thread = coroutine.create(fn)
	schedule(now, thread, {...})
	return thread
end
function task.delay(seconds, fn)
	local thread = coroutine.create(fn)
	schedule(now + seconds, thread)
	return thread
end
function task.cancel(thread) if cancelWorks then canceled[thread] = true end end
function task.wait(seconds)
	schedule(now + seconds, coroutine.running())
	return coroutine.yield()
end
local os = {clock = function() return now end}
local function advance(seconds)
	local target = now + seconds
	while true do
		table.sort(queue, function(a, b) return a.At < b.At end)
		if not queue[1] or queue[1].At > target then break end
		local work = table.remove(queue, 1)
		now = work.At
		if not canceled[work.Thread] then
			local ok, err = coroutine.resume(work.Thread, table.unpack(work.Args))
			assert(ok, tostring(err))
		end
	end
	now = target
end
local function signal()
	local s = {Connections = {}, Waiters = {}}
	function s:Connect(fn)
		local c = {Connected = true, Callback = fn}
		function c:Disconnect() self.Connected = false end
		table.insert(self.Connections, c)
		return c
	end
	function s:Fire(...)
		for _, c in table.clone(self.Connections) do
			if c.Connected then c.Callback(...) end
		end
		for _, thread in self.Waiters do schedule(now, thread, {...}) end
		table.clear(self.Waiters)
	end
	function s:Wait()
		table.insert(self.Waiters, coroutine.running())
		return coroutine.yield()
	end
	return s
end
local function create(className, props)
	local instance = props
	instance.ClassName = className
	instance.AbsoluteSize = {X = 800, Y = 600}
	instance.Activated, instance.FocusLost, instance.Destroying = signal(), signal(), signal()
	instance.PropertySignals = {}
	function instance:GetPropertyChangedSignal(property)
		if not self.PropertySignals[property] then self.PropertySignals[property] = signal() end
		return self.PropertySignals[property]
	end
	function instance:Destroy()
		if self.Destroyed then return end
		self.Destroyed = true
		self.Destroying:Fire()
	end
	if className == "BindableEvent" then
		instance.Event = signal()
		function instance:Fire(...) self.Event:Fire(...) end
	end
	if props.Name then objects[props.Name] = instance end
	return instance
end
local Maid = {}
function Maid.new()
	local m = {Jobs = {}}
	function m:give(job) table.insert(self.Jobs, job) end
	function m:clean()
		for i = #self.Jobs, 1, -1 do
			local job = self.Jobs[i]
			if type(job) == "function" then job()
			elseif job.Disconnect then job:Disconnect()
			else job:Destroy() end
		end
	end
	return m
end
local function mount() end
local function bindStates() end
local function bindGesture(maid, handle, callbacks) gestures[handle.Name] = callbacks end
local function snapshotTransparency() return {} end
local function fadeIn() end
local function tween(instance, info, goals)
	for key, value in goals do instance[key] = value end
end
local function setNow(instance, property, value) instance[property] = value end
local function isCompactViewport() return false end
local function contrastText() return {} end
local function enum()
	return setmetatable({}, {__index = function(self, key)
		local value = enum()
		rawset(self, key, value)
		return value
	end})
end
local Enum = enum()
local UDim, UDim2, Vector2 = {}, {}, {}
UDim.new = function(...) return {...} end
UDim2.new, UDim2.fromScale, UDim2.fromOffset = UDim.new, UDim.new, UDim.new
local vector = {}
vector.__index = function(self, key)
	if key == "Magnitude" then return math.sqrt(self.X * self.X + self.Y * self.Y) end
	return vector[key]
end
Vector2.new = function(x, y) return setmetatable({X = x, Y = y}, vector) end
vector.__add = function(a, b) return Vector2.new(a.X + b.X, a.Y + b.Y) end
vector.__sub = function(a, b) return Vector2.new(a.X - b.X, a.Y - b.Y) end
vector.__mul = function(a, b) return Vector2.new(a.X * b, a.Y * b) end
vector.__div = function(a, b) return Vector2.new(a.X / b, a.Y / b) end
function vector:Lerp(other, alpha) return self + (other - self) * alpha end
Vector2.zero = Vector2.new(0, 0)
local RunService = {RenderStepped = signal()}
local function liveFollowers()
	local count = 0
	for _, c in RunService.RenderStepped.Connections do
		if c.Connected then count += 1 end
	end
	return count
end
local Players = {LocalPlayer = {UserId = 42}}
local game = {PlaceId = 123}
local workspace = {}
local color = {Lerp = function(self) return self end}
local Theme = {ShadowLayers = 0, Hairline = color, HairlineTransparency = 0.92,
	Background = color, Surface = color, Accent = color, TextPrimary = color,
	TextMuted = color, Danger = color, Success = color, Radius = 10, ControlRadius = 6}
local FieldLooks = {Background = color}
local Motion = {Fast = {}, Slow = {}, Exit = {Time = 0.16}, FollowSpeed = 24}
local Metrics = {Regular = {MaxFraction = 0.75, TitleHeight = 40, FooterHeight = 26, ControlHeight = 30,
	MinSize = Vector2.new(420, 240), Margin = 8, ControlSize = 26, ControlsRight = 8, GlyphScale = 1}}
Metrics.Compact = Metrics.Regular
local GLYPH_SIZE, GLYPH_STROKE = 12, 1.5
local CloseLooks = {}
local function glyphBar(props) return create("Frame", props) end
local Window = {new = function(options) windowCount += 1 return {Unlocked = true} end}
Window.__index = Window
${section("function Window:_createControl", "function Window:_createMinimizeControl")}
${section("function Window:_viewportSize", "function Window:_applyMetrics")}
${section("function Window:_constrain", "function Window:_applyFrame")}
${section("local DefaultText =", "local function create")}
${section("local function withDefaults", "local CHECK_STROKE")}
${section("local function runKeyGate", "local notices =")}
local Meion = {}
function Meion:SetTheme() end
${section("function Meion:CreateWindow", "function Meion:SetTheme")}
local function begin(config)
	now, queue, canceled, objects, result, finished, windowCount = 0, {}, {}, {}, nil, false, 0
	gestures = {}
	cancelWorks = true
	task.spawn(function()
		result = Meion:CreateWindow({KeySystem = config})
		finished = true
	end)
	advance(0)
end
local function submit(key)
	objects.Key.Text = key
	objects.Submit.Activated:Fire()
	advance(0)
end
local function rejected(message)
	assert(not finished and windowCount == 0, "main UI created before acceptance")
	assert(objects.Status.Text == message, objects.Status.Text)
end

begin(nil)
assert(finished and windowCount == 1)
begin(false)
assert(finished and windowCount == 1)
begin({Key = "single", Cooldown = 0})
assert(not finished and windowCount == 0)
local startX, startY = objects.KeyGate.Position[1], objects.KeyGate.Position[2]
local drag = gestures.KeyDragRegion
assert(drag and drag.CanBegin(), "gate has no shared drag gesture")
drag.Began()
drag.Moved(Vector2.new(40, 25))
for i = 1, 30 do RunService.RenderStepped:Fire(0.1) end
assert(objects.KeyGate.Position[1] == startX + 40 and objects.KeyGate.Position[2] == startY + 25)
drag.Moved(Vector2.new(10000, 10000))
for i = 1, 30 do RunService.RenderStepped:Fire(0.1) end
assert(objects.KeyGate.Position[1] + objects.KeyGate.Size[1] <= 792, "gate escaped viewport")
drag.Ended()
assert(liveFollowers() == 0, "settled gate kept a frame listener")
objects.MeionKeyGate.AbsoluteSize = Vector2.new(320, 480)
objects.MeionKeyGate:GetPropertyChangedSignal("AbsoluteSize"):Fire()
assert(objects.KeyGate.Size[1] <= 320 * Metrics.Regular.MaxFraction, "narrow-screen gate exceeded MaxFraction")
assert(objects.KeyGate.Position[1] + objects.KeyGate.Size[1] <= 320, "rotation left gate off screen")
submit("")
rejected(DefaultText.KeyRequired)
submit("wrong")
rejected(DefaultText.KeyInvalid)
submit("  single  ")
advance(0.2)
assert(finished and result.Unlocked and windowCount == 1)
assert(objects.Key.Text == "" and objects.MeionKeyGate.Destroyed)
begin({Keys = {"one", "two"}})
submit("two")
advance(0.2)
assert(finished and result.Unlocked)

local called = 0
begin({Key = "local", Cooldown = 0, Context = {HWID = "test-device"}, Validate = function(key, context)
	called += 1
	assert(context.UserId == 42 and context.PlaceId == 123 and context.HWID == "test-device")
	context.HWID = "mutated"
	return key == "remote"
end})
submit("local")
rejected(DefaultText.KeyInvalid)
submit("remote")
advance(0.2)
assert(finished and result.Unlocked and called == 2)
begin({Validate = function() return "true" end})
submit("anything")
rejected(DefaultText.KeyValidationError)
begin({Validate = function() error("SECRET backend response") end})
submit("anything")
rejected(DefaultText.KeyValidationError)
begin({Validate = function() return false, "Server binding message", "HWIDMismatch" end})
submit("anything")
rejected("Server binding message")
begin({Messages = {HWIDMismatch = "Custom binding message"}, Validate = function()
	return false, "Server message", "HWIDMismatch"
end})
submit("anything")
rejected("Custom binding message")
begin({Validate = function() return false, nil, "Expired" end})
submit("anything")
rejected(DefaultText.KeyExpired)

called = 0
begin({Key = "local", Timeout = 1, Validate = function()
	called += 1
	task.wait(5)
	return true
end})
submit("slow")
submit("slow")
assert(called == 1 and not objects.Key.TextEditable)
advance(1.1)
rejected(DefaultText.KeyTimeout)
assert(objects.Key.TextEditable)
advance(10)
assert(not finished and windowCount == 0, "late result unlocked the gate")

begin({Timeout = 1, Cooldown = 0, Validate = function(key)
	task.wait(if key == "old" then 5 else 0.2)
	return true
end})
cancelWorks = false
submit("old")
advance(1.1)
rejected(DefaultText.KeyTimeout)
advance(4)
assert(not finished and windowCount == 0, "uncancelable late success unlocked the gate")
submit("new")
advance(0.4)
assert(finished and result.Unlocked and windowCount == 1)

begin({Validate = function() task.wait(5) return true end})
submit("pending")
drag = gestures.KeyDragRegion
drag.Began()
drag.Moved(Vector2.new(40, 25))
assert(liveFollowers() == 1)
objects.Cancel.Activated:Fire()
assert(liveFollowers() == 0, "closed gate kept a frame listener")
advance(0.2)
assert(finished and result == nil and windowCount == 0)
advance(10)
assert(windowCount == 0)
begin({Key = "single"})
objects.MeionKeyGate:Destroy()
advance(0)
assert(finished and result == nil and windowCount == 0)

begin({Key = "single", GetKeyUrl = "https://example.com/keys", Text = {KeyGet = "Copy link"}})
objects.GetKey.Activated:Fire()
assert(clipboard == "https://example.com/keys" and objects.GetKey.Text == "Copy link")
assert(objects.Status.Text == DefaultText.KeyCopied)
setclipboard = nil
objects.GetKey.Activated:Fire()
assert(objects.Status.Text == DefaultText.KeyCopyFailed)
objects.Cancel.Activated:Fire()
advance(0.2)
assert(finished and windowCount == 0)

begin({Key = "exact", Trim = false, Cooldown = 0, MaxLength = 5})
submit(" exact ")
rejected(DefaultText.KeyInvalid)
objects.Key.Text = "exact"
objects.Key.FocusLost:Fire(true)
advance(0.2)
assert(finished and result.Unlocked)
local ok = pcall(function() Meion:CreateWindow({KeySystem = {}}) end)
assert(not ok, "misconfigured gate silently unlocked")
return "Key-system checks passed: shared drag/follower/clamping, validation, errors, timeout, cancellation, cleanup and clipboard"
`;
	console.log(...await state.loadstring(tests, "key-system tests", true)());
} finally {
	state.destroy();
}
