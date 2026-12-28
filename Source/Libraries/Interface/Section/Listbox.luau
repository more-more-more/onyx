local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Controls = require("@libraries/Interface/Controls")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Metrics, Current = Theme.Metrics, Theme.Current
local Animate, Place = Animator.Animate, Animator.Place
local NoFade, Refresh, New, Label = Render.NoFade, Render.Refresh, Render.New, Render.Label
local AddListeners, Changed = Events.AddListeners, Events.Changed
local Hoverable = Pointer.Hoverable
local Section = Controls.Section

function Section:Listbox(Options)
	local Height = Options.Height or 177
	local Item = self:_Item(Height, "Listbox", Options.Name, false)
	local Frame = New("ScrollingFrame", {
		Bg = "Inline",
		Position = Offset(1, 1),
		Size = Dim2(1, -2, 0, Height - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
		ScrollBarThickness = 0,
		CanvasSize = Offset(0, 0),
	}, Item.Frame)
	local Listbox = { Options = {}, Value = nil, Item = Item, Callback = Options.Callback }
	AddListeners(Listbox)
	local Rows = {}
	local EmptyText = Label(Frame, {
		Fg = "InactiveText",
		Text = Options.Empty or "Nothing here yet",
		TextSize = 13,
		X = 10,
		Y = 2,
		RowH = Metrics.ListRowH,
		Right = 8,
	})

	local function Paint(Animated)
		local Preset = Animated and "Fast" or false
		for _, Row in Rows do
			local Selected = Listbox.Value == Row.Option
			Refresh(Row.Text, Preset)
			Place(Row.Text, "Position", Offset(Selected and 17 or 8, Row.TextY), Animated, "Smooth")
			Place(Row.Bar, "BackgroundTransparency", Selected and 0 or 1, Animated, "Fast")
		end
	end

	function Listbox:Set(Value, Silent)
		Listbox.Value = Value
		Paint(true)
		if not Silent then
			Changed(Listbox, Value)
		end
	end

	function Listbox:SetOptions(OptionsList)
		for _, Row in Rows do
			Row.Button:Destroy()
		end
		Rows, Listbox.Options = {}, OptionsList
		for Index, Option in OptionsList do
			local Row = { Option = Option }
			Row.Button = New("TextButton", {
				Bg = "HoveredElement",
				BackgroundTransparency = 1,
				Position = Offset(2, 2 + (Index - 1) * Metrics.ListRowH),
				Size = Dim2(1, -4, 0, Metrics.ListRowH),
				Radius = Metrics.SmallRadius,
			}, Frame)
			NoFade[Row.Button] = true
			Row.Bar = New(
				"Frame",
				{ Bg = "Accent", BackgroundTransparency = 1, Position = Offset(6, 6), Size = Offset(2, 12) },
				Row.Button
			)
			Row.Text = Label(Row.Button, {
				Text = Option,
				X = 8,
				TextSize = 13,
				RowH = Metrics.ListRowH,
				Right = 18,
				Truncate = Enum.TextTruncate.AtEnd,
				Fg = function()
					return Listbox.Value == Option and Current.Text or Current.InactiveText
				end,
			})
			Row.TextY = Row.Text.Position.Y.Offset
			Hoverable(Row.Button, function()
				Animate(Row.Button, "BackgroundTransparency", 0, "Fast")
			end, function()
				Animate(Row.Button, "BackgroundTransparency", 1, "Fast")
			end)
			Row.Button.MouseButton1Click:Connect(function()
				Listbox:Set(Option)
			end)
			table.insert(Rows, Row)
		end
		Frame.CanvasSize = Offset(0, 4 + #OptionsList * Metrics.ListRowH)
		EmptyText.Visible = #OptionsList == 0
		Paint(false)
	end

	Listbox:SetOptions(Options.Options or {})
	return Listbox
end

return nil
