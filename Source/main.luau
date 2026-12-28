local Players = game:GetService("Players")
local Warning = require("@core/Warning")

-- Load requires the route only when called: requiring it builds the menu, so nothing of it exists until the warning is
-- accepted
local Routes = {
	{
		Name = "Apocalypse Rising 2",
		Load = function()
			return require("@game/Load")
		end,
		UniverseId = 358276974,
	},
}

for _, Route in Routes do
	if _P.cfg == "Test" or _P.cfg == "FullTest" or (Route.UniverseId and Route.UniverseId == game.GameId) then
		-- nothing loads until the character is in the world for the first time, past the game's menus
		Warning.WaitForCharacter()

		-- answered Continue with "Remember my answer" ticked before: not asked again. Only that answer is kept, a
		-- remembered Cancel would be a script that never loads
		local Remembered = "Onyx/accepted.txt"

		if not (typeof(isfile) == "function" and isfile(Remembered)) then
			local Accepted, Remember = Warning.Ask({
				Title = "Onyx is detected",
				Text = `{Route.Name}'s anti-cheat can detect this script, and using it can get this account banned. Use an account you are willing to lose.\n\nPress Continue to load it, or Cancel to stop now. Nothing has been changed in the game yet.`,
				Confirm = "Continue",
				Cancel = "Cancel",
				Delay = 3,
				Remember = true,
			})

			if not Accepted then
				return
			end

			if Remember then
				pcall(function()
					if not isfolder("Onyx") then
						makefolder("Onyx")
					end
					writefile(Remembered, "Continue")
				end)
			end
		end

		local Loaded = Route.Load()(Route)

		return Loaded
	end
end

Players.LocalPlayer:Kick("Onyx does not support this game.")
