-- Categories, tabs and sections
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Pointer = require("@libraries/Interface/Pointer")
local Fader = require("@libraries/Interface/Fader")
local Icons = require("@libraries/Interface/Icons")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Metrics, Current = Theme.Metrics, Theme.Current
local Animate, Place = Animator.Animate, Animator.Place
local Bind, Refresh, SetText, New, Label = Render.Bind, Render.Refresh, Render.SetText, Render.New, Render.Label
local Hoverable = Pointer.Hoverable
local NewFader = Fader.NewFader
local MakeIcon = Icons.MakeIcon
local Window, Tab, Section, Column, KeyName =
	Controls.Window, Controls.Tab, Controls.Section, Controls.Column, Controls.KeyName
local WrapMeter = Inline.WrapMeter

function Tab:Section(Options)
	local Menu = self.Window
	local Column = self.Columns[Options.Side or 1]
	local HeaderH = Options.Description and Metrics.HeaderDescH or Metrics.HeaderH
	local Root = New("Frame", { Name = Options.Name, Size = Dim2(1, 0, 0, HeaderH) }, Column.Scroll)
	local Header = New("TextButton", { Size = Dim2(1, 0, 0, HeaderH - 8) }, Root)
	local Hovering = false
	local TitleColor = function()
		return Hovering and Current.Text or Current.InactiveText:Lerp(Current.Text, 0.35)
	end
	local Icon = MakeIcon(Header, Options.Icon or "cube", 16, TitleColor, "Tab")
	local Title = Label(Header, {
		Text = Options.Name,
		X = 27,
		Right = Options.Collapsible and 20 or 0,
		Fg = TitleColor,
		Truncate = Enum.TextTruncate.AtEnd,
	})
	local Chevron = Options.Collapsible
			and MakeIcon(Header, "chevron", 12, TitleColor, "Tab", {
				AnchorPoint = Vec2(1, 0),
				Position = Dim2(1, -3, 0, 2),
			})
		or nil
	-- wraps onto as many lines as it needs, the header grows with it (see below)
	local About = nil
	if Options.Description then
		About = New("TextLabel", {
			Fg = "InactiveText",
			Text = Options.Description,
			TextSize = 11,
			TextWrapped = true,
			Position = Offset(0, 18),
			Size = Dim2(1, 0, 0, 14),
		}, Header)
	end
	local Owner
	local Card = New("Frame", {
		Bg = "Inline",
		Active = true,
		Position = Offset(1, HeaderH + 1),
		Size = Dim2(1, -2, 0, 0),
		Radius = Metrics.CardRadius,
	}, Root)
	local Stroke = New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1 }, Card)
	Bind(Stroke, "Color", function()
		return Owner and Owner.Dragging and Current.Accent or Current.Outline
	end)
	local Body =
		New("Frame", { Position = Offset(Metrics.Pad - 1, -1), Size = Dim2(1, -(Metrics.Pad - 1) * 2, 1, 2) }, Card)
	Owner = setmetatable({
		Window = Menu,
		Tab = self,
		Column = Column,
		Name = Options.Name,
		Root = Root,
		Card = Card,
		Body = Body,
		Absent = Menu:_Unmet(Options.Needs), -- everything in it is then left out
		Items = {},
		HeaderH = HeaderH,
		TotalH = HeaderH,
		CardH = 0,
		Y = 0,
		Dragging = false,
		Dropping = false,
		Title = Title,
		Collapsible = Options.Collapsible == true,
		Collapsed = false,
		Chevron = Chevron,
	}, Section)
	table.insert(Column.Sections, Owner)
	table.insert(Menu.Sections, Owner)
	local function PaintHeader()
		Icon.Update()
		Refresh(Title)
		if Chevron then
			Chevron.Update()
		end
	end
	Hoverable(Header, function()
		Hovering = true
		PaintHeader()
	end, function()
		Hovering = false
		PaintHeader()
	end)
	Header.MouseButton1Down:Connect(function()
		Owner:_BeginDrag()
	end)
	if Owner.Collapsible then
		-- Items are clipped while the card folds, so nothing shows past its edge mid-animation.
		Card.ClipsDescendants = true
		if Options.NoSave ~= true then
			-- Configs remember whether it's folded.
			local Flag = self.Name .. "/" .. tostring(Options.Name) .. "/Collapsed"
			Owner.CollapseFlag = {
				Root = Root,
				Value = false,
				Set = function(_, Value)
					Owner:SetCollapsed(Value == true)
				end,
			}
			Menu.Flags[Flag] = Owner.CollapseFlag
		end
	end
	Owner:Layout(false)
	if Options.Collapsed then
		Owner:SetCollapsed(true, false)
	end
	if About then
		local Meter = WrapMeter(About)
		local function Fit()
			local TextH = math.max(math.ceil(Meter.TextBounds.Y), 14)
			About.Size = Dim2(1, 0, 0, TextH)
			local Height = Metrics.HeaderDescH + TextH - 14
			if Height ~= Owner.HeaderH then
				Owner.HeaderH = Height
				Header.Size = Dim2(1, 0, 0, Height - 8)
				Card.Position = Offset(1, Height + 1)
				Owner:Layout(false)
			end
		end
		Meter:GetPropertyChangedSignal("TextBounds"):Connect(Fit)
		table.insert(Menu.ResizeJobs, Fit)
		Fit()
	end
	return Owner
end

local function GuiParent(Screen)
	local Ok = false
	if typeof(gethui) == "function" then
		Ok = pcall(function()
			Screen.Parent = gethui()
		end)
	end
	if not Ok then
		Ok = pcall(function()
			Screen.Parent = game:GetService("CoreGui")
		end)
	end
	if not Ok or not Screen.Parent then
		Screen.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	end
end

local function Shift(Gui, Dy)
	if Dy ~= 0 then
		Gui.Position = Gui.Position + UDim2.fromOffset(0, Dy)
	end
end

local function Ensure(self)
	self.SidebarStart = self.SidebarStart or self.SidebarY
	self.RootTabs = self.RootTabs or {} -- tabs with no category
	self.CategoryList = self.CategoryList or {}
end

-- fn(point, direction) is offered the mouse wheel before the page scrolls, for as long as the element exists.
function Window:_OnWheel(Item, Handler)
	self.WheelTargets = self.WheelTargets or {}
	local Targets = self.WheelTargets
	table.insert(Targets, Handler)
	Item.Frame.Destroying:Once(function()
		local At = table.find(Targets, Handler)
		if At then
			table.remove(Targets, At)
		end
	end)
end

-- Recomputes every header/tab position from scratch, in category order.
function Window:Relayout()
	Ensure(self)
	local Y = self.SidebarStart
	local HasTabs, AfterCategory = false, false

	local function LayoutTab(Tab)
		Y += AfterCategory and Metrics.CategoryToTab or Metrics.TabPitch
		AfterCategory, HasTabs = false, true
		local Top = Y - Metrics.TabH / 2
		Shift(Tab.Button, Top - Tab.Y)
		Tab.Y = Top
	end

	for _, Tab in self.RootTabs do
		LayoutTab(Tab)
	end

	for _, Category in self.CategoryList do
		local Cy = Y + (HasTabs and Metrics.TabToCategory or 0)
		Shift(Category.Label, Cy - Category.Y)
		Category.Y = Cy
		Y = Cy
		AfterCategory = true

		for _, Tab in Category.Tabs do
			LayoutTab(Tab)
		end
	end

	-- keep the old fields in sync in case anything else reads them
	self.SidebarY, self.SidebarHasTabs, self.SidebarAfterCategory = Y, HasTabs, AfterCategory

	if self.CurrentTab and self.Indicator then
		Place(self.Indicator, "Position", Offset(Metrics.Pad + 1, self.CurrentTab.Y + 1), false, "Soft")
	end

	-- Tabs added after the window was sized (plugins load last) mustn't run past the window:
	-- grow to the same minimum a resize enforces.
	if self.Holder and self.Height and self.Height < self:_MinHeight() then
		if self.Moved[self.Holder] then
			self:SetSize(self.Width, self:_MinHeight())
		else
			self:_ApplySize(self.Width, self:_MinHeight())
		end
	end
end

function Window:Category(Name)
	Ensure(self)

	for _, Existing in self.CategoryList do
		if Existing.Name == Name then
			self.LastCategory = Existing
			return Existing
		end
	end

	-- created at y = 0; Relayout moves it into place
	local Category = {
		Name = Name,
		Y = 0,
		Tabs = {},
		Label = Label(self.Sidebar, {
			Fg = "InactiveText",
			Text = string.upper(Name),
			TextSize = 10,
			Weight = Enum.FontWeight.Bold,
			X = 14,
			RowH = 14,
			Y = -7,
			W = 120,
		}),
	}
	table.insert(self.CategoryList, Category)
	self.LastCategory = Category
	self:Relayout()
	return Category
end

function Window:Tab(Options)
	Ensure(self)

	local Category = Options.Category and self:Category(Options.Category) or self.LastCategory

	local Page =
		setmetatable({ Window = self, Name = Options.Name, Category = Category and Category.Name or nil, Y = 0 }, Tab)
	-- Wide = true: one column across the page, for content that needs the room (Section:Gallery)
	Page.Wide = Options.Wide == true
	local ColumnW = Page.Wide and self.ColumnW * 2 + Metrics.Pad or self.ColumnW
	local Button = New(
		"TextButton",
		{ Position = Offset(Metrics.Pad, Page.Y), Size = Offset(Metrics.TabW, Metrics.TabH), ZIndex = 2 },
		self.Sidebar
	)
	Page.Button = Button
	local Hovering = false
	local IsActive = function()
		return self.CurrentTab == Page
	end
	local Color = function()
		return (IsActive() or Hovering) and Current.Text or Current.InactiveText
	end
	local Hole = function()
		return IsActive() and Current.Element or Current.Background
	end
	Page.Icon = MakeIcon(Button, Options.Icon or "cube", 14, Color, Hole, { Position = Offset(12, 6) })
	Page.Label = Label(Button, {
		Text = Options.Name,
		X = 36,
		TextSize = 13,
		RowH = Metrics.TabH,
		Fg = Color,
		Right = 6,
		Truncate = Enum.TextTruncate.AtEnd,
	})
	Page.LabelY = Page.Label.Position.Y.Offset

	-- built in the park, SelectTab brings it into the window (see where Park is made)
	Page.Page = New("Frame", { Name = Options.Name, Size = Dim2(1, 0, 1, 0), Visible = false }, self.Park)
	Page.Columns = {}
	for Index = 1, Page.Wide and 1 or 2 do
		local Scroll = New("ScrollingFrame", {
			Position = Offset(Metrics.Pad + (Index - 1) * (self.ColumnW + Metrics.Pad), 0),
			Size = Dim2(0, ColumnW, 1, 0),
			ScrollBarThickness = 0,
			CanvasSize = Offset(0, 0),
			ScrollingEnabled = not UserInputService.MouseEnabled,
			ClipsDescendants = true,
		}, Page.Page)
		local Lane = setmetatable({
			Scroll = Scroll,
			Sections = {},
			Target = 0,
			ContentH = 0,
			Tab = Page,
			ShowTop = false,
			ShowBottom = false,
		}, Column)
		local function Edge(Position, Rotation)
			local Frame = New(
				"Frame",
				{ Bg = "Tab", BackgroundTransparency = 1, Position = Position, Size = Offset(ColumnW, 14), ZIndex = 4 },
				Page.Page
			)
			New("UIGradient", { Rotation = Rotation, Transparency = NumberSequence.new(1, 0) }, Frame)
			return Frame
		end
		local EdgeX = Metrics.Pad + (Index - 1) * (self.ColumnW + Metrics.Pad)
		Lane.FadeTop, Lane.FadeBottom = Edge(Offset(EdgeX, 0), 270), Edge(Dim2(0, EdgeX, 1, -14), 90)
		table.insert(self.Columns, Lane)
		Page.Columns[Index] = Lane
	end

	local function Paint()
		Page.Icon.Update()
		Refresh(Page.Label)
		Animate(Page.Label, "Position", Offset(Hovering and not IsActive() and 38 or 36, Page.LabelY), "Smooth")
	end
	Page.Paint = Paint
	Hoverable(Button, function()
		Hovering = true
		Paint()
	end, function()
		Hovering = false
		Paint()
	end)
	Button.MouseButton1Click:Connect(function()
		self:SelectTab(Page)
	end)
	table.insert(self.Tabs, Page)

	table.insert(Category and Category.Tabs or self.RootTabs, Page)
	self:Relayout() -- positions the button, and moves any tabs below it down

	if not self.CurrentTab then
		self:SelectTab(Page, true)
	end
	return Page
end

function Window:SelectTab(Tab, Instant)
	if self.CurrentTab == Tab then
		return
	end
	local Previous = self.CurrentTab
	self.CurrentTab = Tab
	self:CloseFloating()
	SetText(self.PageTitle, Tab.Name)
	if Previous then
		Previous.Page.Visible = false
		Previous.Page.Parent = self.Park
		Previous.Paint()
	end
	Tab.Page.Parent = self.Pages
	Tab.Page.Visible = true
	Tab.Paint()
	self.Indicator.Visible = true
	Place(self.Indicator, "Position", Offset(Metrics.Pad + 1, Tab.Y + 1), not Instant, "Soft")
	if not Instant then
		self.Veil.BackgroundTransparency = 0
		Animate(self.Veil, "BackgroundTransparency", 1, "Soft")
		Tab.Page.Position = Offset(0, 10)
		Animate(Tab.Page, "Position", Offset(0, 0), "Soft")
	end
end

function Window:SetHotkeyActive(Object, Active)
	local Entry = self.HotkeyEntries[Object]
	local ShouldShow = Active and Object.Key ~= nil
	if ShouldShow and not Entry then
		local Frame = New("Frame", {
			Bg = "Background",
			Size = Offset(40, 24),
			Radius = Metrics.FloatRadius,
			Border = "Outline",
			Visible = false,
		}, self.Hotkeys)
		New(
			"Frame",
			{ Bg = "Accent", Position = Offset(1, 5), Size = Offset(2, 14), Radius = Metrics.SmallRadius },
			Frame
		)
		-- Wider than any key name: the frame is sized from this label's bounds, so the label is not.
		local Text =
			Label(Frame, { TextSize = 12, X = Metrics.Pad, W = 1000, RowH = 24, Weight = Enum.FontWeight.SemiBold })
		Entry = { Frame = Frame, Label = Text, Fader = NewFader(Frame) }
		self.HotkeyEntries[Object] = Entry
		table.insert(self.HotkeyOrder, Object)
		Text:GetPropertyChangedSignal("TextBounds"):Connect(function()
			Frame.Size = Offset(math.ceil(Text.TextBounds.X) + Metrics.Pad * 2, 24)
		end)
		SetText(Text, (Object.Name or "Key") .. " - " .. KeyName(Object.Key))
		Frame.Size = Offset(math.ceil(Text.TextBounds.X) + Metrics.Pad * 2, 24)
		Frame.Position = Offset(-14, 33 * #self.HotkeyOrder + 1)
		Entry.Fader:Show()
	elseif Entry and ShouldShow then
		SetText(Entry.Label, (Object.Name or "Key") .. " - " .. KeyName(Object.Key))
		return
	elseif Entry then
		self.HotkeyEntries[Object] = nil
		table.remove(self.HotkeyOrder, table.find(self.HotkeyOrder, Object))
		Animate(Entry.Frame, "Position", Offset(-14, Entry.Frame.Position.Y.Offset), "Smooth")
		Entry.Fader:Hide(function()
			Entry.Frame:Destroy()
		end)
	else
		return
	end
	for Index, Key in self.HotkeyOrder do
		Animate(self.HotkeyEntries[Key].Frame, "Position", Offset(1, 33 * Index + 1), "Settle")
	end
end

return {
	GuiParent = GuiParent,
}
