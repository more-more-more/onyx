local Support = require("@core/Support")

if Support.Files and not isfolder("Onyx") then
	makefolder("Onyx")
end

local Icons = {}

-- an executor that cannot load pictures of our own does without them
if Support.Assets then
	for Name, Bytes in __ICONS__ do
		local Path = `Onyx/{Name}.png`
		writefile(Path, Bytes)
		Icons[Name] = getcustomasset(Path)
	end
end

local Interface = require("@libraries/Interface/Library")

-- the version is typed in when a Beta or Release is built (Pipeline/Build.luau), other builds carry none
local Version = _P.vers
if Version == nil or Version == "" or Version == "v0.0.0" then
	Version = "local build"
end

if Support.Files and not isfolder("Onyx/Configs") then
	makefolder("Onyx/Configs")
end

local Window = Interface.new({
	Title = "Onyx",
	Folder = "Onyx",
	ConfigFolder = "Onyx/Configs",
	Script = "Onyx",
	Build = `{_P.cfg} {Version}`,
	Version = `{Version} ({_P.cfg}), built {_P.genDate}`,
	Theme = "Onyx",
	Logo = Icons.logo,
	TintLogo = true,
	Supports = Support, -- what an element's Needs is checked against
})

local Cleanups = {}

local Destroy = Window.Destroy
function Window:Destroy()
	-- each cleanup on a thread of its own: some call into the game, which can leave a thread with the game's lower
	-- permissions, and the interface cannot be destroyed from one of those
	for _, Cleanup in Cleanups do
		task.spawn(function()
			local Ok, Error = pcall(Cleanup)
			if not Ok then
				warn("[Onyx] unload:", Error)
			end
		end)
	end
	table.clear(Cleanups)
	Destroy(self)
end

local Base = {
	Flags = Window.Flags,
	Interface = Interface,
	Window = Window,
	Icons = Icons,

	OnCleanup = function(Callback)
		table.insert(Cleanups, Callback)
	end,
}

-- Notifications are drawn from a thread of our own. A thread that has run some of the game's code can come back with
-- the game's lower permissions, and those cannot make the notification's interface objects.
do
	local Pending = {}
	local Woken = false
	local Notifier = coroutine.create(function()
		while true do
			Woken = false
			local Entry = table.remove(Pending, 1)

			if Entry then
				pcall(Window.Notify, Window, Entry)
			else
				coroutine.yield()
			end
		end
	end)

	-- Text, or the full options table Window:Notify takes
	function Base.Notify(Text, Icon)
		table.insert(Pending, if type(Text) == "table" then Text else { Text = Text, Icon = Icon or "check" })

		-- woken once until it runs: waking a thread that is already queued is an error, and it empties the queue
		if not Woken and coroutine.status(Notifier) == "suspended" then
			Woken = true
			task.defer(Notifier)
		end
	end
end

-- Unloading is asked for from threads that may have run the game's code (see above), so it runs on one made here
do
	local Unloader = coroutine.create(function()
		Window:Destroy()
	end)
	local Asked = false

	-- deferred, so the thread that asked is not running any more when the cleanups stop it
	function Base.Unload()
		if not Asked then
			Asked = true
			task.defer(Unloader)
		end
	end
end

function Base.AddSettings()
	Window:Category("Miscellaneous")
	local Tab = Window:Tab({ Name = "Settings", Icon = "gear" })
	Window:BuildSettings(Tab)

	local Section = Tab:Section({ Name = "Script", Icon = "gear", Side = 1 })
	Section:Button({ Name = "Unload", Confirm = true, Callback = Base.Unload })
end

return Base
