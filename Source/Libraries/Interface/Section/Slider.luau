-- Slider and range slider
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local RenderModule = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Round = math.round
local FULL = 99
local Metrics = Theme.Metrics
local Place = Animator.Place
local SetText, New, Label = RenderModule.SetText, RenderModule.New, RenderModule.Label
local AddGradient = Shading.AddGradient
local Changed = Events.Changed
local Clamp01, IsClick, MousePos, BeginDrag = Pointer.Clamp01, Pointer.IsClick, Pointer.MousePos, Pointer.BeginDrag
local Section, FormatNumber, MakeChip, FitChip, MakeEditable =
	Controls.Section, Controls.FormatNumber, Controls.MakeChip, Controls.FitChip, Controls.MakeEditable
local Register, AddDescription = Inline.Register, Inline.AddDescription

-- The width an element has to draw in: the column's, or its cell's when it sits in a Row.
local function TrackWidth(Menu, Item)
	if Item and Item.CellWidth then
		return Item.CellWidth - 2
	end
	local Tab = Item and Item.Section and Item.Section.Tab
	local Width = Tab and Tab.Wide and Menu.ColumnW * 2 + Metrics.Pad or Menu.ColumnW
	return Width - Metrics.Pad * 2 - 2
end

local function MakeTrack(Parent)
	local Track = New("Frame", {
		Bg = "Element",
		Position = Offset(1, Metrics.TrackY + 1),
		Size = Dim2(1, -2, 0, Metrics.TrackH - 2),
		Radius = FULL,
		Border = "Outline",
	}, Parent)
	AddGradient(Track)
	local Fill = New("Frame", { Name = "Fill", Bg = "Accent", Radius = FULL, Size = Dim2(0, 0, 1, 0) }, Track)
	AddGradient(Fill)
	local Hit = New(
		"TextButton",
		{ Position = Offset(-4, Metrics.Row), Size = Dim2(1, 8, 0, Metrics.Row + 1), ZIndex = 4 },
		Parent
	)
	return Track, Fill, Hit
end

local function MakeKnob(Track)
	return New(
		"Frame",
		{ Name = "Knob", Bg = "Text", Size = Offset(Metrics.Knob, Metrics.Knob), Radius = FULL, ZIndex = 3 },
		Track
	)
end

local function KnobPixels(Alpha, Width)
	return Round(Metrics.TrackInset + Alpha * (Width - Metrics.TrackInset * 2))
end

-- Pixel positions keep the knob centred exactly: the same overhang above and below the track.
local function PlaceKnob(Knob, Pixels, Animated)
	Place(
		Knob,
		"Position",
		Offset(Pixels - Floor(Metrics.Knob / 2), Floor((Metrics.TrackH - 2 - Metrics.Knob) / 2)),
		Animated,
		"Follow"
	)
end

local function AlphaAt(Track, Point)
	local Inset = Metrics.TrackInset
	return Clamp01((Point.X - Track.AbsolutePosition.X - Inset) / (Track.AbsoluteSize.X - Inset * 2))
end

function Section:Slider(Options)
	local Item = self:_Item(Metrics.SliderH, "Slider", Options.Name)
	local Caption = Label(Item.Frame, { Text = Options.Name, Truncate = Enum.TextTruncate.AtEnd })
	Item.Caption = Caption -- its width follows the value box, not the inline slots
	local Minimum, Maximum = Options.Min or 0, Options.Max or 100
	local Decimals, Suffix = Options.Decimals or 0, Options.Suffix or ""
	local Slider = { Value = Minimum, Item = Item, Callback = Options.Callback }
	function Slider.Display()
		return FormatNumber(Slider.Value, Decimals) .. Suffix
	end
	local Chip, ChipText = MakeChip(Item.Frame, "", true, Metrics.ValueChipH)
	Chip.Position = Dim2(1, -1, 0, 0)
	local Apply, Fit = FitChip(Chip, ChipText, 24, function(Width)
		Caption.Size = Dim2(1, -(Width + Metrics.Gap), 0, Metrics.Row)
	end)
	local Track, Fill, Hit = MakeTrack(Item.Frame)
	local Knob = MakeKnob(Track)

	local function Render(Animated)
		local Alpha = Maximum == Minimum and 0 or (Slider.Value - Minimum) / (Maximum - Minimum)
		local Pixels = KnobPixels(Alpha, TrackWidth(self.Window, Item))
		PlaceKnob(Knob, Pixels, Animated)
		Place(Fill, "Size", Dim2(0, Pixels, 1, 0), Animated, "Follow")
	end

	function Slider:Set(Value, Silent, Animated)
		local Step = 10 ^ -Decimals
		Value = math.clamp(Floor(Value / Step + 0.5) * Step, Minimum, Maximum)
		local Moved = Value ~= Slider.Value
		Slider.Value = Value
		SetText(ChipText, FormatNumber(Value, Decimals) .. Suffix)
		Render(Animated ~= false)
		if Moved and not Silent then
			Changed(Slider, Value)
		end
	end

	MakeEditable(Chip, ChipText, function()
		return FormatNumber(Slider.Value, Decimals)
	end, function(Number)
		Slider:Set(Number)
	end, Apply, Fit)

	local function FromMouse(Point)
		Slider:Set(Minimum + (Maximum - Minimum) * AlphaAt(Track, Point))
	end
	Hit.InputBegan:Connect(function(Input)
		if not IsClick(Input) then
			return
		end
		FromMouse(MousePos())
		BeginDrag(FromMouse)
	end)

	table.insert(self.Window.ResizeJobs, function()
		Render(false)
	end)
	Slider:Set(Options.Default or Minimum, true, false)
	AddDescription(self, Item, Slider, Options.Description)
	Register(self, Slider, Options, Item)
	return Slider
end

function Section:RangeSlider(Options)
	local Item = self:_Item(Metrics.SliderH, "Range Slider", Options.Name)
	local Caption = Label(Item.Frame, { Text = Options.Name, Truncate = Enum.TextTruncate.AtEnd })
	Item.Caption = Caption -- its width follows the value box, not the inline slots
	local Minimum, Maximum = Options.Min or 0, Options.Max or 100
	local Decimals, Suffix = Options.Decimals or 0, Options.Suffix or ""
	local Default = Options.Default or { Minimum, Maximum }
	local Range = { Value = { Default[1], Default[2] }, Item = Item, Callback = Options.Callback }
	function Range.Display()
		return FormatNumber(Range.Value[1], Decimals) .. " - " .. FormatNumber(Range.Value[2], Decimals) .. Suffix
	end
	local HighChip, HighText = MakeChip(Item.Frame, "", true, Metrics.ValueChipH)
	local LowChip, LowText = MakeChip(Item.Frame, "", true, Metrics.ValueChipH)
	HighChip.Position = Dim2(1, -1, 0, 0)
	local HighWidth, LowWidth = 24, 24
	local function LayoutChips()
		LowChip.Position = Dim2(1, -(HighWidth + Metrics.ChipGap + 1), 0, 0)
		Caption.Size = Dim2(1, -(HighWidth + LowWidth + Metrics.ChipGap + Metrics.Gap), 0, Metrics.Row)
	end
	local ApplyHigh, FitHigh = FitChip(HighChip, HighText, 24, function(Width)
		HighWidth = Width
		LayoutChips()
	end)
	local ApplyLow, FitLow = FitChip(LowChip, LowText, 24, function(Width)
		LowWidth = Width
		LayoutChips()
	end)
	local Track, Fill, Hit = MakeTrack(Item.Frame)
	local LowKnob, HighKnob = MakeKnob(Track), MakeKnob(Track)

	local function AlphaOf(Value)
		if Maximum == Minimum then
			return 0
		end
		return (Value - Minimum) / (Maximum - Minimum)
	end

	local function Render(Animated)
		local Width = TrackWidth(self.Window, Item)
		local Low, High = KnobPixels(AlphaOf(Range.Value[1]), Width), KnobPixels(AlphaOf(Range.Value[2]), Width)
		PlaceKnob(LowKnob, Low, Animated)
		PlaceKnob(HighKnob, High, Animated)
		Place(Fill, "Position", Dim2(0, Low, 0, 0), Animated, "Follow")
		Place(Fill, "Size", Dim2(0, High - Low, 1, 0), Animated, "Follow")
	end

	local function Snapped(Value)
		local Step = 10 ^ -Decimals
		return math.clamp(Floor(Value / Step + 0.5) * Step, Minimum, Maximum)
	end

	function Range:Set(Value, Silent, Animated)
		local First, Second = Snapped(Value[1]), Snapped(Value[2])
		Range.Value = { math.min(First, Second), math.max(First, Second) }
		SetText(LowText, FormatNumber(Range.Value[1], Decimals) .. Suffix)
		SetText(HighText, FormatNumber(Range.Value[2], Decimals) .. Suffix)
		Render(Animated ~= false)
		if not Silent then
			Changed(Range, Range.Value)
		end
	end

	MakeEditable(LowChip, LowText, function()
		return FormatNumber(Range.Value[1], Decimals)
	end, function(Number)
		Range:Set({ math.min(Snapped(Number), Range.Value[2]), Range.Value[2] })
	end, ApplyLow, FitLow)
	MakeEditable(HighChip, HighText, function()
		return FormatNumber(Range.Value[2], Decimals)
	end, function(Number)
		Range:Set({ Range.Value[1], math.max(Snapped(Number), Range.Value[1]) })
	end, ApplyHigh, FitHigh)

	local Active = 1
	local function ValueAt(Point)
		return Snapped(Minimum + (Maximum - Minimum) * AlphaAt(Track, Point))
	end
	local function FromMouse(Point)
		local Value, NextValue = ValueAt(Point), { Range.Value[1], Range.Value[2] }
		if Active == 1 then
			NextValue[1] = math.min(Value, NextValue[2])
		else
			NextValue[2] = math.max(Value, NextValue[1])
		end
		-- Every frame of a drag lands here; the callback should only hear about real changes.
		if NextValue[1] == Range.Value[1] and NextValue[2] == Range.Value[2] then
			return
		end
		Range:Set(NextValue)
	end
	Hit.InputBegan:Connect(function(Input)
		if not IsClick(Input) then
			return
		end
		local Point = MousePos()
		local Value = ValueAt(Point)
		Active = math.abs(Value - Range.Value[1]) <= math.abs(Value - Range.Value[2]) and 1 or 2
		FromMouse(Point)
		BeginDrag(FromMouse)
	end)

	table.insert(self.Window.ResizeJobs, function()
		Render(false)
	end)
	Range:Set(Range.Value, true, false)
	AddDescription(self, Item, Range, Options.Description)
	Register(self, Range, Options, Item)
	return Range
end

return {
	TrackWidth = TrackWidth,
}
