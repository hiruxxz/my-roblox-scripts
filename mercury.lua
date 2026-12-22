local Mercury = loadstring(game:HttpGet("https://raw.githubusercontent.com/deeeity/mercury-lib/master/src.lua"))() --

local GUI = Mercury:Create{
	Name = "hiru's hub (merry chistmas!)",
	Size = UDim2.fromOffset(600, 400),
	Theme = Mercury.Themes.Dark,
	Link = "https://github.com/deeeity/mercury-lib"
} --

local function runRemote(name, fn)
	GUI:Notification{
		Title = name,
		Text = "Loading...",
		Duration = 2
	} --

	task.spawn(function()
		local ok, err = pcall(fn)
		if ok then
			GUI:Notification{
				Title = name,
				Text = "Loaded successfully.",
				Duration = 3
			} --
		else
			warn("[MercuryLib] " .. name .. " error: " .. tostring(err))
			GUI:Notification{
				Title = name,
				Text = tostring(err):sub(1, 90),
				Duration = 6
			} --
		end
	end)
end

-- Admin
local Admin = GUI:Tab{
	Name = "Admin",
	Icon = "rbxassetid://8569322835"
} --

Admin:Button{
	Name = "InfiniteYield",
	Description = "Carrega o InfiniteYield",
	Callback = function()
		runRemote("InfiniteYield", function()
			loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
		end)
	end
} --

Admin:Button{
	Name = "ProductFaker 2.0",
	Description = "Carrega o ProductFaker 2.0",
	Callback = function()
		runRemote("ProductFaker 2.0", function()
			loadstring(game:HttpGet("https://loadstring.net/raw/Va8W0lE1PS"))()
		end)
	end
} --

Admin:Button{
	Name = "NamelessAdmin",
	Description = "Carrega o NamelessAdmin",
	Callback = function()
		runRemote("NamelessAdmin", function()
			loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Nameless-Admin-35212"))()
		end)
	end
} --

Admin:Button{
	Name = "CMD-X",
	Description = "Carrega o CMD-X",
	Callback = function()
		runRemote("CMD-X", function()
			loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Admin-CMD-X-24811"))()
		end)
	end
} --

Admin:Button{
	Name = "AKAdmin",
	Description = "Carrega o AKAdmin",
	Callback = function()
		runRemote("AKAdmin", function()
			loadstring(game:HttpGet("https://absent.wtf/AKADMIN.lua"))()
		end)
	end
} --

Admin:Button{
	Name = "CMDAdmin",
	Description = "Carrega o CMDAdmin",
	Callback = function()
		runRemote("CMDAdmin", function()
			loadstring(game:HttpGet("https://raw.githubusercontent.com/lxte/cmd/main/main.lua"))()
		end)
	end
} --

-- FE
local FE = GUI:Tab{
	Name = "FE",
	Icon = "rbxassetid://8569322835"
} --

FE:Button{
	Name = "R4D Animations (R15)",
	Description = "Carrega o R4D Revamp",
	Callback = function()
		runRemote("R4D Animations (R15)", function()
			loadstring(game:HttpGet("https://raw.githubusercontent.com/M1ZZ001/R4D-Revamp/refs/heads/main/Official%20R4D%20Revamp"))()
		end)
	end
} --

-- Visual
local Visual = GUI:Tab{
	Name = "Visual",
	Icon = "rbxassetid://8569322835"
} --

Visual:Button{
	Name = "pshade",
	Description = "Carrega o pshade ultimate",
	Callback = function()
		runRemote("pshade", function()
			loadstring(game:HttpGet("https://raw.githubusercontent.com/randomstring0/pshade-ultimate/refs/heads/main/src/cd.lua"))()
		end)
	end
} --

-- Games
local Games = GUI:Tab{
	Name = "Games",
	Icon = "rbxassetid://8569322835"
} --

Games:Button{
	Name = "MM2",
	Description = "Carrega o hub de Murder Mystery 2",
	Callback = function()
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
	end
} --

Games:Button{
	Name = "99Nights",
	Description = "Carrega o VoidWare hub para 99 Nights",
	Callback = function()
		runRemote("99Nights", function()
			loadstring(game:HttpGet("https://rawscripts.net/raw/99-Nights-in-the-Forest-VoidWare-hub-91719"))()
		end)
	end
} --

-- Unanchored
local Unanchored = GUI:Tab{
	Name = "Unanchored",
	Icon = "rbxassetid://8569322835"
} --

Unanchored:Button{
	Name = "Telekinesis",
	Description = "Carrega o script de Telekinesis",
	Callback = function()
		runRemote("Telekinesis", function()
			loadstring(game:HttpGet("https://pastebin.com/raw/VVWcfs9t"))()
		end)
	end
} --

Unanchored:Button{
	Name = "ReverseGravity",
	Description = "Carrega o script de ReverseGravity",
	Callback = function()
		runRemote("ReverseGravity", function()
			loadstring(game:HttpGet("https://pastebin.com/raw/96XzjEiK"))()
		end)
	end
} --

Unanchored:Button{
	Name = "GrabPart",
	Description = "Carrega o script de GrabPart",
	Callback = function()
		runRemote("GrabPart", function()
			loadstring(game:HttpGet("https://pastebin.com/raw/Da2RAkmA"))()
		end)
	end
} --
