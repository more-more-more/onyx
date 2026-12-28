local Theme = require("@libraries/Interface/Theme")
local Render = require("@libraries/Interface/Render")
local TextInput = require("@libraries/Interface/TextInput")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Metrics, Current = Theme.Metrics, Theme.Current
local Bind, Refresh, New = Render.Bind, Render.Refresh, Render.New
local StillFocused, AnimatedInput = TextInput.StillFocused, TextInput.AnimatedInput
local AddGradient = Shading.AddGradient
local Changed = Events.Changed
local Section = Controls.Section
local Register = Inline.Register

function Section:Textbox(Options)
	local Item = self:_Item(Metrics.InputH, "Textbox", Options.Name or Options.Placeholder)
	local Frame = New("Frame", {
		Bg = "Element",
		Position = Offset(1, 1),
		Size = Dim2(1, -2, 0, Metrics.InputH - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, Item.Frame)
	AddGradient(Frame)
	local Field = AnimatedInput(Frame, {
		Position = Offset(7, 0),
		Size = Dim2(1, -14, 1, 0),
		RowH = Metrics.InputH - 2,
		TextSize = 13,
		Placeholder = Options.Placeholder or Options.Name or "",
		Default = Options.Default,
	})
	local Box = Field.Box
	local Object = { Item = Item, Instance = Box, Field = Field, Value = Box.Text, Callback = Options.Callback }
	function Object:Set(Text, Silent)
		Box.Text = Text
		Object.Value = Text
		if not Silent then
			Changed(Object, Text)
		end
	end
	local Stroke = Frame:FindFirstChildOfClass("UIStroke")
	local Focused = false
	Bind(Stroke, "Color", function()
		return Focused and Current.Accent or Current.Outline
	end)
	Box.Focused:Connect(function()
		Focused = true
		Refresh(Stroke)
	end)
	Box.FocusLost:Connect(function()
		if StillFocused(Box) then
			return
		end
		Focused = false
		Refresh(Stroke)
		Object:Set(Box.Text)
	end)
	Register(self, Object, Options, Item)
	return Object
end

return nil
