local Base = require("@core/Base")
local Game = require("@routes/AR2/Game")

-- What is drawn around your shots: the crosshair and hit marker, bullet tracers, hit messages and hit sounds. Read by
-- Features/Visuals/Crosshair.luau and Features/Combat/Tracers.luau and HitNotify.luau.
return function(self)
	local Tab = Base.Window:Tab({
		Name = "Effects",
		Icon = "bullet",
	})

	local Enabled -- the crosshair's


	--@ kill feed preview
	do
		local Section = Tab:Section({ Name = "Kill Feed Preview", Icon = "target", Side = 1 })

		local Name

		-- picking someone fills the name in
		Section:PlayerList({
			Name = "Players",
			Actions = {},
			Height = 4 * 30 + 4,
			Empty = "No one else is here",
			NoSave = true,
			OnSelect = function(Player)
				if Player then
					Name:Set(Game.ShownName(Player))
				end
			end,
		})

		Name = Section:Textbox({ Name = "Name", Placeholder = "Player", Tooltip = "The other player in the line.", Flag = "Visuals/KillFeed/Name" })
		local Distance = Section:Textbox({ Name = "Distance", Placeholder = "100", Tooltip = "In studs. Left blank or not a number, it is 100.", Flag = "Visuals/KillFeed/Distance" })
		Section:Segmented({ Name = "Line", Options = { "You Killed", "Killed You" }, Default = "You Killed", Tooltip = "Whether you got them or they got you.", Flag = "Visuals/KillFeed/Line" })

		-- Features/Visuals/KillFeed.luau writes the line. The boxes are read as they are, typed in or not yet confirmed.
		Section:Button({
			Name = "Show Kill",
			Callback = function()
				if Game.ShowFakeKill then
					Game.ShowFakeKill(Name.Instance.Text, Distance.Instance.Text)
				end
			end,
		})
	end



	--@ shape
	do
		local Section = Tab:Section({ Name = "Crosshair", Icon = "target", Side = 1, Needs = "Draws" })

		Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			Color = Color3.fromRGB(255, 255, 255),
			KeybindName = "Crosshair",
			Tooltip = "Draws your own crosshair on the screen.",
			Flag = "Visuals/Crosshair/Enabled",
		})

		local Settings = Enabled:Settings()
		Settings:Segmented({
			Name = "Position",
			Options = { "Center", "Mouse" },
			Default = "Center",
			Tooltip = "Screen centre or your mouse.",
			Flag = "Visuals/Crosshair/Position",
		})
		Settings:Toggle({ Name = "Hide Game Crosshair", Default = true, Tooltip = "Hides the game's own crosshair while yours is on.", Needs = "Hooks", Flag = "Visuals/Crosshair/HideGame" })
		Settings:Toggle({ Name = "Outline", Default = true, Tooltip = "A dark border for any background.", Flag = "Visuals/Crosshair/Outline" })
		Settings:Toggle({ Name = "Rainbow", Default = false, Tooltip = "Cycles colors instead of the swatch.", Flag = "Visuals/Crosshair/Rainbow" })

		local Style = Section:Segmented({
			Name = "Style",
			Options = { "Cross", "Star", "Triangle", "Circle" },
			Default = "Cross",
			Tooltip = "The shape of the crosshair.",
			Flag = "Visuals/Crosshair/Style",
		})
		Section:Slider({ Name = "Length", Min = 2, Max = 40, Default = 8, Suffix = "px", Tooltip = "How long each line is.", Flag = "Visuals/Crosshair/Length" })
		Section:Slider({ Name = "Gap", Min = 0, Max = 40, Default = 4, Suffix = "px", Tooltip = "Space between the centre and the lines.", Flag = "Visuals/Crosshair/Gap" })
		Section:Slider({ Name = "Thickness", Min = 1, Max = 6, Default = 2, Suffix = "px", Tooltip = "How thick the lines are.", Flag = "Visuals/Crosshair/Thickness" })
		Section:Toggle({ Name = "Center Dot", Default = true, Tooltip = "A dot in the middle.", Flag = "Visuals/Crosshair/Dot" })
		Section:Toggle({ Name = "T Style", Default = false, Tooltip = "Leaves out the top line.", Flag = "Visuals/Crosshair/TStyle", DependsOn = Style, DependsValue = "Cross" })
	end

	--@ motion
	do
		local Section = Tab:Section({ Name = "Crosshair Motion", Icon = "reset", Side = 1, Needs = "Draws" })

		local Rotation = Section:Dropdown({
			Name = "Rotation",
			Options = { "Off", "Constant", "On Shoot", "Swing" },
			Default = "Off",
			Multi = false,
			Tooltip = "Spins all the time, while you shoot, or swings back and forth.",
			Flag = "Visuals/Crosshair/Rotation",
		})
		Section:Slider({
			Name = "Rotation Speed",
			Min = 10,
			Max = 720,
			Default = 120,
			Suffix = "°/s",
			Tooltip = "How fast it turns.",
			Flag = "Visuals/Crosshair/Speed",
			DependsOn = Rotation,
			DependsValue = { "Constant", "On Shoot", "Swing" },
		})
		Section:Toggle({ Name = "Pulse", Default = false, Tooltip = "The gap breathes in and out.", Flag = "Visuals/Crosshair/Pulse" })

		Section:Divider({ Text = "Dynamic" })
		Section:Toggle({ Name = "Follow Spread", Default = true, Tooltip = "The gap grows with your gun's real spread.", Flag = "Visuals/Crosshair/Spread" })
		Section:Toggle({ Name = "Kick When Firing", Default = true, Tooltip = "Opens up for a moment while you shoot.", Flag = "Visuals/Crosshair/Kick" })
	end

end
