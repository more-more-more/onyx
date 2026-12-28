-- Label, divider, and the rows that hold only a keybind or a colour
local Theme = require("@libraries/Interface/Theme")
local Render = require("@libraries/Interface/Render")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")
local Panel = require("@libraries/Interface/Section/Panel")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local FULL = 99
local Metrics = Theme.Metrics
local SetText, New, Label = Render.SetText, Render.New, Render.Label
local Section = Controls.Section
local AttachKeybind, AttachColor, AddInlineControls, Register, AddDescription =
	Inline.AttachKeybind, Inline.AttachColor, Inline.AddInlineControls, Inline.Register, Inline.AddDescription
local ElementPanel = Panel.ElementPanel

function Section:Label(Options)
	local Name = Options.Name or Options.Text
	local Item = self:_Item(Metrics.Row, "Label", Name, false)
	local Text = Label(Item.Frame, { Text = Name, Truncate = Enum.TextTruncate.AtEnd })
	Item.Label = Text
	local Object = { Item = Item, Instance = Text }
	function Object:Set(Value)
		SetText(Text, Value)
	end
	Object.Keybind, Object.Color = AddInlineControls(self, Item, Options, Name)
	AddDescription(self, Item, Object, Options.Description)
	local Owner = self
	function Object:Settings(Settings)
		return ElementPanel(Owner, Object, Item, Name, Settings)
	end
	if type(Options.Settings) == "function" then
		Options.Settings(Object:Settings())
	end
	return Object
end

-- A plain bar, or with text ("Notifications") a heading whose bar runs from the text to the edge.
function Section:Divider(Options)
	if type(Options) == "string" then
		Options = { Text = Options }
	end
	local Caption = Options and (Options.Text or Options.Name)
	if Caption == "" then
		Caption = nil
	end
	local Height = Caption and Metrics.Row or Metrics.DividerH
	local Item = self:_Item(Height, "Divider", nil, false)
	local BarY = Floor((Height - Metrics.DividerH) / 2)
	local Bar = New("Frame", {
		Bg = "Element",
		Position = Offset(1, BarY + 1),
		Size = Dim2(1, -2, 0, Metrics.DividerH - 2),
		Radius = FULL,
		Border = "Outline",
	}, Item.Frame)
	local Object = { Item = Item, Bar = Bar }
	if Caption then
		local Text = Label(Item.Frame, { Text = Caption, Fg = "InactiveText", Weight = Enum.FontWeight.SemiBold })
		Object.Instance = Text
		-- The bar starts a gap after the text, measured from its own bounds so a late layout or a
		-- font change moves it too.
		local function Fit()
			local Left = math.ceil(Text.TextBounds.X) + Metrics.Gap + 2
			Text.Size = Offset(Left, Metrics.Row)
			Bar.Position = Offset(Left + 1, BarY + 1)
			Bar.Size = Dim2(1, -Left - 2, 0, Metrics.DividerH - 2)
		end
		Text:GetPropertyChangedSignal("TextBounds"):Connect(Fit)
		Fit()
		function Object:Set(Value)
			SetText(Text, Value)
			Fit()
		end
	end
	return Object
end

function Section:Keybind(Options)
	local Item = self:_Item(Metrics.Row, "Keybind", Options.Name)
	Item.Label = Label(Item.Frame, { Text = Options.Name, Truncate = Enum.TextTruncate.AtEnd })
	local Object = AttachKeybind(
		self,
		Item,
		{ Key = Options.Default, Mode = Options.Mode, Name = Options.Name, OnPress = Options.Callback }
	)
	Object.Item = Item
	AddDescription(self, Item, Object, Options.Description)
	Register(self, Object, Options, Item)
	return Object
end

function Section:Colorpicker(Options)
	local Item = self:_Item(Metrics.Row, "Colorpicker", Options.Name, Options.Indexed)
	Item.Label = Label(Item.Frame, { Text = Options.Name, Truncate = Enum.TextTruncate.AtEnd })
	local Object = AttachColor(self, Item, Options)
	Object.Item = Item
	AddDescription(self, Item, Object, Options.Description)
	Register(self, Object, Options, Item)
	return Object
end

return nil
