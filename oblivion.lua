--Not gonna update this anymore
local OblivionUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Twrrex/OblivionUI/refs/heads/main/Source/No/Roblox"))()

local Window = OblivionUI:CreateWindow({ Title = "hiru's hub (merry chistmas!)" })

local function runRemote(name, fn)
	Window:Notify(name, "Loading...", "info", 2)
	task.spawn(function()
		local ok, err = pcall(fn)
		if ok then
			Window:Notify(name, "Loaded successfully.", "info", 3)
		else
			warn("[OblivionUI] " .. name .. " error: " .. tostring(err))
			Window:Notify(name, tostring(err):sub(1, 90), "error", 6)
		end
	end)
end

-- Admin
local Admin = Window:CreateTab("Admin", 1)
Admin:Button("InfiniteYield", function()
	runRemote("InfiniteYield", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
	end)
end)
Admin:Button("ProductFaker 2.0", function()
	runRemote("ProductFaker 2.0", function()
		loadstring(game:HttpGet("https://loadstring.net/raw/Va8W0lE1PS"))()
	end)
end)
Admin:Button("NamelessAdmin", function()
	runRemote("NamelessAdmin", function()
		loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Nameless-Admin-35212"))()
	end)
end)
Admin:Button("CMD-X", function()
	runRemote("CMD-X", function()
		loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Admin-CMD-X-24811"))()
	end)
end)
Admin:Button("AKAdmin", function()
	runRemote("AKAdmin", function()
		loadstring(game:HttpGet("https://absent.wtf/AKADMIN.lua"))()
	end)
end)
Admin:Button("CMDAdmin", function()
	runRemote("CMDAdmin", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/lxte/cmd/main/main.lua"))()
	end)
end)

-- FE
local FE = Window:CreateTab("FE", 2)
FE:Button("R4D Animations (R15)", function()
	runRemote("R4D Animations (R15)", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/M1ZZ001/R4D-Revamp/refs/heads/main/Official%20R4D%20Revamp"))()
	end)
end)

-- Visual
local Visual = Window:CreateTab("Visual", 3)
Visual:Button("pshade", function()
	runRemote("pshade", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/randomstring0/pshade-ultimate/refs/heads/main/src/cd.lua"))()
	end)
end)

-- Games
local Games = Window:CreateTab("Games", 4)
Games:Button("MM2", function()
	runRemote("MM2", function()
		--[[rscripts:analytics:start]]
		-- Script analytics (enabled by the creator on rscripts.net).
		-- Runs in its own thread and cannot affect the script below.
		task.spawn(function()
			pcall(function()
				loadstring(game:HttpGet("https://rscripts.net/api/telemetry/v2/client.lua?s=6b09d412398b70850346ee89"))()
			end)
		end)
		--[[rscripts:analytics:end]]

		loadstring(game:HttpGet("https://gist.githubusercontent.com/ReefHubOfficial/c6a460fe5cde566598f29bb5c4e311a1/raw"))()
	end)
end)
Games:Button("99Nights", function()
	runRemote("99Nights", function()
		loadstring(game:HttpGet("https://rawscripts.net/raw/99-Nights-in-the-Forest-VoidWare-hub-91719"))()
	end)
end)

--Unanchored
local Unanchored = Window:CreateTab("Unanchored", 5)
Unanchored:Button("Telekinesis", function()
	runRemote("Telekinesis", function()
		loadstring(game:HttpGet("https://pastebin.com/raw/VVWcfs9t"))()
	end)
end)
Unanchored:Button("ReverseGravity", function()
	runRemote("ReverseGravity", function()
		loadstring(game:HttpGet("https://pastebin.com/raw/96XzjEiK"))()
	end)
end)
Unanchored:Button("GrabPart", function()
	runRemote("GrabPart", function()
		loadstring(game:HttpGet("https://pastebin.com/raw/Da2RAkmA"))()
	end)
end)
