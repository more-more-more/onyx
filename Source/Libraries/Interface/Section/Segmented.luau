local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local RenderModule = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")
local Slider = require("@libraries/Interface/Section/Slider")
local Dropdown = require("@libraries/Interface/Section/Dropdown")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Metrics, Current = Theme.Metrics, Theme.Current
local Place = Animator.Place
local Refresh, New, Label, CenteredLabel =
	RenderModule.Refresh, RenderModule.New, RenderModule.Label, RenderModule.CenteredLabel
local AddGradient = Shading.AddGradient
local Changed = Events.Changed
local Hoverable = Pointer.Hoverable
local Section = Controls.Section
local Register, AddDescription = Inline.Register, Inline.AddDescription
local TrackWidth = Slider.TrackWidth
local OptionList = Dropdown.OptionList

-- Two to five choices side by side in one bar; the selected one carries a highlight that slides.
function Section:Segmented(Options)
	local Menu, Name = self.Window, Options.Name
	local Height = Name and Metrics.DropdownH or Metrics.InputH
	local Item = self:_Item(Height, "Segmented", Name)
	if Name then
		Item.Label = Label(Item.Frame, { Text = Name, Truncate = Enum.TextTruncate.AtEnd })
	end
	local BarY = Height - Metrics.InputH
	local BarH = Metrics.InputH - 2
	local Bar = New("Frame", {
		Bg = "Element",
		Position = Offset(1, BarY + 1),
		Size = Dim2(1, -2, 0, BarH),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, Item.Frame)
	AddGradient(Bar)
	local Highlight = New("Frame", {
		Bg = function()
			return Current.Element:Lerp(Current.Accent, 0.22)
		end,
		Border = "Accent",
		Radius = Metrics.SmallRadius,
		Position = Offset(3, 3),
		Size = Offset(10, BarH - 6),
		Visible = false,
	}, Bar)
	local Object = {
		Item = Item,
		Options = Options.Options or {},
		Value = OptionList(Options.Default)[1],
		Callback = Options.Callback,
		Segments = {},
	}

	-- Segments share the bar equally while every label fits. When some don't, short labels keep just
	-- the room they need and the long ones split what's left, so as little text as possible is cut.
	-- Text is measured by hidden labels that are never resized, because a live client can cap
	-- TextBounds at a label's own width. Edges are whole pixels, so every label lands on the grid.
	local function Shares()
		local Width, Count = TrackWidth(Menu, Item), math.max(#Object.Options, 1)
		local Natural, Fixed = {}, {}
		for I = 1, Count do
			local Segment = Object.Segments[I]
			Natural[I] = (Segment and math.ceil(Segment.Meter.TextBounds.X) or 0) + 16
		end
		local Room, Left = Width, Count
		local Differs = true
		while Differs and Left > 0 do
			Differs = false
			local Share = Room / Left
			for I = 1, Count do
				if not Fixed[I] and Natural[I] <= Share then
					Fixed[I], Room, Left, Differs = Natural[I], Room - Natural[I], Left - 1, true
				end
			end
		end
		local List = {}
		for I = 1, Count do
			List[I] = Fixed[I] or Room / math.max(Left, 1)
		end
		-- Everything fits: equal widths if the widest label allows it, otherwise each label's own
		-- width plus an even part of the spare room, rather than leaving the spare at the end.
		if Left == 0 then
			local Widest = 0
			for I = 1, Count do
				Widest = math.max(Widest, Natural[I])
			end
			for I = 1, Count do
				List[I] = Widest * Count <= Width and Width / Count or Natural[I] + Room / Count
			end
		end
		return List
	end
	local function Edges(List, Index)
		local Before = 0
		for I = 1, Index - 1 do
			Before += List[I]
		end
		return Floor(Before), Floor(Before + List[Index])
	end

	local function Render(Animated)
		local List = Shares()
		for Index, Segment in Object.Segments do
			local Left, Right = Edges(List, Index)
			Segment.Button.Position = Offset(Left, 0)
			Segment.Button.Size = Offset(Right - Left, BarH)
			Segment.SetWidth(Right - Left)
			Refresh(Segment.Text, Animated and "Fast" or false)
		end
		local Selected = table.find(Object.Options, Object.Value)
		if Selected then
			local Left, Right = Edges(List, Selected)
			local WasHidden = not Highlight.Visible
			Highlight.Visible = true
			Place(Highlight, "Position", Offset(Left + 3, 3), Animated and not WasHidden, "Smooth")
			Place(Highlight, "Size", Offset(Right - Left - 6, BarH - 6), Animated and not WasHidden, "Smooth")
		else
			Highlight.Visible = false
		end
	end

	for Index, Option in Object.Options do
		local Segment = { Option = Option, Hover = false }
		Segment.Button = New("TextButton", { Size = Offset(10, BarH), ZIndex = 2 }, Bar)
		Segment.Text, Segment.SetWidth = CenteredLabel(Segment.Button, 10, {
			Text = tostring(Option),
			TextSize = 12,
			RowH = BarH,
			ZIndex = 2,
			Fg = function()
				if Object.Value == Option then
					return Current.Text
				end
				return Segment.Hover and Current.InactiveText:Lerp(Current.Text, 0.45) or Current.InactiveText
			end,
		})
		Segment.Meter =
			Label(Bar, { Text = tostring(Option), TextSize = 12, W = 1000, RowH = BarH, TextTransparency = 1 })
		Segment.Meter:GetPropertyChangedSignal("TextBounds"):Connect(function()
			Render(false)
		end)
		Hoverable(Segment.Button, function()
			Segment.Hover = true
			Refresh(Segment.Text)
		end, function()
			Segment.Hover = false
			Refresh(Segment.Text)
		end)
		Segment.Button.MouseButton1Click:Connect(function()
			if Object.Value == Option then
				return
			end
			Object:Set(Option)
		end)
		Object.Segments[Index] = Segment
	end

	function Object:Set(Value, Silent)
		Object.Value = OptionList(Value)[1]
		Render(true)
		if not Silent then
			Changed(Object, Object.Value)
		end
	end

	function Object.Display()
		return Object.Value ~= nil and tostring(Object.Value) or "None"
	end

	Render(false)
	table.insert(Menu.ResizeJobs, function()
		Render(false)
	end)
	AddDescription(self, Item, Object, Options.Description)
	Register(self, Object, Options, Item)
	return Object
end

return nil
