local Base = require("@core/Base")

-- Read by Features/Visuals/Extras.luau. Nothing here needs AR2's own modules, so the Test build shows it in any game.
return function()
	local Tab = Base.Window:Tab({
		Name = "Extras",
		Icon = "plus",
	})

	do
		local Section = Tab:Section({ Name = "Aspect Ratio", Icon = "layout", Side = 1 })

		Section:Toggle({
			Name = "Enabled",
			Default = false,
			KeybindName = "Aspect Ratio",
			Tooltip = "Stretches the picture.",
			Flag = "Extras/Aspect/Enabled",
		})
		Section:Slider({
			Name = "Width",
			Min = 50,
			Max = 150,
			Default = 100,
			Suffix = "%",
			Flag = "Extras/Aspect/Width",
		})
		Section:Slider({
			Name = "Height",
			Min = 50,
			Max = 150,
			Default = 75,
			Suffix = "%",
			Flag = "Extras/Aspect/Height",
		})
	end

	do
		local Section = Tab:Section({ Name = "Server", Icon = "user", Side = 2 })

		Section:Toggle({
			Name = "Join/Leave Logs",
			Default = false,
			Tooltip = "Says when a player joins or leaves.",
			Flag = "Extras/JoinLeave",
		})
	end
end
