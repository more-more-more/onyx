-- Dragging and resizing the window
local State = require("@libraries/Interface/State")
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Pointer = require("@libraries/Interface/Pointer")
local Icons = require("@libraries/Interface/Icons")
local Controls = require("@libraries/Interface/Controls")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Round = math.round
local Metrics, Current = Theme.Metrics, Theme.Current
local Snap, Place = Animator.Snap, Animator.Place
local New = Render.New
local ShadowParents = Shading.ShadowParents
local IsClick, MousePos, Inside, BeginDrag, Hoverable =
	Pointer.IsClick, Pointer.MousePos, Pointer.Inside, Pointer.BeginDrag, Pointer.Hoverable
local MakeIcon = Icons.MakeIcon
local Window = Controls.Window

function Window:_Clamped(Target, X, Y)
	local Screen, Size, Anchor = self.Screen.AbsoluteSize, Target.AbsoluteSize, Target.AnchorPoint
	local Keep = math.min(60, Size.X)
	local Left = math.clamp(X - Anchor.X * Size.X, Keep - Size.X, math.max(Keep - Size.X, Screen.X - Keep))
	local Top = math.clamp(Y - Anchor.Y * Size.Y, 0, math.max(0, Screen.Y - 30))
	return Offset(Round(Left + Anchor.X * Size.X), Round(Top + Anchor.Y * Size.Y))
end

function Window:_ModalPosition(OffsetY)
	return Offset(Floor((self.Width - 420) / 2), Floor((self.Height - 340) / 2) + OffsetY)
end

-- Sizes stay even so a centre anchor still lands on whole pixels.
local function EvenClamp(Value, Minimum, Maximum)
	local Clamped = math.clamp(Floor(Value), Minimum, math.max(Minimum, Maximum))
	return Clamped - Clamped % 2
end

-- The tab list must fit, however many tabs were added.
function Window:_MinHeight()
	local Needed = math.ceil(self.SidebarY + Metrics.TabH / 2 + Metrics.Pad)
	return EvenClamp(math.max(self.MinSize.Y, Needed + Needed % 2), 0, math.huge)
end

function Window:_ApplySize(Width, Height)
	self.Width, self.Height = Width, Height
	self.ColumnW = (Width - Metrics.ContentX - Metrics.Pad * 3) / 2
	self.Holder.Size = Offset(Width, Height)
	self.Park.Size = Offset(Width - Metrics.ContentX, Height - Metrics.TopH - Metrics.Pad)
	for _, Tab in self.Tabs do
		local ColumnW = Tab.Wide and self.ColumnW * 2 + Metrics.Pad or self.ColumnW
		for Index, Column in Tab.Columns do
			local X = Metrics.Pad + (Index - 1) * (self.ColumnW + Metrics.Pad)
			Column.Scroll.Position = Offset(X, 0)
			Column.Scroll.Size = Dim2(0, ColumnW, 1, 0)
			Column.FadeTop.Position, Column.FadeTop.Size = Offset(X, 0), Offset(ColumnW, 14)
			Column.FadeBottom.Position, Column.FadeBottom.Size = Dim2(0, X, 1, -14), Offset(ColumnW, 14)
			Column:ClampScroll()
			if Column.Scroll.CanvasPosition.Y > Column.Target then
				Snap(Column.Scroll, "CanvasPosition", Vec2(0, Column.Target))
			end
		end
	end
	for _, Job in self.ResizeJobs do
		Job()
	end
	if self.Search and not self.Search.Open then
		self.Search.Modal.Position = self:_ModalPosition(0)
	end
end

-- Resizes from code, keeping the window's top-left corner where it is.
function Window:SetSize(Width, Height)
	Width = EvenClamp(Width, self.MinSize.X, math.huge)
	Height = EvenClamp(Height, self:_MinHeight(), math.huge)
	local Position = self.Holder.Position
	Snap(
		self.Holder,
		"Position",
		Offset(Position.X.Offset + (Width - self.Width) / 2, Position.Y.Offset + (Height - self.Height) / 2)
	)
	self.Moved[self.Holder] = true
	self:_ApplySize(Width, Height)
	if self.Places.Window then
		self:_NotePlace(self.Holder)
		self:_SavePlaces()
	end
end

function Window:_BeginResize(AxisX, AxisY, OnEnd)
	if self.Search.Open then
		return
	end
	self:CloseFloating()
	local Start, StartW, StartH = MousePos(), self.Width, self.Height
	local MinHeight = self:_MinHeight()
	local Position = self.Holder.Position
	local Left, Top = Position.X.Offset - StartW / 2, Position.Y.Offset - StartH / 2
	BeginDrag(function(Point)
		local Delta, Screen = Point - Start, self.Screen.AbsoluteSize
		local Width = AxisX == 1 and EvenClamp(StartW + Delta.X, self.MinSize.X, Screen.X - Left - 4) or StartW
		local Height = AxisY == 1 and EvenClamp(StartH + Delta.Y, MinHeight, Screen.Y - Top - 4) or StartH
		if Width == self.Width and Height == self.Height then
			return
		end
		self.Moved[self.Holder] = true
		Snap(self.Holder, "Position", Offset(Left + Width / 2, Top + Height / 2))
		self:_ApplySize(Width, Height)
		self:_NotePlace(self.Holder)
	end, function()
		self:_SavePlaces()
		if OnEnd then
			OnEnd()
		end
	end)
end

function Window:_BuildResize()
	local Hovering, Resizing = 0, false
	local Color = function()
		return (Hovering > 0 or Resizing) and Current.InactiveText or Current.Outline
	end
	local Grip = MakeIcon(
		self.Root,
		"grip",
		12,
		Color,
		"Tab",
		{ AnchorPoint = Vec2(1, 1), Position = Dim2(1, -2, 1, -2), ZIndex = 15 }
	)
	local function Handle(Name, Position, Size, Anchor, AxisX, AxisY)
		local Button = New(
			"TextButton",
			{ Name = Name, AnchorPoint = Anchor, Position = Position, Size = Size, ZIndex = 16 },
			self.Root
		)
		Hoverable(Button, function()
			Hovering += 1
			Grip.Update()
		end, function()
			Hovering -= 1
			Grip.Update()
		end)
		Button.MouseButton1Down:Connect(function()
			Resizing, self.Resizing = true, true
			Grip.Update()
			self:_BeginResize(AxisX, AxisY, function()
				Resizing, self.Resizing = false, false
				Grip.Update()
			end)
		end)
		table.insert(self.ResizeHandles, Button)
	end
	Handle("ResizeRight", Dim2(1, 3, 0, 12), Dim2(0, 6, 1, -30), Vec2(1, 0), 1, 0)
	Handle("ResizeBottom", Dim2(0, 12, 1, 3), Dim2(1, -30, 0, 6), Vec2(0, 1), 0, 1)
	Handle("ResizeCorner", Dim2(1, 3, 1, 3), Offset(18, 18), Vec2(1, 1), 1, 1)
end

function Window:IsDragging()
	return State.DragDepth > 0
end

-- Turns the window and popup shadows off or on. UIShadow is new, and its blur can cost a lot to draw
-- on some machines; this is also a quick way to see whether it's behind a frame-rate drop.
function Window:SetShadows(Enabled)
	self.ShadowsOff = not Enabled
	for Shadow, Parent in ShadowParents do
		Shadow.Parent = Enabled and Parent or nil
	end
end

function Window:SetInstant(Enabled)
	State.Instant = Enabled == true
end

function Window:_MakeDraggable(Handle, Target, Allowed)
	Handle.InputBegan:Connect(function(Input)
		if not IsClick(Input) then
			return
		end
		local Start, Origin = MousePos(), Target.Position
		if Allowed and not Allowed(Start) then
			return
		end
		BeginDrag(function(Point)
			local Delta = Point - Start
			if Delta.Magnitude < 1 and not self.Moved[Target] then
				return
			end
			self.Moved[Target] = true
			local Goal = self:_Clamped(Target, Origin.X.Offset + Delta.X, Origin.Y.Offset + Delta.Y)
			self:_NotePlace(Target, Goal)
			Place(Target, "Position", Goal, not State.Instant, "Follow")
		end, function()
			if self.Moved[Target] then
				self:_SavePlaces()
			end
		end)
	end)
end

-- Input can reach the window background through anything above it, so check the pointer directly.
function Window:_OverControl(Point)
	if self.Search.Open then
		return true
	end
	if self.OpenDropdown and Inside(self.OpenDropdown.Panel, Point) then
		return true
	end
	if self.ActivePopup and Inside(self.ActivePopup.Frame, Point) then
		return true
	end
	if self.ShownPanel and Inside(self.ShownPanel.Frame, Point) then
		return true
	end
	if Inside(self.SearchButton, Point) then
		return true
	end
	for _, Handle in self.ResizeHandles do
		if Inside(Handle, Point) then
			return true
		end
	end
	for _, Tab in self.Tabs do
		if Inside(Tab.Button, Point) then
			return true
		end
	end
	if self.CurrentTab then
		for _, Column in self.CurrentTab.Columns do
			if Inside(Column.Scroll, Point) then
				for _, Section in Column.Sections do
					if Inside(Section.Root, Point) then
						return true
					end
				end
			end
		end
	end
	return false
end

return {
	EvenClamp = EvenClamp,
}
