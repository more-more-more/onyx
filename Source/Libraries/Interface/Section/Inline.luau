-- Keybind and colour controls at the end of a row
local Theme = require("@libraries/Interface/Theme")
local Render = require("@libraries/Interface/Render")
local Events = require("@libraries/Interface/Events")
local Controls = require("@libraries/Interface/Controls")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Metrics, Current = Theme.Metrics, Theme.Current
local Cased, NoFade, Bind, Refresh, SetText, New =
	Render.Cased, Render.NoFade, Render.Bind, Render.Refresh, Render.SetText, Render.New
local AddListeners, Changed, ClaimFlag = Events.AddListeners, Events.Changed, Events.ClaimFlag
local Interactive, KeyName, MakeChip, FitChip =
	Controls.Interactive, Controls.KeyName, Controls.MakeChip, Controls.FitChip

local function LayoutSlots(Item)
	local X = 0
	for _, Slot in Item.Slots do
		if Slot.Hidden then
			continue
		end
		X += Slot.Gap
		Slot.Frame.Position = Dim2(1, -X - 1, 0, Floor((Metrics.Row - Slot.Height) / 2) + 1)
		X += Slot.Width
	end
	if Item.Label then
		Item.Label.Size = Dim2(1, -(X + Metrics.Gap + (Item.Warned and 17 or 0)), 0, Metrics.Row)
	end
end

local function AddSlot(Item, Frame, Width, Height, Gap)
	local Slot = { Frame = Frame, Width = Width, Height = Height, Gap = #Item.Slots == 0 and 0 or Gap }
	Frame.AnchorPoint = Vec2(1, 0)
	table.insert(Item.Slots, Slot)
	LayoutSlots(Item)
	return Slot
end

local function AttachKeybind(Section, Item, Options)
	local Menu = Section.Window
	local Object = {
		Owner = Item,
		Key = Options.Key,
		Mode = Options.Mode or "Toggle",
		Listening = false,
		OnPress = Options.OnPress,
		OnRelease = Options.OnRelease,
		Name = Options.Name,
	}
	AddListeners(Object)
	-- An Auto chip (the one every toggle gets) takes no room until it has a key or is waiting for one, and is not
	-- made until then: few of the toggles ever get a key. Its place among the row's controls is kept from the start.
	local Chip, Text, FitText
	local Slot = { Width = 18, Height = Metrics.ChipH, Gap = #Item.Slots == 0 and 0 or Metrics.Gap, Hidden = true }
	table.insert(Item.Slots, Slot)
	Object.Chip = false -- still says that this is a keybind
	local function Build()
		Chip, Text = MakeChip(Item.Frame, KeyName(Object.Key), true)
		Slot.Frame, Slot.Hidden = Chip, false
		local Button = New("TextButton", { Size = Dim2(1, 0, 1, 0), ZIndex = 2 }, Chip)
		FitText = select(
			2,
			FitChip(Chip, Text, 18, function(Width)
				Slot.Width = Width
				LayoutSlots(Item)
			end)
		)
		Interactive(Chip, "Element", nil, nil, Button)
		Bind(Text, "TextColor3", function()
			if Object.Listening then
				return Current.Accent
			end
			return Current.InactiveText
		end)
		Button.MouseButton1Click:Connect(function()
			Menu:_Listen(Object)
		end)
		Button.MouseButton2Click:Connect(function()
			Menu:OpenKeybindMenu(Chip, Object)
		end)
		Object.Chip, Object.Label = Chip, Text
	end
	local function Fold()
		local Hidden = Options.Auto == true and Object.Key == nil and not Object.Listening
		if not Chip then
			if not Hidden then
				Build()
			end
		elseif Slot.Hidden ~= Hidden then
			Slot.Hidden = Hidden
			Chip.Visible = not Hidden
			if not Hidden then
				FitText()
			end
			LayoutSlots(Item)
		end
	end
	function Object.Refresh()
		Fold()
		if Chip then
			SetText(Text, Object.Listening and "..." or KeyName(Object.Key))
			Refresh(Text)
		end
		if Object.OnKeyChanged then
			Object.OnKeyChanged()
		end
	end
	function Object:Set(Key, Silent)
		Object.Key = Key
		Object.Refresh()
		-- Keybind listeners hear about key and mode changes with (Key, Mode); the press is OnPress.
		if not Silent then
			Changed(Object, Object.Key, Object.Mode)
		end
	end
	Fold()
	table.insert(Menu.Binds, Object)
	return Object
end

local function AttachColor(Section, Item, Options)
	local Menu = Section.Window
	local Color = {
		Value = Options.Default or Color3.new(1, 1, 1),
		Alpha = Options.Alpha or 0,
		Animation = "None",
		Callback = Options.Callback,
		Flag = Options.Flag,
	}
	AddListeners(Color)
	local Swatch = New("TextButton", {
		Size = Offset(Metrics.Swatch - 2, Metrics.Swatch - 2),
		Radius = Metrics.Radius,
		BackgroundTransparency = 0,
		BackgroundColor3 = Color.Value,
		Border = "Outline",
	}, Item.Frame)
	AddSlot(Item, Swatch, Metrics.Swatch, Metrics.Swatch, Metrics.Gap)
	Color.Swatch = Swatch
	function Color:Set(Value, Alpha, Silent)
		Color.Value = Value
		if Alpha ~= nil then
			Color.Alpha = Alpha
		end
		Swatch.BackgroundColor3 = Value
		if Menu.Picker.Target == Color and Menu.ActivePopup == Menu.Picker and not Menu.Picker.Dragging then
			Menu.Picker.Sync()
		end
		if not Silent then
			Changed(Color, Value, Color.Alpha)
		end
	end
	Swatch.MouseButton1Click:Connect(function()
		Menu:OpenPicker(Swatch, Color)
	end)
	table.insert(Menu.Colors, Color)
	return Color
end

local function AddInlineControls(Section, Item, Options, Name, Auto)
	local Keybind, Color
	if Options.Color then
		Color = AttachColor(
			Section,
			Item,
			{ Default = Options.Color, Alpha = Options.ColorAlpha, Callback = Options.ColorCallback }
		)
	end
	-- Every toggle (auto) has a keybind; on a Label, Keybind = false gives an empty box for a key the user picks.
	if (Auto and not Options.NoBind) or (not Auto and Options.Keybind ~= nil) then
		Keybind = AttachKeybind(Section, Item, {
			Key = Options.Keybind or nil,
			Mode = Options.KeybindMode,
			Name = Options.KeybindName or Name,
			Auto = Auto,
		})
	end
	return Keybind, Color
end

-- Every element joins configs automatically under Tab/Section/Name unless NoSave is set.
local function Register(Section, Object, Options, Item)
	local Menu = Section.Window
	Menu.FlagOwners[Item] = Object
	if not Object.Listeners then
		AddListeners(Object)
	end
	if Options.NoSave then
		return nil
	end
	-- Elements in a settings panel save under their owner's flag: "Tab/Section/Glow/Glow Size".
	local Prefix = Section.FlagPrefix or (Section.Tab.Name .. "/" .. Section.Name)
	local Base = Options.Flag or (Prefix .. "/" .. tostring(Options.Name or Item.Kind))
	local Flag, Count = Base, 1
	while Menu.Flags[Flag] do
		Count += 1
		Flag = Base .. "#" .. Count
	end
	Menu.Flags[Flag] = Object
	Object.Flag = Flag
	ClaimFlag(Menu, Flag, Object)
	return Flag
end

-- Description = "...": a smaller line under the element (toggles, labels, keybinds, colour pickers, sliders, range
-- sliders, numbers, dropdowns and segmented bars). It wraps when it's long and the
-- element grows to fit, measured from its own TextBounds like a paragraph. Not a search result.
local DESC_SIZE, DESC_GAP = 11, 3

-- Wrapped text is measured by an invisible copy that is the same width but far taller. A live client
-- only reports the lines that fit inside a label, so a label sized from its own TextBounds would
-- never grow past the height it started at. The copy's Text is kept in step by setWrapped.
local function WrapMeter(Body)
	local Meter = New("TextLabel", {
		TextSize = Body.TextSize,
		TextWrapped = true,
		TextTransparency = 1,
		Text = "",
		Position = Body.Position,
		Size = Dim2(1, 0, 0, 2000),
	}, Body.Parent)
	Meter.FontFace = Body.FontFace
	NoFade[Meter] = true
	local Entry = Cased[Body]
	SetText(Meter, Entry and Entry.Text or Body.Text)
	if Entry and Entry.Weight then
		Cased[Meter].Weight = Entry.Weight
	end
	return Meter
end

local function SetWrapped(Body, Meter, Text)
	SetText(Body, Text)
	SetText(Meter, Text)
end

local function AddDescription(Section, Item, Object, Text)
	if Text == nil or Text == "" then
		return
	end
	local RowH = Item.Height
	local Body = New("TextLabel", {
		Fg = "InactiveText",
		TextSize = DESC_SIZE,
		TextWrapped = true,
		Text = Text,
		Position = Offset(0, RowH + DESC_GAP),
		Size = Dim2(1, 0, 0, DESC_SIZE + 2),
	}, Item.Frame)
	local Meter = WrapMeter(Body)
	local function Fit()
		local TextH = math.max(math.ceil(Meter.TextBounds.Y), DESC_SIZE + 2)
		Body.Size = Dim2(1, 0, 0, TextH)
		local Height = RowH + DESC_GAP + TextH
		if Height ~= Item.Height then
			Item.Height = Height
			Item.Frame.Size = Dim2(1, 0, 0, Height)
			Section:Layout(false)
		end
	end
	Meter:GetPropertyChangedSignal("TextBounds"):Connect(Fit)
	-- A narrower column wraps onto more lines.
	table.insert(Section.Window.ResizeJobs, Fit)
	Fit()
	Object.Description = Body
	function Object:SetDescription(Value)
		SetWrapped(Body, Meter, Value)
		Fit()
	end
end

return {
	LayoutSlots = LayoutSlots,
	AddSlot = AddSlot,
	AttachKeybind = AttachKeybind,
	AttachColor = AttachColor,
	AddInlineControls = AddInlineControls,
	Register = Register,
	WrapMeter = WrapMeter,
	SetWrapped = SetWrapped,
	AddDescription = AddDescription,
}
