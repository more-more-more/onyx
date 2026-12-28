local Base = require("@core/Base")

-- the player list's marks are kept on their own, so that loading a config never changes who is on the list
local Marked = "Onyx/players.json"

return function()
	local Tab = Base.Window:Tab({
		Name = "Ragebot",
		Icon = "robot",
	})

	-- main
	do
		local Section = Tab:Section({ Name = "Main", Icon = "robot", Side = 1, Needs = "Hooks" })

		local Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			KeybindName = "Ragebot",
			Tooltip = "Targets anyone in range, on screen or not, and only bones a shot gets to with nothing in the way. Range, team check and zombies come from the Targets tab.",
			Flag = "Combat/Rage/Enabled",
		})

		Section:Toggle({
			Name = "Auto Fire",
			Default = true,
			Tooltip = "Fires by itself while there is a target. Off: shots still go to the target when you fire.",
			Flag = "Combat/Rage/Fire",
		})

		Section:Slider({
			Name = "Hit Chance",
			Min = 0,
			Max = 100,
			Default = 30,
			Suffix = "%",
			Tooltip = "Holds auto fire until your spread gives at least this chance of hitting the bone. Lower it to shoot sooner, 0 fires at anything showing.",
			Flag = "Combat/Rage/HitChance",
		})

		Section:Toggle({
			Name = "Force Head Hits",
			Default = false,
			Tooltip = "A ragebot hit on the body counts as a headshot. Weapons > Always Head does it for every shot.",
			Flag = "Combat/Rage/Head",
		})

		Section:Toggle({
			Name = "Auto Reload",
			Default = true,
			Tooltip = "Reloads by itself when the gun is empty, without turning on Auto Reload.",
			Flag = "Combat/Rage/Reload",
		})

		Section:Toggle({
			Name = "Best Gun",
			Default = false,
			Tooltip = "While it shoots from your inventory, uses whichever carried gun does the most to the target from here: a shotgun up close, a rifle far off.",
			Flag = "Combat/Rage/BestGun",
		})

		Section:Toggle({
			Name = "Status Panel",
			Default = false,
			Tooltip = "A panel of the target, the bone, your chance of hitting it and why it is not firing. Drag it while the menu is open.",
			Flag = "Combat/Rage/Panel",
		})

		-- made here, on the menu's own thread; Tabs/Ragebot/Ragebot.luau only fills it in
		Base.RageCard = Base.Window:Card({
			Title = "Ragebot",
			Icon = "robot",
			Rows = 7,
			Top = 0.25,
			Empty = "Waiting",
			Shown = function()
				return Base.Flags["Combat/Rage/Panel"].Value == true
			end,
		})
	end

	-- selection
	do
		local Section = Tab:Section({ Name = "Selection", Icon = "search", Side = 2, Needs = "Hooks" })

		Section:Chips({
			Name = "Hitboxes",
			Options = { "Head", "Torso", "Arms", "Legs" },
			Default = { "Head", "Torso", "Arms", "Legs" },
			Multi = true,
			Tooltip = "The bones it may shoot. Each is checked on its own, head first, then body, then limbs, and only one with nothing in the way is taken.",
			Flag = "Combat/Rage/Bones",
		})
		Section:Slider({
			Name = "Multipoint",
			Min = 0,
			Max = 100,
			Default = 75,
			Suffix = "%",
			Tooltip = "How far out from the middle of the head and torso it looks for a way in. Higher finds more, lower hits more surely. 0 is the middle only.",
			Flag = "Combat/Rage/Multipoint",
		})
		Section:Segmented({
			Name = "Body First",
			Options = { "Off", "When Hurt", "Always" },
			Default = "Off",
			Tooltip = "Takes the torso before the head: always, or once you have them under half health.",
			Flag = "Combat/Rage/BodyFirst",
		})
		Section:Toggle({
			Name = "Force Body",
			Default = false,
			KeybindName = "Force Body",
			Tooltip = "Never goes for the head while on. Give it a key to use it for one fight.",
			Flag = "Combat/Rage/ForceBody",
		})

		Section:Dropdown({
			Name = "Priority",
			Options = { "Nearest", "Crosshair", "Threat", "Most Hurt", "Retaliate" },
			Default = "Nearest",
			Multi = false,
			Tooltip = "Nearest to you or to where you look. Threat: who aims at you, then who holds a gun. Most Hurt: who you have damaged most. Retaliate: who shot at you last.",
			Flag = "Combat/Rage/Priority",
		})
		Section:Toggle({
			Name = "Reloading First",
			Default = false,
			Tooltip = "Takes a player who is reloading before anyone else, whatever Priority says, if a bone of theirs is showing. Marked players still come first.",
			Needs = "Upvalues",
			Flag = "Combat/Rage/ReloadingFirst",
		})

		Section:Slider({
			Name = "Field Of View",
			Min = 10,
			Max = 360,
			Default = 360,
			Suffix = "°",
			Tooltip = "Only targets inside this angle of where you look. 360 is everyone around you.",
			Flag = "Combat/Rage/FOV",
		})
	end
end
