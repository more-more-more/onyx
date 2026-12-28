local Base = require("@core/Base")
local Game = require("@game/Game")

return function()
	local Tab = Base.Window:Tab({
		Name = "Teleport",
		Icon = "pin",
	})

	-- teleport
	do
		local Section = Tab:Section({ Name = "To Player", Icon = "globe", Side = 1, Needs = "Upvalues" })

		-- the list's own button: kill you, and take you to the selected player once you have respawned, with the game's
		-- own teleport. A jump right after a spawn is the one the server does not fight. Asked about every time, as it kills.
		Section:PlayerList({
			Name = "Teleport Players",
			NoSave = true,
			Actions = { "Teleport" },
			Momentary = { "Teleport" },
			Callback = function(Player)
				-- nothing outside AR2 needs the respawn
				if Game.Missing then
					Game.Teleport.Visit(Player)
					return
				end

				Base.Window:Dialog({
					Title = "Teleport",
					Text = "To get you there, this kills you first (it keeps trying until the fall counts), and you lose what you carry. "
						.. "Once you have respawned you are taken to where the player is. Respawn yourself if you are not on Instant Respawn.",
					Confirm = "Kill And Teleport",
					Cancel = "Cancel",
					Callback = function(Accepted)
						if Accepted and Game.Teleport then
							Game.Teleport.Visit(Player)
						end
					end,
				})
			end,
		})
	end

	-- map teleport
	do
		local Section = Tab:Section({ Name = "To Map Spot", Icon = "globe", Side = 1, Needs = "Upvalues" })

		Section:Toggle({
			Name = "Click Map Teleport",
			Default = false,
			Tooltip = "Right click a spot or an event on the game's map (with this menu closed) to go there. It asks first, then kills you, and you lose what you carry. If your ping key is the right mouse button, hold Left Ctrl too.",
			Warning = true,
			Flag = "Misc/MapTeleport",
		})
	end

	-- vehicle teleport
	do
		local Section = Tab:Section({ Name = "To Vehicle", Icon = "globe", Side = 2, Needs = "Upvalues" })

		local Names = {}
		for _, Entry in (if Game.Teleport then Game.Teleport.Vehicles() else {}) do
			table.insert(Names, Entry.Label)
		end

		local Chosen = Section:Dropdown({
			Name = "Vehicle",
			Options = Names,
			Default = Names[1],
			Empty = "No vehicles found",
			Multi = false,
			NoSave = true,
			MaxRows = 8,
			Tooltip = "Every vehicle in the world. The list refreshes while the menu is open.",
		})
		Game.VehicleDropdown = Chosen

		local function Pick()
			if not Game.Teleport then
				return nil
			end

			for _, Entry in Game.Teleport.Vehicles() do
				if Entry.Label == Chosen.Value then
					return Entry.Model
				end
			end

			Base.Notify("Pick a vehicle first.", "info")
			return nil
		end

		Section:Button({
			Name = "Kill And Teleport To Vehicle",
			Tooltip = "Kills you first, then you spawn at the vehicle. A jump right after a spawn is the one the server does not fight. You lose what you carry.",
			Callback = function()
				local Model = Pick()
				if not Model then
					return
				end
				if Game.Missing then
					Game.Teleport.VisitVehicle(Model)
					return
				end

				Base.Window:Dialog({
					Title = "Teleport To Vehicle",
					Text = "This kills you first (it keeps trying until the fall counts), and you lose what you carry. "
						.. "Once you have respawned you are taken to the vehicle.",
					Confirm = "Kill And Teleport",
					Cancel = "Cancel",
					Callback = function(Accepted)
						if Accepted and Game.Teleport then
							Game.Teleport.VisitVehicle(Model)
						end
					end,
				})
			end,
		})

		Base.OnCleanup(function()
			Game.VehicleDropdown = nil
		end)
	end

	-- respawn
	do
		local Section = Tab:Section({ Name = "Respawn", Icon = "reset", Side = 2 })

		local Fast = Section:Toggle({
			Name = "Instant Respawn",
			Default = false,
			Description = "Replaces the death screen: you respawn as soon as you die, looking at your body until you are back. You do not see who killed you, and how soon you return is up to the server.",
			Flag = "Misc/FastRespawn",
		})
		Fast:Settings():Slider({
			Name = "Death Camera",
			Min = 0.5,
			Max = 5,
			Default = 0.5,
			Decimals = 1,
			Suffix = " s",
			Tooltip = "How long you stay on your body before the respawn is asked for.",
			Flag = "Misc/FastRespawn/Delay",
		})

		Section:Toggle({
			Name = "Auto Fix Loading Screen",
			Default = true,
			Description = "If the loading screen stays up after you spawn, clears it. With no character for a while it opens the Play menu.",
			Flag = "Misc/AutoFixLoading",
		})
		Section:Button({
			Name = "Fix Respawn Screen",
			Tooltip = "For when you are stuck on the loading screen after dying. Clears it, and if you have no character, opens the Play menu so you can spawn again.",
			Callback = function()
				if Game.FixRespawn then
					Game.FixRespawn()
				end
			end,
		})

		Section:Toggle({
			Name = "Respawn Teleport",
			Default = false,
			Tooltip = "After you die and respawn, moves you back to where you died. The server may refuse a jump that far.",
			Warning = true,
			Needs = "Upvalues",
			Flag = "Misc/Respawn/Enabled",
		})
		Section:Slider({
			Name = "Fall Height",
			Min = 100,
			Max = 1500,
			Default = 300,
			Suffix = " st",
			Tooltip = "How high you are thrown. A smaller jump is less likely to be rubberbanded, a bigger fall hurts more.",
			Flag = "Misc/Kill/Height",
		})
		Section:Slider({
			Name = "Fall Speed",
			Min = 100,
			Max = 800,
			Default = 400,
			Suffix = " st/s",
			Tooltip = "How fast you are thrown down, and the least speed you keep until you land. Faster kills sooner and in fewer tries, a speed the server will not accept is rubberbanded.",
			Flag = "Misc/Kill/Speed",
		})
		Section:Button({
			Name = "Force Kill",
			Tooltip = "Throws you far up and lets you fall, trying again when the server puts you back. The game has no way to die on request.",
			Callback = function()
				Base.Window:Dialog({
					Title = "Force Kill",
					Text = "You will be thrown into the air and fall, again and again (up to 10 times) until it counts and you die. "
						.. "You lose what you carry. Get out of any vehicle first.",
					Confirm = "Kill Me",
					Cancel = "Cancel",
					Callback = function(Accepted)
						if Accepted and Game.Teleport then
							Game.Teleport.Kill()
						end
					end,
				})
			end,
		})
	end
end
