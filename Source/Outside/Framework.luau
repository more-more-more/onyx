local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Base = require("@core/Base")
local Folders = require("@outside/Folders")

-- Stands in for AR2's own modules in any other game. What the features read from them is answered from plain Roblox:
-- your character, the camera, teams and tools. Everything else is a function that returns nothing.
local LocalPlayer = Players.LocalPlayer

local function Nothing() end

local function Module(Members)
	return setmetatable(Members or {}, {
		__index = function()
			return Nothing
		end,
	})
end

-- a signal that never fires
local Silent = {
	Connect = function()
		return { Disconnect = Nothing }
	end,
}

local Focused = true
UserInputService.WindowFocused:Connect(function()
	Focused = true
end)
UserInputService.WindowFocusReleased:Connect(function()
	Focused = false
end)

-- Clicking is all that can be done with a weapon nothing is known about
local ClickEvery = 0.12
local Weapon = { Type = "Firearm", Name = "Mouse", FireMode = "Semi", Reloading = false, NextShotValid = 0 }

local function Click(Down)
	local Press = if Down then mouse1press else mouse1release
	if typeof(Press) == "function" then
		Press()
		return
	end

	local Tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildWhichIsA("Tool")
	if Tool and Down then
		Tool:Activate()
	elseif Tool then
		Tool:Deactivate()
	end
end

local Actions = {
	UseItem = function(_, Input)
		if Input == "Begin" then
			Weapon.NextShotValid = workspace:GetServerTimeNow() + ClickEvery
		end
		Click(Input == "Begin")
	end,
}

-- what AR2 keeps on its character class, read from the Humanoid when asked
local Readers = {
	RootPart = function(Model)
		return Model:FindFirstChild("HumanoidRootPart")
	end,
	Humanoid = function(Model)
		return Model:FindFirstChildOfClass("Humanoid")
	end,
	Destroyed = function(Model)
		return Model.Parent == nil
	end,
	Sitting = function(Model)
		local Humanoid = Model:FindFirstChildOfClass("Humanoid")
		return Humanoid ~= nil and Humanoid.Sit
	end,
	Climbing = function(Model)
		local Humanoid = Model:FindFirstChildOfClass("Humanoid")
		return Humanoid ~= nil and Humanoid:GetState() == Enum.HumanoidStateType.Climbing
	end,
	-- true keeps the trigger bot from pressing: you are clicking yourself, the menu is open, or the window is not in front
	UseItemInput = function()
		return not Focused
			or Base.Window.Visible
			or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
	end,
}

local Wrapped = setmetatable({}, { __mode = "k" })

local function Wrap(Model)
	local Character = Wrapped[Model]
	if Character then
		return Character
	end

	Character = setmetatable({
		Instance = Model,
		EquippedItem = Weapon,
		Actions = Actions,
		Health = {
			Max = 100,
			Get = function(self)
				local Humanoid = Model:FindFirstChildOfClass("Humanoid")
				if not Humanoid then
					return 0
				end
				self.Max = Humanoid.MaxHealth
				return Humanoid.Health
			end,
		},
	}, {
		__index = function(_, Key)
			local Read = Readers[Key]
			return if Read then Read(Model) else nil
		end,
	})
	Wrapped[Model] = Character

	return Character
end

-- The camera's angles as AR2 keeps them. Roblox's camera script starts from where the camera looks each frame, so
-- turning it before that step turns the view for good, as the mouse does.
local Angles = setmetatable({}, {
	__index = function(_, Key)
		local Pitch, Yaw = workspace.CurrentCamera.CFrame:ToOrientation()
		return if Key == "Pitch" then Pitch elseif Key == "Yaw" then Yaw else nil
	end,
	__newindex = function(_, Key, Value)
		local Camera = workspace.CurrentCamera
		local Pitch, Yaw = Camera.CFrame:ToOrientation()
		if Key == "Pitch" then
			Pitch = Value
		else
			Yaw = Value
		end
		Camera.CFrame = CFrame.new(Camera.CFrame.Position) * CFrame.fromOrientation(Pitch, Yaw, 0)
	end,
})

local Camera = setmetatable({ Enabled = true, FirstPerson = false, Angles = Angles, Step = Nothing }, {
	__index = function(_, Key)
		return if Key == "Instance" then workspace.CurrentCamera else nil
	end,
})

-- the messages features listen to: found by name, never sent
local Messages = {}
for _, Name in
	{
		"Load Character",
		"Prompt Invite To Squad",
		"Replication Update",
		"Replicate Shot",
		"Inspect Watch Changed",
		"Killed By Player",
		"Animator Action Run",
	}
do
	Messages[Name] = function() end
end

local Modules = {
	["Classes/Players"] = Module({
		get = function()
			local Model = LocalPlayer.Character
			local Humanoid = Model and Model:FindFirstChildOfClass("Humanoid")
			return { Character = if Humanoid and Humanoid.Health > 0 then Wrap(Model) else nil }
		end,
	}),
	["Libraries/Cameras"] = Module({
		GetCamera = function(_, Name)
			return if Name == "Character" then Camera else nil
		end,
		GetCurrent = function()
			return Camera
		end,
	}),
	["Libraries/Bullets"] = Module({ LocalHit = Silent }),
	["Libraries/Network"] = Module({
		Add = function(_, Name, Handler)
			Messages[Name] = Handler
		end,
	}),
	["Libraries/ServerNames"] = Module({
		ForJob = function(_, Job)
			return Job
		end,
		ShortId = function(_, Job)
			return Job
		end,
	}),
	["Interface/PlayerList"] = Module({
		IsSquadCharacter = function(_, Model)
			local Player = Players:GetPlayerFromCharacter(Model)
			return Player ~= nil and LocalPlayer.Team ~= nil and Player.Team == LocalPlayer.Team
		end,
	}),
	["Interface/Inspect"] = Module({
		GetKnownName = function(_, Model)
			return Model.Name
		end,
	}),
	["Interface/Vehicle"] = Module({
		GetDisplayName = function(_, Model)
			return Model.Name
		end,
	}),
	["Configs/Globals"] = {},
	["Configs/ItemData"] = {},
	["Configs/Staff"] = Nothing,
}

return {
	Folders = Folders,
	require = function(Bin, Name)
		local Path = `{Bin}/{Name}`
		if Modules[Path] == nil then
			Modules[Path] = Module()
		end
		return Modules[Path]
	end,
}
