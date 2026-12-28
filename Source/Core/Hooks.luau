local Base = require("@core/Base")
local Support = require("@core/Support")
local Hooks = { Live = {} }
Hooks.__index = Hooks

function Hooks.new(Target, Hook)
	assert(typeof(Target) == "function", "function_to_hook must be a function.")
	assert(typeof(Hook) == "function", "hook must be a function.")

	local self = setmetatable({
		Function = Target,
		Hook = Hook,
		Reference = nil,
	}, Hooks)

	-- without hookfunction nothing is replaced, and the game's function is the only one there is
	if not Support.Hooks then
		self.Reference = Target
		return self
	end

	self:Enable()
	return self
end

function Hooks:IsActive()
	return Hooks.Live[self.Function] == self
end

function Hooks:Enable()
	if self:IsActive() or not Support.Hooks then
		return
	end

	if typeof(isfunctionhooked) == "function" and isfunctionhooked(self.Function) then
		restorefunction(self.Function)
	end

	self.Reference = hookfunction(self.Function, self.Hook)
	Hooks.Live[self.Function] = self
end

function Hooks:Disable()
	if not self:IsActive() then
		return
	end

	Hooks.Live[self.Function] = nil

	if typeof(restorefunction) == "function" then
		restorefunction(self.Function)
	else
		hookfunction(self.Function, self.Reference)
	end
end

function Hooks.Cleanup()
	local Active = {}
	for _, Hook in pairs(Hooks.Live) do
		table.insert(Active, Hook)
	end

	local Restored, Failed = 0, {}
	for _, Hook in ipairs(Active) do
		local Ok, Problem = pcall(Hook.Disable, Hook)
		if Ok then
			Restored += 1
		else
			table.insert(Failed, string.format("%s: %s", tostring(Hook.Function), tostring(Problem)))
		end
	end

	if #Failed > 0 then
		warn(string.format("Hooks.Cleanup: %d hook(s) failed to restore:\n%s", #Failed, table.concat(Failed, "\n")))
	end

	return Restored, Failed
end

-- finds the index of an upvalue that is a function with the given name
function Hooks.FetchUpvalue(Function, Name)
	if not Support.Upvalues then
		return nil
	end

	for Index, Value in debug.getupvalues(Function) do
		if typeof(Value) == "function" and debug.getinfo(Value).name == Name then
			return Index
		end
	end

	return nil
end

Base.OnCleanup(function()
	Hooks.Cleanup()
end)

return Hooks
