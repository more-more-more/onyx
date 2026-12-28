-- The menu library: start with Library.new
local UserInputService = game:GetService("UserInputService")

-- each adds its methods to Section or Window, and Options wraps the elements loaded before it
require("@libraries/Interface/Section/Layout")
require("@libraries/Interface/Section/Inline")
require("@libraries/Interface/Section/Panel")
require("@libraries/Interface/Section/Toggle")
require("@libraries/Interface/Section/Label")
require("@libraries/Interface/Section/Slider")
require("@libraries/Interface/Section/Number")
require("@libraries/Interface/Section/Dropdown")
require("@libraries/Interface/Section/Chips")
require("@libraries/Interface/Section/Button")
require("@libraries/Interface/Section/Textbox")
require("@libraries/Interface/Section/Listbox")
require("@libraries/Interface/Section/Gallery")
require("@libraries/Interface/Section/Paragraph")
require("@libraries/Interface/Section/Segmented")
require("@libraries/Interface/Section/PlayerDropdown")
require("@libraries/Interface/Section/PlayerList")
require("@libraries/Interface/Section/Row")
require("@libraries/Interface/Section/Options")
require("@libraries/Interface/Section/Drag")
require("@libraries/Interface/Section/PreviewRig")
require("@libraries/Interface/Section/EspPreview")
require("@libraries/Interface/Window/Tabs")
require("@libraries/Interface/Window/Notify")
require("@libraries/Interface/Window/Tooltip")
require("@libraries/Interface/Window/Dialog")
require("@libraries/Interface/Window/Appearance")
require("@libraries/Interface/Window/Popups")
require("@libraries/Interface/Window/Resize")
require("@libraries/Interface/Window/Pickers")
require("@libraries/Interface/Window/Search")
require("@libraries/Interface/Window/Visibility")
require("@libraries/Interface/Window/Configs")
require("@libraries/Interface/Window/Places")
require("@libraries/Interface/Window/Share")
require("@libraries/Interface/Window/Favourites")
require("@libraries/Interface/Window/Plugins")
require("@libraries/Interface/Window/Settings")
require("@libraries/Interface/Window/Overlays")

local State = require("@libraries/Interface/State")
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Fader = require("@libraries/Interface/Fader")
local Icons = require("@libraries/Interface/Icons")
local Controls = require("@libraries/Interface/Controls")
local OptionsModule = require("@libraries/Interface/Section/Options")
local Tabs = require("@libraries/Interface/Window/Tabs")
local Appearance = require("@libraries/Interface/Window/Appearance")
local Resize = require("@libraries/Interface/Window/Resize")
local Configs = require("@libraries/Interface/Window/Configs")
local Places = require("@libraries/Interface/Window/Places")
local PluginsModule = require("@libraries/Interface/Window/Plugins")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Metrics, Themes, ThemeOrder, Fonts, Current =
	Theme.Metrics, Theme.Themes, Theme.ThemeOrder, Theme.Fonts, Theme.Current
local Active, Tracks, Jobs, Animate, FrameSplit, JobBuffer =
	Animator.Active, Animator.Tracks, Animator.Jobs, Animator.Animate, Animator.FrameSplit, Animator.JobBuffer
local EnsureLoop = Animator.EnsureLoop
local Bound, Dynamic, Cased, New, Label = Render.Bound, Render.Dynamic, Render.Cased, Render.New, Render.Label
local AddShadow = Shading.AddShadow
local Fire = Events.Fire
local IsClick, MousePos, Inside, HoverSet = Pointer.IsClick, Pointer.MousePos, Pointer.Inside, Pointer.HoverSet
local NewFader, NewGroupFader = Fader.NewFader, Fader.NewGroupFader
local MakeIcon, MakeLogo = Icons.MakeIcon, Icons.MakeLogo
local Interactive, Window = Controls.Interactive, Controls.Window
local ApplyLock = OptionsModule.ApplyLock
local GuiParent = Tabs.GuiParent
local PreloadFont = Appearance.PreloadFont
local EvenClamp = Resize.EvenClamp
local DataPath = Configs.DataPath
local LayoutStore, FavouritesStore = Places.LayoutStore, Places.FavouritesStore
local PluginStore, RunCleanup = PluginsModule.PluginStore, PluginsModule.RunCleanup

local LastWindow

function Window:Destroy()
	State.DragDepth = 0
	for _, Plugin in self.Plugins or {} do
		if Plugin.Loaded then
			Plugin.Loaded = false
			RunCleanup(Plugin)
		end
	end
	for _, Connection in self.Connections do
		Connection:Disconnect()
	end
	table.clear(Jobs)
	table.clear(JobBuffer)
	table.clear(HoverSet)
	for _, Entry in Active do
		Entry.Dead = true
	end
	table.clear(Active)
	table.clear(Tracks)
	if State.FrameConnection then
		State.FrameConnection:Disconnect()
		State.FrameConnection = nil
	end
	if State.Focus == self then
		State.Focus = nil
	end
	if State.ScreenRef == self.Screen then
		State.ScreenRef = nil
	end
	self.Screen:Destroy()
	-- held on to, the closed window would stay in memory until the next one is made
	if LastWindow == self then
		LastWindow = nil
	end
	local GlobalEnv = typeof(getgenv) == "function" and getgenv() or nil
	if GlobalEnv and GlobalEnv.__BlossomWindow == self then
		GlobalEnv.__BlossomWindow = nil
	end
end

local Library = { Themes = Themes, ThemeOrder = ThemeOrder, Metrics = Metrics, Fonts = Fonts }

-- Diagnostics: how big the library's own bookkeeping is and what its frame loop costs. Numbers that
-- keep climbing while nothing is being added to the UI point at a leak.
local function CountKeys(Map)
	local N = 0
	for _ in Map do
		N += 1
	end
	return N
end

function Library.Stats(Menu)
	State.StatsWanted = true
	local Stats = {
		Animations = #Active,
		Jobs = CountKeys(Jobs),
		Tracked = CountKeys(Tracks),
		Bound = CountKeys(Bound),
		Dynamic = CountKeys(Dynamic),
		Cased = CountKeys(Cased),
		Hovered = CountKeys(HoverSet),
		LoopMs = State.LoopFrames > 0 and State.LoopTime / State.LoopFrames * 1000 or 0,
	}
	State.LoopTime, State.LoopFrames = 0, 0
	-- Fps and Library's own ms per frame: idle, left button held outside any Library drag, dragging.
	for Name, Bucket in FrameSplit do
		if Bucket[3] > 0 then
			Stats[Name .. "Fps"] = math.floor(Bucket[3] / Bucket[1] + 0.5)
			Stats[Name .. "BlossomMs"] = Bucket[2] / Bucket[3] * 1000
		end
		Bucket[1], Bucket[2], Bucket[3] = 0, 0, 0
	end
	if Menu then
		Stats.ResizeJobs, Stats.Index, Stats.Dependents = #Menu.ResizeJobs, #Menu.Index, #Menu.Dependents
		Stats.Connections = #Menu.Connections
		local All = Menu.Screen and Menu.Screen:GetDescendants() or {}
		Stats.Instances, Stats.CanvasGroups = #All, 0
		for _, Inst in All do
			if Inst.ClassName == "CanvasGroup" then
				Stats.CanvasGroups += 1
			end
		end
	end
	return Stats
end

-- Prints Library.Stats every few seconds: Library.Profile(Window) to start, Library.Profile() to stop.
local ProfileThread
function Library.Profile(Menu, Every)
	if ProfileThread then
		task.cancel(ProfileThread)
		ProfileThread = nil
	end
	if not Menu then
		return
	end
	ProfileThread = task.spawn(function()
		while true do
			task.wait(Every or 5)
			local Stats, Parts = Library.Stats(Menu), {}
			for Key, Value in Stats do
				local Text = (Key == "LoopMs" or string.find(Key, "BlossomMs", 1, true)) and ("%.3f"):format(Value)
					or tostring(Value)
				table.insert(Parts, ("%s=%s"):format(Key, Text))
			end
			table.sort(Parts)
			print("[Library] " .. table.concat(Parts, " "))
		end
	end)
end

-- True while any Library drag is running: the window, a section, a slider, the colour picker.
-- Scripts that act while the left mouse button is held can skip their work then.
function Library.IsDragging()
	return State.DragDepth > 0
end

function Library.new(Options)
	Options = Options or {}
	State.DataFolder = Options.Folder or "Blossom"
	State.ConfigFolder = Options.ConfigFolder or State.DataFolder
	LayoutStore.Path, FavouritesStore.Path = DataPath("layout.json"), DataPath("favourites.json")
	PluginStore.Path, State.PluginFolder = DataPath("plugins.json"), DataPath("Plugins")
	local GlobalEnv = typeof(getgenv) == "function" and getgenv() or nil
	local Previous = LastWindow or (GlobalEnv and GlobalEnv.__BlossomWindow)
	if Previous then
		pcall(Previous.Destroy, Previous)
	end
	if Options.Theme and Themes[Options.Theme] then
		for Pressed, Value in Themes[Options.Theme] do
			Current[Pressed] = Value
		end
	end
	if Options.Font then
		State.FontFamily = Fonts[Options.Font] or Options.Font
	end
	PreloadFont(State.FontFamily)
	local MinSize = Options.MinSize or Vec2(Metrics.MinWindowW, Metrics.MinWindowH)
	MinSize = Vec2(MinSize.X - MinSize.X % 2, MinSize.Y - MinSize.Y % 2)
	local StartSize = Options.Size or Vec2(Metrics.WindowW, Metrics.WindowH)
	local StartW, StartH = EvenClamp(StartSize.X, MinSize.X, math.huge), EvenClamp(StartSize.Y, MinSize.Y, math.huge)
	local Menu = setmetatable({
		Width = StartW,
		Height = StartH,
		MinSize = MinSize,
		ColumnW = (StartW - Metrics.ContentX - Metrics.Pad * 3) / 2,
		ResizeJobs = {},
		ResizeHandles = {},
		Version = Options.Version,
		Supports = Options.Supports,
		Title = Options.Title or "Blossom",
		Logo = Options.Logo,
		TintLogo = Options.TintLogo == true,
		Tabs = {},
		Sections = {},
		Columns = {},
		Index = {},
		Binds = {},
		Colors = {},
		Flags = {},
		ThemeRows = {},
		HotkeyEntries = {},
		HotkeyOrder = {},
		NotifyStack = {},
		Connections = {},
		Jobs = {},
		Moved = {},
		PendingThemeKeys = {},
		FlagOwners = {},
		ThemeClock = 0,
		SidebarY = Metrics.FirstCategory,
		SidebarHasTabs = false,
		SidebarAfterCategory = false,
		Visible = true,
		ThemeName = Options.Theme or "Blossom",
		MenuKey = Options.MenuKey or Enum.KeyCode.RightShift,
		LastPopupTime = 0,
		DropdownClosedAt = 0,
		Dependents = {},
		DialogQueue = {},
		Places = LayoutStore.read(),
		PlaceNames = {},
	}, Window)
	Menu.FavouritesOn = Options.Favourites ~= false
	Menu.Favourites, Menu.FavMirrors, Menu.FavGroups, Menu.FavQueue, Menu.MenuOwners =
		Menu.FavouritesOn and FavouritesStore.read() or {}, {}, {}, {}, {}
	-- Plugins = false turns them off; a table adds plugins written in the menu script itself.
	Menu.PluginsOn = Options.Plugins ~= false
	Menu.PluginSources = type(Options.Plugins) == "table" and Options.Plugins or {}
	Menu.PluginFolderOn = Menu.PluginsOn
	Menu.Plugins, Menu.PluginByName, Menu.PluginsOff, Menu.UnclaimedValues = {}, {}, PluginStore.read(), {}
	EnsureLoop()
	LastWindow, State.Focus = Menu, Menu
	if GlobalEnv then
		GlobalEnv.__BlossomWindow = Menu
	end

	local Screen = New("ScreenGui", {
		Name = "Blossom",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 100,
	})
	GuiParent(Screen)
	Menu.Screen = Screen
	State.ScreenRef = Screen

	-- the size it was left at, as far as this screen has room for it
	local Left = Menu.Places.Window
	if Left and type(Left[3]) == "number" and type(Left[4]) == "number" then
		local Room = Screen.AbsoluteSize
		Menu.Width = EvenClamp(math.min(Left[3], Room.X > 0 and Room.X - 8 or Left[3]), MinSize.X, math.huge)
		Menu.Height = EvenClamp(math.min(Left[4], Room.Y > 0 and Room.Y - 8 or Left[4]), MinSize.Y, math.huge)
		Menu.ColumnW = (Menu.Width - Metrics.ContentX - Metrics.Pad * 3) / 2
		StartW, StartH = Menu.Width, Menu.Height
	end

	local Holder = New("Frame", {
		Name = "Window",
		AnchorPoint = Vec2(0.5, 0.5),
		Size = Offset(Menu.Width, Menu.Height),
		ZIndex = 10,
	}, Screen)
	Menu.Holder = Holder
	Menu.PlaceNames[Holder] = "Window"
	local Root = New(
		"Frame",
		{ Bg = "Background", Active = true, Size = Dim2(1, 0, 1, 0), Radius = Metrics.WindowRadius, Border = "Outline" },
		Holder
	)
	AddShadow(Root, "Large")
	Menu.Root = Root
	Menu.Fader = NewGroupFader(Holder, Root, 24)
	-- A Modal button frees the cursor from first-person camera lock while the menu is open.
	-- UnlockMouse = false leaves the cursor as the game has it (locked in first person).
	Menu.UnlockMouse = Options.UnlockMouse ~= false
	State.Instant = Options.Instant ~= false
	Menu.ModalButton = New("TextButton", { Modal = Menu.UnlockMouse, Size = Offset(1, 1) }, Holder)

	local Sidebar = New("Frame", { Size = Dim2(0, Metrics.SidebarW, 1, 0) }, Root)
	Menu.Sidebar = Sidebar
	Menu.LogoSpots = {}
	table.insert(
		Menu.LogoSpots,
		{ Parent = Sidebar, Size = 28, Position = Offset(14, 14), Icon = MakeLogo(Menu, Sidebar, 28, Offset(14, 14)) }
	)
	Label(
		Sidebar,
		{ Text = Menu.Title, TextSize = 19, Weight = Enum.FontWeight.Bold, X = 50, Y = 14, RowH = 28, W = 110 }
	)
	Menu.Indicator = New("Frame", {
		Bg = "Element",
		Size = Offset(Metrics.TabW - 2, Metrics.TabH - 2),
		Radius = Metrics.PillRadius,
		Visible = false,
	}, Sidebar)
	New(
		"Frame",
		{ Bg = "Accent", Position = Offset(0, 6), Size = Offset(3, Metrics.TabH - 14), Radius = Metrics.SmallRadius },
		Menu.Indicator
	)
	New("Frame", { Bg = "Outline", Position = Offset(Metrics.SidebarW, 0), Size = Dim2(0, 1, 1, 0) }, Root)
	local Content = New("Frame", {
		Bg = "Tab",
		Position = Offset(Metrics.ContentX, 0),
		Size = Dim2(1, -Metrics.ContentX, 1, 0),
		Radius = Metrics.WindowRadius,
	}, Root)
	New("Frame", { Name = "CornerPatch", Bg = "Tab", Size = Dim2(0, 12, 1, 0) }, Content)
	Menu.PageTitle = Label(Content, {
		Text = "",
		TextSize = 17,
		Weight = Enum.FontWeight.Bold,
		X = Metrics.Pad + 2,
		Y = 11,
		RowH = 28,
		Right = Metrics.SearchW + Metrics.Pad * 3,
		Truncate = Enum.TextTruncate.AtEnd,
	})
	local SearchButton = New("TextButton", {
		Position = Dim2(1, -Metrics.SearchW - Metrics.Pad + 1, 0, 12),
		Size = Offset(Metrics.SearchW - 2, Metrics.SearchH - 2),
		Radius = Metrics.PillRadius,
		Border = "Outline",
		BackgroundTransparency = 0,
	}, Content)
	Interactive(SearchButton, "Inline")
	Menu.SearchButton = SearchButton
	MakeIcon(SearchButton, "search", 14, "InactiveText", "Inline", { Position = Offset(6, 6) })
	Menu.SearchLabel =
		Label(SearchButton, { Fg = "InactiveText", Text = "Search...", X = 30, RowH = Metrics.SearchH - 2, Right = 6 })
	SearchButton.MouseButton1Click:Connect(function()
		Menu:OpenSearch()
	end)

	Menu.Pages = New("Frame", {
		Name = "Pages",
		Position = Offset(0, Metrics.TopH),
		Size = Dim2(1, 0, 1, -Metrics.TopH - Metrics.Pad),
		ClipsDescendants = true,
	}, Content)
	Menu.Veil =
		New("Frame", { Bg = "Tab", BackgroundTransparency = 1, Size = Dim2(1, 0, 1, 0), ZIndex = 5 }, Menu.Pages)

	-- Where the tabs that aren't open wait. Roblox repositions every descendant of the window when it moves and walks
	-- them all when it is shown, and with every tab inside that was thousands of objects a frame while dragging. The
	-- park never moves or shows, and is the size of the page area so that parked pages measure the same.
	Menu.Park = New("Frame", {
		Name = "Park",
		Visible = false,
		Size = Offset(StartW - Metrics.ContentX, StartH - Metrics.TopH - Metrics.Pad),
	}, Screen)

	Menu.DragLayer = New("Frame", { Name = "Drag", Size = Dim2(1, 0, 1, 0), ZIndex = 30 }, Screen)
	-- Settings panels sit under popups and dropdown lists, which can open from inside them.
	Menu.Panels = New("Frame", { Name = "Panels", Size = Dim2(1, 0, 1, 0), ZIndex = 38 }, Screen)
	Menu.Popups = New("Frame", { Name = "Popups", Size = Dim2(1, 0, 1, 0), ZIndex = 40 }, Screen)
	Menu.Dropdowns = New("Frame", { Name = "Dropdowns", Size = Dim2(1, 0, 1, 0), ZIndex = 45 }, Screen)
	Menu.Notifications = New("Frame", { Name = "Notifications", Size = Dim2(1, 0, 1, 0), ZIndex = 50 }, Screen)

	Menu:_BuildWatermark(Options)
	Menu:_BuildHotkeys()
	Menu:_BuildKeybindMenu()
	Menu:_BuildElementMenu()
	Menu:_BuildPicker()
	Menu:_BuildSearch()
	table.insert(Menu.ResizeJobs, function()
		if Menu.ActiveDialog and Menu.ActiveDialog.Place then
			Menu.ActiveDialog.Place()
		end
	end)
	if Options.Resizable ~= false then
		Menu:_BuildResize()
	end
	Menu:_PlaceOverlays()
	Menu.WatermarkLayout()
	table.insert(
		Menu.Connections,
		Screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			Menu:_PlaceOverlays()
		end)
	)

	Menu:_MakeDraggable(Root, Holder, function(Point)
		return not Menu:_OverControl(Point)
	end)

	table.insert(
		Menu.Connections,
		UserInputService.InputBegan:Connect(function(Input, Processed)
			if IsClick(Input) then
				local Point = MousePos()
				local Dropdown = Menu.OpenDropdown
				local OverDropdown = Dropdown and Inside(Dropdown.Panel, Point)
				if Dropdown and not OverDropdown then
					if Inside(Dropdown.Input, Point) then
						Menu.DropdownClosedBy, Menu.DropdownClosedAt = Dropdown.Input, os.clock()
					end
					Dropdown:Toggle(false)
				end
				local OverPopup = Menu.ActivePopup and Inside(Menu.ActivePopup.Frame, Point, 6)
				if Menu.ActivePopup and not OverDropdown and not OverPopup then
					Menu:ClosePopup()
				end
				local Panel = Menu.ShownPanel
				if
					Panel
					and not OverDropdown
					and not OverPopup
					and not Inside(Panel.Frame, Point, 6)
					and not Inside(Panel.Cog, Point, 3)
				then
					Menu:CloseSettings()
				end
				Menu:_HideTip()
			end
			-- An open dialog takes Enter (its main button) and Escape (cancel) before anything else.
			local Dialog = Menu.ActiveDialog
			if Dialog and Menu.Visible and Input.UserInputType == Enum.UserInputType.Keyboard then
				if Input.KeyCode == Enum.KeyCode.Escape then
					Dialog.Dismiss()
					return
				elseif
					(Input.KeyCode == Enum.KeyCode.Return or Input.KeyCode == Enum.KeyCode.KeypadEnter)
					and not Processed
					and not UserInputService:GetFocusedTextBox()
				then
					Dialog.Accept()
					return
				end
			end
			local Search = Menu.Search
			if Search.Open and Input.UserInputType == Enum.UserInputType.Keyboard then
				if Input.KeyCode == Enum.KeyCode.Down or Input.KeyCode == Enum.KeyCode.Up then
					Search.Select(Search.Selected + (Input.KeyCode == Enum.KeyCode.Down and 1 or -1), true)
					return
				elseif Input.KeyCode == Enum.KeyCode.Escape then
					Menu:CloseSearch()
					return
				elseif Input.KeyCode == Enum.KeyCode.Return and not Search.Box:IsFocused() then
					Search.Choose()
					return
				end
			end
			if
				Input.KeyCode == Enum.KeyCode.F
				and Menu.Visible
				and not Search.Open
				and (
					UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
					or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
				)
			then
				Menu:OpenSearch()
				return
			end
			local Listening = Menu.Listening
			if Listening then
				local IsKey = Input.UserInputType == Enum.UserInputType.Keyboard
				local IsMouse = Input.UserInputType == Enum.UserInputType.MouseButton2
					or Input.UserInputType == Enum.UserInputType.MouseButton3
				if IsKey or IsMouse then
					Menu.Listening = nil
					Listening.Listening = false
					local Key = nil
					if not (IsKey and Input.KeyCode == Enum.KeyCode.Escape) then
						Key = IsKey and Input.KeyCode or Input.UserInputType
					end
					Menu:_Bind(Listening, Key)
				elseif IsClick(Input) then
					Menu.Listening = nil
					Listening.Listening = false
					Listening.Refresh()
				end
				return
			end
			if Input.KeyCode == Enum.KeyCode.Escape and Menu.OpenDropdown then
				Menu.OpenDropdown:Toggle(false)
				return
			end
			if Input.KeyCode == Enum.KeyCode.Escape and Menu.ShownPanel then
				Menu:CloseSettings()
				return
			end
			if Input.UserInputType == Enum.UserInputType.MouseButton2 and Menu:_ElementMenuAt(MousePos()) then
				return
			end
			if Processed then
				return
			end
			if Input.KeyCode == Menu.MenuKey then
				Menu:Toggle()
			end
			for _, Object in Menu.Binds do
				if
					Object.Key
					and not Object.Owner.Locked
					and (Object.Key == Input.KeyCode or Object.Key == Input.UserInputType)
				then
					Fire(Object.OnPress)
				end
			end
		end)
	)

	table.insert(
		Menu.Connections,
		UserInputService.InputEnded:Connect(function(Input)
			for _, Object in Menu.Binds do
				if Object.Key and (Object.Key == Input.KeyCode or Object.Key == Input.UserInputType) then
					Fire(Object.OnRelease)
				end
			end
		end)
	)

	table.insert(
		Menu.Connections,
		UserInputService.InputChanged:Connect(function(Input)
			if
				Input.UserInputType ~= Enum.UserInputType.MouseWheel
				or not Menu.Visible
				or Menu.Search.Open
				or not Menu.CurrentTab
			then
				return
			end
			local Point = MousePos()
			local Dropdown = Menu.OpenDropdown
			if Dropdown then
				if Inside(Dropdown.Panel, Point) then
					return
				end
				Dropdown:Toggle(false)
			end
			for _, Target in Menu.WheelTargets or {} do
				if Target(Point, Input.Position.Z) then
					return
				end
			end
			local Panel, Popup = Menu.ShownPanel, Menu.ActivePopup
			if
				Menu.ActiveDialog
				or (Panel and Inside(Panel.Frame, Point))
				or (Popup and Inside(Popup.Frame, Point))
			then
				return
			end
			for _, Column in Menu.CurrentTab.Columns do
				if Inside(Column.Scroll, Point) then
					Column:ScrollTo(Column.Target - Input.Position.Z * 60)
				end
			end
		end)
	)

	local Clock, ColorClock = 0, 0
	local function PerFrame(Delta)
		Clock += Delta
		ColorClock += Delta
		Menu:_FlushThemeColors(Delta)
		-- the bar they stay above can move (an item equipped makes it taller)
		if Menu.NotifyLimit and #Menu.NotifyStack > 0 and Menu:_NotifyBottom() ~= Menu.NotifyBottom then
			Menu:_StackNotifications()
		end
		-- With the menu closed nothing of it is seen, so the passes over its elements wait for it to open again
		local Shown = Menu.Visible
		if Menu.OpenDropdown then
			Menu.OpenDropdown.Follow()
		end
		if Shown and Menu.CurrentTab then
			for _, Column in Menu.CurrentTab.Columns do
				local Y = Column.Scroll.CanvasPosition.Y
				local ShowTop, ShowBottom = Y > 1, Y < Column.ContentH - Column.Scroll.AbsoluteSize.Y - 1
				if ShowTop ~= Column.ShowTop then
					Column.ShowTop = ShowTop
					Animate(Column.FadeTop, "BackgroundTransparency", ShowTop and 0 or 1, "Fast")
				end
				if ShowBottom ~= Column.ShowBottom then
					Column.ShowBottom = ShowBottom
					Animate(Column.FadeBottom, "BackgroundTransparency", ShowBottom and 0 or 1, "Fast")
				end
			end
		end
		if Menu.Search.Dirty then
			Menu.Search.Dirty = false
			Menu.Search.Sync()
		end
		local Panel = Menu.ShownPanel
		if Panel then
			-- A moment's grace on opening: search opens a panel while its column is still scrolling to it.
			if os.clock() - Panel.OpenedAt > 0.6 and not Panel.InView() then
				Menu:CloseSettings()
			else
				Panel.Follow()
			end
		end
		-- Every element whose condition changed is shown or hidden first, then each section is laid
		-- out once. One at a time, a row whose cells all hide together would stretch the last cell
		-- across the row for a moment, as if its neighbours were gone while they're still fading.
		local Sections
		if Shown then
			for _, Entry in Menu.Dependents do
				if Entry:Evaluate() ~= Entry.Item.Visible then
					Entry:Update(true)
					Sections = Sections or {}
					Sections[Entry.Item.Section] = true
				end
			end
		end
		if Sections then
			for Section in Sections do
				Section:Layout(true)
			end
		end
		if Menu.Lockers then
			for _, Entry in Menu.Lockers do
				local Locked = Entry:Evaluate()
				if Locked ~= Entry.Item.LockCond then
					Entry.Item.LockCond = Locked
					ApplyLock(Menu, Entry.Item)
				end
			end
		end
		if ColorClock >= 1 / 30 then
			ColorClock = 0
			for _, Color in Menu.Colors do
				if Color.MirrorOf then
					continue
				end -- a copy in Favourites follows its element
				if Color.Animation == "Rainbow" then
					local _, S, V = Color.Value:ToHSV()
					Color:Set(Color3.fromHSV((Clock * 0.25) % 1, math.max(S, 0.5), math.max(V, 0.6)))
				elseif Color.Animation == "Pulse" then
					local H, S = Color.Value:ToHSV()
					Color:Set(Color3.fromHSV(H, S, 0.65 + math.sin(Clock * 4) * 0.35))
				end
			end
		end
	end
	Jobs[PerFrame] = true
	table.insert(Menu.Jobs, PerFrame)

	-- Elements are added after this returns; the passes measure them once the font is in.
	Menu:_RemeasureSoon()
	Holder.Visible, Menu.Visible = false, false
	Menu.Watermark.Visible, Menu.Hotkeys.Visible = false, false
	if Menu.PluginsOn then
		Menu:_ScanPlugins()
	end
	-- Plugins run once the menu script has built its own tabs, so their category comes last.
	task.defer(function()
		if Menu.Screen.Parent == nil or not Menu.PluginsOn then
			return
		end
		for _, Plugin in Menu.Plugins do
			if not Menu.PluginsOff[Plugin.Name] then
				Menu:LoadPlugin(Plugin.Name)
			end
		end
	end)
	task.defer(function()
		if Menu.Screen.Parent == nil then
			return
		end
		Menu:SetVisible(true)
		NewFader(Menu.Watermark):Show()
		NewFader(Menu.Hotkeys):Show()
	end)

	return Menu
end

return Library
