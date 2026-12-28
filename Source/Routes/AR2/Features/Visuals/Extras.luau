local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Base = require("@core/Base")
local States = Base.Flags

return function()
	local Step = "AR2Script Aspect Ratio"

	-- after the game's camera step, which rewrites the CFrame every frame, so nothing has to be restored
	RunService:BindToRenderStep(Step, Enum.RenderPriority.Last.Value + 1, function()
		local Camera = workspace.CurrentCamera
		if not Camera or not States["Extras/Aspect/Enabled"].Value then
			return
		end

		local Width = States["Extras/Aspect/Width"].Value / 100
		local Height = States["Extras/Aspect/Height"].Value / 100
		Camera.CFrame *= CFrame.new(0, 0, 0, Width, 0, 0, 0, Height, 0, 0, 0, 1)
	end)

	local function Announce(Player, Verb)
		if States["Extras/JoinLeave"].Value then
			Base.Notify(`{Player.Name} {Verb}`, "info")
		end
	end

	local Joined = Players.PlayerAdded:Connect(function(Player)
		Announce(Player, "joined")
	end)
	local Left = Players.PlayerRemoving:Connect(function(Player)
		Announce(Player, "left")
	end)

	Base.OnCleanup(function()
		RunService:UnbindFromRenderStep(Step)
		Joined:Disconnect()
		Left:Disconnect()
	end)
end
