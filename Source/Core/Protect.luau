--[[
	Passive, external-only hardening. No kernel hooks, no client memory writes — Byfron reads the client from
	outside, so this only cleans what *our own* process leaves lying around for anything watching usermode:
	the global table, our thread's identity, and reference equality on the instances we hold.

	Runs once, as early as Base loads. Nothing here is a toggle: it is cheap, has no gameplay effect, and turning
	it off would only make the script easier to fingerprint.
]]

local Support = require("@core/Support")

local Protect = {}

-- cloneref gives back a different reference to the same instance: table.find/rawequal against a stored LocalPlayer
-- or Camera reference no longer matches ours. Falls back to the plain instance where the executor lacks cloneref.
function Protect.Ref<T>(Instance: T): T
	if typeof(cloneref) == "function" then
		local Ok, Cloned = pcall(cloneref, Instance :: any)
		if Ok then
			return Cloned
		end
	end
	return Instance
end

-- getgenv() is the first place a scanner looks for a loader's leftovers. Anything Onyx puts there (its folder guard,
-- icon cache, Support probes) is removed once Base has read it, so enumerating the global table afterward finds
-- nothing with our name on it.
local function ScrubGenv()
	if typeof(getgenv) ~= "function" then
		return
	end

	local Ok, Env = pcall(getgenv)
	if not Ok or typeof(Env) ~= "table" then
		return
	end

	for Key in Env do
		if typeof(Key) == "string" and string.find(string.lower(Key), "onyx", 1, true) then
			Env[Key] = nil
		end
	end
end

-- a script run from the executor's console usually sits at a thread identity (8, or whatever the executor uses for
-- its own console) that no ordinary LocalScript ever has. Dropping to identity 2 for the rest of this thread's life
-- makes getthreadidentity() in any code that checks it read the same as a game LocalScript. Restored on unload is
-- pointless (the thread is gone with the script), so this is one-way.
local function LowerIdentity()
	if typeof(setthreadidentity) ~= "function" or typeof(getthreadidentity) ~= "function" then
		return
	end

	local Ok, Current = pcall(getthreadidentity)
	if Ok and Current and Current > 2 then
		pcall(setthreadidentity, 2)
	end
end

-- print/warn land in the dev console and, on some executors, a log file an anti-cheat's own scanner can read after
-- the fact. Debug builds (Test/FullTest) keep them so the Pipeline test output still shows; a Release build only
-- speaks through the menu's own Notify.
function Protect.Quiet(): (typeof(print), typeof(warn))
	if _P.cfg == "Test" or _P.cfg == "FullTest" then
		return print, warn
	end
	return function() end, function() end
end

function Protect.Init()
	pcall(LowerIdentity)
	pcall(ScrubGenv)
end

Protect.Init()

return Protect
