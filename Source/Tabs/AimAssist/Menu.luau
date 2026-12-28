local Base = require("@core/Base")

return function()
	local Tab = Base.Window:Tab({
		Name = "Aim Assist",
		Icon = "crosshair",
	})

	do
		local Section = Tab:Section({ Name = "Aim Assist", Icon = "crosshair", Side = 1 })

		Section:Toggle({
			Name = "Enabled",
			Default = false,
			KeybindName = "Aim Assist",
			Tooltip = "Hold right mouse to aim.",
			Flag = "Aim/Enabled",
		})
		Section:Toggle({ Name = "Aim For Head", Default = true, Tooltip = "Off: aims at the torso.", Flag = "Aim/Head" })
		Section:Toggle({
			Name = "Prediction",
			Default = true,
			Tooltip = "Leads moving targets and allows for bullet drop with the held gun.",
			Flag = "Aim/Prediction",
		})
		Section:Slider({
			Name = "Speed",
			Min = 1,
			Max = 30,
			Default = 12,
			Tooltip = "Higher snaps to the target faster.",
			Flag = "Aim/Speed",
		})
	end

	do
		local Section = Tab:Section({ Name = "Field of View", Icon = "target", Side = 2 })

		Section:Toggle({ Name = "Show Circle", Default = true, Needs = "Draws", Flag = "Aim/ShowFOV" })
		Section:Slider({ Name = "Radius", Min = 20, Max = 600, Default = 120, Suffix = "px", Flag = "Aim/FOV" })
	end

	do
		local Section = Tab:Section({ Name = "Targets", Icon = "user", Side = 2 })

		Section:Toggle({ Name = "Visible Only", Default = true, Flag = "Aim/Visible" })
		Section:Toggle({ Name = "Skip Squad", Default = true, Flag = "Aim/Squad" })
		Section:Slider({
			Name = "Max Distance",
			Min = 50,
			Max = 2000,
			Default = 600,
			Suffix = "st",
			Flag = "Aim/Distance",
		})
	end
end
