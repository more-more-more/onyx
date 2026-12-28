-- Moving a section by its header
local State = require("@libraries/Interface/State")
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Pointer = require("@libraries/Interface/Pointer")
local Fader = require("@libraries/Interface/Fader")
local Controls = require("@libraries/Interface/Controls")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Metrics = Theme.Metrics
local Animate, Place = Animator.Animate, Animator.Place
local Refresh, New = Render.Refresh, Render.New
local MousePos, ToLayer, BeginDrag = Pointer.MousePos, Pointer.ToLayer, Pointer.BeginDrag
local NewFader = Fader.NewFader
local Section = Controls.Section

function Section:_BeginDrag()
	if self.Dropping then
		return
	end
	local Menu, Start = self.Window, MousePos()
	local Grab = Start - self.Root.AbsolutePosition
	local Stroke = self.Card:FindFirstChildOfClass("UIStroke")
	local Lifted, Ghost, GhostFader = false, nil, nil

	local function SlotPosition(Column)
		return Column.Scroll.AbsolutePosition + Vec2(0, self.Y - Column.Scroll.CanvasPosition.Y)
	end

	local function TargetFor(Point)
		local Page = self.Tab
		local Left, Right = Page.Columns[1], Page.Columns[2]
		local Column = Left
		if
			Right
			and Point.X
				>= (Left.Scroll.AbsolutePosition.X + Left.Scroll.AbsoluteSize.X + Right.Scroll.AbsolutePosition.X) / 2
		then
			Column = Right
		end
		local Current = table.find(Column.Sections, self)
		local Index = 1
		for Position, Other in Column.Sections do
			if Other ~= self then
				local Middle = Column.Scroll.AbsolutePosition.Y
					- Column.Scroll.CanvasPosition.Y
					+ Other.Y
					+ Other.TotalH / 2
				-- A dead zone either side of each midpoint stops sections trading places repeatedly.
				local Bias = (Current and Position < Current) and -14 or 14
				if Point.Y > Middle + Bias then
					Index += 1
				end
			end
		end
		return Column, Index
	end

	local function Lift()
		Lifted = true
		self.Dragging, self.PlacedY, self.PlacedH = true, nil, nil
		Menu:CloseFloating()
		local Absolute, Size = self.Root.AbsolutePosition, self.Root.AbsoluteSize
		local Layer = ToLayer(Absolute)
		self.Root.Parent = Menu.DragLayer
		self.Root.Size = Offset(Size.X, self.TotalH)
		self.Root.Position = Offset(Layer.X, Layer.Y)
		Refresh(Stroke)
		Ghost = New("Frame", {
			Bg = "Accent",
			BackgroundTransparency = 0.92,
			Radius = Metrics.CardRadius,
			Border = "Accent",
			Position = Offset(Layer.X, Layer.Y),
			Size = Offset(Size.X, self.TotalH),
			ZIndex = -1,
		}, Menu.DragLayer)
		GhostFader = NewFader(Ghost)
		Ghost.Visible = false
		GhostFader:Show(nil, "Fast")
	end

	local function Move(Point)
		if not Lifted then
			if (Point - Start).Magnitude < 5 then
				return
			end
			Lift()
		end
		local Goal = ToLayer(Point - Grab)
		Place(self.Root, "Position", Offset(Goal.X, Goal.Y), not State.Instant, "Follow")
		local Column, Index = TargetFor(Point)
		local Current = table.find(Column.Sections, self)
		if Column ~= self.Column or Current ~= Index then
			local Previous = self.Column
			table.remove(Previous.Sections, table.find(Previous.Sections, self))
			table.insert(Column.Sections, math.min(Index, #Column.Sections + 1), self)
			self.Column = Column
			if Previous ~= Column then
				Previous:Layout(true)
			end
			Column:Layout(true)
		end
	end

	local function Frame(Point)
		if not Lifted then
			return
		end
		-- Scroll the column while the pointer rests near its top or bottom edge.
		local Column = self.Column
		local Scroll = Column.Scroll
		local Top, Bottom = Scroll.AbsolutePosition.Y, Scroll.AbsolutePosition.Y + Scroll.AbsoluteSize.Y
		if Point.X >= Scroll.AbsolutePosition.X and Point.X <= Scroll.AbsolutePosition.X + Scroll.AbsoluteSize.X then
			if Point.Y < Top + 36 then
				Column:ScrollTo(Column.Target - 8)
			elseif Point.Y > Bottom - 36 then
				Column:ScrollTo(Column.Target + 8)
			end
		end
		local Slot = ToLayer(SlotPosition(Column))
		Animate(Ghost, "Position", Offset(Slot.X, Slot.Y), "Smooth")
	end

	BeginDrag(Move, function()
		if not Lifted then
			-- A press that never moved is a click: it folds a collapsible section.
			if self.Collapsible then
				self:SetCollapsed(not self.Collapsed)
			end
			return
		end
		local Column = self.Column
		Column:Layout(true)
		self.Dragging = false
		self.Dropping = true
		Refresh(Stroke)
		local Goal = ToLayer(SlotPosition(Column))
		local Doomed = Ghost
		GhostFader:Hide(function()
			Doomed:Destroy()
		end)
		Animate(self.Root, "Position", Offset(Goal.X, Goal.Y), "Smooth", {
			Done = function()
				self.Dropping = false
				self.Root.Parent = Column.Scroll
				self.Root.Size = Dim2(1, 0, 0, self.TotalH)
				self.Root.Position = Offset(0, self.Y)
			end,
		})
	end, Frame)
end

return nil
