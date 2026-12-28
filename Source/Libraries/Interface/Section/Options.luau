-- DependsOn, Tooltip, Locked, Needs and Warning, which every element accepts
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Pointer = require("@libraries/Interface/Pointer")
local Fader = require("@libraries/Interface/Fader")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")
local Dropdown = require("@libraries/Interface/Section/Dropdown")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local FULL = 99
local Metrics = Theme.Metrics
local Animate, Place = Animator.Animate, Animator.Place
local New = Render.New
local Hoverable = Pointer.Hoverable
local NewFader = Fader.NewFader
local Window, Section = Controls.Window, Controls.Section
local LayoutSlots = Inline.LayoutSlots
local OptionList = Dropdown.OptionList

-- DependsOn: an element shows only while another one is on. Checked once a frame by the window,
-- which costs a few table reads per dependent element.
local function ValueIsOn(Value)
	if type(Value) == "table" then
		return next(Value) ~= nil
	end
	return Value ~= nil and Value ~= false
end

-- missing: the answer while the source element doesn't exist yet.
local function ConditionCheck(Menu, Source, Wanted, Missing)
	if type(Source) == "function" then
		return Source
	end
	local Options = OptionList(Wanted)
	return function()
		local Object = type(Source) == "string" and Menu.Flags[Source] or Source
		if type(Object) ~= "table" then
			return Missing
		end -- not created yet
		local Value = Object.Value
		if Wanted == nil then
			return ValueIsOn(Value)
		end
		for _, Option in Options do
			if type(Value) == "table" then
				if Value[Option] then
					return true
				end
			elseif Value == Option then
				return true
			end
		end
		return false
	end
end

local function DependsCheck(Menu, Options)
	return ConditionCheck(Menu, Options.DependsOn, Options.DependsValue, true) -- shown until it exists
end

-- skipLayout: the caller lays the section out itself, after changing several items at once.
local function SetItemShown(Item, Shown, Animated, SkipLayout)
	if Item.Visible == Shown then
		return
	end
	Item.Visible = Shown
	Item.Fader = Item.Fader or NewFader(Item.Frame)
	if Shown then
		Item.Frame.Visible = true
		if Animated then
			Item.Fader:Show(nil, "Fast")
		end
	elseif Animated then
		Item.Fader:Hide(function()
			if not Item.Visible then
				Item.Frame.Visible = false
			end
		end, "Fast")
	else
		Item.Frame.Visible = false
	end
	local Menu = Item.Section.Window
	if Shown then
		Menu:ClosePopup()
	else
		Menu:CloseFloating(true)
	end
	if not SkipLayout then
		Item.Section:Layout(Animated)
	end
end

local function AttachDepends(Section, Item, Options)
	local Menu = Section.Window
	local Entry = { Item = Item, Check = DependsCheck(Menu, Options) }
	-- A condition that errors leaves the element shown rather than breaking the frame loop.
	function Entry:Evaluate()
		local Ok, Shown = pcall(self.Check)
		return not Ok or (Shown and true or false)
	end
	function Entry:Update(SkipLayout)
		SetItemShown(self.Item, self:Evaluate(), true, SkipLayout)
	end
	table.insert(Menu.Dependents, Entry)
	SetItemShown(Item, Entry:Evaluate(), false)
end

-- Tooltip: a short hint shown after hovering an element for a moment.
local function AttachTooltip(Menu, Item, Text)
	Hoverable(Item.Frame, function()
		if not Item.Locked then
			Menu:_ShowTip(Item, Text)
		end
	end, function()
		Menu:_HideTip(Item)
	end)
end

-- Locked: a dimmed overlay over the row eats every click, drag and hover, and shows the reason as a
-- tooltip. The lock is on while SetLocked / Locked says so or the LockedWhen condition is true.
local LOCK_DIM = 0.55

local function ApplyLock(Menu, Item)
	local On = (Item.LockManual or Item.LockCond) and true or false
	local Overlay = Item.LockOverlay
	if On == (Item.Locked == true) and (Overlay or not On) then
		return
	end
	local First = not Item.LockReady
	Item.Locked = On
	if Item.Object then
		Item.Object.Locked = On
	end
	if On then
		Menu:CloseFloating(true)
		Menu:_HideTip()
		if not Overlay then
			Overlay = New("TextButton", {
				Name = "Locked",
				Bg = "Background",
				Size = Dim2(1, 0, 1, 0),
				ZIndex = 40,
				Active = true,
				BackgroundTransparency = 1,
			}, Item.Frame)
			Item.LockOverlay = Overlay
			Hoverable(Overlay, function()
				if Item.LockedReason and Item.LockedReason ~= "" then
					Menu:_ShowTip(Item, Item.LockedReason)
				end
			end, function()
				Menu:_HideTip(Item)
			end)
		end
		Overlay.Visible = true
		Place(Overlay, "BackgroundTransparency", LOCK_DIM, not First)
	elseif Overlay then
		Menu:_HideTip(Item)
		Animate(Overlay, "BackgroundTransparency", 1, "Fast", {
			Done = function()
				if not Item.Locked then
					Overlay.Visible = false
				end
			end,
		})
	end
end

local function AttachLocked(Section, Item, Object, Options)
	local Menu = Section.Window
	Item.Object = Object
	Item.LockedReason = Options.LockedReason
	Item.LockManual = Options.Locked == true
	function Object:SetLocked(Locked, Reason)
		if Reason ~= nil then
			Item.LockedReason = Reason
		end
		Item.LockManual = Locked and true or false
		ApplyLock(Menu, Item)
	end
	if Options.LockedWhen ~= nil then
		local Entry = { Item = Item, Check = ConditionCheck(Menu, Options.LockedWhen, Options.LockedValue, false) }
		function Entry:Evaluate()
			local Ok, Locked = pcall(self.Check)
			return Ok and Locked and true or false
		end
		Menu.Lockers = Menu.Lockers or {}
		table.insert(Menu.Lockers, Entry)
		Item.LockCond = Entry:Evaluate()
	end
	Object.Locked = false
	ApplyLock(Menu, Item)
	Item.LockReady = true
end

-- Warning: an element that could get the user noticed. Not a dialog: a mark that stays on the row.
local WarningColor = Color3.fromRGB(236, 170, 72)
local WarningText = "This could be detected, and might cause rubberbanding."

local function AttachWarning(Item)
	Item.Warned = true
	local Caption = Item.Label or Item.Caption
	if not Caption then
		return
	end
	local Badge = New("Frame", {
		Name = "Warning",
		BackgroundTransparency = 0,
		BackgroundColor3 = WarningColor,
		Size = Offset(12, 12),
		Radius = FULL,
	}, Item.Frame)
	New("TextLabel", {
		Fg = function()
			return Color3.fromRGB(30, 22, 10)
		end,
		TextSize = 10,
		Text = "!",
		Weight = Enum.FontWeight.Bold,
		TextXAlignment = Enum.TextXAlignment.Center,
		Size = Dim2(1, 0, 1, 0),
	}, Badge)
	-- A live client can go without ever reporting a name's TextBounds, leaving them at 0: the badge then lay on the
	-- name. TextService measures without the label having been drawn, and until either has answered the badge waits.
	local Measured = 0
	local function Follow()
		local Width = Caption.TextBounds.X
		if Width <= 0 then
			local Box = Caption.AbsoluteSize.X
			Width = if Box > 0 then math.min(Measured, Box) else Measured
		end
		Badge.Visible = Width > 0
		Badge.Position = Offset(math.ceil(Width) + 5, Floor((Metrics.Row - 12) / 2))
	end
	local function Measure()
		task.spawn(function()
			local Ok, Bounds = pcall(function()
				local Params = Instance.new("GetTextBoundsParams")
				Params.Text, Params.Font, Params.Size, Params.Width =
					Caption.Text, Caption.FontFace, Caption.TextSize, 1000
				return game:GetService("TextService"):GetTextBoundsAsync(Params)
			end)
			if Ok then
				Measured = Bounds.X
				Follow()
			end
		end)
	end
	Caption:GetPropertyChangedSignal("TextBounds"):Connect(Follow)
	Caption:GetPropertyChangedSignal("Text"):Connect(Measure)
	Caption:GetPropertyChangedSignal("FontFace"):Connect(Measure)
	Follow()
	Measure()
	if Item.Label then
		LayoutSlots(Item)
	end
end

-- Needs: what the executor has to be able to do for an element to work, a name or a list of names looked up in the
-- window's Supports. One that cannot work is still built, so that what reads its flag finds it, and is then taken off
-- the menu for good: off if it is a toggle, whatever a config says, and not found by search or favourites.
function Window:_Unmet(Needs)
	if Needs == nil or not self.Supports then
		return false
	end
	for _, Name in if type(Needs) == "table" then Needs else { Needs } do
		if not self.Supports[Name] then
			return true
		end
	end
	return false
end

function Window:_TakeAway(Item, Object)
	Item.Absent, Object.Absent = true, true
	if type(Object.Value) == "boolean" and Object.Set then
		Object:Set(false, true)
		function Object:Set() end
	end
	Item.Visible = false
	Item.Frame.Visible = false
	Item.Section:Layout(false)
end

-- once the menu is built: a section with nothing left in it goes, and a tab with no section left
function Window:Prune()
	local Emptied = {}
	for Index = #self.Sections, 1, -1 do
		local Section = self.Sections[Index]
		local Gone = #Section.Items > 0
		for _, Item in Section.Items do
			if not Item.Absent then
				Gone = false
				break
			end
		end
		if Gone then
			table.remove(self.Sections, Index)
			Section.Root.Visible = false
			local Column = Section.Column
			table.remove(Column.Sections, table.find(Column.Sections, Section))
			Column:Layout(false)
			Emptied[Section.Tab] = true
		end
	end

	for Tab in Emptied do
		local Left = 0
		for _, Column in Tab.Columns do
			Left += #Column.Sections
		end
		if Left > 0 then
			continue
		end

		Tab.Button.Visible = false
		table.remove(self.Tabs, table.find(self.Tabs, Tab))
		for _, Category in self.CategoryList do
			local Index = table.find(Category.Tabs, Tab)
			if Index then
				table.remove(Category.Tabs, Index)
				if #Category.Tabs == 0 then
					Category.Label.Visible = false
					table.remove(self.CategoryList, table.find(self.CategoryList, Category))
				end
				break
			end
		end
		local Index = table.find(self.RootTabs, Tab)
		if Index then
			table.remove(self.RootTabs, Index)
		end

		if self.CurrentTab == Tab then
			Tab.Page.Visible = false
			Tab.Page.Parent = self.Park
			self.CurrentTab = nil
			if self.Tabs[1] then
				self:SelectTab(self.Tabs[1], true)
			end
		end
	end

	if next(Emptied) then
		self:Relayout()
	end
end

-- Every element accepts DependsOn, Tooltip and Warning, applied after it's built.
for _, Method in
	{
		"Toggle",
		"Label",
		"Keybind",
		"Colorpicker",
		"Slider",
		"RangeSlider",
		"Number",
		"Dropdown",
		"Chips",
		"Button",
		"Textbox",
		"Listbox",
		"Paragraph",
		"Segmented",
		"PlayerDropdown",
		"PlayerList",
		"Divider",
	}
do
	local Build = Section[Method]
	Section[Method] = function(Owner, Options, ...)
		local Object = Build(Owner, Options, ...)
		local Item = type(Options) == "table" and type(Object) == "table" and Object.Item
		if Item and (Owner.Absent or Owner.Window:_Unmet(Options.Needs)) then
			Owner.Window:_TakeAway(Item, Object)
		elseif Item then
			local Tip = Options.Tooltip
			if Options.Warning then
				local Reason = type(Options.Warning) == "string" and Options.Warning or WarningText
				Tip = Tip and (Tip .. "\n\n" .. Reason) or Reason
				AttachWarning(Item)
			end
			if Tip then
				AttachTooltip(Owner.Window, Item, Tip)
			end
			Owner.Window:_Track(Method, Owner, Options, Object)
			if Options.DependsOn ~= nil then
				AttachDepends(Owner, Item, Options)
			end
			AttachLocked(Owner, Item, Object, Options)
		end
		return Object
	end
end

return {
	SetItemShown = SetItemShown,
	ApplyLock = ApplyLock,
}
