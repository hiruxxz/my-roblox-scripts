local OasisUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Mold53/OasisUI/v1.9.1/dist/OasisUI.lua"))()

local Window = OasisUI:CreateWindow({
	Title = "hiru's hub (merry chistmas!)",
  Subtitle = "by hiru",
})
local function notify(title, content, kind, duration)
	pcall(function()
		OasisUI:Notify({
			Title = title,
			Content = content,
			Type = kind or "Info",
			Duration = duration or 3
		})
	end)
end

local function runRemote(name, fn)
	notify(name, "loading script...", "Info", 2)
	task.spawn(function()
		local ok, err = pcall(fn)
		if ok then
			notify(name, "loaded!", "Success", 3)
		else
			warn("[OasisUI] " .. name .. " error: " .. tostring(err))
			notify(name, tostring(err):sub(1, 90), "Error", 6)
		end
	end)
end

local function addButtons(tab, sectionTitle, side, items)
	local section = tab:Section({
		Title = sectionTitle,
		Side = side or "Left"
	})

	for _, entry in ipairs(items) do
		local label, fn = entry[1], entry[2]
		section:Button({
			Title = label,
			Callback = function()
				runRemote(label, fn)
			end
		})
	end
end

-- Admin
local Admin = Window:Tab({ Title = "Admin", Icon = "shield", Id = "Admin" })
addButtons(Admin, "Scripts", "Left", {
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
	{ "Novoline", function()
		loadstring(game:HttpGet("https://novoline.pro"))()
	end },
})

-- FE
local FE = Window:Tab({ Title = "FE", Icon = "sparkles", Id = "FE" })
addButtons(FE, "Animations", "Left", {
	{ "R4D Animations (R15)", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/M1ZZ001/R4D-Revamp/refs/heads/main/Official%20R4D%20Revamp"))()
	end },
    { "Dropkick FE (R15)", function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/gsm231/Fe-DropKick/refs/heads/main/V0.1"))()
    end},
	{ "Nothing Emotes FE", function()
		loadstring(game:HttpGet("https://pastebin.com/raw/weRe6di9"))()
	end},
	{ "Adidas FE", function()
		loadstring(game:HttpGet("https://pastebin.com/raw/QnYZTGrW"))()
	end},
	{ "VexroHub FE", function()
		loadstring(game:HttpGet("https://vexroscripts.com.tr/vexroemotes.luau"))()
	end},
})

-- Visual
local Visual = Window:Tab({ Title = "Visual", Icon = "eye", Id = "Visual" })
addButtons(Visual, "Shaders", "Left", {
	{ "pshade", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/randomstring0/pshade-ultimate/refs/heads/main/src/cd.lua"))()
	end },
})

-- Games
local Games = Window:Tab({ Title = "Games", Icon = "gamepad-2", Id = "Games" })
addButtons(Games, "Game Hubs", "Left", {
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
	{ "FTAP", function()
		loadstring(game:HttpGet("https://hahaxio7777.dpdns.org/resources?file=FTAP-Encrypted.txt"))()
	end },
	{ "FTAP2", function()
		loadstring(game:HttpGet("https://pastefy.app/jz2zQf1Z/raw"))()
	end	},
})

-- Unanchored
local Unanchored = Window:Tab({ Title = "Unanchored", Icon = "box", Id = "Unanchored" })
addButtons(Unanchored, "Physics", "Left", {
	{ "Telekinesis", function()
		loadstring(game:HttpGet("https://pastebin.com/raw/VVWcfs9t"))()
	end },
	{ "ReverseGravity", function()
		loadstring(game:HttpGet("https://pastebin.com/raw/96XzjEiK"))()
	end },
	{ "BringUnanchored", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/Bac0nHck/Scripts/main/BringFlingPlayers"))("More Scripts: t.me/arceuxscriptss")
	end }, 
	{ "Brick", function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/hm5650/Brick/refs/heads/main/Brick.lua"))()
	end },
})
