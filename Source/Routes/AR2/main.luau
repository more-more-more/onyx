local Base = require("@core/Base")
local Support = require("@core/Support")
local Modules = require("./Modules")
local Game = require("./Game")
local LoadHooks = require("./Hooks")
local Window = Base.Window

-- what the sidebar calls each folder of Interface
local Titles = { Combat = "Combat", Visuals = "Visuals", Misc = "Miscellaneous" }

-- what works without AR2's own modules: outside AR2 the Test build shows and starts only this
local Standalone = { ["Combat/AimAssist"] = true, ["Visuals/Extras"] = true }

local function Usable(Module): boolean
	return not Game.Missing or Standalone[`{Module.Category}/{Module.Name}`] == true
end

return function(self)
	local Category

	for _, Module in Modules.Interface do
		if not Usable(Module) then
			continue
		end
		if Module.Category ~= Category then
			Category = Module.Category
			Window:Category(Titles[Category] or Category)
		end
		-- one menu part that fails must not take the Settings tab, Unload and every feature with it
		local Ok, Error = pcall(Module.Load, self)
		if not Ok then
			warn(`[Onyx] menu {Module.Category}/{Module.Name}: {Error}`)
			Base.Notify("Part of the menu failed to load, see the console (F9).", "info")
		end
	end

	Base.AddSettings()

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
			if Ok and _P.cfg == "Test" then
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

	for _, Module in Modules.Features do
		if Usable(Module) then
			Start(`{Module.Category}/{Module.Name}`, Module.Load)
		end
	end
end
