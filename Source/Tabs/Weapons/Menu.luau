local Base = require("@core/Base")

return function()
	local Tab = Base.Window:Tab({
		Name = "Weapons",
		Icon = "bullet",
	})

	-- gun mods
	do
		local Section = Tab:Section({ Name = "Gun Mods", Icon = "bullet", Side = 1 })

		local NoRecoil = Section:Toggle({
			Name = "No Recoil",
			Default = false,
			Tooltip = "Removes the kick your gun and camera get when you fire.",
			Needs = "Hooks",
			Flag = "Combat/Guns/NoRecoil",
		})

		-- a partial cut, only meaningful while No Recoil is off
		Section:Slider({
			Name = "Recoil Reduction",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "%",
			Tooltip = "Cuts the kick by this share instead of removing it.",
			Needs = "Hooks",
			Flag = "Combat/Guns/RecoilReduction",
		})

		Section:Toggle({
			Name = "No Sway",
			Default = false,
			Tooltip = "Holds the gun still: no bob from walking, no lag behind your mouse, no dip on crouching. This is where a scoped shot points. Recoil is its own option.",
			Flag = "Combat/Guns/NoSway",
		})

		Section:Toggle({
			Name = "All Fire Modes",
			Default = false,
			Tooltip = "Every gun can switch between semi, burst and automatic. The server may not agree with modes a gun does not have.",
			Flag = "Combat/Guns/AllFireModes",
		})

		Section:Toggle({
			Name = "Always Suppressed",
			Default = false,
			Tooltip = "No tracer and a quieter sound on your screen.",
			Needs = "Hooks",
			Flag = "Combat/Guns/Suppressed",
		})
	end

	-- bullet mods
	do
		local Section = Tab:Section({ Name = "Bullet Mods", Icon = "bomb", Side = 1 })

		local Wallbang = Section:Toggle({
			Name = "Wallbang",
			Default = false,
			Tooltip = "Shots go through walls when a player or zombie is behind them. Missed shots still hit walls. The server may reject hits through walls.",
			Needs = "Hooks",
			Flag = "Combat/Guns/Wallbang",
		})

		Wallbang:Settings():Slider({
			Name = "Max Walls",
			Min = 1,
			Max = 20,
			Default = 8,
			Tooltip = "The most walls one shot goes through. A path with more is left as a normal shot.",
			Needs = "Hooks",
			Flag = "Combat/Guns/Wallbang/Max",
		})

		local Manipulation = Section:Toggle({
			Name = "Manipulation",
			Default = false,
			Tooltip = "When a shot is blocked, aims at a part or edge of the target that is not, and if need be starts it from around your head where the way is clear. Targets it can reach behind cover are picked too. The server may refuse it.",
			Needs = "Hooks",
			Flag = "Combat/Guns/Manipulation",
		})

		Section:Slider({
			Name = "Shift Distance",
			Min = 1.5,
			Max = 10.5,
			Default = 4.5,
			Decimals = 1,
			Suffix = "st",
			Needs = "Hooks",
			Flag = "Combat/Guns/ManipulationRange",
		})

		local LoadTargets = Section:Toggle({
			Name = "Load Far Targets",
			Default = false,
			Tooltip = "Shooting at someone far away builds the map around them and draws their character as if near, for a while. How often the server updates where they are is up to it.",
			Needs = { "Hooks", "Upvalues" },
			Flag = "Combat/Guns/LoadTargets",
		})

		LoadTargets:Settings():Slider({
			Name = "Keep Loaded",
			Min = 5,
			Max = 60,
			Default = 15,
			Suffix = " s",
			Tooltip = "How long after your last shot at them.",
			Needs = { "Hooks", "Upvalues" },
			Flag = "Combat/Guns/LoadTargets/Time",
		})

		Section:Toggle({
			Name = "Shoot From Inventory",
			Default = false,
			KeybindName = "Shoot From Inventory",
			Tooltip = "Shoot a gun you carry without taking it out, while your hands hold no gun. The ragebot does it too, and Auto Reload reloads it where it is.",
			Warning = true,
			Needs = "Hooks",
			Flag = "Combat/Guns/FromInventory",
		})

		Section:Toggle({
			Name = "Always Head",
			Default = false,
			Tooltip = "Shots on a player or zombie count as headshots.",
			Needs = "Hooks",
			Flag = "Combat/Guns/AlwaysHead",
		})
	end

	-- reloading and ammo
	do
		local Section = Tab:Section({ Name = "Reloading and Ammo", Icon = "cube", Side = 2 })

		Section:Toggle({
			Name = "Instant Reload",
			Default = false,
			Tooltip = "Finishes a reload straight away.",
			Needs = "Hooks",
			Flag = "Combat/Guns/InstantReload",
		})

		Section:Toggle({
			Name = "Switch When Empty",
			Default = false,
			Tooltip = "When your gun runs dry, takes out your other primary or secondary that still has rounds, instead of reloading.",
			Flag = "Combat/Guns/AutoSwitch",
		})

		Section:Toggle({
			Name = "Auto Reload",
			Default = false,
			Tooltip = "Reloads by itself when your gun runs empty.",
			Flag = "Combat/Guns/AutoReload",
		})

		Section:Toggle({
			Name = "Keep Firing",
			Default = true,
			Tooltip = "Holding the fire button on an automatic gun keeps shooting after a reload, without letting go.",
			Flag = "Combat/Guns/KeepFiring",
		})

		local Fill = Section:Toggle({
			Name = "Auto Fill Mags",
			Default = false,
			Tooltip = "Fills empty magazines from the ammo you carry.",
			Flag = "Combat/Guns/AutoFillMags",
		})

		Section:Slider({
			Name = "Minimum Rounds",
			Min = 1,
			Max = 60,
			Default = 10,
			Tooltip = "A magazine is only filled when at least this many rounds would go into it.",
			Flag = "Combat/Guns/MinFillRounds",
		})

		Section:Toggle({
			Name = "Grab Ground Ammo",
			Default = false,
			Tooltip = "Picks up ammo within reach when you have room for it.",
			Needs = "Upvalues",
			Flag = "Combat/Guns/GrabAmmo",
		})
	end

	-- hitbox expander
	do
		local Section = Tab:Section({ Name = "Hitbox Expander", Icon = "cube", Side = 2, Needs = "Hooks" })

		local Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			Keybind = Enum.KeyCode.H,
			KeybindName = "Hitbox Expander",
			Color = Color3.fromRGB(255, 90, 90),
			ColorAlpha = 0.6,
			Tooltip = "Makes enemy heads bigger so shots land more easily.",
			Flag = "Combat/Hitbox/Enabled",
		})

		local Settings = Enabled:Settings()
		Settings:Toggle({
			Name = "Visualize",
			Default = true,
			Tooltip = "Shows the enlarged heads.",
			Flag = "Combat/Hitbox/Visualize",
		})
		Settings:Segmented({
			Name = "Material",
			Options = { "Neon", "Glass", "Flat" },
			Default = "Glass",
			Tooltip = "How the shown heads look.",
			Flag = "Combat/Hitbox/Material",
		})
		Settings:Slider({
			Name = "Update Every",
			Min = 0,
			Max = 1000,
			Default = 100,
			Suffix = "ms",
			Tooltip = "Higher is lighter on FPS.",
			Flag = "Combat/Hitbox/Rate",
		})

		Section:Slider({
			Name = "Head Size",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "st",
			Tooltip = "Edge length of the enlarged head. Anything smaller than the real head leaves it alone.",
			Flag = "Combat/Hitbox/Multiplier",
		})
		Section:Chips({
			Name = "Apply To",
			Options = { "Players", "Zombies", "Teammates" },
			Default = { "Players" },
			Multi = true,
			Flag = "Combat/Hitbox/Targets",
			Tooltip = "Whose heads are enlarged.",
		})
		Section:Slider({
			Name = "Range",
			Min = 50,
			Max = 2000,
			Default = 500,
			Suffix = "st",
			Tooltip = "Only heads this close are enlarged.",
			Flag = "Combat/Hitbox/Range",
		})
	end

	-- grenades
	do
		local Section = Tab:Section({ Name = "Grenades", Icon = "bomb", Side = 2 })

		local Throw = Section:Toggle({
			Name = "Grenade Aim",
			Default = false,
			Tooltip = "Lands grenades on the selected target, leading it while it runs. With Silent Aim's Use FOV on, only targets inside that circle.",
			Flag = "Combat/Grenades/ThrowAim",
		})
		Throw:Settings():Slider({
			Name = "Aim Hold Tail",
			Min = 0,
			Max = 1,
			Default = 0.4,
			Decimals = 2,
			Suffix = "s",
			Tooltip = "How long the aim is kept after you let go.",
			Flag = "Combat/Grenades/HoldTail",
		})
		Section:Slider({
			Name = "Range",
			Min = 10,
			Max = 150,
			Default = 60,
			Suffix = "st",
			Tooltip = "Only targets this close are aimed at.",
			Flag = "Combat/Grenades/Range",
		})
		Section:Slider({
			Name = "Tolerance",
			Min = 1,
			Max = 10,
			Default = 2,
			Suffix = "st",
			Tooltip = "Only aimed when the simulated landing is this close to the target.",
			Flag = "Combat/Grenades/Tolerance",
		})
	end
end
