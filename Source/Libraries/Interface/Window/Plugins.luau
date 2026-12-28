local HttpService = game:GetService("HttpService")

local State = require("@libraries/Interface/State")
local Render = require("@libraries/Interface/Render")
local Controls = require("@libraries/Interface/Controls")
local OptionsModule = require("@libraries/Interface/Section/Options")
local Configs = require("@libraries/Interface/Window/Configs")

local Forget = Render.Forget
local Window = Controls.Window
local SetItemShown = OptionsModule.SetItemShown
local EnsureFolder, EncodeValue, DecodeInto = Configs.EnsureFolder, Configs.EncodeValue, Configs.DecodeInto

State.PluginFolder = "Blossom/Plugins"
local PLUGIN_CATEGORY = "Plugins"
-- The names of plugins the user turned off, saved so they stay off.
local PluginStore = { Path = "Blossom/plugins.json", Memory = {} }

function PluginStore.read()
	if typeof(readfile) == "function" and typeof(isfile) == "function" then
		if not isfile(PluginStore.Path) then
			return {}
		end
		local Ok, Data = pcall(function()
			return HttpService:JSONDecode(readfile(PluginStore.Path))
		end)
		local Off = {}
		if Ok and type(Data) == "table" and type(Data.Disabled) == "table" then
			for _, Name in Data.Disabled do
				if type(Name) == "string" then
					Off[Name] = true
				end
			end
		end
		return Off
	end
	return table.clone(PluginStore.Memory)
end

function PluginStore.write(Off)
	if typeof(writefile) ~= "function" then
		PluginStore.Memory = table.clone(Off)
		return
	end
	local List = {}
	for Name in Off do
		table.insert(List, Name)
	end
	table.sort(List)
	EnsureFolder(State.DataFolder)
	writefile(PluginStore.Path, HttpService:JSONEncode({ Disabled = List }))
end

-- What Plugin.Window offers: enough to talk to the rest of the menu, but not to build tabs.
local PluginWindowMethods = {
	Notify = true,
	Dialog = true,
	GetFlag = true,
	OnFlag = true,
	SelectTab = true,
	SetVisible = true,
	SaveConfig = true,
	LoadConfig = true,
	ListConfigs = true,
}

local function PluginNameOf(Path)
	return string.match(Path, "([^/\\]+)%.luau?$")
end

-- Finds plugins: those passed to Blossom.new({ Plugins = { Name = function(Plugin) end } }), then
-- the files in the Plugins folder. Keeps the entries of plugins already known.
function Window:_ScanPlugins()
	local Found, Seen = {}, {}
	local function Add(Name, Fields)
		if Seen[Name] then
			return
		end
		Seen[Name] = true
		local Plugin = self.PluginByName[Name] or { Name = Name, Loaded = false, Cleanup = {} }
		Plugin.Source, Plugin.Path = Fields.Source, Fields.Path
		self.PluginByName[Name] = Plugin
		table.insert(Found, Plugin)
	end
	for Name, Source in self.PluginSources do
		if type(Name) == "string" then
			Add(Name, { Source = Source })
		end
	end
	if self.PluginFolderOn and typeof(listfiles) == "function" and typeof(isfolder) == "function" then
		if not isfolder(State.PluginFolder) and typeof(makefolder) == "function" then
			-- Made up front so users can find where scripts go.
			pcall(EnsureFolder, State.PluginFolder)
		end
		local Ok, Paths = pcall(listfiles, State.PluginFolder)
		if Ok and type(Paths) == "table" then
			for _, Path in Paths do
				local Name = PluginNameOf(Path)
				if Name then
					Add(Name, { Path = Path })
				end
			end
		end
	end
	table.sort(Found, function(A, B)
		return string.lower(A.Name) < string.lower(B.Name)
	end)
	-- Plugins whose file is gone are unloaded and forgotten.
	for Name, Plugin in self.PluginByName do
		if not Seen[Name] then
			self:UnloadPlugin(Name)
			self.PluginByName[Name] = nil
		end
	end
	self.Plugins = Found
end

local function RunCleanup(Plugin)
	local Jobs = Plugin.Cleanup
	Plugin.Cleanup = {}
	for Index = #Jobs, 1, -1 do
		local Job = Jobs[Index]
		local Ok, Problem = pcall(function()
			if type(Job) == "function" then
				Job()
			elseif type(Job) == "thread" then
				task.cancel(Job)
			else
				Job:Disconnect()
			end
		end)
		if not Ok then
			warn(("Blossom: plugin %s cleanup failed: %s"):format(Plugin.Name, tostring(Problem)))
		end
	end
end

-- The object a plugin script receives as `...` (or as the argument of a function it returns).
function Window:_PluginContext(Plugin)
	local Menu = self
	local Context = { Name = Plugin.Name, Path = Plugin.Path }
	Context.Window = setmetatable({}, {
		__index = function(_, Key)
			if Key == "Flags" then
				return Menu.Flags
			end
			if PluginWindowMethods[Key] then
				return function(_, ...)
					return Menu[Key](Menu, ...)
				end
			end
			return nil
		end,
		__newindex = function()
			error("Plugin.Window is read-only", 2)
		end,
	})
	-- The plugin's one tab, under the Plugins category. Asking again returns the same tab.
	function Context:Tab(Options)
		if Plugin.Tab then
			warn(("Blossom: plugin %s already has a tab; each plugin gets one"):format(Plugin.Name))
			return Plugin.Tab
		end
		Options = table.clone(Options or {})
		Options.Name = Options.Name or Plugin.Name
		Options.Category = PLUGIN_CATEGORY
		-- Tabs the menu script adds later shouldn't fall into the Plugins category.
		local Last = Menu.LastCategory
		local Tab = Menu:Tab(Options)
		Menu.LastCategory = Last
		Tab.Plugin = Plugin
		Plugin.Tab = Tab
		return Tab
	end
	-- Connections, threads and functions handed over here are undone when the plugin unloads.
	function Context:Connect(Signal, Handler)
		local Connection = Signal:Connect(Handler)
		table.insert(Plugin.Cleanup, Connection)
		return Connection
	end
	function Context:Spawn(Handler, ...)
		local Thread = task.spawn(Handler, ...)
		table.insert(Plugin.Cleanup, Thread)
		return Thread
	end
	function Context:OnUnload(Handler)
		table.insert(Plugin.Cleanup, Handler)
	end
	function Context:IsLoaded()
		return Plugin.Loaded and Plugin.Context == Context
	end
	return Context
end

function Window:_PluginStatus(Plugin)
	local Row = self.PluginRows and self.PluginRows[Plugin.Name]
	if not Row then
		return
	end
	local Text
	if Plugin.Error then
		Text = "Error: " .. Plugin.Error
	elseif Plugin.Loaded then
		Text = Plugin.Tab and ("Loaded, in the %s tab"):format(Plugin.Tab.Name) or "Loaded, no tab"
	else
		Text = "Off"
	end
	Row.Toggle:Set(Plugin.Loaded or (Plugin.Error ~= nil and not self.PluginsOff[Plugin.Name]), true)
	Row.Toggle:SetDescription(Text)
end

-- Runs a plugin. Returns true if it loaded, or false and the error.
function Window:LoadPlugin(Name)
	local Plugin = self.PluginByName[Name]
	if not Plugin then
		return false, "no plugin named " .. tostring(Name)
	end
	if Plugin.Loaded then
		return true
	end
	local Chunk, Problem = nil, nil
	if type(Plugin.Source) == "function" then
		Chunk = Plugin.Source
	else
		local Text = Plugin.Source
		if Plugin.Path then
			local Ok, Result = pcall(readfile, Plugin.Path)
			if Ok then
				Text = Result
			else
				Problem = tostring(Result)
			end
		end
		if Text and not Problem then
			if typeof(loadstring) ~= "function" then
				Problem = "this executor has no loadstring"
			else
				Chunk, Problem = loadstring(Text, "=" .. Name)
			end
		end
	end
	if Chunk then
		local Context = self:_PluginContext(Plugin)
		Plugin.Loaded, Plugin.Context, Plugin.Error = true, Context, nil
		local ResizeMark, ConnectionMark = #self.ResizeJobs, #self.Connections
		local Ok, Result = pcall(Chunk, Context)
		if Ok and type(Result) == "function" then
			Ok, Result = pcall(Result, Context)
		end
		-- What the plugin's elements registered while it ran, removed again when it unloads.
		Plugin.ResizeJobs = table.move(self.ResizeJobs, ResizeMark + 1, #self.ResizeJobs, 1, {})
		Plugin.Connections = table.move(self.Connections, ConnectionMark + 1, #self.Connections, 1, {})
		if Ok then
			-- Values from a config loaded before the plugin was, or from before it was turned off.
			for Flag, Object in self.Flags do
				local Value = self.UnclaimedValues[Flag]
				if Value ~= nil and Plugin.Tab and self:_OwnedByTab(Object, Plugin.Tab) then
					self.UnclaimedValues[Flag] = nil
					DecodeInto(Object, Value)
				end
			end
			self:_PluginStatus(Plugin)
			return true
		end
		Problem = Result
		self:UnloadPlugin(Name)
	end
	Plugin.Error = tostring(Problem)
	warn(("Blossom: plugin %s failed: %s"):format(Name, Plugin.Error))
	self:Notify({ Text = ('Plugin "%s" failed to load.'):format(Name), Icon = "cube" })
	self:_PluginStatus(Plugin)
	return false, Plugin.Error
end

-- Stops a plugin: runs its OnUnload functions, disconnects what it connected through the Plugin
-- object and removes its tab. Its settings are kept and come back when it loads again.
function Window:UnloadPlugin(Name)
	local Plugin = self.PluginByName[Name]
	if not Plugin or not Plugin.Loaded then
		return
	end
	Plugin.Loaded, Plugin.Context = false, nil
	RunCleanup(Plugin)
	for _, Connection in Plugin.Connections or {} do
		pcall(function()
			Connection:Disconnect()
		end)
		local At = table.find(self.Connections, Connection)
		if At then
			table.remove(self.Connections, At)
		end
	end
	for _, Job in Plugin.ResizeJobs or {} do
		local At = table.find(self.ResizeJobs, Job)
		if At then
			table.remove(self.ResizeJobs, At)
		end
	end
	Plugin.Connections, Plugin.ResizeJobs = nil, nil
	if Plugin.Tab then
		self:_RemoveTab(Plugin.Tab)
		Plugin.Tab = nil
	end
	self:_PluginStatus(Plugin)
end

-- Turns a plugin on or off and remembers the choice.
function Window:SetPluginEnabled(Name, Enabled)
	if not self.PluginByName[Name] then
		return false
	end
	self.PluginsOff[Name] = (not Enabled) or nil
	PluginStore.write(self.PluginsOff)
	if Enabled then
		return self:LoadPlugin(Name)
	end
	self.PluginByName[Name].Error = nil
	self:UnloadPlugin(Name)
	return true
end

-- Looks for new or removed files, then runs every plugin that's on (already running ones restart).
function Window:ReloadPlugins()
	for _, Plugin in self.Plugins do
		self:UnloadPlugin(Plugin.Name)
	end
	self:_ScanPlugins()
	self:_SyncPluginRows()
	for _, Plugin in self.Plugins do
		Plugin.Error = nil
		if not self.PluginsOff[Plugin.Name] then
			self:LoadPlugin(Plugin.Name)
		end
	end
	for _, Plugin in self.Plugins do
		self:_PluginStatus(Plugin)
	end
end

-- True when an element (or a section, column or entry) lives inside the tab's page or a settings panel of the tab.
function Window:_OwnedByTab(Value, Tab)
	if type(Value) ~= "table" then
		return false
	end
	local Page = Tab.Page
	for _, Key in { "Frame", "Swatch", "Chip", "Root", "Scroll" } do
		local Inst = rawget(Value, Key)
		if typeof(Inst) == "Instance" then
			if Inst:IsDescendantOf(Page) then
				return true
			end
			for _, Panel in Tab.Panels or {} do
				if Inst:IsDescendantOf(Panel.Frame) then
					return true
				end
			end
		end
	end
	-- a keybind with no key may have no chip, so its row is what says where it belongs
	local Item = rawget(Value, "Item") or rawget(Value, "Owner")
	return type(Item) == "table" and Item ~= Value and self:_OwnedByTab(Item, Tab)
end

-- Takes a tab out of the window with everything the window tracked for its elements.
function Window:_RemoveTab(Tab)
	local function Owned(Value)
		return self:_OwnedByTab(Value, Tab)
	end
	local function Prune(List)
		if not List then
			return
		end
		for Index = #List, 1, -1 do
			if Owned(List[Index]) then
				table.remove(List, Index)
			end
		end
	end
	self:CloseFloating()
	if self.Search and self.Search.Open then
		self:CloseSearch()
	end
	if self.Listening and Owned(self.Listening) then
		self.Listening = nil
	end

	for Flag, Record in self.FavMirrors do
		if Owned(Record.Object) then
			self:_Unmirror(Flag)
		end
	end
	Prune(self.FavQueue)
	for Flag, Object in self.Flags do
		if Owned(Object) then
			-- Its value waits for the element to come back; outside listeners wait for its flag.
			local Value = EncodeValue(Object)
			if Value ~= nil then
				self.UnclaimedValues[Flag] = Value
			end
			if Object.Listeners then
				for _, Conn in Object.Listeners do
					if Conn.Connected then
						self.PendingFlags = self.PendingFlags or {}
						self.PendingFlags[Flag] = self.PendingFlags[Flag] or {}
						Conn.List = self.PendingFlags[Flag]
						table.insert(Conn.List, Conn)
					end
				end
			end
			self.Flags[Flag] = nil
		end
	end
	for _, Bind in table.clone(self.Binds) do
		if Owned(Bind) and self.HotkeyEntries[Bind] then
			self:SetHotkeyActive(Bind, false)
		end
	end
	Prune(self.Binds)
	Prune(self.Colors)
	Prune(self.Index)
	Prune(self.Dependents)
	Prune(self.Lockers)
	Prune(self.Sections)
	Prune(self.Columns)
	for _, Map in { self.FlagOwners, self.MenuOwners } do
		for Key in Map do
			if Owned(Key) then
				Map[Key] = nil
			end
		end
	end

	local At = table.find(self.Tabs, Tab)
	if At then
		table.remove(self.Tabs, At)
	end
	for _, Category in self.CategoryList do
		local Index = table.find(Category.Tabs, Tab)
		if Index then
			table.remove(Category.Tabs, Index)
			-- An empty category goes too, so "Plugins" only shows while a plugin has a tab.
			if #Category.Tabs == 0 then
				Category.Label:Destroy()
				table.remove(self.CategoryList, table.find(self.CategoryList, Category))
				if self.LastCategory == Category then
					self.LastCategory = self.CategoryList[#self.CategoryList]
				end
			end
			break
		end
	end
	At = table.find(self.RootTabs, Tab)
	if At then
		table.remove(self.RootTabs, At)
	end

	if self.CurrentTab == Tab then
		self.CurrentTab = nil
		local Fallback = self.Tabs[1]
		if Fallback then
			self:SelectTab(Fallback, true)
		else
			self.Indicator.Visible = false
		end
	end
	Tab.Button:Destroy()
	Tab.Page:Destroy()
	for _, Panel in Tab.Panels or {} do
		-- a fade still running would put the content back into a frame that is gone
		Forget(Panel)
		Forget(Panel.Fader.Group)
		Panel.Frame:Destroy()
	end
	self:Relayout()
end

-- The Plugins section on the Settings page: a toggle per plugin, with its status underneath.
function Window:_SyncPluginRows()
	local Section = self.PluginSection
	if not Section then
		return
	end
	self.PluginRows = self.PluginRows or {}
	for Name, Row in self.PluginRows do
		if not self.PluginByName[Name] then
			Section:_RemoveItem(Row.Toggle.Item)
			self.PluginRows[Name] = nil
		end
	end
	for _, Plugin in self.Plugins do
		if not self.PluginRows[Plugin.Name] then
			local Name = Plugin.Name
			local Toggle = Section:Toggle({
				Name = Name,
				Default = not self.PluginsOff[Name],
				NoSave = true,
				Description = "Off",
				Callback = function(Value)
					self:SetPluginEnabled(Name, Value)
				end,
			})
			self.PluginRows[Name] = { Toggle = Toggle }
			self:_PluginStatus(Plugin)
		end
	end
	local Empty = self.PluginEmpty and self.PluginEmpty.Item
	if Empty and Empty.Visible ~= (#self.Plugins == 0) then
		SetItemShown(Empty, #self.Plugins == 0, true)
	end
end

function Window:_BuildPluginSection(Tab)
	local Section = Tab:Section({ Name = "Plugins", Icon = "cube", Side = 2 })
	self.PluginSection = Section
	Section:Button({
		Name = "Reload Plugins",
		Callback = function()
			self:ReloadPlugins()
		end,
	})
	self.PluginEmpty =
		Section:Paragraph({ Text = "No plugins yet. Put .lua files in " .. State.PluginFolder .. " and press Reload." })
	self:_SyncPluginRows()
end

return {
	PluginStore = PluginStore,
	RunCleanup = RunCleanup,
}
