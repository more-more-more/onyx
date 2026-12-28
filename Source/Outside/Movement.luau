local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Base = require("@core/Base")
local Tracker = require("@core/Tracker")
local Game = require("@game/Game")
local States = Base.Flags

local LocalPlayer = Players.LocalPlayer

-- The Movement tab for a plain Roblox character. AR2 moves its character with code of its own, so the versions in
-- Tabs/Movement cannot run anywhere else.
return function()
	local AirJumpEvery = 0.2
	local WallReach = 2.5 -- studs in front of you within which Spider takes hold
	local LockedZoom = 8 -- studs the camera is kept back by Third Person Lock

	local Flying = nil -- the humanoid that was put in platform stand
	local Spinning = nil -- the humanoid that no longer turns itself
	local Held = nil -- the root part Free Cam anchored
	local Zoom = nil -- the least zoom distance the game had
	local JumpedAt = 0

	local WallParams = RaycastParams.new()
	WallParams.FilterType = Enum.RaycastFilterType.Exclude
	WallParams.RespectCanCollide = true

	local function StopFly()
		if Flying then
			Flying.PlatformStand = false
			Flying = nil
		end
	end

	local function StopSpin()
		if Spinning then
			Spinning.AutoRotate = true
			Spinning = nil
		end
	end

	local function Unhold()
		if Held then
			Held.Anchored = false
			Held = nil
		end
	end

	local function Axis(Positive, Negative)
		return (if UserInputService:IsKeyDown(Positive) then 1 else 0)
			- (if UserInputService:IsKeyDown(Negative) then 1 else 0)
	end

	local function Fly(Humanoid, Root, Delta)
		if Flying ~= Humanoid then
			StopFly()
			Flying = Humanoid
			Humanoid.PlatformStand = true
		end

		local View = workspace.CurrentCamera.CFrame
		local Move = Vector3.zero
		if not UserInputService:GetFocusedTextBox() then
			Move = View.LookVector * Axis(Enum.KeyCode.W, Enum.KeyCode.S)
				+ View.RightVector * Axis(Enum.KeyCode.D, Enum.KeyCode.A)
				+ Vector3.yAxis * Axis(Enum.KeyCode.Space, Enum.KeyCode.LeftControl)
		end
		if Move.Magnitude > 0 then
			Move = Move.Unit * States["Misc/Fly/Speed"].Value
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
				Move *= States["Misc/Fly/Boost"].Value
			end
		end

		-- the step about to run pulls you down by this much
		Root.AssemblyLinearVelocity = Move + Vector3.yAxis * workspace.Gravity * Delta
		Root.AssemblyAngularVelocity = Vector3.zero

		local _, Yaw = View:ToOrientation()
		Root.CFrame = CFrame.new(Root.Position) * CFrame.fromOrientation(0, Yaw, 0)
	end

	local function Climb(Humanoid, Root, Character)
		if Humanoid.MoveDirection.Magnitude < 0.1 then
			return
		end

		WallParams.FilterDescendantsInstances = { Character }
		if workspace:Raycast(Root.Position, Humanoid.MoveDirection.Unit * WallReach, WallParams) then
			local Velocity = Root.AssemblyLinearVelocity
			Root.AssemblyLinearVelocity = Vector3.new(Velocity.X, States["Misc/Spider/Speed"].Value, Velocity.Z)
		end
	end

	local function KeepBack()
		if States["Misc/ThirdPerson"].Value then
			Zoom = Zoom or LocalPlayer.CameraMinZoomDistance
			if LocalPlayer.CameraMinZoomDistance < LockedZoom then
				LocalPlayer.CameraMinZoomDistance = LockedZoom
			end
		elseif Zoom then
			LocalPlayer.CameraMinZoomDistance = Zoom
			Zoom = nil
		end
	end

	local function Step(_, Delta)
		KeepBack()

		local Character = LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
		local Root = Character and Character:FindFirstChild("HumanoidRootPart")

		if not Humanoid or not Root or Humanoid.Health <= 0 then
			StopFly()
			StopSpin()
			Unhold()
			return
		end

		-- the keys that move Free Cam would walk you as well
		if Game.FreeCamActive then
			if not Held and not Root.Anchored then
				Held = Root
				Root.Anchored = true
			end
			return
		end
		Unhold()

		if States["Misc/Fly/Enabled"].Value and not Humanoid.Sit then
			Fly(Humanoid, Root, Delta)
			return
		end
		StopFly()

		if States["Misc/Spider/Enabled"].Value then
			Climb(Humanoid, Root, Character)
		end

		if
			States["Misc/Actions/BunnyHop"].Value
			and Humanoid.FloorMaterial ~= Enum.Material.Air
			and UserInputService:IsKeyDown(Enum.KeyCode.Space)
			and not UserInputService:GetFocusedTextBox()
		then
			Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end

		if States["Misc/Spin/Enabled"].Value then
			if Spinning ~= Humanoid then
				StopSpin()
				Spinning = Humanoid
				Humanoid.AutoRotate = false
			end
			Root.CFrame *= CFrame.Angles(0, math.rad(States["Misc/Spin/Speed"].Value) * Delta, 0)
		else
			StopSpin()
		end
	end

	Tracker.Connection(RunService.Stepped:Connect(Step))

	Tracker.Connection(UserInputService.JumpRequest:Connect(function()
		local Character = LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		if
			Humanoid
			and States["Misc/Actions/AirJump"].Value
			and not Flying
			and Humanoid:GetState() == Enum.HumanoidStateType.Freefall
			and os.clock() - JumpedAt > AirJumpEvery
		then
			JumpedAt = os.clock()
			Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end))

	Game.Flying = function()
		return Flying ~= nil
	end

	Base.OnCleanup(function()
		Game.Flying = nil
		StopFly()
		StopSpin()
		Unhold()
		if Zoom then
			LocalPlayer.CameraMinZoomDistance = Zoom
			Zoom = nil
		end
	end)
end
