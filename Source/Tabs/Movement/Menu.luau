local Base = require("@core/Base")

return function(self)
	local Tab = Base.Window:Tab({
		Name = "Movement",
		Icon = "forward",
	})

	-- sprinting and aiming
	do
		local Section = Tab:Section({ Name = "Sprint and Aim", Icon = "target", Side = 1 })

		Section:Toggle({
			Name = "Always Sprint",
			Default = false,
			KeybindName = "Always Sprint",
			Tooltip = "Sprints whenever you move, unless you are crouching or aiming.",
			Warning = true,
			Flag = "Misc/Actions/AlwaysSprint",
		})
		Section:Toggle({
			Name = "Shoot While Sprinting",
			Default = false,
			Tooltip = "Using a weapon no longer stops your sprint.",
			Warning = true,
			Flag = "Misc/Actions/ShootSprint",
		})
		Section:Toggle({
			Name = "Aim While Sprinting",
			Default = false,
			Tooltip = "Aiming keeps sprint speed, if you were sprinting or hold the sprint key. The server may check the speed.",
			Warning = true,
			Needs = "Hooks",
			Flag = "Misc/Actions/AimSprint",
		})
		Section:Toggle({
			Name = "Aim While Jumping",
			Default = false,
			Tooltip = "Jumping and falling no longer take you out of aim. The server may notice aiming in the air.",
			Warning = true,
			Flag = "Misc/Actions/JumpAim",
		})
		Section:Toggle({
			Name = "Instant Aim",
			Default = false,
			Tooltip = "The gun and the view snap into aim. Applies to a weapon from the moment you hold it with this on.",
			Needs = "Readonly",
			Flag = "Misc/Actions/InstantAim",
		})
	end

	-- limits
	do
		local Section = Tab:Section({ Name = "No Limits", Icon = "gear", Side = 1 })

		Section:Toggle({
			Name = "No Stagger",
			Default = false,
			Tooltip = "Being staggered no longer stops you.",
			Warning = true,
			Needs = "Hooks",
			Flag = "Misc/Actions/NoStagger",
		})
		Section:Toggle({
			Name = "No Fall Stun",
			Default = false,
			Tooltip = "No landing animation, so no stop after a long drop. Fall damage is unchanged.",
			Warning = true,
			Needs = "Hooks",
			Flag = "Misc/Actions/NoFallStun",
		})
		Section:Toggle({
			Name = "Bunny Hop",
			Default = false,
			KeybindName = "Bunny Hop",
			Tooltip = "Hold jump to keep jumping, with no pause between jumps. The server may count them.",
			Warning = true,
			Flag = "Misc/Actions/BunnyHop",
		})
		Section:Toggle({
			Name = "Air Jump",
			Default = false,
			KeybindName = "Air Jump",
			Tooltip = "Press jump again while you are in the air for a second jump. Once until you land. The server may put you back, and counts a fall as it always does.",
			Warning = true,
			Flag = "Misc/Actions/AirJump",
		})
		Section:Toggle({
			Name = "No Jump Cooldown",
			Default = false,
			Tooltip = "No pause between jumps, also not the longer one in a fight. The server may count them.",
			Warning = true,
			Flag = "Misc/Actions/NoJumpCooldown",
		})
		Section:Toggle({
			Name = "Inventory Move",
			Default = false,
			Tooltip = "Walk, sprint and jump with the inventory open. The server may notice movement while a menu is up.",
			Warning = true,
			Flag = "Misc/Actions/InventoryMove",
		})
		Section:Toggle({
			Name = "Instant Vault",
			Default = false,
			Tooltip = "Vaults and ledge climbs finish much faster.",
			Warning = true,
			Flag = "Misc/Actions/InstantVault",
		})
		Section:Toggle({
			Name = "Ladder And Seat Equip",
			Default = false,
			Tooltip = "Keeps what you hold when you get on a ladder or into a vehicle, and lets you take out, use, aim and reload there. The server may refuse what you take out or reload there; a gun already in your hands is the safest.",
			Warning = true,
			Flag = "Misc/Actions/LadderEquip",
		})
		Section:Toggle({
			Name = "Use While Falling",
			Default = false,
			Tooltip = "Falling no longer cancels reloads and consumables.",
			Flag = "Misc/Actions/UseFalling",
		})
		Section:Toggle({
			Name = "No Swim Limits",
			Default = false,
			Tooltip = "Water is treated as ground: shoot, aim and use items in it. Others see you walk, and the server may refuse.",
			Warning = true,
			Flag = "Misc/Actions/NoSwim",
		})

		local Water = Section:Toggle({
			Name = "Walk On Water",
			Default = false,
			KeybindName = "Walk On Water",
			Tooltip = "Puts a floor only you have on the water, so you walk, shoot and use items on it. The server has no floor there and may put you back: it then stops until you have been on land.",
			Warning = true,
			Flag = "Misc/WaterWalk/Enabled",
		})
		Water:Settings():Slider({
			Name = "Sink",
			Min = 0,
			Max = 5,
			Default = 0,
			Decimals = 1,
			Suffix = " st",
			Tooltip = "How far under the surface you walk. 0 is on top. The server judges your height over the floor under the water, so sink more if it puts you back.",
			Flag = "Misc/WaterWalk/Sink",
		})
	end

	-- fly
	do
		local Section = Tab:Section({ Name = "Fly", Icon = "globe", Side = 2 })

		local Fly = Section:Toggle({
			Name = "Fly",
			Default = false,
			KeybindName = "Fly",
			Tooltip = "Move where you look. Jump goes up, Left Ctrl goes down, Shift is faster. Turning it off in the air sets you down slowly.",
			Warning = true,
			Flag = "Misc/Fly/Enabled",
		})

		Section:Toggle({
			Name = "Safe Takeoff",
			Default = true,
			Tooltip = "Taking off from the ground, vaults and holds your flight to Takeoff Speed until you have been 50 studs up, falling, for Takeoff Wait. Switched on in the air it is full speed at once. A fall of 2 seconds starts fly by itself. Off: no takeoff, which can get you put back, and that fall kills.",
			Flag = "Misc/Fly/SafeTakeoff",
		})

		Section:Slider({
			Name = "Takeoff Speed",
			Min = 16,
			Max = 24,
			Default = 24,
			Suffix = " st/s",
			Tooltip = "The fastest you can fly while taking off.",
			Flag = "Misc/Fly/TakeoffSpeed",
		})

		Section:Slider({
			Name = "Takeoff Wait",
			Min = 1,
			Max = 20,
			Default = 3,
			Suffix = " s",
			Tooltip = "How long you have to be up before the takeoff limit ends.",
			Flag = "Misc/Fly/TakeoffWait",
		})

		Section:Slider({ Name = "Speed", Min = 10, Max = 2000, Default = 16, Suffix = " st/s", Flag = "Misc/Fly/Speed" })

		Section:Slider({
			Name = "Shift Multiplier",
			Min = 1.5,
			Max = 20,
			Default = 3,
			Decimals = 1,
			Suffix = "x",
			Flag = "Misc/Fly/Boost",
		})

		local Spider = Section:Toggle({
			Name = "Spider",
			Default = false,
			KeybindName = "Spider",
			Tooltip = "Hold forwards against a wall to climb it.",
			Warning = true,
			Flag = "Misc/Spider/Enabled",
		})

		Section:Slider({
			Name = "Climb Speed",
			Min = 6,
			Max = 30,
			Default = 14,
			Suffix = "st/s",
			Flag = "Misc/Spider/Speed",
		})
	end

	-- spin bot
	do
		local Section = Tab:Section({ Name = "Spin Bot", Icon = "reset", Side = 2, Needs = "Hooks" })

		local Spin = Section:Toggle({
			Name = "Spin Bot",
			Default = false,
			KeybindName = "Spin Bot",
			Tooltip = "Spins your character on the spot, and turns the look direction your client reports. Whether the server shows it to others is its call, and it may notice.",
			Warning = true,
			Flag = "Misc/Spin/Enabled",
		})

		Section:Slider({
			Name = "Spin Speed",
			Min = 60,
			Max = 3600,
			Default = 720,
			Suffix = " deg/s",
			Tooltip = "How fast it turns. 360 is one turn a second.",
			Flag = "Misc/Spin/Speed",
		})
	end
end
