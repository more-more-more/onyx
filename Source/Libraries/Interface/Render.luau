-- Instances whose colours and text follow the theme
local State = require("@libraries/Interface/State")
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Round = math.round
local FULL = 99
local Metrics, Current = Theme.Metrics, Theme.Current
local Tracks, Animate, Snap = Animator.Tracks, Animator.Animate, Animator.Snap

local Bound, ByKey, Dynamic, Cased, NoFade, Watched = {}, {}, {}, {}, {}, {}

local function Resolve(Source)
	if type(Source) == "function" then
		return Source()
	end
	return Current[Source]
end

local function Forget(Inst)
	local Bindings = Bound[Inst]
	if Bindings then
		for Prop, Source in Bindings do
			if type(Source) == "string" then
				local Set = ByKey[Source]
				if Set then
					Set[Inst] = nil
				end
			end
		end
	end
	-- Animations on a destroyed object would otherwise keep writing to it until they settle.
	local Map = Tracks[Inst]
	if Map then
		for _, Entry in Map do
			Entry.Dead = true
		end
	end
	Bound[Inst], Dynamic[Inst], Cased[Inst], Tracks[Inst], NoFade[Inst], Watched[Inst] = nil, nil, nil, nil, nil, nil
end

-- Every registry entry is dropped when its object is destroyed; one listener per object.
local function Watch(Inst)
	if Watched[Inst] then
		return
	end
	Watched[Inst] = true
	Inst.Destroying:Once(function()
		Forget(Inst)
	end)
end

local function Bind(Inst, Prop, Source)
	local Bindings = Bound[Inst]
	if not Bindings then
		Bindings = {}
		Bound[Inst] = Bindings
		Watch(Inst)
	end
	Bindings[Prop] = Source
	if type(Source) == "string" then
		local Set = ByKey[Source]
		if not Set then
			Set = {}
			ByKey[Source] = Set
		end
		Set[Inst] = Prop
	else
		Dynamic[Inst] = true
	end
	Inst[Prop] = Resolve(Source)
end

local function Refresh(Inst, Preset)
	local Bindings = Bound[Inst]
	if not Bindings then
		return
	end
	local Running = Tracks[Inst]
	for Prop, Source in Bindings do
		local Value = Resolve(Source)
		if not (Running and Running[Prop]) and Inst[Prop] == Value then
			continue -- already showing it, and nothing is animating it elsewhere
		end
		if Preset == false or typeof(Value) == "ColorSequence" then
			Snap(Inst, Prop, Value)
		else
			Animate(Inst, Prop, Value, Preset or "Fast")
		end
	end
end

local function ApplyCase(Text)
	if State.Casing == "Lower Case" then
		return string.lower(Text)
	end
	if State.Casing == "Upper Case" or State.Casing == "Bold Case" then
		return string.upper(Text)
	end
	return Text
end

local function FontOf(Weight)
	if State.Casing == "Bold Case" then
		Weight = Enum.FontWeight.Bold
	end
	return Font.new(State.FontFamily, Weight or State.BodyWeight, Enum.FontStyle.Normal)
end

local function SetText(Inst, Text, Prop)
	Prop = Prop or "Text"
	local Entry = Cased[Inst]
	if not Entry then
		Entry = {}
		Cased[Inst] = Entry
	end
	if Entry[Prop] == Text then
		return
	end -- shown already; a change of casing writes every text again itself
	Entry[Prop] = Text
	Inst[Prop] = ApplyCase(Text)
end

local function ApplyTextSettings()
	for Inst, Entry in Cased do
		for Prop, Raw in Entry do
			if Prop == "Text" or Prop == "PlaceholderText" then
				Inst[Prop] = ApplyCase(Raw)
			end
		end
		Inst.FontFace = FontOf(Entry.Weight)
	end
end

local TEXT_CLASSES = { TextLabel = true, TextButton = true, TextBox = true }

local function New(Class, Props, Parent)
	local Inst = Instance.new(Class)
	if Inst:IsA("GuiObject") then
		Inst.BorderSizePixel = 0
		Inst.BackgroundTransparency = 1
	end
	if Class == "ScrollingFrame" then
		-- Hidden unless a frame asks for one. A zero-thickness bar can still be drawn as a thin
		-- line while its frame sits inside a fading CanvasGroup.
		Inst.ScrollBarThickness = 0
		Inst.ScrollBarImageTransparency = 1
	end
	if Class == "TextButton" then
		Inst.AutoButtonColor = false
		Inst.Text = ""
	end
	if TEXT_CLASSES[Class] then
		if Class ~= "TextButton" then
			Cased[Inst] = {}
			Watch(Inst)
		end
		Inst.FontFace = FontOf(nil)
		Inst.TextSize = 13
		Inst.TextXAlignment = Enum.TextXAlignment.Left
		Inst.TextYAlignment = Enum.TextYAlignment.Top
	end
	local Background, Foreground, Radius, Border
	if Props then
		for Key, Value in Props do
			if Key == "Bg" then
				Background = Value
			elseif Key == "Fg" then
				Foreground = Value
			elseif Key == "Radius" then
				Radius = Value
			elseif Key == "Border" then
				Border = Value
			elseif Key == "Weight" then
				Cased[Inst].Weight = Value
				Inst.FontFace = FontOf(Value)
			elseif (Key == "Text" and Class ~= "TextBox" or Key == "PlaceholderText") and TEXT_CLASSES[Class] then
				SetText(Inst, Value, Key)
			else
				Inst[Key] = Value
			end
		end
	end
	if Background then
		if not (Props and Props.BackgroundTransparency) then
			Inst.BackgroundTransparency = 0
		end
		Bind(Inst, "BackgroundColor3", Background)
	end
	if Foreground then
		Bind(Inst, "TextColor3", Foreground)
	end
	if Radius then
		local Corner = Instance.new("UICorner")
		Corner.CornerRadius = Radius >= FULL and UDim.new(0.5, 0) or UDim.new(0, Radius)
		Corner.Parent = Inst
	end
	if Border then
		local Stroke = Instance.new("UIStroke")
		Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		Stroke.Thickness = 1
		Bind(Stroke, "Color", Border)
		Stroke.Parent = Inst
	end
	if Parent then
		Inst.Parent = Parent
	end
	return Inst
end

-- Top-aligned text at a computed whole-pixel offset. Roblox blurs glyphs that land on half pixels,
-- which is what centred alignment produces when the free space is odd.
local function CapOffset(RowH, Size)
	local CapHeight = Round(Size * 0.7)
	return math.ceil((RowH - CapHeight) / 2 - Round(Size * 0.16))
end

local function Label(Parent, O)
	local Size, RowH = O.TextSize or 12, O.RowH or Metrics.Row
	local X = O.X or 0
	return New("TextLabel", {
		Fg = O.Fg or "Text",
		Text = O.Text or "",
		TextSize = Size,
		Weight = O.Weight,
		TextTruncate = O.Truncate,
		TextTransparency = O.TextTransparency,
		ZIndex = O.ZIndex,
		Position = Offset(X, (O.Y or 0) + CapOffset(RowH, Size)),
		Size = O.W and Offset(O.W, RowH) or Dim2(1, -X - (O.Right or 0), 0, RowH),
	}, Parent)
end

-- Centres text inside a fixed width using its measured bounds, floored to a whole pixel.
local function CenteredLabel(Parent, Width, O)
	O.Truncate = Enum.TextTruncate.AtEnd
	local Text = Label(Parent, O)
	local Y, RowH = Text.Position.Y.Offset, O.RowH or Metrics.Row
	local function Fit()
		-- The box keeps the full available width. Sizing a truncating label from its own
		-- bounds shrinks it further each time, because truncated text measures narrower.
		Text.Size = Offset(Width - 12, RowH)
		Text.Position = Offset(Floor((Width - math.min(math.ceil(Text.TextBounds.X), Width - 12)) / 2), Y)
	end
	Text:GetPropertyChangedSignal("TextBounds"):Connect(Fit)
	Fit()
	return Text, function(NewWidth)
		Width = NewWidth
		Fit()
	end
end

return {
	Bound = Bound,
	ByKey = ByKey,
	Dynamic = Dynamic,
	Cased = Cased,
	NoFade = NoFade,
	Forget = Forget,
	Bind = Bind,
	Refresh = Refresh,
	ApplyCase = ApplyCase,
	SetText = SetText,
	ApplyTextSettings = ApplyTextSettings,
	TEXT_CLASSES = TEXT_CLASSES,
	New = New,
	CapOffset = CapOffset,
	Label = Label,
	CenteredLabel = CenteredLabel,
}
