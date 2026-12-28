-- A number with buttons to step it
local Theme = require("@libraries/Interface/Theme")
local Render = require("@libraries/Interface/Render")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Metrics = Theme.Metrics
local SetText, New, Label = Render.SetText, Render.New, Render.Label
local Changed = Events.Changed
local Clamp01, IsClick, Inside, BeginDrag = Pointer.Clamp01, Pointer.IsClick, Pointer.Inside, Pointer.BeginDrag
local Interactive, Section, FormatNumber, MakeChip, FitChip, MakeEditable =
	Controls.Interactive,
	Controls.Section,
	Controls.FormatNumber,
	Controls.MakeChip,
	Controls.FitChip,
	Controls.MakeEditable
local LayoutSlots, AddSlot, Register, AddDescription =
	Inline.LayoutSlots, Inline.AddSlot, Inline.Register, Inline.AddDescription

-- Number: a stepper, [-] value [+]. Holding a button repeats after a delay and speeds up the longer it's
-- held. Click the value to type one; the wheel over the stepper steps too (see Window.WheelTargets).
local HOLD_DELAY, HOLD_SLOW, HOLD_FAST, HOLD_RAMP = 0.4, 0.12, 0.03, 1.6

-- Decimal places a step needs: 1 -> 0, 0.25 -> 2.
local function DecimalsOf(Step)
	local Text = string.format("%.6f", Step)
	Text = string.gsub(Text, "0+$", "")
	local Dot = string.find(Text, ".", 1, true)
	return Dot and #Text - Dot or 0
end

function Section:Number(Options)
	local Menu = self.Window
	local Item = self:_Item(Metrics.Row, "Number", Options.Name)
	Item.Label = Label(Item.Frame, { Text = Options.Name, Truncate = Enum.TextTruncate.AtEnd })
	local Minimum, Maximum = Options.Min or -math.huge, Options.Max or math.huge
	local StepSize = Options.Step or 1
	local Decimals, Suffix = Options.Decimals or DecimalsOf(StepSize), Options.Suffix or ""
	local Number = { Value = 0, Item = Item, Callback = Options.Callback }
	function Number.Display()
		return FormatNumber(Number.Value, Decimals) .. Suffix
	end

	local Button = Metrics.ChipH - 2
	local Group = New("Frame", { Size = Offset(60, Button) }, Item.Frame)
	local Slot = AddSlot(Item, Group, 60, Metrics.ChipH, Metrics.Gap)
	local MinusChip, MinusText = MakeChip(Group, "-")
	local ValueChip, ValueText = MakeChip(Group, "")
	local PlusChip, PlusText = MakeChip(Group, "+")

	local function Layout(ValueOuter)
		local ValueX = Button + 2 + Metrics.ChipGap
		local PlusX = ValueX + ValueOuter + Metrics.ChipGap
		MinusChip.Position = Offset(0, 0)
		ValueChip.Position = Offset(ValueX, 0)
		PlusChip.Position = Offset(PlusX, 0)
		Group.Size = Offset(PlusX + Button, Button)
		Slot.Width = PlusX + Button + 2
		LayoutSlots(Item)
	end

	local function StepButton(Chip, Text)
		Chip.Size = Offset(Button, Button)
		local function Center()
			Text.Position = Offset(Floor((Button - math.ceil(Text.TextBounds.X)) / 2), Text.Position.Y.Offset)
		end
		Text:GetPropertyChangedSignal("TextBounds"):Connect(Center)
		Center()
		local Hit = New("TextButton", { Size = Dim2(1, 0, 1, 0), ZIndex = 2 }, Chip)
		Interactive(Chip, "Element", nil, nil, Hit)
		return Hit
	end
	local MinusHit, PlusHit = StepButton(MinusChip, MinusText), StepButton(PlusChip, PlusText)

	local Apply, Fit = FitChip(ValueChip, ValueText, 32, Layout)

	function Number:Set(Value, Silent)
		Value = tonumber(Value)
		if not Value or Value ~= Value then
			return
		end
		local Scale = 10 ^ Decimals
		Value = math.clamp(Floor(Value * Scale + 0.5) / Scale, Minimum, Maximum)
		local Moved = Value ~= Number.Value
		Number.Value = Value
		SetText(ValueText, Number.Display())
		if Moved and not Silent then
			Changed(Number, Value)
		end
	end

	local function StepBy(Direction)
		Number:Set(Number.Value + Direction * StepSize)
	end

	MakeEditable(ValueChip, ValueText, function()
		return FormatNumber(Number.Value, Decimals)
	end, function(Typed)
		Number:Set(Typed)
	end, Apply, Fit)

	-- One step on press, then repeats until the button is released.
	local function Press(Direction)
		StepBy(Direction)
		local Held, NextAt = 0, HOLD_DELAY
		BeginDrag(nil, nil, function(_, Delta)
			Held += Delta
			while Held >= NextAt do
				StepBy(Direction)
				NextAt += HOLD_SLOW + (HOLD_FAST - HOLD_SLOW) * Clamp01((Held - HOLD_DELAY) / HOLD_RAMP)
			end
		end)
	end
	MinusHit.InputBegan:Connect(function(Input)
		if IsClick(Input) then
			Press(-1)
		end
	end)
	PlusHit.InputBegan:Connect(function(Input)
		if IsClick(Input) then
			Press(1)
		end
	end)

	-- The window offers the wheel to these first, so it steps the number instead of scrolling the column.
	Menu:_OnWheel(Item, function(Point, Direction)
		if not Item.Visible or self.Collapsed == true or self.Tab ~= Menu.CurrentTab or not Inside(Group, Point, 1) then
			return false
		end
		StepBy(Direction > 0 and 1 or -1)
		return true
	end)

	Number:Set(Options.Default or 0, true)
	AddDescription(self, Item, Number, Options.Description)
	Register(self, Number, Options, Item)
	return Number
end

return nil
