local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")
local Slider = require("@libraries/Interface/Section/Slider")
local Dropdown = require("@libraries/Interface/Section/Dropdown")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Metrics, Current = Theme.Metrics, Theme.Current
local Place = Animator.Place
local Refresh, New, Label = Render.Refresh, Render.New, Render.Label
local AddGradient = Shading.AddGradient
local Changed = Events.Changed
local Hoverable = Pointer.Hoverable
local Section = Controls.Section
local Register = Inline.Register
local TrackWidth = Slider.TrackWidth
local OptionList = Dropdown.OptionList

-- A titled group of pill buttons that wrap onto as many rows as they need. Several can be on at
-- once (Multi, the default) or just one. Each pill is also its own search result.
function Section:Chips(Options)
	local Menu, Owner, Name = self.Window, self, Options.Name
	local Item = self:_Item(Metrics.Row, "Chips", Name)
	local Multi = Options.Multi ~= false
	local Stretch = Options.Stretch ~= false
	local Object =
		{ Item = Item, Multi = Multi, Options = Options.Options or {}, Callback = Options.Callback, Pills = {} }
	local Pad, PillH, Gap = 7, 22, 4
	local Top = Name and Pad + 16 + 5 or Pad
	local Box = New("Frame", {
		Bg = "Inline",
		Position = Offset(1, 1),
		Size = Dim2(1, -2, 1, -2),
		Radius = Metrics.Radius,
		Border = "Outline",
	}, Item.Frame)
	if Name then
		Label(Box, { Text = Name, X = Pad, Y = Pad - 1, RowH = 16, Right = Pad, Truncate = Enum.TextTruncate.AtEnd })
	end

	if Multi then
		Object.Value = {}
		for _, Option in OptionList(Options.Default) do
			Object.Value[Option] = true
		end
	else
		Object.Value = OptionList(Options.Default)[1]
	end

	function Object:IsSelected(Option)
		if Multi then
			return Object.Value[Option] == true
		end
		return Object.Value == Option
	end

	function Object.Display()
		local Names = {}
		for _, Option in Object.Options do
			if Object:IsSelected(Option) then
				table.insert(Names, tostring(Option))
			end
		end
		return #Names > 0 and table.concat(Names, ", ") or "None"
	end

	local function PaintPill(Pill, Preset)
		Refresh(Pill.Button, Preset)
		Refresh(Pill.Stroke, Preset)
		Refresh(Pill.Text, Preset)
	end

	local function Paint(Animated)
		for _, Pill in Object.Pills do
			PaintPill(Pill, Animated and "Fast" or false)
		end
	end

	-- Pills are sized from their own label's TextBounds. Roblox can lay text out a frame late; the
	-- label's TextBounds signal then arrives and the pills are placed again.
	local Layout
	local LayoutQueued = false
	local function QueueLayout()
		if LayoutQueued then
			return
		end
		LayoutQueued = true
		task.defer(function()
			LayoutQueued = false
			if Box.Parent then
				Layout(false)
			end
		end)
	end

	function Layout(Animated)
		local Room = TrackWidth(Menu, Item) - Pad * 2
		-- Pills wrap onto rows by their natural width. With Stretch (the default) every row is then
		-- widened to fill the group, the spare room shared evenly and each label centred, so rows end
		-- flush instead of ragged and a pill left alone on a row doesn't sit in empty space.
		local Rows, Shown, Used = {}, nil, 0
		for _, Pill in Object.Pills do
			local Natural = math.ceil(Pill.Text.TextBounds.X) + 14
			Pill.Natural = Natural
			local Width = math.min(Natural, Room)
			if not Shown or (Used > 0 and Used + Gap + Width > Room) then
				Shown, Used = {}, 0
				table.insert(Rows, Shown)
			end
			Used += (Used > 0 and Gap or 0) + Width
			table.insert(Shown, Pill)
		end
		local Y = Top
		for Index, List in Rows do
			local Widths, Total = {}, 0
			for I, Pill in List do
				Widths[I] = math.min(Pill.Natural, Room)
				Total += Widths[I]
			end
			local Spare = Stretch and math.max(0, Room - Total - Gap * (#List - 1)) or 0
			local Each, Extra = Floor(Spare / #List), Spare % #List
			local X = 0
			for I, Pill in List do
				-- Whole pixels: the leftover pixels go to the last pills so the row ends flush.
				local Width = Widths[I] + Each + ((I > #List - Extra) and 1 or 0)
				Pill.Y = Y
				Pill.Button.ClipsDescendants = Pill.Natural > Room
				Pill.Button.Size = Offset(Width - 2, PillH - 2)
				local TextW = Pill.Natural - 14
				local TextX = Pill.Natural > Room and 6 or Floor((Width - 2 - TextW) / 2)
				Pill.Text.Position = Offset(TextX, Pill.Text.Position.Y.Offset)
				Place(Pill.Button, "Position", Offset(Pad + X + 1, Y + 1), Animated, "Smooth")
				X += Width + Gap
			end
			if Index < #Rows then
				Y += PillH + Gap
			end
		end
		local Inner = #Object.Pills > 0 and Y + PillH or Top - (Name and 5 or 0)
		local Height = Inner + Pad + 2
		if Height ~= Item.Height then
			Item.Height = Height
			Item.Frame.Size = Dim2(1, 0, 0, Height)
			Owner:Layout(Animated)
		end
	end

	local function MakePill(Option)
		local Pill = { Option = Option, Hover = false, Y = 0 }
		Pill.Button = New("TextButton", {
			Bg = function()
				local Base = Object:IsSelected(Option) and Current.Element:Lerp(Current.Accent, 0.14) or Current.Element
				return Pill.Hover and Base:Lerp(Current.HoveredElement, 0.5) or Base
			end,
			Border = function()
				if Object:IsSelected(Option) then
					return Current.Accent
				end
				return Pill.Hover and Current.Outline:Lerp(Current.InactiveText, 0.35) or Current.Outline
			end,
			BackgroundTransparency = 0,
			Radius = Metrics.Radius,
			Size = Offset(20, PillH - 2),
			Position = Offset(Pad + 1, Top + 1),
		}, Box)
		Pill.Stroke = Pill.Button:FindFirstChildOfClass("UIStroke")
		AddGradient(Pill.Button) -- the same shading as sliders, dropdowns and buttons
		Pill.Text = Label(Pill.Button, {
			-- Not truncated: a truncating label measures its cut-down text, so the pill would shrink
			-- around the ellipsis. A pill wider than the group clips its text instead.
			-- The label is far wider than the pill and never resized with it: a live client can report
			-- TextBounds no wider than the label itself, and a label sized from its own bounds then
			-- stays stuck at whatever width it was first measured at.
			Text = tostring(Option),
			TextSize = 12,
			X = 6,
			W = 1000,
			RowH = PillH - 2,
			Fg = function()
				if Object:IsSelected(Option) then
					return Current.Text
				end
				return Pill.Hover and Current.InactiveText:Lerp(Current.Text, 0.45) or Current.InactiveText
			end,
		})
		Pill.Text:GetPropertyChangedSignal("TextBounds"):Connect(QueueLayout)
		Hoverable(Pill.Button, function()
			Pill.Hover = true
			PaintPill(Pill, "Fast")
		end, function()
			Pill.Hover = false
			PaintPill(Pill, "Fast")
		end)
		Pill.Button.MouseButton1Click:Connect(function()
			if Multi then
				Object.Value[Option] = not Object.Value[Option] or nil
			elseif Object.Value == Option then
				return
			else
				Object.Value = Option
			end
			Paint(true)
			Changed(Object, Object.Value)
		end)
		-- The pill's own search entry. Its Y is read when a result is chosen, so it's never stale.
		Pill.Entry = setmetatable({
			Name = tostring(Option),
			Kind = "Option",
			Group = Name,
			Section = Owner,
			Frame = Pill.Button,
			Option = Option,
		}, {
			__index = function(_, Key)
				if Key == "Y" then
					return Item.Y + 1 + Pill.Y
				end
				if Key == "Visible" then
					return Item.Visible
				end -- hidden with its group
				return nil
			end,
		})
		table.insert(Menu.Index, Pill.Entry)
		Menu.FlagOwners[Pill.Entry] = Object
		return Pill
	end

	local function Build()
		for _, Pill in Object.Pills do
			local At = table.find(Menu.Index, Pill.Entry)
			if At then
				table.remove(Menu.Index, At)
			end
			Menu.FlagOwners[Pill.Entry] = nil
			Pill.Button:Destroy()
		end
		Object.Pills = {}
		for _, Option in Object.Options do
			table.insert(Object.Pills, MakePill(Option))
		end
		Paint(false)
	end

	function Object:Set(Value, Silent)
		if Multi then
			Object.Value = {}
			for _, Option in OptionList(Value) do
				Object.Value[Option] = true
			end
		else
			Object.Value = OptionList(Value)[1]
		end
		Paint(true)
		if not Silent then
			Changed(Object, Object.Value)
		end
	end

	function Object:SetOptions(NewOptions)
		Object.Options = NewOptions or {}
		Build()
		Layout(true)
	end

	Build()
	Layout(false)
	table.insert(Menu.ResizeJobs, function()
		Layout(false)
	end)
	Register(self, Object, Options, Item)
	return Object
end

return nil
