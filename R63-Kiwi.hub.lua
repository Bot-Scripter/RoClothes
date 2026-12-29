local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local VALID_KEY = "ic3hsudaorgwhe"
local VALID_USER_ID = "123456789" -- Your Discord User ID (optional check)
local TARGET_SCRIPT_URL = "https://krulhub.dev/s/roclothes-krul"

local Window = Rayfield:CreateWindow({
	Name = "kiwi.hub",
	ConfigurationSaving = { Enabled = false }
})

local Tab = Window:CreateTab("Access", 4483362458)

local keyInput = ""
local userIdInput = ""

Tab:CreateInput({
	Name = "Discord User ID",
	PlaceholderText = "Enter your Discord ID",
	RemoveTextAfterFocusLost = false,
	Callback = function(t) userIdInput = t:gsub("^%s+", ""):gsub("%s+$", "") end
})

Tab:CreateInput({
	Name = "Key",
	PlaceholderText = "Enter key",
	RemoveTextAfterFocusLost = false,
	Callback = function(t) keyInput = t:gsub("^%s+", ""):gsub("%s+$", "") end
})

Tab:CreateButton({
	Name = "Unlock & Run",
	Callback = function()
		if keyInput == VALID_KEY and userIdInput == VALID_USER_ID then
			Rayfield:Notify({ Title = "Unlocked", Content = "Loading kiwi.hub...", Duration = 3 })
			loadstring(game:HttpGet(TARGET_SCRIPT_URL))()
		else
			Rayfield:Notify({ Title = "Denied", Content = "Wrong key or User ID.", Duration = 4 })
		end
	end
})
