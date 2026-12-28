local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Base = require("@core/Base")
local Game = require("@routes/AR2/Game")
local Targeting = require("@core/Targeting")
local Motion = require("@core/Motion")
local Ballistics = require("@core/Ballistics")
local States = Base.Flags

return function()
	if typeof(mousemoverel) ~= "function" then
		Base.Notify("Aimbot needs mousemoverel, which your executor does not have.", "info")
		return
	end

	local Step = "Stratos Aim"
	local Locked = nil
	local Focused = true
	local Rest = Vector2.zero -- sub-pixel movement carried to the next frame
	local Warned = false

	local Circle = nil
	if typeof(Drawing) == "table" then
		Circle = Drawing.new("Circle")
		Circle.Thickness = 1
		Circle.NumSides = 64
		Circle.Filled = false
		Circle.Color = Color3.fromRGB(255, 255, 255)
		Circle.Visible = false
	end

	local function Pick()
		local Filters = { Targeting.Allowed }
		if States["Aim/Squad"].Value then
			table.insert(Filters, Game.Checks["Team Check"])
		end
		if States["Aim/Visible"].Value then
			table.insert(Filters, Game.Checks["Visible Only"])
		end

		local Options = {
			Radius = States["Aim/Distance"].Value,
			FOV = States["Aim/FOV"].Value,
			Filters = Filters,
			Mode = "Mouse",
			Parts = if States["Aim/Head"].Value then { "Head" } else { "UpperTorso", "Torso" },
		}

		-- stay on the current target while it still passes every check
		if Locked then
			local Only = table.clone(Options)
			Only.Filters = table.clone(Filters)
			table.insert(Only.Filters, 1, function(_, Character)
				return Character == Locked
			end)

			local Character, Part = Targeting.GetClosest(Only)
			if Character then
				return Character, Part
			end
		end

		return Targeting.GetClosest(Options)
	end

	local function AimPoint(Character, Part)
		local Root = Character:FindFirstChild("HumanoidRootPart")
		if not Root or Game.Missing or not States["Aim/Prediction"].Value then
			return Part.Position
		end

		Motion.Record(Character, Root.Position)

		local Current = Game.Classes.Players.get()
		local Gun = Game.ActiveGun(Current and Current.Character)
		if not Gun or not Gun.FireConfig then
			return Part.Position
		end

		local Velocity = Motion.GetVelocity(Character)
		local Flat = Vector3.new(Velocity.X, 0, Velocity.Z)
		local _, _, Point = Ballistics.Solve(
			workspace.CurrentCamera.CFrame.Position,
			Part.Position,
			function(Time)
				return Flat * Time
			end,
			Game.MuzzleSpeed(Gun),
			Vector3.new(0, Game.Configs.Globals.ProjectileGravity, 0)
		)

		return Point or Part.Position
	end

	local function Update(Delta)
		local Camera = workspace.CurrentCamera
		local Mouse = UserInputService:GetMouseLocation()
		local Enabled = States["Aim/Enabled"].Value

		if Circle then
			Circle.Visible = Enabled and States["Aim/ShowFOV"].Value
			Circle.Position = Mouse
			Circle.Radius = States["Aim/FOV"].Value
		end

		if not Enabled or not Camera or not Focused or UserInputService:GetFocusedTextBox()
			or not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
		then
			Locked, Rest = nil, Vector2.zero
			return
		end

		local Character, Part = Pick()
		Locked = Character
		if not Character or not Part then
			Rest = Vector2.zero
			return
		end

		local Screen, OnScreen = Camera:WorldToViewportPoint(AimPoint(Character, Part))
		if not OnScreen then
			return
		end

		local Alpha = 1 - math.exp(-States["Aim/Speed"].Value * Delta)
		local Move = (Vector2.new(Screen.X, Screen.Y) - Mouse) * Alpha + Rest
		if Move.X ~= Move.X or Move.Y ~= Move.Y then
			return
		end

		local X, Y = math.round(Move.X), math.round(Move.Y)
		Rest = Move - Vector2.new(X, Y)
		if X ~= 0 or Y ~= 0 then
			mousemoverel(X, Y)
		end
	end

	RunService:BindToRenderStep(Step, Enum.RenderPriority.Camera.Value + 1, function(Delta)
		local Ok, Error = pcall(Update, Delta)
		if not Ok and not Warned then
			Warned = true
			warn(`[Stratos] aimbot: {Error}`)
		end
	end)

	local Gained = UserInputService.WindowFocused:Connect(function()
		Focused = true
	end)
	local Lost = UserInputService.WindowFocusReleased:Connect(function()
		Focused = false
	end)

	Base.OnCleanup(function()
		RunService:UnbindFromRenderStep(Step)
		Gained:Disconnect()
		Lost:Disconnect()
		if Circle then
			Circle:Remove()
		end
	end)
end
