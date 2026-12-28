-- Classes and the small controls the elements share
local State = require("@libraries/Interface/State")
local Theme = require("@libraries/Interface/Theme")
local Render = require("@libraries/Interface/Render")
local TextInput = require("@libraries/Interface/TextInput")
local Shading = require("@libraries/Interface/Shading")
local Pointer = require("@libraries/Interface/Pointer")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Metrics, Current = Theme.Metrics, Theme.Current
local Bind, Refresh, New, CapOffset, Label = Render.Bind, Render.Refresh, Render.New, Render.CapOffset, Render.Label
local StillFocused = TextInput.StillFocused
local AddGradient = Shading.AddGradient
local Hoverable = Pointer.Hoverable

-- Hover and press colours resolved through the theme, so a theme change can't strand a stale colour.
local function Interactive(Target, Base, Hover, Press, Handle)
	local State = { Hover = false, Press = false }
	local Source = Handle or Target
	Bind(Target, "BackgroundColor3", function()
		if State.Press and Press then
			return Current[Press]
		end
		if State.Hover then
			return Current[Hover or "HoveredElement"]
		end
		return Current[Base]
	end)
	Hoverable(Source, function()
		State.Hover = true
		Refresh(Target)
	end, function()
		State.Hover, State.Press = false, false
		Refresh(Target)
	end)
	if Source:IsA("GuiButton") then
		Source.MouseButton1Down:Connect(function()
			State.Press = true
			Refresh(Target)
		end)
		Source.MouseButton1Up:Connect(function()
			State.Press = false
			Refresh(Target)
		end)
	end
	return State
end

local Window, Tab, Section, Column = {}, {}, {}, {}
Window.__index, Tab.__index, Section.__index, Column.__index = Window, Tab, Section, Column

local function FormatNumber(Value, Decimals)
	if Decimals and Decimals > 0 then
		return string.format("%." .. Decimals .. "f", Value)
	end
	return tostring(Floor(Value + 0.5))
end

local ShortKeyNames = {
	LeftShift = "LS",
	RightShift = "RS",
	LeftControl = "LC",
	RightControl = "RC",
	LeftAlt = "LA",
	RightAlt = "RA",
	MouseButton1 = "M1",
	MouseButton2 = "M2",
	MouseButton3 = "M3",
	Return = "Ent",
	Backspace = "Bk",
	One = "1",
	Two = "2",
	Three = "3",
	Four = "4",
	Five = "5",
	Six = "6",
	Seven = "7",
	Eight = "8",
	Nine = "9",
	Zero = "0",
}

local function KeyName(Key)
	if Key == nil then
		return "-"
	end
	return ShortKeyNames[Key.Name] or Key.Name
end

local function MakeChip(Parent, Text, AnchorRight, OuterHeight)
	local Height = (OuterHeight or Metrics.ChipH) - 2
	local Chip = New("Frame", {
		Bg = "Element",
		Radius = Metrics.Radius,
		Border = "Outline",
		Size = Offset(16, Height),
		AnchorPoint = AnchorRight and Vec2(1, 0) or nil,
	}, Parent)
	AddGradient(Chip)
	local Caption = Label(Chip, { Fg = "InactiveText", Text = Text, TextSize = 11, X = 4, RowH = Height })
	return Chip, Caption
end

-- Sizes a chip around its text. Widths given to onFit are outer widths, borders included.
local function FitChip(Chip, Text, Minimum, OnFit)
	local Height = Chip.Size.Y.Offset
	local function Apply(Bounds)
		local Width = math.max((Minimum or 2) - 2, Bounds + 8)
		Chip.Size = Offset(Width, Height)
		Text.Position = Offset(Floor((Width - Bounds) / 2), Text.Position.Y.Offset)
		if OnFit then
			OnFit(Width + 2)
		end
		return Width
	end
	local function Fit()
		Apply(math.ceil(Text.TextBounds.X))
	end
	Text:GetPropertyChangedSignal("TextBounds"):Connect(Fit)
	Fit()
	return Apply, Fit
end

-- Click a slider amount to type a value; Enter or clicking away commits, anything non-numeric reverts.
local function MakeEditable(Chip, Text, Read, Write, Apply, Fit)
	local Height = Chip.Size.Y.Offset
	local Hit = New("TextButton", { Size = Dim2(1, 0, 1, 0), ZIndex = 2 }, Chip)
	Interactive(Chip, "Element", nil, nil, Hit)
	local Editing = false
	local Stroke = Chip:FindFirstChildOfClass("UIStroke")
	Bind(Stroke, "Color", function()
		return Editing and Current.Accent or Current.Outline
	end)
	local Box = New("TextBox", {
		Fg = "Text",
		TextSize = 11,
		Visible = false,
		ZIndex = 3,
		ClearTextOnFocus = false,
		Position = Offset(4, CapOffset(Height, 11)),
		Size = Dim2(1, -8, 0, Height),
	}, Chip)
	Box:GetPropertyChangedSignal("Text"):Connect(function()
		if Editing then
			Apply(math.ceil(Box.TextBounds.X))
		end
	end)
	Hit.MouseButton1Click:Connect(function()
		Editing = true
		Refresh(Stroke)
		Box.Text = Read()
		Text.Visible, Box.Visible = false, true
		Box:CaptureFocus()
		Box.CursorPosition = #Box.Text + 1
		Box.SelectionStart = 1
	end)
	Box.FocusLost:Connect(function()
		if not Editing or StillFocused(Box) then
			return
		end
		Editing = false
		Refresh(Stroke)
		local Number = tonumber(string.match(Box.Text, "%-?%d*%.?%d+") or "")
		Box.Visible, Text.Visible = false, true
		if Number then
			Write(Number)
		end
		Fit()
	end)
end

return {
	Interactive = Interactive,
	Window = Window,
	Tab = Tab,
	Section = Section,
	Column = Column,
	FormatNumber = FormatNumber,
	KeyName = KeyName,
	MakeChip = MakeChip,
	FitChip = FitChip,
	MakeEditable = MakeEditable,
}
