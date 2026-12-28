-- Favourites and the right-click menu of an element
local Theme = require("@libraries/Interface/Theme")
local Render = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Fader = require("@libraries/Interface/Fader")
local Icons = require("@libraries/Interface/Icons")
local ControlsModule = require("@libraries/Interface/Controls")
local Places = require("@libraries/Interface/Window/Places")
local Share = require("@libraries/Interface/Window/Share")

local Vec2 = Vector2.new
local Offset = UDim2.fromOffset
local Metrics = Theme.Metrics
local SetText, New, Label = Render.SetText, Render.New, Render.Label
local AddGradient = Shading.AddGradient
local Changed = Events.Changed
local Inside, IsShown = Pointer.Inside, Pointer.IsShown
local NewGroupFader = Fader.NewGroupFader
local MakeIcon = Icons.MakeIcon
local Interactive, Window, Section, KeyName =
	ControlsModule.Interactive, ControlsModule.Window, ControlsModule.Section, ControlsModule.KeyName
local FavouritesStore = Places.FavouritesStore
local SnapshotOf, RestoreFrom = Share.SnapshotOf, Share.RestoreFrom

local MenuKinds = {
	Toggle = true,
	Keybind = true,
	Colorpicker = true,
	Slider = true,
	RangeSlider = true,
	Dropdown = true,
	PlayerDropdown = true,
	Chips = true,
	Button = true,
	Textbox = true,
	Listbox = true,
	Segmented = true,
	Number = true,
	PlayerList = true,
}

function Section:_RemoveItem(Item)
	local Menu = self.Window
	local At = table.find(self.Items, Item)
	if At then
		table.remove(self.Items, At)
	end
	At = table.find(Menu.Index, Item)
	if At then
		table.remove(Menu.Index, At)
	end
	Menu.FlagOwners[Item], Menu.MenuOwners[Item] = nil, nil
	Item.Frame:Destroy()
	self:Layout(false)
end

function Section:_Destroy()
	local Menu, Column = self.Window, self.Column
	local At = table.find(Column.Sections, self)
	if At then
		table.remove(Column.Sections, At)
	end
	At = table.find(Menu.Sections, self)
	if At then
		table.remove(Menu.Sections, At)
	end
	self.Root:Destroy()
	Column:Layout(true)
end

-- Called for every element as it is built (see the wrapper around the Section methods).
function Window:_Track(Method, Section, Options, Object)
	if not MenuKinds[Method] then
		return
	end
	local Item = Object.Item
	self.MenuOwners[Item] = Object
	Object.MenuSpec = { Method = Method, Section = Section, Options = Options }
	if type(Object.Set) ~= "function" then
		return
	end
	Object.ResetTo = SnapshotOf(Object)
	if Object.Color then
		Object.Color.ResetTo = SnapshotOf(Object.Color)
	end
	if Object.Keybind then
		Object.Keybind.ResetTo = SnapshotOf(Object.Keybind)
	end
	-- Back to the value it was made with, silently for nothing: the callback fires like any change.
	function Object:Reset()
		RestoreFrom(Object, Object.ResetTo)
		if Object.Color then
			RestoreFrom(Object.Color, Object.Color.ResetTo)
		end
		if Object.Keybind then
			RestoreFrom(Object.Keybind, Object.Keybind.ResetTo)
		end
	end
	local Flag = Object.Flag
	if Flag and self.FavouritesOn and not self.FavMirrors[Flag] and table.find(self.Favourites, Flag) then
		table.insert(self.FavQueue, Object)
		-- Restored once the script that builds the menu has finished, so the tab comes last.
		if #self.FavQueue == 1 then
			task.defer(function()
				local Queue = self.FavQueue
				self.FavQueue = {}
				if self.Screen.Parent == nil then
					return
				end
				table.sort(Queue, function(A, B)
					return table.find(self.Favourites, A.Flag) < table.find(self.Favourites, B.Flag)
				end)
				for _, Queued in Queue do
					local Ok, Problem = pcall(self._Mirror, self, Queued)
					if not Ok then
						warn(
							"Blossom: could not restore favourite "
								.. tostring(Queued.Flag)
								.. ": "
								.. tostring(Problem)
						)
					end
				end
			end)
		end
	end
end

-- Builds the Favourites copy of an element and links the two.
function Window:_Mirror(Object)
	local Spec, Flag = Object.MenuSpec, Object.Flag
	if not (Spec and Flag and self.FavouritesOn) or self.FavMirrors[Flag] then
		return
	end
	local Source = Spec.Section
	local Title = Source.Tab.Name .. " / " .. Source.Name
	local Tab = self.FavTab
	if not Tab then
		Tab = self:Tab({ Name = "Favourites", Icon = "layout" })
		self.FavTab = Tab
	end
	local Group = self.FavGroups[Title]
	if not Group then
		local Side = #Tab.Columns[1].Sections <= #Tab.Columns[2].Sections and 1 or 2
		Group = { Section = Tab:Section({ Name = Title, Side = Side, NoSave = true }), Count = 0, Title = Title }
		self.FavGroups[Title] = Group
	end

	local Busy = false
	local Mirror
	local function Push()
		if Busy or not Mirror then
			return
		end
		Busy = true
		local Ok, Problem = pcall(function()
			RestoreFrom(Mirror, SnapshotOf(Object), true)
		end)
		Busy = false
		if not Ok then
			warn("Blossom: favourite sync failed: " .. tostring(Problem))
		end
	end
	local function Pull()
		if Busy or not Mirror then
			return
		end
		Busy = true
		local Ok, Problem = pcall(function()
			RestoreFrom(Object, SnapshotOf(Mirror))
		end)
		Busy = false
		if not Ok then
			warn("Blossom: favourite sync failed: " .. tostring(Problem))
		end
	end

	local Settings = table.clone(Spec.Options)
	Settings.NoSave, Settings.Flag, Settings.DependsOn, Settings.DependsValue = true, nil, nil, nil
	Settings.Settings, Settings.Color, Settings.ColorCallback, Settings.Keybind, Settings.Callback =
		nil, nil, nil, nil, Pull
	Settings.NoBind = true -- right-clicking the copy works on the original's key
	if type(Settings.Options) == "table" then
		Settings.Options = table.clone(Object.Options or Settings.Options)
	end
	if Spec.Method == "Keybind" then
		Settings.Callback = nil
	end
	-- A player list is kept up to date by the original; the copy just follows its options.
	local Method = Spec.Method == "PlayerDropdown" and "Dropdown" or Spec.Method
	local Before = #self.ResizeJobs
	Mirror = Group.Section[Method](Group.Section, Settings)
	local Jobs = {}
	for Index = Before + 1, #self.ResizeJobs do
		table.insert(Jobs, self.ResizeJobs[Index])
	end
	for Index = #self.Index, 1, -1 do
		if self.Index[Index].Section == Group.Section then
			table.remove(self.Index, Index)
		end
	end
	Group.Count += 1
	Mirror.MirrorOf = Object
	function Mirror:Reset()
		Object:Reset()
	end
	if Mirror.Chip ~= nil then
		Mirror.OnKeyChanged = Pull
	end

	local Previous = {
		Set = rawget(Object, "Set"),
		Callback = Object.Callback,
		OnKeyChanged = Object.OnKeyChanged,
		SetOptions = rawget(Object, "SetOptions"),
	}
	Object.Set = function(self, ...)
		local Result = Previous.Set(self, ...)
		Push()
		return Result
	end
	Object.Callback = function(...)
		Push()
		if Previous.Callback then
			Previous.Callback(...)
		end
	end
	if Object.Chip ~= nil then
		Object.OnKeyChanged = function()
			if Previous.OnKeyChanged then
				Previous.OnKeyChanged()
			end
			Push()
		end
	end
	if Previous.SetOptions and Mirror.SetOptions then
		Object.SetOptions = function(self, List)
			Previous.SetOptions(self, List)
			Mirror:SetOptions(table.clone(List or {}))
			Push()
		end
	end
	Object.Mirror = Mirror
	self.FavMirrors[Flag] = { Object = Object, Mirror = Mirror, Group = Group, Previous = Previous, Jobs = Jobs }
	Push()
end

function Window:_Unmirror(Flag)
	local Record = self.FavMirrors[Flag]
	if not Record then
		return
	end
	self.FavMirrors[Flag] = nil
	local Object, Mirror, Group, Previous = Record.Object, Record.Mirror, Record.Group, Record.Previous
	Object.Set, Object.Callback, Object.OnKeyChanged, Object.SetOptions =
		Previous.Set, Previous.Callback, Previous.OnKeyChanged, Previous.SetOptions
	Object.Mirror = nil
	local Item = Mirror.Item
	if self.OpenDropdown == Mirror then
		Mirror:Toggle(false)
	end
	local Popup = self.ActivePopup
	if Popup and Popup.Anchor and Popup.Anchor:IsDescendantOf(Item.Frame) then
		self:ClosePopup()
	end
	if self.Listening == Mirror then
		self.Listening = nil
	end
	for _, List in { self.Binds, self.Colors } do
		local At = table.find(List, Mirror)
		if At then
			table.remove(List, At)
		end
	end
	for _, Pill in Mirror.Pills or {} do
		self.FlagOwners[Pill.Entry] = nil
	end
	if typeof(Mirror.Panel) == "Instance" then
		Mirror.Panel:Destroy()
	end
	for _, Job in Record.Jobs do
		local At = table.find(self.ResizeJobs, Job)
		if At then
			table.remove(self.ResizeJobs, At)
		end
	end
	for Index = #(self.Lockers or {}), 1, -1 do
		if self.Lockers[Index].Item == Item then
			table.remove(self.Lockers, Index)
		end
	end
	Group.Section:_RemoveItem(Item)
	Group.Count -= 1
	if Group.Count <= 0 then
		Group.Section:_Destroy()
		self.FavGroups[Group.Title] = nil
	end
end

-- Window:Favourite(element, true/false) adds or removes it; with no state it flips. Returns the new state.
function Window:Favourite(Element, State)
	if type(Element) == "string" then
		Element = self.Flags[Element]
	end
	if type(Element) ~= "table" then
		return false
	end
	Element = Element.MirrorOf or Element
	local Flag = Element.Flag
	if not Flag or not self.FavouritesOn or not Element.MenuSpec or Element.MenuSpec.Method == "PlayerList" then
		return false
	end
	local At = table.find(self.Favourites, Flag)
	if State == nil then
		State = At == nil
	end
	if State and not At then
		table.insert(self.Favourites, Flag)
		self:_Mirror(Element)
		FavouritesStore.write(self.Favourites)
	elseif not State and At then
		table.remove(self.Favourites, At)
		self:_Unmirror(Flag)
		FavouritesStore.write(self.Favourites)
	end
	return State == true
end

function Window:IsFavourite(Element)
	if type(Element) == "string" then
		Element = self.Flags[Element]
	end
	Element = type(Element) == "table" and (Element.MirrorOf or Element) or nil
	return Element ~= nil and Element.Flag ~= nil and table.find(self.Favourites, Element.Flag) ~= nil
end

function Window:_BuildElementMenu()
	local Pad, Gap, RowH = Metrics.Pad, Metrics.Gap, Metrics.InputH
	local Width = 172
	local Inner = Width - Pad * 2
	local Frame, Body, Controls = self:_PopupFrame(Width, Pad * 2 + RowH)
	local Menu = { Frame = Frame, Fader = NewGroupFader(Frame, Body, 16), Target = nil, Rows = {}, Width = Width }
	local function AddRow(Id, Icon, Text, Run)
		local Button = New("TextButton", {
			Size = Offset(Inner - 2, RowH - 2),
			Radius = Metrics.Radius,
			Border = "Outline",
			BackgroundTransparency = 0,
			Visible = false,
		}, Body)
		Interactive(Button, "Element")
		AddGradient(Button)
		table.insert(Controls, Button)
		MakeIcon(Button, Icon, 14, "Text", "Element", { Position = Offset(8, 5) })
		local Caption =
			Label(Button, { Text = Text, X = 28, RowH = RowH - 2, Right = 6, Truncate = Enum.TextTruncate.AtEnd })
		Button.MouseButton1Click:Connect(function()
			local Element = Menu.Target
			self:ClosePopup()
			if Element then
				Run(Element)
			end
		end)
		Menu.Rows[Id] = { Button = Button, Caption = Caption }
	end
	local function BindOf(Target)
		return (Target.MirrorOf or Target).Keybind
	end
	AddRow("Bind", "key", "Set Keybind", function(Target)
		local Bind = BindOf(Target)
		self:_Listen(Bind)
		-- a Favourites copy has no chip of its own to show that it is waiting
		if Target.MirrorOf then
			self:Notify({ Title = "Keybind", Text = "Press a key for " .. (Bind.Name or "it") .. ". Escape clears it." })
		end
	end)
	AddRow("Mode", "gear", "Mode: Toggle", function(Target)
		local Bind = BindOf(Target)
		Bind.Mode = Bind.Mode == "Hold" and "Toggle" or "Hold"
		Changed(Bind, Bind.Key, Bind.Mode)
	end)
	AddRow("Unbind", "reset", "Clear Keybind", function(Target)
		BindOf(Target):Set(nil)
	end)
	AddRow("Reset", "reset", "Reset", function(Element)
		Element:Reset()
	end)
	AddRow("Favourite", "check", "Favourite", function(Element)
		self:Favourite(Element)
	end)
	AddRow("Copy", "file", "Copy Flag", function(Element)
		local Owner = Element.MirrorOf or Element
		if Owner.Flag and typeof(setclipboard) == "function" then
			setclipboard(Owner.Flag)
		end
	end)
	self.ElementMenu = Menu
end

function Window:OpenElementMenu(Object, Point)
	local Menu = self.ElementMenu
	local Owner = Object.MirrorOf or Object
	local Entries = {}
	local Bind = Owner.Keybind
	if Bind then
		table.insert(Entries, "Bind")
		SetText(Menu.Rows.Bind.Caption, Bind.Key and ("Key: " .. KeyName(Bind.Key)) or "Set Keybind")
		if Bind.Key then
			table.insert(Entries, "Mode")
			table.insert(Entries, "Unbind")
			SetText(Menu.Rows.Mode.Caption, "Mode: " .. Bind.Mode)
		end
	end
	if Object.Reset then
		table.insert(Entries, "Reset")
	end
	-- A player list keeps its own player tracking, so it isn't copied into Favourites.
	if self.FavouritesOn and Owner.Flag and Owner.MenuSpec and Owner.MenuSpec.Method ~= "PlayerList" then
		table.insert(Entries, "Favourite")
	end
	if Owner.Flag and typeof(setclipboard) == "function" then
		table.insert(Entries, "Copy")
	end
	if #Entries == 0 then
		return false
	end
	local Pad, Gap, RowH = Metrics.Pad, Metrics.Gap, Metrics.InputH
	Menu.Target = Object
	for _, Row in Menu.Rows do
		Row.Button.Visible = false
	end
	for Index, Id in Entries do
		local Row = Menu.Rows[Id]
		Row.Button.Position = Offset(Pad + 1, Pad + 1 + (Index - 1) * (RowH + Gap))
		Row.Button.Visible = true
	end
	SetText(Menu.Rows.Favourite.Caption, self:IsFavourite(Owner) and "Unfavourite" or "Favourite")
	Menu.Frame.Size = Offset(Menu.Width, Pad * 2 + #Entries * RowH + (#Entries - 1) * Gap)
	return self:_OpenPopup(Menu, Object.Item.Frame, Point + Vec2(2, 2))
end

-- The element row under a right-click, if there is one. Rows are skipped when something sits on top
-- (a dialog, search, a popup, an open list) and the keybind chips keep their own menu.
function Window:_ElementMenuAt(Point)
	if not self.Visible or self.ActiveDialog or self.Search.Open or self.Listening or not self.CurrentTab then
		return false
	end
	if self.ActivePopup and Inside(self.ActivePopup.Frame, Point, 6) then
		return false
	end
	local Dropdown = self.OpenDropdown
	if Dropdown and Inside(Dropdown.Panel, Point) then
		return false
	end
	local Panel = self.ShownPanel
	local InPanel = Panel and Inside(Panel.Frame, Point)
	local Found, Area = nil, math.huge
	for Item, Object in self.MenuOwners do
		local Frame = Item.Frame
		if Item.Visible and not Item.Locked and Frame.Parent and Inside(Frame, Point) and IsShown(Frame) then
			local Usable
			if InPanel then
				Usable = Frame:IsDescendantOf(Panel.Frame)
			else
				Usable = Frame:IsDescendantOf(self.CurrentTab.Page)
					and not (Panel and Frame:IsDescendantOf(Panel.Frame))
				-- Not the part of a row that has scrolled out of its column.
				local Node = Frame.Parent
				while Usable and Node and Node ~= self.CurrentTab.Page do
					if Node:IsA("ScrollingFrame") and not Inside(Node, Point) then
						Usable = false
					end
					Node = Node.Parent
				end
			end
			if Usable then
				local Chip = Object.Chip or (Object.Keybind and Object.Keybind.Chip)
				if Chip and Chip.Visible and Inside(Chip, Point) then
					return false
				end
				local Size = Frame.AbsoluteSize
				if Size.X * Size.Y < Area then
					Found, Area = Object, Size.X * Size.Y
				end
			end
		end
	end
	if not Found then
		return false
	end
	if Dropdown then
		Dropdown:Toggle(false)
	end
	self:_HideTip()
	return self:OpenElementMenu(Found, Point)
end

return nil
