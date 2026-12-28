local Base = require("@core/Base")
local Support = require("@core/Support")
local Modules = require("@game/Modules")
local Game = require("@game/Game")
local LoadHooks = require("@game/Hooks")
local Window = Base.Window

-- only the full test has this: what works in other games, with versions of its own for some of it
local Outside = Game.Missing and Modules.Outside

-- the plain test build shows only these in other games
local Standalone = { AimAssist = true, Extras = true, Settings = true }

local function ShowsTab(Tab): boolean
	return not Game.Missing or Outside ~= nil or Standalone[Tab.Name] == true
end

local function Runs(Tab, Feature): boolean
	if Outside then
		return Outside.Works.Features[`{Tab.Name}/{Feature.Name}`] == true
	end
	return ShowsTab(Tab)
end

return function(self)
	for _, Category in Modules.Categories do
		local Titled = false

		for _, Tab in Category.Tabs do
			if not ShowsTab(Tab) then
				continue
			end
			if not Titled then
				Titled = true
				Window:Category(Category.Title)
			end

			-- one tab that fails must not take the Settings tab, Unload and every feature with it
			local Ok, Error = pcall(Tab.Menu, self)
			if not Ok then
				warn(`[Onyx] menu {Tab.Name}: {Error}`)
				Base.Notify("Part of the menu failed to load, see the console (F9).", "info")
			end
		end
	end

	if Outside then
		Outside.Works.LockRest()
	end

	-- what was left out of the menu because this executor cannot run it goes, and is said once
	Window:Prune()

	local Lacking = {}
	for _, Entry in
		{
			{ "Hooks", "hookfunction" },
			{ "Upvalues", "debug upvalue functions" },
			{ "Readonly", "setreadonly" },
			{ "Modules", "getloadedmodules" },
			{ "Draws", "drawing functions" },
		}
	do
		if not Support[Entry[1]] then
			table.insert(Lacking, Entry[2])
		end
	end
	if #Lacking > 0 then
		Base.Notify({
			Text = `Some options are hidden, your executor has no {table.concat(Lacking, ", ")}`,
			Icon = "info",
			Duration = 10,
		})
	end

	-- the rest loads without a part that fails (after a game update, say), and you are told that something is missing
	local function Start(Name, Load)
		local Thread = task.spawn(function()
			local Ok, Error = xpcall(Load, debug.traceback, self)
			if Ok and (_P.cfg == "Test" or _P.cfg == "FullTest") then
				print(`[Onyx test] loaded {Name}`)
			end
			if not Ok then
				warn(`[Onyx] {Name}: {Error}`)
				Base.Notify("Part of the script failed to load, see the console (F9).", "info")
			end
		end)

		Base.OnCleanup(function()
			-- cancelling one that has finished or failed is nothing to report
			pcall(task.cancel, Thread)
		end)
	end

	-- stand-in modules outside AR2 have nothing to hook
	if not Game.Missing then
		Start("hooks", LoadHooks)
	end

	for _, Category in Modules.Categories do
		for _, Tab in Category.Tabs do
			for _, Feature in Tab.Features do
				if Runs(Tab, Feature) then
					Start(`{Tab.Name}/{Feature.Name}`, Feature.Load)
				end
			end
		end
	end

	if Outside then
		for _, Feature in Outside.Features do
			Start(`Outside/{Feature.Name}`, Feature.Load)
		end
	end
end
