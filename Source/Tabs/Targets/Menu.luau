local HttpService = game:GetService("HttpService")

local Base = require("@core/Base")
local Targeting = require("@core/Targeting")

-- the player list's marks are kept on their own, so that loading a config never changes who is on the list
local Marked = "Onyx/players.json"

return function()
	local Tab = Base.Window:Tab({
		Name = "Targets",
		Icon = "user",
	})

	-- selection
	do
		local Section = Tab:Section({ Name = "Selection", Icon = "search", Side = 1 })

		Section:Chips({
			Name = "Checks",
			Options = { "Visible Only", "Team Check", "Include Zombies", "Armed Only", "Aiming At Me" },
			Default = { "Visible Only", "Team Check" },
			Multi = true,
			Flag = "Combat/Selection/Checks",
			Tooltip = "Visible Only skips targets behind walls, Team Check skips your squad, Include Zombies also targets zombies, Armed Only skips players without a gun out, Aiming At Me takes only players scoped in on you.",
		})

		local Priority = Section:Dropdown({
			Name = "Priority",
			Options = { "Hit Chance", "Near Crosshair", "Nearest", "Threat", "Most Hurt", "Retaliate" },
			Default = "Hit Chance",
			Multi = false,
			Tooltip = "Hit Chance mixes near crosshair and near you with a chance roll. Near Crosshair is closest to your mouse, Nearest is closest to you. Threat: who aims at you, then who holds a gun. Most Hurt: who you have damaged most. Retaliate: who shot at you last.",
			Flag = "Combat/Selection/Target",
		})

		Section:RangeSlider({
			Name = "Hit Chance",
			Min = 0,
			Max = 100,
			Default = { 20, 80 },
			Suffix = "%",
			Tooltip = "Each shot's chance to be redirected is picked between these two.",
			Needs = "Hooks",
			Flag = "Combat/Selection/Chance",
			DependsOn = Priority,
			DependsValue = "Hit Chance",
		})

		Section:Slider({
			Name = "Max Distance",
			Min = 50,
			Max = 10000,
			Default = 800,
			Suffix = "st",
			Tooltip = "Targets further away are ignored.",
			Flag = "Combat/Selection/Distance",
		})
		Section:Slider({
			Name = "Prediction Strength",
			Min = 0,
			Max = 150,
			Default = 100,
			Suffix = "%",
			Tooltip = "How far moving targets are led, by silent aim, the ragebot and camera aim alike. Lower it if you overshoot them, raise it if you trail them.",
			Flag = "Combat/Silent/Strength",
		})
	end

	-- indicators
	do
		local Section = Tab:Section({ Name = "Indicators", Icon = "layout", Side = 1 })

		Section:Toggle({
			Name = "Highlight Target",
			Default = false,
			Color = Color3.fromRGB(255, 80, 80),
			Tooltip = "Locks four glowing corners onto the selected target.",
			Flag = "Combat/Aim/Highlight",
		})
		Section:Toggle({
			Name = "Prediction Point",
			Default = false,
			Color = Color3.fromRGB(80, 200, 255),
			Tooltip = "Marks where shots are aimed after prediction.",
			Needs = "Draws",
			Flag = "Combat/Aim/PredictionPoint",
		})

		Section:Toggle({
			Name = "Target Card",
			Default = false,
			Tooltip = "A panel on the current target: distance, what they hold and wear. Drag it while the menu is open.",
			Flag = "Combat/Card/Enabled",
		})
		-- made here, on the menu's own thread; Tabs/Legitbot/Aim.luau only fills it in
		Base.TargetCard = Base.Window:Card({
			Title = "Target",
			Icon = "user",
			Rows = 14,
			Top = 0.45,
			Empty = "No target",
			Shown = function()
				return Base.Flags["Combat/Card/Enabled"].Value == true
			end,
		})
	end

	-- players
	do
		local Section = Tab:Section({ Name = "Players", Icon = "user", Side = 2 })

		local List
		local function Keep()
			pcall(function()
				writefile(Marked, HttpService:JSONEncode(List.Value))
			end)
		end

		List = Section:PlayerList({
			Name = "Players",
			Tooltip = "Whitelisted players are never targeted. Targets are picked first.",
			Height = 5 * 30 + 4,
			Actions = { "Whitelist", "Target" },
			NoSave = true,
			Callback = function(Player, Action)
				-- one or the other, not both
				local Other = if Action == "Target" then "Whitelist" else "Target"
				local Tags = List.Tags[Player.UserId]
				if Tags and Tags[Action] and Tags[Other] then
					List:SetTag(Player, Other, false, true)
				end
				Keep()
			end,
		})

		Section:Button({
			Name = "Clear All Marks",
			Tooltip = "Removes everyone from the whitelist and the targets, including people who have left.",
			Callback = function()
				List:Set({}, true)
				Keep()
			end,
		})

		pcall(function()
			if isfile(Marked) then
				List:Set(HttpService:JSONDecode(readfile(Marked)), true)
			end
		end)

		-- the aim features and the ESP read the list's own table
		Targeting.Marks = List.Tags
		Base.OnCleanup(function()
			Targeting.Marks = {}
		end)
	end
end
