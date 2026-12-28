local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Icons = require("@libraries/Interface/Icons")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Metrics, Current = Theme.Metrics, Theme.Current
local Animate, Snap, Place = Animator.Animate, Animator.Snap, Animator.Place
local Forget, Bind, Refresh, SetText, New, Label =
	Render.Forget, Render.Bind, Render.Refresh, Render.SetText, Render.New, Render.Label
local AddGradient = Shading.AddGradient
local Changed = Events.Changed
local ToLayer, Hoverable = Pointer.ToLayer, Pointer.Hoverable
local MakeIcon = Icons.MakeIcon
local Interactive, Section = Controls.Interactive, Controls.Section
local Register, AddDescription = Inline.Register, Inline.AddDescription

-- A dropdown value in any shape people pass: "A", { "A", "B" } or { A = true, B = true }.
local function OptionList(Value)
	if Value == nil then
		return {}
	end
	if type(Value) ~= "table" then
		return { Value }
	end
	local List = {}
	for Key, Item in Value do
		if type(Key) == "number" then
			table.insert(List, Item)
		elseif Item == true then
			table.insert(List, Key)
		end
	end
	return List
end

-- The option list is its own floating panel above the UI, so opening it never moves the section.
local function BuildDropdown(Menu, Parent, Options)
	local Dropdown = {
		Options = Options.Options or {},
		Multi = Options.Multi == true,
		Open = false,
		Value = nil,
		Callback = Options.Callback,
	}
	if Dropdown.Multi then
		Dropdown.Value = {}
		for _, Value in OptionList(Options.Default) do
			Dropdown.Value[Value] = true
		end
	else
		Dropdown.Value = OptionList(Options.Default)[1]
	end

	local Input = New("TextButton", {
		Position = Offset(1, (Options.Y or 0) + 1),
		Size = Dim2(1, -2, 0, Metrics.InputH - 2),
		Radius = Metrics.Radius,
		BackgroundTransparency = 0,
	}, Parent)
	Interactive(Input, "Element")
	AddGradient(Input)
	local Stroke = New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1 }, Input)
	Bind(Stroke, "Color", function()
		return Dropdown.Open and Current.Accent or Current.Outline
	end)
	local Value = Label(Input, {
		Fg = "InactiveText",
		TextSize = 13,
		X = 7,
		RowH = Metrics.InputH - 2,
		Right = 28,
		Truncate = Enum.TextTruncate.AtEnd,
	})
	MakeIcon(
		Input,
		"chevron",
		14,
		"InactiveText",
		"Element",
		{ AnchorPoint = Vec2(1, 0), Position = Dim2(1, -5, 0, 5) }
	)

	local Panel = New("TextButton", {
		Bg = "Background",
		BackgroundTransparency = 1,
		Radius = Metrics.Radius,
		Visible = false,
		Size = Offset(10, 0),
	}, Menu.Dropdowns)
	local PanelStroke =
		New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1, Transparency = 1 }, Panel)
	Bind(PanelStroke, "Color", "Outline")
	local List =
		New("ScrollingFrame", { Size = Dim2(1, 0, 1, 0), ScrollBarThickness = 0, CanvasSize = Offset(0, 0) }, Panel)
	local Rows, PanelH, Flipped = {}, 0, false
	local Stale = false -- the options have changed since the rows were made
	local EmptyText = Label(Panel, {
		Fg = "InactiveText",
		Text = Options.Empty or "No options",
		TextSize = 13,
		X = 9,
		RowH = Metrics.ListRowH,
		Right = 8,
		TextTransparency = 1,
	})
	Dropdown.Reveal = 0

	local function IsSelected(Option)
		if Dropdown.Multi then
			return Dropdown.Value[Option] == true
		end
		return Dropdown.Value == Option
	end

	local function Caption()
		if not Dropdown.Multi then
			return Dropdown.Value and tostring(Dropdown.Value) or "None"
		end
		local Names = {}
		for _, Option in Dropdown.Options do
			if Dropdown.Value[Option] then
				table.insert(Names, tostring(Option))
			end
		end
		return #Names > 0 and table.concat(Names, ", ") or "None"
	end

	-- Selection, hover and the panel's reveal are separate numbers combined on every write.
	-- Nothing stores a transparency to restore later, so interrupted animations can't leave stale rows.
	local function ApplyRow(Row)
		local Reveal = Dropdown.Reveal
		Row.Button.BackgroundTransparency = 1 - math.max(Row.Sel, Row.Hov) * Reveal
		Row.Bar.BackgroundTransparency = 1 - Row.Sel * Reveal
		Row.Text.TextTransparency = 1 - Reveal
	end

	local function ApplyReveal()
		local Reveal = Dropdown.Reveal
		Panel.BackgroundTransparency = 1 - Reveal
		PanelStroke.Transparency = 1 - Reveal
		EmptyText.TextTransparency = 1 - Reveal
		for _, Row in Rows do
			ApplyRow(Row)
		end
	end

	local function Paint(Animated)
		local Preset = Animated and "Fast" or false
		for _, Row in Rows do
			local Selected = IsSelected(Row.Option)
			if Animated then
				Animate(Row, "Sel", Selected and 1 or 0, "Fast", {
					Step = function()
						ApplyRow(Row)
					end,
				})
			else
				Snap(Row, "Sel", Selected and 1 or 0)
				ApplyRow(Row)
			end
			Place(Row.Text, "Position", Offset(Selected and 17 or 8, Row.TextY), Animated, "Smooth")
			Refresh(Row.Text, Preset)
			Refresh(Row.Button, Preset)
		end
		SetText(Value, Caption())
	end

	-- The rows of a closed list wait until it is opened: most lists never are, and one that follows the players in the
	-- server changes far more often than it is looked at.
	local function Rebuild()
		for _, Row in Rows do
			Row.Button:Destroy()
		end
		Rows = {}
		local Count = #Dropdown.Options
		List.CanvasSize = Offset(0, Count * Metrics.ListRowH)
		EmptyText.Visible = Count == 0
		Stale = not Panel.Visible
		if Stale then
			SetText(Value, Caption())
			return
		end
		for Index, Option in Dropdown.Options do
			local Row = { Option = Option, Sel = 0, Hov = 0, Hovering = false }
			Row.Button = New("TextButton", {
				Bg = function()
					return Row.Hovering and Current.Inline or Current.Tab
				end,
				BackgroundTransparency = 1,
				Position = Offset(0, (Index - 1) * Metrics.ListRowH),
				Size = Dim2(1, 0, 0, Metrics.ListRowH),
				Radius = (Index == 1 or Index == Count) and Metrics.Radius or nil,
			}, List)
			Row.Bar = New(
				"Frame",
				{ Bg = "Accent", BackgroundTransparency = 1, Position = Offset(7, 6), Size = Offset(2, 12) },
				Row.Button
			)
			Row.Text = Label(Row.Button, {
				Text = tostring(Option),
				X = 8,
				TextSize = 13,
				RowH = Metrics.ListRowH,
				Right = 18,
				Truncate = Enum.TextTruncate.AtEnd,
				TextTransparency = 1,
				Fg = function()
					return IsSelected(Option) and Current.Text or Current.InactiveText
				end,
			})
			Row.TextY = Row.Text.Position.Y.Offset
			local function Step()
				ApplyRow(Row)
			end
			Hoverable(Row.Button, function()
				Row.Hovering = true
				Refresh(Row.Button)
				Animate(Row, "Hov", 1, "Fast", { Step = Step })
			end, function()
				Row.Hovering = false
				Refresh(Row.Button)
				Animate(Row, "Hov", 0, "Fast", { Step = Step })
			end)
			Row.Button.MouseButton1Click:Connect(function()
				if Dropdown.Multi then
					Dropdown.Value[Option] = not Dropdown.Value[Option] or nil
					Paint(true)
					Changed(Dropdown, Dropdown.Value)
				else
					Dropdown:Set(Option)
					Dropdown:Toggle(false)
				end
			end)
			table.insert(Rows, Row)
		end
		Paint(false)
	end

	local function Measure()
		PanelH = math.clamp(#Dropdown.Options, 1, Options.MaxRows or 10) * Metrics.ListRowH
	end

	-- Called each frame while open, so the panel stays attached while the page scrolls or the window moves.
	local function Follow()
		local P, S = Input.AbsolutePosition, Input.AbsoluteSize
		local Screen = Menu.Screen.AbsolutePosition.Y + Menu.Screen.AbsoluteSize.Y
		Flipped = P.Y + S.Y + 6 + PanelH > Screen - 8 and P.Y - 6 - PanelH > Menu.Screen.AbsolutePosition.Y + 8
		local Goal = ToLayer(Vec2(P.X, Flipped and P.Y - 6 or P.Y + S.Y + 6))
		Panel.AnchorPoint = Flipped and Vec2(0, 1) or Vec2(0, 0)
		Panel.Position = Offset(Goal.X, Goal.Y)
	end
	Dropdown.Follow = Follow

	Dropdown.Display = Caption

	function Dropdown:Toggle(Open)
		if Open == nil then
			Open = not Dropdown.Open
		end
		if Open == Dropdown.Open then
			return
		end
		Dropdown.Open = Open
		Refresh(Stroke)
		local Width = Input.AbsoluteSize.X
		if Open then
			if Menu.OpenDropdown and Menu.OpenDropdown ~= Dropdown then
				Menu.OpenDropdown:Toggle(false)
			end
			Menu.OpenDropdown = Dropdown
			Measure()
			Follow()
			Panel.Visible = true
			if Stale then
				Rebuild()
			end
			Panel.Size = Offset(Width, PanelH)
			Animate(Dropdown, "Reveal", 1, "Fast", { Step = ApplyReveal })
			local SelectedIndex = not Dropdown.Multi and table.find(Dropdown.Options, Dropdown.Value)
			local Furthest = math.max(0, #Dropdown.Options * Metrics.ListRowH - PanelH)
			List.CanvasPosition = Vec2(
				0,
				SelectedIndex
						and math.clamp(
							Floor((SelectedIndex - 1) * Metrics.ListRowH - (PanelH - Metrics.ListRowH) / 2),
							0,
							Furthest
						)
					or 0
			)
			for Index, Row in Rows do
				local Y = (Index - 1) * Metrics.ListRowH
				Row.Button.Position = Offset(0, Y + 6)
				task.delay(math.min(Index, 10) * 0.012, function()
					if Row.Button.Parent then
						Place(Row.Button, "Position", Offset(0, Y), Dropdown.Open, "Smooth")
					end
				end)
			end
		else
			if Menu.OpenDropdown == Dropdown then
				Menu.OpenDropdown = nil
			end
			Animate(Dropdown, "Reveal", 0, "Fast", {
				Step = ApplyReveal,
				Done = function()
					Panel.Visible = false
				end,
			})
		end
	end

	function Dropdown:Set(NewValue, Silent)
		if Dropdown.Multi then
			Dropdown.Value = {}
			for _, Option in OptionList(NewValue) do
				Dropdown.Value[Option] = true
			end
		else
			Dropdown.Value = OptionList(NewValue)[1]
		end
		Paint(true)
		if not Silent then
			Changed(Dropdown, Dropdown.Value)
		end
	end

	function Dropdown:SetOptions(NewOptions)
		Dropdown.Options = NewOptions
		Rebuild()
		if Dropdown.Open then
			Measure()
			Panel.Size = Offset(Input.AbsoluteSize.X, PanelH)
		end
	end

	Dropdown.Input, Dropdown.Panel = Input, Panel
	-- the list is outside the element's row, so it is taken away with it
	Input.Destroying:Once(function()
		Forget(Dropdown)
		Panel:Destroy()
	end)
	Input.MouseButton1Click:Connect(function()
		-- The press that closes an open list must not reopen it on release.
		if Menu.DropdownClosedBy == Input and os.clock() - Menu.DropdownClosedAt < 0.25 then
			return
		end
		Dropdown:Toggle()
	end)
	Rebuild()
	return Dropdown
end

function Section:Dropdown(Options)
	local Item = self:_Item(Metrics.DropdownH, "Dropdown", Options.Name)
	Label(Item.Frame, { Text = Options.Name, Truncate = Enum.TextTruncate.AtEnd })
	Options.Y = Metrics.DropdownH - Metrics.InputH
	local Dropdown = BuildDropdown(self.Window, Item.Frame, Options)
	Dropdown.Item = Item
	AddDescription(self, Item, Dropdown, Options.Description)
	Register(self, Dropdown, Options, Item)
	return Dropdown
end

return {
	OptionList = OptionList,
	BuildDropdown = BuildDropdown,
}
