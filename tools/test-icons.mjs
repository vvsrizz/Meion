import { readFileSync } from "node:fs";

const { LuauState } = await import(process.env.LUAU_WEB_MODULE || "luau-web");
const source = readFileSync(new URL("../src/Meion.luau", import.meta.url), "utf8");
const section = (start, end) => {
	const from = source.indexOf(start);
	const to = source.indexOf(end, from);
	if (from < 0 || to < 0) throw new Error(`Missing source section: ${start}`);
	return source.slice(from, to);
};
const state = await LuauState.createAsync();
try {
	state.loadstring(source, "Meion.luau", true);
	const code = `
local queue, now = {}, 0
local task = {}
local function schedule(at, thread, args) table.insert(queue, {At = at, Thread = thread, Args = args or {}}) end
function task.spawn(fn)
	local thread = coroutine.create(fn)
	schedule(now, thread)
	return thread
end
task.defer = task.spawn
function task.wait(delay)
	schedule(now + delay, coroutine.running())
	coroutine.yield()
end
local function drain()
	while #queue > 0 do
		table.sort(queue, function(a, b) return a.At < b.At end)
		local work = table.remove(queue, 1)
		now = work.At
		local ok, err = coroutine.resume(work.Thread, table.unpack(work.Args))
		assert(ok, tostring(err))
	end
end
local Instance = {}
function Instance.new(className)
	assert(className == "BindableEvent")
	local e = {Waiters = {}}
	e.Event = {}
	function e.Event:Wait()
		table.insert(e.Waiters, coroutine.running())
		coroutine.yield()
	end
	function e:Fire()
		for _, thread in self.Waiters do schedule(now, thread) end
		table.clear(self.Waiters)
	end
	function e:Destroy() self.Destroyed = true end
	return e
end
local png = string.char(137) .. "PNG\\r\\n" .. string.char(26) .. "\\n" .. string.rep("x", 24)
local files, downloads, writes, registrations, active, peak, warnings = {}, 0, 0, 0, 0, 0, 0
local function isfile(path) return files[path] ~= nil end
local function readfile(path) return files[path] end
local function writefile(path, data) writes += 1 files[path] = data end
local function makefolder() end
local getcustomasset = function(path) registrations += 1 return "asset:" .. path end
local getsynasset
local function warn() warnings += 1 end
local HttpService = {UrlEncode = function(_, value) return value end}
local game = {}
function game:HttpGet(url)
	downloads += 1
	active += 1
	peak = math.max(peak, active)
	task.wait(0.01)
	active -= 1
	if string.find(url, "missing", 1, true) then return "<html>not an icon</html>" end
	return png
end
${section("local assetCache =", "local function glyphBar")}
local Meion = {}
${section("function Meion:RegisterIcons", "function Meion:CreateWindow")}
local function maid()
	local m = {Jobs = {}}
	function m:give(fn) table.insert(self.Jobs, fn) end
	function m:clean() for _, fn in self.Jobs do fn() end end
	return m
end
local function image()
	local value = {Image = ""}
	value.Destroying = {}
	function value.Destroying:Connect(fn)
		local c = {Connected = true}
		function c:Disconnect() self.Connected = false end
		value.destroy = function() if c.Connected then fn() end end
		return c
	end
	return value
end
assert(iconName("lucide:house") == "lucide")
assert(iconName("solar:home-2-linear") == "solar")
assert(iconName("solar:../../bad") == nil)
assert(iconName("other:house") == nil)
assert(resolveAsset(123) == "rbxassetid://123")
assert(resolveAsset("rbxassetid://456") == "rbxassetid://456")
files["Meion/icons/lucide/house.png"] = png
local a, b, m = image(), image(), maid()
bindIcon(m, a, "lucide:house")
bindIcon(m, b, "lucide:house")
assert(a.Image == "", "icon registration blocked UI construction")
drain()
assert(a.Image == "asset:Meion/icons/lucide/house.png" and b.Image == a.Image)
assert(downloads == 0 and registrations == 1, "offline cache not reused")
local before = downloads
a, b = image(), image()
bindIcon(m, a, "lucide:settings-2")
bindIcon(m, b, "lucide:settings-2")
drain()
assert(downloads == before + 1 and a.Image == b.Image and a.Image ~= "", "duplicate download")
local images = {}
for i = 1, 20 do
	local item = image()
	table.insert(images, item)
	bindIcon(m, item, "solar:test-" .. i)
end
drain()
assert(peak <= 3 and active == 0, "unbounded concurrent icon requests")
for _, image in images do assert(image.Image ~= "") end
before = downloads
local failed = image()
bindIcon(m, failed, "solar:missing")
drain()
assert(failed.Image == "" and files["Meion/icons/solar/missing.png"] == nil)
bindIcon(m, failed, "solar:missing")
drain()
assert(downloads == before + 1, "failed icons were repeatedly requested")
Meion:RegisterIcons("solar", {missing = 12345})
bindIcon(m, failed, "solar:missing")
drain()
assert(failed.Image == "rbxassetid://12345", "registered fallback did not replace failure")
local gone, lifetime = image(), maid()
bindIcon(lifetime, gone, "lucide:destroyed-test")
lifetime:clean()
drain()
assert(gone.Image == "", "destroyed icon was updated after a download")
local destroyed = image()
bindIcon(m, destroyed, "solar:individual-destroy-test")
local running = table.remove(queue, 1)
now = running.At
local started, startError = coroutine.resume(running.Thread)
assert(started, tostring(startError))
assert(active == 1, "late-destruction test did not start a download")
destroyed.destroy()
drain()
assert(destroyed.Image == "", "individually destroyed image received a late update")
assert(files["Meion/icons/solar/individual-destroy-test.png"] == png)
local oldLoader = getcustomasset
getcustomasset = nil
Meion:RegisterIcons("lucide", {offline = "rbxassetid://6789"})
local offline = image()
bindIcon(m, offline, "lucide:offline")
drain()
assert(offline.Image == "rbxassetid://6789", "Studio override required executor APIs")
getcustomasset = oldLoader
files["Meion/icons/solar/corrupt.png"] = "bad cache"
local corrupt = image()
bindIcon(m, corrupt, "solar:corrupt")
drain()
assert(files["Meion/icons/solar/corrupt.png"] == png and corrupt.Image ~= "")
local results
task.spawn(function() results = Meion:PreloadIcons({"lucide:house", "solar:missing"}) end)
drain()
assert(results["lucide:house"] == "asset:Meion/icons/lucide/house.png" and results["solar:missing"] == "rbxassetid://12345")
return "Icon checks passed: names, async assignment, PNG cache, request deduplication/throttling, overrides and cleanup"
`;
	console.log(...await state.loadstring(code, "icon tests", true)());
} finally {
	state.destroy();
}
