local VexUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/SSHRKs/VexUI/refs/heads/main/main.lua"))()

local Window = VexUI:CreateWindow({
	Name = "hiru's hub (merry chistmas!)",
	Icon = "sparkles",
	SideBarWidth = 160,
	Theme = "Dark",
	Transparent = true,
	Author = "HiruXXZ1505",
})

local function notify(title, desc, icon, duration)
	local ok = pcall(function()
		VexUI:Notification({
			Title = title,
			Desc = desc,
			Icon = icon or "info",
			Duration = duration or 3,
		})
	end)
	if not ok then
		pcall(function()
			game:GetService("StarterGui"):SetCore("SendNotification", {
				Title = title,
				Text = desc,
				Duration = duration or 3,
			})
		end)
	end
end

local function runRemote(name, fn)
	notify(name, "Loading...", "loader", 2)
	task.spawn(function()
		local ok, err = pcall(fn)
		if ok then
			notify(name, "Loaded successfully.", "check", 3)
		else
			warn("[VexUI] " .. name .. " error: " .. tostring(err))
			notify(name, tostring(err):sub(1, 90), "alert-circle", 6)
		end
	end)
end

local function addButtons(tab, sectionTitle, icon, items)
	tab:Section({
		Title = sectionTitle,
		Icon = icon,
		Default = true,
		Border = false,
	})

	for _, entry in ipairs(items) do
		local label, fn = entry[1], entry[2]
		tab:Button({
			Title = label,
			Desc = "Executa " .. label,
			Icon = "play",
			Callback = function()
				runRemote(label, fn)
			end,
		})
	end
end

-- Admin
local Admin = Window:Tab({ Title = "Admin", Icon = "shield", Border = true })
addButtons(Admin, "Scripts", "terminal", {
	{ "InfiniteYield", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
	end },
	{ "ProductFaker 2.0", function()
		loadstring(game:HttpGet("https://loadstring.net/raw/Va8W0lE1PS"))()
	end },
	{ "NamelessAdmin", function()
		loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Nameless-Admin-35212"))()
	end },
	{ "CMD-X", function()
		loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-Admin-CMD-X-24811"))()
	end },
	{ "AKAdmin", function()
		loadstring(game:HttpGet("https://absent.wtf/AKADMIN.lua"))()
	end },
	{ "CMDAdmin", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/lxte/cmd/main/main.lua"))()
	end },
})

-- FE
local FE = Window:Tab({ Title = "FE", Icon = "sparkles", Border = true })
addButtons(FE, "Animations", "user", {
	{ "R4D Animations (R15)", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/M1ZZ001/R4D-Revamp/refs/heads/main/Official%20R4D%20Revamp"))()
	end },
})

-- Visual
local Visual = Window:Tab({ Title = "Visual", Icon = "eye", Border = true })
addButtons(Visual, "Shaders", "sun", {
	{ "pshade", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/randomstring0/pshade-ultimate/refs/heads/main/src/cd.lua"))()
	end },
})

-- Games
local Games = Window:Tab({ Title = "Games", Icon = "gamepad-2", Border = true })
addButtons(Games, "Game Hubs", "layers", {
	{ "MM2", function()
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
	end },
	{ "99Nights", function()
		loadstring(game:HttpGet("https://rawscripts.net/raw/99-Nights-in-the-Forest-VoidWare-hub-91719"))()
	end },
})

-- Unanchored
local Unanchored = Window:Tab({ Title = "Unanchored", Icon = "box", Border = true })
addButtons(Unanchored, "Physics", "move", {
	{ "Telekinesis", function()
		loadstring(game:HttpGet("https://pastebin.com/raw/VVWcfs9t"))()
	end },
	{ "ReverseGravity", function()
		loadstring(game:HttpGet("https://pastebin.com/raw/96XzjEiK"))()
	end },
	{ "GrabPart", function()
		loadstring(game:HttpGet("https://pastebin.com/raw/Da2RAkmA"))()
	end },
})

pcall(function()
	Window:SelectTab(1)
end)
