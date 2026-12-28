local Players = game:GetService("Players")

-- AR2 keeps its characters, zombies and vehicles in folders of workspace. Outside it these lists answer like those
-- folders: Characters are the players', Zombies every other model with a Humanoid, Vehicles whatever has a driver's seat.
local Folder = {}
Folder.__index = Folder

local function NewFolder()
	local Added, Removed = Instance.new("BindableEvent"), Instance.new("BindableEvent")
	return setmetatable({
		Models = {},
		Added = Added,
		Removed = Removed,
		ChildAdded = Added.Event,
		ChildRemoved = Removed.Event,
	}, Folder)
end

function Folder:Add(Model)
	if not self.Models[Model] then
		self.Models[Model] = true
		self.Added:Fire(Model)
	end
end

function Folder:Remove(Model)
	if self.Models[Model] then
		self.Models[Model] = nil
		self.Removed:Fire(Model)
	end
end

function Folder:Has(Model)
	return self.Models[Model] == true
end

function Folder:GetChildren()
	local List = {}
	for Model in self.Models do
		table.insert(List, Model)
	end
	return List
end

local Lists = nil

local function Watch()
	local Characters, Zombies, Vehicles = NewFolder(), NewFolder(), NewFolder()
	Lists = { Characters = Characters, Zombies = Zombies, Vehicles = Vehicles }

	-- Humanoid or seat -> its model and the list that is in
	local Sources = {}

	local function Look(Object)
		local List = if Object:IsA("Humanoid") then Zombies elseif Object:IsA("VehicleSeat") then Vehicles else nil
		local Model = List and Object:FindFirstAncestorOfClass("Model")
		if not Model or Model == workspace then
			return
		end
		if List == Zombies and Players:GetPlayerFromCharacter(Model) then
			return
		end

		Sources[Object] = { List = List, Model = Model }
		List:Add(Model)
	end

	local function Meet(Player)
		local function Arrived(Model)
			Zombies:Remove(Model)
			Characters:Add(Model)
		end

		Player.CharacterAdded:Connect(Arrived)
		Player.CharacterRemoving:Connect(function(Model)
			Characters:Remove(Model)
		end)
		if Player.Character then
			Arrived(Player.Character)
		end
	end

	Players.PlayerAdded:Connect(Meet)
	for _, Player in Players:GetPlayers() do
		Meet(Player)
	end

	-- a model is given its Humanoid before its player, so who it belongs to is asked a moment later
	workspace.DescendantAdded:Connect(function(Object)
		if Object:IsA("Humanoid") or Object:IsA("VehicleSeat") then
			task.defer(Look, Object)
		end
	end)
	workspace.DescendantRemoving:Connect(function(Object)
		local Source = Sources[Object]
		if Source then
			Sources[Object] = nil
			Source.List:Remove(Source.Model)
		end
	end)

	for _, Object in workspace:GetDescendants() do
		Look(Object)
	end
end

-- nothing is watched until a feature asks for one of them
return function(Name)
	if not Lists then
		Watch()
	end
	return Lists[Name]
end
