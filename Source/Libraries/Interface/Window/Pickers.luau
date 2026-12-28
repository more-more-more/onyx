-- The keybind menu and the colour picker
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Fader = require("@libraries/Interface/Fader")
local Icons = require("@libraries/Interface/Icons")
local ControlsModule = require("@libraries/Interface/Controls")
local Dropdown = require("@libraries/Interface/Section/Dropdown")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local RGB = Color3.fromRGB
local Floor = math.floor
local Round = math.round
local FULL = 99
local Metrics = Theme.Metrics
local Place = Animator.Place
local Bind, New, Label, CenteredLabel = Render.Bind, Render.New, Render.Label, Render.CenteredLabel
local AddGradient, AddShadow = Shading.AddGradient, Shading.AddShadow
local Changed = Events.Changed
local Clamp01, IsClick, MousePos, Inside, BeginDrag =
	Pointer.Clamp01, Pointer.IsClick, Pointer.MousePos, Pointer.Inside, Pointer.BeginDrag
local NewGroupFader = Fader.NewGroupFader
local MakeIcon = Icons.MakeIcon
local Interactive, Window = ControlsModule.Interactive, ControlsModule.Window
local BuildDropdown = Dropdown.BuildDropdown

function Window:_PopupFrame(Width, Height)
	local Wrapper = New("Frame", { Size = Offset(Width, Height), Visible = false, Active = true }, self.Popups)
	-- A button, so nothing beneath the popup can take the click.
	local Body = New(
		"TextButton",
		{ Bg = "Background", Size = Dim2(1, 0, 1, 0), Radius = Metrics.PopupRadius, Border = "Outline" },
		Wrapper
	)
	AddShadow(Body, "Large")
	local Controls = {}
	self:_MakeDraggable(Body, Wrapper, function(Point)
		for _, Control in Controls do
			if Inside(Control, Point, 6) then
				return false
			end
		end
		return true
	end)
	return Wrapper, Body, Controls
end

function Window:_BuildKeybindMenu()
	local Pad, Gap, RowH = Metrics.Pad, Metrics.Gap, Metrics.InputH
	local Width = 202
	local Inner = Width - Pad * 2
	local Half = (Inner - Gap) / 2
	local Frame, Body, Controls = self:_PopupFrame(Width, Pad * 2 + RowH * 2 + Gap)
	local Menu = { Frame = Frame, Fader = NewGroupFader(Frame, Body, 16), Target = nil }
	local Pill = New("Frame", {
		Bg = "Accent",
		Size = Offset(Half - 2, RowH - 2),
		Position = Offset(Pad + Half + Gap + 1, Pad + 1),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, Body)
	AddGradient(Pill)
	local OnToggle = New("TextButton", { Position = Offset(Pad, Pad), Size = Offset(Half, RowH), ZIndex = 2 }, Body)
	CenteredLabel(OnToggle, Half, { Text = "On Toggle", RowH = RowH })
	local OnHold =
		New("TextButton", { Position = Offset(Pad + Half + Gap, Pad), Size = Offset(Half, RowH), ZIndex = 2 }, Body)
	CenteredLabel(OnHold, Half, { Text = "On Hold", RowH = RowH })
	local Reset = New("TextButton", {
		Position = Offset(Pad + 1, Pad + RowH + Gap + 1),
		Size = Offset(Inner - 2, RowH - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
		BackgroundTransparency = 0,
	}, Body)
	Interactive(Reset, "Element")
	AddGradient(Reset)
	table.insert(Controls, OnToggle)
	table.insert(Controls, OnHold)
	table.insert(Controls, Reset)
	local Center = Floor(Inner / 2)
	MakeIcon(Reset, "reset", 14, "Text", "Element", { Position = Offset(Center - 32, 5) })
	Label(Reset, { Text = "Reset", X = Center - 12, RowH = RowH - 2, W = 50 })

	function Menu.Paint(Animated)
		local Target = Menu.Target
		if not Target then
			return
		end
		local X = Target.Mode == "Hold" and Pad + Half + Gap or Pad
		Place(Pill, "Position", Offset(X + 1, Pad + 1), Animated, "Knob")
	end
	OnToggle.MouseButton1Click:Connect(function()
		if Menu.Target then
			Menu.Target.Mode = "Toggle"
			Menu.Paint(true)
			Changed(Menu.Target, Menu.Target.Key, Menu.Target.Mode)
		end
	end)
	OnHold.MouseButton1Click:Connect(function()
		if Menu.Target then
			Menu.Target.Mode = "Hold"
			Menu.Paint(true)
			Changed(Menu.Target, Menu.Target.Key, Menu.Target.Mode)
		end
	end)
	Reset.MouseButton1Click:Connect(function()
		local Target = Menu.Target
		if Target and not (Target.MirrorOf or Target).KeepsKey then
			Target:Set(nil)
		end
		self:ClosePopup()
	end)
	self.KeybindMenu = Menu
end

function Window:_BuildPicker()
	local Pad, Gap = Metrics.Pad, Metrics.Gap
	local Width = 216
	local SvW, SvH, BarW = Width - Pad * 3 - 12, 168, 12
	local AlphaY = Pad + SvH + Pad
	local LabelY = AlphaY + BarW + Pad
	local InputY = LabelY + Metrics.Row + Gap
	local Frame, Body, Controls = self:_PopupFrame(Width, InputY + Metrics.InputH + Pad)
	local Picker = {
		Frame = Frame,
		Fader = NewGroupFader(Frame, Body, 16),
		Target = nil,
		H = 0,
		S = 0,
		V = 1,
		Alpha = 0,
		Dragging = false,
	}

	local Sv = New("Frame", {
		BackgroundTransparency = 0,
		Position = Offset(Pad + 1, Pad + 1),
		Size = Offset(SvW - 2, SvH - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, Body)
	local White = New("Frame", {
		BackgroundTransparency = 0,
		BackgroundColor3 = Color3.new(1, 1, 1),
		Size = Dim2(1, 0, 1, 0),
		Radius = Metrics.Radius,
	}, Sv)
	New("UIGradient", { Transparency = NumberSequence.new(0, 1) }, White)
	local Black = New("Frame", {
		BackgroundTransparency = 0,
		BackgroundColor3 = Color3.new(0, 0, 0),
		Size = Dim2(1, 0, 1, 0),
		Radius = Metrics.Radius,
	}, Sv)
	New("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, Black)

	local function RingKnob(Parent)
		local Size = Metrics.PickerKnob
		local Knob = New("Frame", {
			Name = "Knob",
			BackgroundTransparency = 0,
			AnchorPoint = Vec2(0.5, 0.5),
			Size = Offset(Size, Size),
			Radius = FULL,
			ZIndex = 3,
		}, Parent)
		local Ring = New("UIStroke", { Thickness = 2 }, Knob)
		Bind(Ring, "Color", "Text")
		AddShadow(Knob, "PickerKnob")
		return Knob
	end
	local SvKnob = RingKnob(Sv)
	Picker.SVKnob = SvKnob
	-- The knob's centre travels 6px inside each edge, matching the original.
	local INSET = (Metrics.PickerKnob + 4) / 2 - 1
	local function Along(Scale)
		return Round(INSET - INSET * 2 * Scale)
	end
	local function FromPointer(Position, Origin, Length)
		return Clamp01((Position - Origin - INSET) / (Length - INSET * 2))
	end

	local Hue = New("Frame", {
		BackgroundTransparency = 0,
		BackgroundColor3 = Color3.new(1, 1, 1),
		Position = Offset(Pad * 2 + SvW + 1, Pad + 1),
		Size = Offset(BarW - 2, SvH - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, Body)
	local Keys = {}
	for Index = 0, 6 do
		table.insert(Keys, ColorSequenceKeypoint.new(Index / 6, Color3.fromHSV((Index / 6) % 1, 1, 1)))
	end
	New("UIGradient", { Rotation = 90, Color = ColorSequence.new(Keys) }, Hue)
	local HueKnob = RingKnob(Hue)

	local AlphaBar = New("Frame", {
		Bg = "Background",
		Position = Offset(Pad + 1, AlphaY + 1),
		Size = Offset(Width - Pad * 2 - 2, BarW - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, Body)
	-- A CanvasGroup is the only container whose UICorner clips its children, so the square
	-- checker cells stay inside the rounded ends.
	local AlphaClip = New("CanvasGroup", {
		Name = "AlphaClip",
		BackgroundTransparency = 0,
		BackgroundColor3 = Color3.new(1, 1, 1),
		Size = Dim2(1, 0, 1, 0),
		Radius = Metrics.Radius,
	}, AlphaBar)
	for Column = 0, 48 do
		for Row = 0, 2 do
			if (Column + Row) % 2 == 1 then
				New("Frame", {
					BackgroundTransparency = 0,
					BackgroundColor3 = RGB(190, 190, 190),
					Position = Offset(Column * 4, Row * 4),
					Size = Offset(4, 4),
				}, AlphaClip)
			end
		end
	end
	local AlphaFill = New("Frame", { BackgroundTransparency = 0, Size = Dim2(1, 0, 1, 0) }, AlphaClip)
	New("UIGradient", { Transparency = NumberSequence.new(0, 1) }, AlphaFill)
	local AlphaKnob = RingKnob(AlphaBar)

	Label(Body, { Text = "Animations", X = Pad, Y = LabelY })
	local Holder =
		New("Frame", { Position = Offset(Pad, InputY), Size = Offset(Width - Pad * 2, Metrics.InputH) }, Body)
	for _, Control in { Sv, Hue, AlphaBar, Holder } do
		table.insert(Controls, Control)
	end

	local function Paint()
		local Color = Color3.fromHSV(Picker.H, Picker.S, Picker.V)
		local Pure = Color3.fromHSV(Picker.H, 1, 1)
		Sv.BackgroundColor3 = Pure
		SvKnob.BackgroundColor3 = Color
		SvKnob.Position = Dim2(Picker.S, Along(Picker.S), 1 - Picker.V, Along(1 - Picker.V))
		HueKnob.Position = Dim2(0.5, 0, Picker.H, Along(Picker.H))
		HueKnob.BackgroundColor3 = Pure
		AlphaFill.BackgroundColor3 = Color
		AlphaKnob.Position = Dim2(Picker.Alpha, Along(Picker.Alpha), 0.5, 0)
		AlphaKnob.BackgroundColor3 = Color
	end

	local function Commit()
		Paint()
		if Picker.Target then
			Picker.Target:Set(Color3.fromHSV(Picker.H, Picker.S, Picker.V), Picker.Alpha)
		end
	end

	function Picker.Sync()
		local Target = Picker.Target
		if not Target then
			return
		end
		local H, S, V = Target.Value:ToHSV()
		if S > 0 and V > 0 then
			Picker.H = H
		end
		Picker.S, Picker.V, Picker.Alpha = S, V, Target.Alpha or 0
		Paint()
		if Picker.Animation then
			Picker.Animation:Set(Target.Animation or "None", true)
		end
	end

	-- Each hit area overhangs its control so knobs resting on an edge can still be grabbed.
	local function DragArea(Area, Knob, Update)
		local Hit = New("TextButton", { Position = Offset(-6, -6), Size = Dim2(1, 12, 1, 12), ZIndex = 5 }, Area)
		Hit.InputBegan:Connect(function(Input)
			if not IsClick(Input) then
				return
			end
			Picker.Dragging = true
			Update(MousePos())
			BeginDrag(Update, function()
				Picker.Dragging = false
			end)
		end)
	end
	DragArea(Sv, SvKnob, function(Point)
		Picker.S = FromPointer(Point.X, Sv.AbsolutePosition.X, Sv.AbsoluteSize.X)
		Picker.V = 1 - FromPointer(Point.Y, Sv.AbsolutePosition.Y, Sv.AbsoluteSize.Y)
		Commit()
	end)
	DragArea(Hue, HueKnob, function(Point)
		Picker.H = math.min(FromPointer(Point.Y, Hue.AbsolutePosition.Y, Hue.AbsoluteSize.Y), 0.9999)
		Commit()
	end)
	DragArea(AlphaBar, AlphaKnob, function(Point)
		Picker.Alpha = FromPointer(Point.X, AlphaBar.AbsolutePosition.X, AlphaBar.AbsoluteSize.X)
		Commit()
	end)

	self.Picker = Picker
	Picker.Animation = BuildDropdown(self, Holder, {
		Options = { "None", "Rainbow", "Pulse" },
		Default = "None",
		MaxRows = 3,
		Callback = function(Value)
			local Target = Picker.Target
			if not Target then
				return
			end
			Target.Animation = Value
			-- an element and its copy in Favourites go together
			local Twin = Target.MirrorOf or Target.Mirror
			if Twin then
				Twin.Animation = Value
			end
		end,
	})
	Picker.OnClose = function()
		Picker.Animation:Toggle(false)
	end
end

return nil
