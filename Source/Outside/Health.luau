local Base = require("@core/Base")
local Game = require("@game/Game")

-- AR2 has to work other players' health out from the damage you do. Everywhere else the Humanoid has it
return function()
	Game.EstimateHealth = function(Player)
		local Humanoid = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
		if not Humanoid or Humanoid.MaxHealth <= 0 then
			return nil
		end
		return math.clamp(Humanoid.Health / Humanoid.MaxHealth, 0, 1)
	end

	Base.OnCleanup(function()
		Game.EstimateHealth = nil
	end)
end
