local Players = game:GetService("Players")
local Base = require("@core/Base")
local Tracker = require("@core/Tracker")
local Game = require("@game/Game")
local States = Base.Flags

local LocalPlayer = Players.LocalPlayer

-- The Teleport tab for a plain Roblox character: you are moved straight there, no respawn first
return function()
	local function Body()
		local Character = LocalPlayer.Character
		return Character and Character:FindFirstChild("HumanoidRootPart"), Character
	end

	local function MoveTo(Goal)
		local Root, Character = Body()
		if not Root then
			Base.Notify("You have no character to move.", "info")
			return
		end

		local Humanoid = Character:FindFirstChildOfClass("Humanoid")
		if Humanoid then
			Humanoid.Sit = false
		end
		Root.AssemblyLinearVelocity = Vector3.zero
		Character:PivotTo(Goal)
	end

	local function Vehicles()
		local List, Counts = {}, {}
		for _, Model in Game.Folder("Vehicles"):GetChildren() do
			Counts[Model.Name] = (Counts[Model.Name] or 0) + 1
			local Number = Counts[Model.Name]
			table.insert(List, { Model = Model, Label = if Number > 1 then `{Model.Name} {Number}` else Model.Name })
		end
		return List
	end

	Game.Teleport = {
		Visit = function(Player)
			local Root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
			if Root then
				MoveTo(Root.CFrame * CFrame.new(0, 0, 4))
			else
				Base.Notify("That player has no character right now.", "info")
			end
		end,

		Vehicles = Vehicles,

		VisitVehicle = function(Model)
			local Frame, Size = Model:GetBoundingBox()
			MoveTo(CFrame.new(Frame.Position + Vector3.new(0, Size.Y / 2 + 4, 0)))
		end,

		Kill = function()
			local _, Character = Body()
			local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
			if Humanoid then
				Humanoid.Health = 0
			end
		end,
	}

	Tracker.NewThread(function()
		local Shown = nil

		while true do
			task.wait(1)

			local Dropdown = Game.VehicleDropdown
			if Dropdown and Base.Window.Visible then
				local Names = {}
				for _, Entry in Vehicles() do
					table.insert(Names, Entry.Label)
				end

				local Key = table.concat(Names, "|")
				if Key ~= Shown then
					Shown = Key
					Dropdown:SetOptions(Names)
				end
			end
		end
	end)

	-- Respawn Teleport: back to where you died
	local DiedAt = nil

	local function Watch(Character)
		local Humanoid = Character:WaitForChild("Humanoid", 10)
		local Root = Character:WaitForChild("HumanoidRootPart", 10)
		if not Humanoid or not Root then
			return
		end

		if DiedAt and States["Misc/Respawn/Enabled"].Value then
			-- the game puts a new character on its spawn first
			task.wait(0.3)
			if Character.Parent then
				MoveTo(DiedAt)
			end
		end
		DiedAt = nil

		Tracker.Connection(Humanoid.Died:Connect(function()
			DiedAt = CFrame.new(Root.Position + Vector3.new(0, 2, 0))
		end))
	end

	Tracker.Connection(LocalPlayer.CharacterAdded:Connect(Watch))
	if LocalPlayer.Character then
		Tracker.NewThread(Watch, LocalPlayer.Character)
	end

	Base.OnCleanup(function()
		Game.Teleport = nil
	end)
end
