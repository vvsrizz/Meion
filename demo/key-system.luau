local REPO = "https://raw.githubusercontent.com/vvsrizz/Meion/main/"
local Meion = loadstring(game:HttpGet(REPO .. "src/Meion.luau"))()

local validKeys = { ["MEION-DEMO"] = true, ["SECOND-DEMO"] = true }
local window = Meion:CreateWindow({
	KeySystem = {
		GetKeyUrl = "https://github.com/vvsrizz/Meion/blob/main/docs/key-system.md",
		Validate = function(key)
			task.wait(0.3)
			if key == "bound" then
				return false, nil, "HWIDMismatch"
			elseif key == "expired" then
				return false, nil, "Expired"
			elseif key == "offline" then
				return false, "Demo server unavailable. Try again later.", "NetworkError"
			end
			return validKeys[key] == true
		end,
		Messages = {
			InvalidKey = "Not a demo key. Use MEION-DEMO or SECOND-DEMO.",
			HWIDMismatch = "Demo binding error: this key belongs to another device.",
			Expired = "Demo expiry error: get a fresh key and try again.",
		},
		Text = {
			KeyTitle = "Key gate playground",
			KeyDescription = "Use MEION-DEMO or SECOND-DEMO to unlock. Try bound, expired or offline to preview custom errors.",
			KeyGet = "Copy help link",
		},
	},
})

if not window then
	return
end

local main = window:AddTab({ Name = "Unlocked", Icon = "solar:key-linear" })
local about = main:AddGroup({ Name = "Access granted", Icon = "lucide:shield-check" })
about:AddLabel("The main window, loader and welcome page were created only after the validator returned true. This demo simulates validation locally; it does not contact a key server.")
about:AddLabel("Your real validator can make a server request and return a boolean. False keeps the gate open; an optional message and error code customize the feedback.")
about:AddButton({
	Name = "Test notification",
	Callback = function()
		Meion:Notify({ Title = "Unlocked", Text = "The regular library works as usual after verification.", Type = "Success" })
	end,
})
