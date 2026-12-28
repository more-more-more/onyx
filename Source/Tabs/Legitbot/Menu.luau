local Base = require("@core/Base")
local Support = require("@core/Support")
local Game = require("@game/Game")

return function()
	local Tab = Base.Window:Tab({
		Name = "Legitbot",
		Icon = "target",
	})

	local OnSilent = Support.Hooks and not Game.Missing

	-- where a shot goes and how a moving target is led, silent aim's settings that camera aim goes by too. They are on
	-- silent aim's cog, or on camera aim's where the executor cannot do silent aim
	local function HitPart(Panel)
		Panel:Dropdown({
			Name = "Hit Part",
			Options = { "Head", "Torso", "Legs", "Closest", "Mixed" },
			Default = "Head",
			Multi = false,
			Tooltip = "Closest takes the part nearest your mouse. Mixed rolls head or torso for each shot.",
			Flag = "Combat/Silent/Part",
		})
		Panel:Slider({
			Name = "Head Chance",
			Min = 0,
			Max = 100,
			Default = 40,
			Suffix = "%",
			Tooltip = "How often a shot goes to the head.",
			Flag = "Combat/Silent/HeadChance",
			DependsOn = "Combat/Silent/Part",
			DependsValue = "Mixed",
		})
	end

	local function Leading(Panel)
		Panel:Toggle({
			Name = "Predict Movement",
			Default = true,
			Tooltip = "Leads moving targets.",
			Flag = "Combat/Silent/Prediction",
		})
		Panel:Toggle({
			Name = "Bullet Drop",
			Default = true,
			Tooltip = "Aims above for gravity.",
			Flag = "Combat/Silent/Drop",
		})
	end

	-- silent aim
	do
		local Section = Tab:Section({ Name = "Silent Aim", Icon = "target", Side = 1, Needs = "Hooks" })

		local Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			Keybind = Enum.UserInputType.MouseButton2,
			KeybindMode = "Hold",
			KeybindName = "Silent Aim",
			Tooltip = "Redirects your shots to the selected target while held.",
			Flag = "Combat/Silent/Enabled",
		})

		local Settings = Enabled:Settings()
		if OnSilent then
			HitPart(Settings)
		end
		Settings:Toggle({
			Name = "Stick To Target",
			Default = false,
			Tooltip = "Keeps the same target for as long as it passes the checks and stays in the circle.",
			Flag = "Combat/Silent/Sticky",
		})
		if OnSilent then
			Leading(Settings)
		end
		Settings:Toggle({
			Name = "Only While Aiming",
			Default = false,
			Tooltip = "Only while you aim or are scoped in.",
			Flag = "Combat/Shots/AimOnly",
		})
		Settings:Slider({
			Name = "Minimum Range",
			Min = 0,
			Max = 100,
			Default = 0,
			Suffix = "st",
			Tooltip = "Closer targets are shot where you aim.",
			Flag = "Combat/Shots/MinRange",
		})

		local Fov = Section:Toggle({
			Name = "Use FOV",
			Default = true,
			Tooltip = "Only targets inside a circle around your mouse.",
			Flag = "Combat/Silent/FOV/Enabled",
		})
		Fov:Settings():Toggle({
			Name = "Show Circle",
			Default = true,
			Color = Color3.fromRGB(255, 255, 255),
			ColorAlpha = 0,
			Tooltip = "Draws the FOV circle.",
			Flag = "Combat/Silent/FOV/Visible",
		})
		Section:Slider({
			Name = "FOV Radius",
			Min = 10,
			Max = 800,
			Default = 150,
			Suffix = "px",
			Tooltip = "Size of the circle on screen.",
			Flag = "Combat/Silent/FOV/Radius",
		})

		local Line = Section:Toggle({
			Name = "Target Line",
			Default = false,
			Color = Color3.fromRGB(255, 255, 255),
			ColorAlpha = 0,
			Tooltip = "Draws a line to the target while silent aim is held.",
			Flag = "Combat/Silent/Line/Visible",
		})
		Section:Segmented({
			Name = "Line From",
			Options = { "Bottom", "Center", "Mouse" },
			Default = "Bottom",
			Tooltip = "Where on screen the line starts.",
			Flag = "Combat/Silent/Line/Origin",
		})
	end

	-- camera aim
	do
		local Section = Tab:Section({ Name = "Camera Aim", Icon = "robot", Side = 1, Needs = "Upvalues" })

		local Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			Keybind = Enum.UserInputType.MouseButton2,
			KeybindMode = "Hold",
			KeybindName = "Camera Aim",
			Tooltip = "Turns your camera toward the selected target while held.",
			Flag = "Combat/Aim/Enabled",
		})
		if not OnSilent then
			local Settings = Enabled:Settings()
			HitPart(Settings)
			Leading(Settings)
		end
		Section:Slider({
			Name = "Smoothness",
			Min = 1,
			Max = 100,
			Default = 20,
			Suffix = "%",
			Tooltip = "Higher turns slower and looks more natural, 1% snaps.",
			Flag = "Combat/Aim/Smoothness",
		})
		Section:Slider({
			Name = "FOV",
			Min = 10,
			Max = 800,
			Default = 120,
			Suffix = "px",
			Tooltip = "Only targets this close to your mouse are picked.",
			Flag = "Combat/Aim/FOV",
		})
		Section:Toggle({
			Name = "Sticky Target",
			Default = false,
			Tooltip = "Keeps one target until you let go or it is no longer valid.",
			Flag = "Combat/Aim/Sticky",
		})
	end

	-- trigger bot
	do
		local Section = Tab:Section({ Name = "Trigger Bot", Icon = "bullet", Side = 2 })

		local Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			KeybindName = "Trigger Bot",
			Tooltip = "Fires when a target is under your crosshair.",
			Flag = "Combat/Trigger/Enabled",
		})
		Section:Slider({
			Name = "Delay",
			Min = 0,
			Max = 500,
			Default = 60,
			Suffix = "ms",
			Tooltip = "How long the target must stay under the crosshair first.",
			Flag = "Combat/Trigger/Delay",
		})
		Section:Toggle({
			Name = "Visible Only",
			Default = true,
			Tooltip = "Off: also fires when the target is behind a wall.",
			Flag = "Combat/Trigger/Visible",
		})
	end

	-- autoshoot
	do
		local Section = Tab:Section({ Name = "Auto Shoot", Icon = "bullet", Side = 2 })

		local Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			KeybindName = "Autoshoot",
			Tooltip = "Fires by itself whenever a target is inside the circle, even if your crosshair is off it.",
			Flag = "Combat/Auto/Enabled",
		})
		Section:Slider({
			Name = "Delay",
			Min = 0,
			Max = 500,
			Default = 40,
			Suffix = "ms",
			Tooltip = "How long a target must stay in the circle before it fires.",
			Flag = "Combat/Auto/Delay",
		})
		Section:Slider({
			Name = "Circle Size",
			Min = 10,
			Max = 600,
			Default = 150,
			Suffix = "px",
			Tooltip = "Only targets this close to your mouse count. Range, checks and priority come from the Targets tab.",
			Flag = "Combat/Auto/FOV",
		})
		Section:Toggle({
			Name = "Needs Aim",
			Default = true,
			Tooltip = "Only fires while silent aim or camera aim is active (their keys held). Off: fires wherever you are looking.",
			Flag = "Combat/Auto/NeedsAim",
		})
	end
end
