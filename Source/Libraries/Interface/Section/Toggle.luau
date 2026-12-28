local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local RenderModule = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")
local Panel = require("@libraries/Interface/Section/Panel")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local RGB = Color3.fromRGB
local FULL = 99
local WHITE = Color3.new(1, 1, 1)
local Metrics, Current = Theme.Metrics, Theme.Current
local Place = Animator.Place
local Refresh, New, Label = RenderModule.Refresh, RenderModule.New, RenderModule.Label
local AddGradient = Shading.AddGradient
local Changed, ClaimFlag = Events.Changed, Events.ClaimFlag
local Hoverable = Pointer.Hoverable
local Section = Controls.Section
local AddSlot, AddInlineControls, Register, AddDescription =
	Inline.AddSlot, Inline.AddInlineControls, Inline.Register, Inline.AddDescription
local ElementPanel = Panel.ElementPanel

-- a knob that shows on the switched-on track: dark on a light accent, light on a dark one
local function OnAccent(Warning)
	local Accent = Current.Accent
	local Light = Accent.R * 0.3 + Accent.G * 0.59 + Accent.B * 0.11
	if Warning or Light > 0.7 then
		return RGB(16, 16, 19)
	end
	return WHITE
end

function Section:Toggle(Options)
	local Menu, Name, Owner = self.Window, Options.Name, self
	local Item = self:_Item(Metrics.Row, "Toggle", Name)
	local Toggle = { Value = Options.Default == true, Item = Item, Callback = Options.Callback }
	local Hit = New("TextButton", { Position = Offset(0, -3), Size = Dim2(1, 0, 1, 6) }, Item.Frame)
	local Hovering = false
	local Text = Label(Item.Frame, {
		Text = Name,
		Truncate = Enum.TextTruncate.AtEnd,
		Fg = function()
			if Toggle.Value then
				return Current.Text
			end
			return Current.InactiveText:Lerp(Current.Text, Hovering and 0.75 or 0.4)
		end,
	})
	Item.Label = Text
	local Track = New("Frame", {
		Bg = function()
			if not Toggle.Value then
				return Current.Element
			end
			return Options.Warning and Color3.fromRGB(236, 170, 72) or Current.Accent
		end,
		Size = Offset(Metrics.ToggleW - 2, Metrics.ToggleH - 2),
		Radius = FULL,
		Border = "Outline",
	}, Item.Frame)
	AddGradient(Track)
	local Knob = New("Frame", {
		Bg = function()
			return if Toggle.Value then OnAccent(Options.Warning) else Current.InactiveText
		end,
		Size = Offset(Metrics.ToggleKnob, Metrics.ToggleKnob),
		Radius = FULL,
	}, Track)
	AddSlot(Item, Track, Metrics.ToggleW, Metrics.ToggleH, 0)

	local function Render(Animated)
		local X = Toggle.Value and Metrics.ToggleW - 2 - Metrics.ToggleKnob - 2 or 2
		Place(Knob, "Position", Offset(X, 2), Animated, "Knob")
		local Preset = Animated and "Fast" or false
		Refresh(Track, Preset)
		Refresh(Knob, Preset)
		Refresh(Text, Preset)
	end
	local function SyncHotkey()
		if Toggle.Keybind then
			Menu:SetHotkeyActive(Toggle.Keybind, Toggle.Value)
		end
	end

	function Toggle:Set(Value, Silent)
		Value = Value == true
		if Value == Toggle.Value then
			return
		end
		Toggle.Value = Value
		Render(true)
		SyncHotkey()
		-- a warning with words of its own says them; the others share one notice, shown once
		if Value and type(Options.Warning) == "string" then
			Menu:Notify({ Text = Options.Warning, Icon = "info", Color = Color3.fromRGB(236, 170, 72) })
		elseif Value and Options.Warning and not Menu.WarningShown then
			Menu.WarningShown = true
			Menu:Notify({
				Text = "Amber features can be detected or rubberband you.",
				Icon = "info",
				Color = Color3.fromRGB(236, 170, 72),
			})
		end
		if not Silent then
			Changed(Toggle, Value)
		end
	end

	Hoverable(Hit, function()
		Hovering = true
		Refresh(Text)
	end, function()
		Hovering = false
		Refresh(Text)
	end)
	Hit.MouseButton1Click:Connect(function()
		Toggle:Set(not Toggle.Value)
	end)

	local HotkeyName = Options.KeybindName or (Name == "Enabled" and self.Name) or Name
	Options.KeybindName = HotkeyName
	Toggle.Keybind, Toggle.Color = AddInlineControls(self, Item, Options, HotkeyName, true)
	if Toggle.Keybind then
		Toggle.Keybind.OnPress = function()
			if Toggle.Keybind.Mode == "Hold" then
				Toggle:Set(true)
			else
				Toggle:Set(not Toggle.Value)
			end
		end
		Toggle.Keybind.OnRelease = function()
			if Toggle.Keybind.Mode == "Hold" then
				Toggle:Set(false)
			end
		end
		Toggle.Keybind.OnKeyChanged = SyncHotkey
	end
	Render(false)
	SyncHotkey()
	AddDescription(self, Item, Toggle, Options.Description)
	local Flag = Register(self, Toggle, Options, Item)
	if Flag and Toggle.Keybind then
		Menu.Flags[Flag .. "/Key"] = Toggle.Keybind
		ClaimFlag(Menu, Flag .. "/Key", Toggle.Keybind)
	end
	if Flag and Toggle.Color then
		Menu.Flags[Flag .. "/Color"] = Toggle.Color
		ClaimFlag(Menu, Flag .. "/Color", Toggle.Color)
	end
	-- Settings: a cog that opens a panel of extra elements. Settings = function(panel) ... end works too.
	function Toggle:Settings(Settings)
		return ElementPanel(Owner, Toggle, Item, Name, Settings)
	end
	if type(Options.Settings) == "function" then
		Options.Settings(Toggle:Settings())
	end
	return Toggle
end

return nil
