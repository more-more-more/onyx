local Theme = require("@libraries/Interface/Theme")
local Render = require("@libraries/Interface/Render")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Controls = require("@libraries/Interface/Controls")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local FULL = 99
local Metrics, Current = Theme.Metrics, Theme.Current
local Bind, Refresh, SetText, New, Label = Render.Bind, Render.Refresh, Render.SetText, Render.New, Render.Label
local AddListeners, Changed = Events.AddListeners, Events.Changed
local Inside, Hoverable = Pointer.Inside, Pointer.Hoverable
local Section = Controls.Section

-- A scrolling grid of cards, each with a picture drawn into its own ViewportFrame.
-- Items are { Key, Name, Color?, Tag?, Note?, Draw?(viewport) }. There are only as many cards as fit in view and a
-- little over: they are moved along as you scroll, so a long list costs no more than a short one.
function Section:Gallery(Options)
	local Menu = self.Window
	local Columns, CellH, Gap = Options.Columns or 4, Options.CellHeight or 84, Metrics.Gap
	local Height = Options.Height or (3 * CellH + 2 * Gap)
	local Pitch = CellH + Gap
	local Count = (math.ceil(Height / Pitch) + 1) * Columns
	local Item = self:_Item(Height, "Gallery", Options.Name, false)
	local Object = { Item = Item, Items = {}, Value = nil, Callback = Options.Callback }
	AddListeners(Object)

	local Scroll = New("ScrollingFrame", {
		Size = Dim2(1, 0, 1, 0),
		CanvasSize = Offset(0, 0),
		ClipsDescendants = true,
		ScrollingDirection = Enum.ScrollingDirection.Y,
	}, Item.Frame)
	Scroll.ScrollBarThickness, Scroll.ScrollBarImageTransparency = 3, 0
	Bind(Scroll, "ScrollBarImageColor3", "Accent")
	-- in from the edges so the outlines are not clipped, and clear of the scroll bar
	local Grid = New("Frame", { Position = Offset(1, 1), Size = Dim2(1, -8, 0, 0) }, Scroll)
	local Empty = Label(
		Item.Frame,
		{ Fg = "InactiveText", Text = Options.Empty or "Nothing here yet", TextSize = 13, X = 10, Y = 8, Right = 8 }
	)

	local Cards = {}

	local function Paint()
		for _, Card in Cards do
			Refresh(Card.Button)
			Refresh(Card.Stroke)
			Refresh(Card.Name)
		end
	end

	for Index = 1, Count do
		local Card = { Entry = nil, Hover = false }
		local function Chosen()
			return Card.Entry ~= nil and Card.Entry.Key == Object.Value
		end

		Card.Button = New("TextButton", {
			Bg = function()
				return Card.Hover and Current.HoveredElement or Current.Element
			end,
			Size = Dim2(1 / Columns, -math.ceil(Gap * (Columns - 1) / Columns), 0, CellH),
			Radius = Metrics.CardRadius,
			Visible = false,
		}, Grid)
		Card.Stroke = New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1 }, Card.Button)
		Bind(Card.Stroke, "Color", function()
			return Chosen() and Current.Accent or Current.Outline
		end)
		Card.View = New("ViewportFrame", { Position = Offset(4, 9), Size = Dim2(1, -8, 1, -31) }, Card.Button)
		Card.Name = Label(Card.Button, {
			X = 8,
			Y = CellH - 23,
			TextSize = 11,
			RowH = 16,
			Right = 6,
			Truncate = Enum.TextTruncate.AtEnd,
			Fg = function()
				return Chosen() and Current.Text or Current.InactiveText
			end,
		})
		Card.Tag = Label(
			Card.Button,
			{ Fg = "Accent", X = 6, Y = 3, TextSize = 9, RowH = 10, W = 50, Weight = Enum.FontWeight.Bold, ZIndex = 2 }
		)
		Card.Note =
			Label(Card.Button, { Fg = "InactiveText", X = 6, Y = 3, TextSize = 9, RowH = 10, Right = 6, ZIndex = 2 })
		Card.Note.TextXAlignment = Enum.TextXAlignment.Right
		-- the item's own color along the bottom
		Card.Bar = New(
			"Frame",
			{ BackgroundTransparency = 0, Position = Dim2(0, 8, 1, -4), Size = Dim2(1, -16, 0, 2), Radius = FULL },
			Card.Button
		)

		Hoverable(Card.Button, function()
			Card.Hover = true
			Refresh(Card.Button)
		end, function()
			Card.Hover = false
			Refresh(Card.Button)
		end)
		Card.Button.MouseButton1Click:Connect(function()
			if Card.Entry then
				Object:Set(Card.Entry.Key)
			end
		end)
		Cards[Index] = Card
	end

	local function Fill(Card, Entry)
		Card.Entry = Entry
		Card.Button.Visible = Entry ~= nil
		for _, Child in Card.View:GetChildren() do
			Child:Destroy()
		end
		if not Entry then
			return
		end

		SetText(Card.Name, Entry.Name or "")
		SetText(Card.Tag, Entry.Tag or "")
		SetText(Card.Note, Entry.Note or "")
		Card.Bar.Visible = Entry.Color ~= nil
		if Entry.Color then
			Card.Bar.BackgroundColor3 = Entry.Color
		end
		if Entry.Draw then
			local Ok, Problem = pcall(Entry.Draw, Card.View)
			if not Ok then
				warn("gallery:", Problem)
			end
		end
		Refresh(Card.Stroke, false)
		Refresh(Card.Name, false)
	end

	-- the cards for the rows in view. An item always goes to the same card, so scrolling a row redraws only that row
	local function Arrange()
		local First = math.max(0, math.floor(Scroll.CanvasPosition.Y / Pitch)) * Columns
		for Index = First + 1, First + Count do
			local Card = Cards[(Index - 1) % Count + 1]
			local Entry = Object.Items[Index]
			if Card.Entry ~= Entry then
				Fill(Card, Entry)
			end

			if Entry then
				local Column, Row = (Index - 1) % Columns, math.floor((Index - 1) / Columns)
				Card.Button.Position = Dim2(Column / Columns, math.ceil(Column * Gap / Columns), 0, Row * Pitch)
			end
		end
	end
	Scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(Arrange)

	-- while the pointer is over a grid with more rows than fit, the grid has the wheel and the page stays put
	Menu:_OnWheel(Item, function(Point)
		if not Item.Visible or self.Collapsed == true or self.Tab ~= Menu.CurrentTab then
			return false
		end
		if not Inside(Scroll, Point) or not Inside(self.Column.Scroll, Point) then
			return false
		end
		return Scroll.CanvasSize.Y.Offset > Height
	end)

	-- a new list starts at the top
	function Object:SetItems(Items)
		Object.Items = Items
		for _, Card in Cards do
			Fill(Card, nil)
		end
		local Rows = math.ceil(#Items / Columns)
		local Canvas = math.max(0, Rows * Pitch - Gap + 2)
		Grid.Size = Dim2(1, -8, 0, Canvas)
		Scroll.CanvasSize = Offset(0, Canvas)
		Scroll.CanvasPosition = Vec2(0, 0)
		Empty.Visible = #Items == 0
		Arrange()
	end

	function Object:SetSelected(Key)
		Object.Value = Key
		Paint()
	end

	function Object:Set(Key, Silent)
		Object:SetSelected(Key)
		if not Silent then
			Changed(Object, Key)
		end
	end

	Object:SetItems({})
	return Object
end

return nil
