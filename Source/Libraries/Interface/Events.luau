-- Change listeners and flags

local function Fire(Callback, ...)
	if Callback then
		task.spawn(Callback, ...)
	end
end

-- Change listeners (Element:OnChanged). Every value element keeps a list; changed() runs the
-- Callback and each listener with the same arguments, so listeners sit alongside the Callback.
local function CurrentArgs(Object)
	if Object.Swatch then
		return Object.Value, Object.Alpha
	end
	if Object.Chip ~= nil then
		return Object.Key, Object.Mode
	end
	return Object.Value
end

local function DropListener(Conn)
	if not Conn.Connected then
		return
	end
	Conn.Connected = false
	local List = Conn.List
	local At = List and table.find(List, Conn)
	if At then
		table.remove(List, At)
	end
end

local function NewListener(List, Handler, FireNow)
	local Conn = { Fn = Handler, Connected = true, List = List, FireNow = FireNow == true, Disconnect = DropListener }
	table.insert(List, Conn)
	return Conn
end

local function AddListeners(Object)
	Object.Listeners = {}
	function Object:OnChanged(Handler, FireNow)
		local Conn = NewListener(Object.Listeners, Handler, FireNow)
		if FireNow then
			Fire(Handler, CurrentArgs(Object))
		end
		return Conn
	end
end

local function Changed(Object, ...)
	Fire(Object.Callback, ...)
	-- Cloned: a listener that disconnects itself shouldn't skip the next one. Inner controls that are never
	-- registered (the colour picker's Animations dropdown) have no listeners.
	if not Object.Listeners then
		return
	end
	for _, Conn in table.clone(Object.Listeners) do
		Fire(Conn.Fn, ...)
	end
end

-- Hands listeners queued by Window:OnFlag to an element that has just taken their flag.
local function ClaimFlag(Menu, Flag, Object)
	local Queued = Menu.PendingFlags and Menu.PendingFlags[Flag]
	if not Queued then
		return
	end
	Menu.PendingFlags[Flag] = nil
	for _, Conn in Queued do
		if Conn.Connected then
			Conn.List = Object.Listeners
			table.insert(Object.Listeners, Conn)
			if Conn.FireNow then
				Fire(Conn.Fn, CurrentArgs(Object))
			end
		end
	end
end

return {
	Fire = Fire,
	NewListener = NewListener,
	AddListeners = AddListeners,
	Changed = Changed,
	ClaimFlag = ClaimFlag,
}
