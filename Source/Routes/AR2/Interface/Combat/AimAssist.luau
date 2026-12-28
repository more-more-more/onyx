local Base = require("@core/Base")

return function()
	local Tab = Base.Window:Tab({
		Name = "Aim Assist",
		Icon = "target",
	})

	local Section = Tab:Section({ Name = "Aim Assist", Icon = "target", Side = 1 })

	Section:Toggle({ Name = "Enabled", Default = false, KeybindName = "Aim Assist", Tooltip = "Hold right mouse to aim.", Flag = "Aim/Enabled" })
	Section:Toggle({ Name = "Head", Default = true, Tooltip = "Off: aims at the torso.", Flag = "Aim/Head" })
	Section:Toggle({ Name = "Visible Only", Default = true, Flag = "Aim/Visible" })
	Section:Toggle({ Name = "Squad Check", Default = true, Flag = "Aim/Squad" })
	Section:Toggle({ Name = "Prediction", Default = true, Tooltip = "Leads moving targets and allows for bullet drop with the held gun.", Flag = "Aim/Prediction" })
	Section:Toggle({ Name = "Show FOV", Default = true, Needs = "Draws", Flag = "Aim/ShowFOV" })
	Section:Slider({ Name = "FOV", Min = 20, Max = 600, Default = 120, Suffix = "px", Flag = "Aim/FOV" })
	Section:Slider({ Name = "Smoothing", Min = 1, Max = 30, Default = 12, Tooltip = "Higher snaps faster.", Flag = "Aim/Speed" })
	Section:Slider({ Name = "Max Distance", Min = 50, Max = 2000, Default = 600, Suffix = "st", Flag = "Aim/Distance" })
end
