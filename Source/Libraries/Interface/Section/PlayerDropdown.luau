local Players = game:GetService("Players")

local Controls = require("@libraries/Interface/Controls")

local Section = Controls.Section

-- A dropdown of the players in the server that keeps itself up to date. Values are player names,
-- so they save in configs; :GetPlayer() turns the choice back into a Player.
function Section:PlayerDropdown(Options)
	local Menu = self.Window
	local LocalPlayer = Players.LocalPlayer
	local function Names(Leaving)
		local List = {}
		for _, Player in Players:GetPlayers() do
			if Player ~= Leaving and not (Options.ExcludeSelf and Player == LocalPlayer) then
				table.insert(List, Player.Name)
			end
		end
		table.sort(List, function(A, B)
			return string.lower(A) < string.lower(B)
		end)
		return List
	end

	local Settings = table.clone(Options)
	Settings.Options = Names()
	Settings.Empty = Options.Empty or "No players"
	-- These are applied once, to the player dropdown itself.
	Settings.DependsOn, Settings.Tooltip = nil, nil
	local Dropdown = self:Dropdown(Settings)

	local function Update(Leaving)
		local List = Names(Leaving)
		Dropdown:SetOptions(List)
		-- Someone who left is dropped from the selection.
		if Dropdown.Multi then
			local Kept, Changed = {}, false
			for Name in Dropdown.Value do
				if table.find(List, Name) then
					table.insert(Kept, Name)
				else
					Changed = true
				end
			end
			if Changed then
				Dropdown:Set(Kept)
			end
		elseif Dropdown.Value ~= nil and Leaving and Dropdown.Value == Leaving.Name then
			Dropdown:Set(nil)
		end
	end
	table.insert(
		Menu.Connections,
		Players.PlayerAdded:Connect(function()
			Update()
		end)
	)
	table.insert(
		Menu.Connections,
		Players.PlayerRemoving:Connect(function(Player)
			Update(Player)
		end)
	)

	local function PlayerNamed(Name)
		for _, Player in Players:GetPlayers() do
			if Player.Name == Name then
				return Player
			end
		end
		return nil
	end

	function Dropdown:GetPlayer()
		if Dropdown.Multi then
			local Everyone = {}
			for Name in Dropdown.Value do
				local Player = PlayerNamed(Name)
				if Player then
					table.insert(Everyone, Player)
				end
			end
			return Everyone
		end
		return Dropdown.Value and PlayerNamed(Dropdown.Value) or nil
	end
	return Dropdown
end

return nil
