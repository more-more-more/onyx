-- Watermark, hotkey list, feed, panels and cards
local Players = game:GetService("Players")

local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Icons = require("@libraries/Interface/Icons")
local Controls = require("@libraries/Interface/Controls")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local FULL = 99
local Metrics, Current = Theme.Metrics, Theme.Current
local Jobs = Animator.Jobs
local Bind, Refresh, SetText, New, CapOffset, Label =
	Render.Bind, Render.Refresh, Render.SetText, Render.New, Render.CapOffset, Render.Label
local MakeIcon, MakeLogo = Icons.MakeIcon, Icons.MakeLogo
local Window = Controls.Window

function Window:_BuildWatermark(Options)
	local Player = Players.LocalPlayer
	local Frame = New(
		"Frame",
		{ Bg = "Background", Size = Offset(298, 28), Radius = Metrics.FloatRadius, Border = "Outline", Active = true },
		self.Screen
	)
	table.insert(
		self.LogoSpots,
		{ Parent = Frame, Size = 16, Position = Offset(8, 6), Icon = MakeLogo(self, Frame, 16, Offset(8, 6)) }
	)
	local function Text(Value, Size, Weight)
		-- Never resized from their own bounds, which a live client can cap at the label's width.
		return Label(Frame, { Text = Value, TextSize = Size, Weight = Weight, RowH = 28, W = 1000 })
	end
	local function Sep()
		return New("Frame", { Bg = "Outline", Position = Offset(0, 7), Size = Offset(1, 14) }, Frame)
	end
	local First, FirstSep = Text(Options.Script or "blossom.lua", 12, Enum.FontWeight.Medium), Sep()
	local Second, SecondSep = Text(Options.Build or "release", 12, Enum.FontWeight.SemiBold), Sep()
	local UserIcon = MakeIcon(Frame, "user", 13, "Text", "Background")
	local Third = Text(("%s (@%s)"):format(Player.DisplayName, Player.Name), 11, Enum.FontWeight.SemiBold)
	-- A last segment for live numbers (frame rate, ping), empty and hidden until Window:SetWatermarkStats gives it text.
	local FourthSep = Sep()
	local Fourth = Text("", 11, Enum.FontWeight.SemiBold)
	FourthSep.Visible, Fourth.Visible = false, false
	local function Layout()
		local X = 31
		for _, Entry in { { First, FirstSep }, { Second, SecondSep } } do
			local Width = math.ceil(Entry[1].TextBounds.X)
			Entry[1].Position = Offset(X, Entry[1].Position.Y.Offset)
			X += Width + 8
			Entry[2].Position = Offset(X, 7)
			X += 9
		end
		UserIcon.Root.Position = Offset(X, 7)
		X += 20
		local Width = math.ceil(Third.TextBounds.X)
		Third.Position = Offset(X, Third.Position.Y.Offset)
		X += Width
		local HasStats = Fourth.Text ~= ""
		FourthSep.Visible, Fourth.Visible = HasStats, HasStats
		if HasStats then
			FourthSep.Position = Offset(X + 8, 7)
			Fourth.Position = Offset(X + 17, Fourth.Position.Y.Offset)
			X += 17 + math.ceil(Fourth.TextBounds.X)
		end
		Frame.Size = Offset(X + Metrics.Pad, 28)
		self:_PlaceOverlays()
	end
	for _, Entry in { First, Second, Third, Fourth } do
		Entry:GetPropertyChangedSignal("TextBounds"):Connect(Layout)
	end
	self.Watermark = Frame
	self.PlaceNames[Frame] = "Watermark"
	self.WatermarkLayout = Layout
	self.WatermarkStats = Fourth
	self:_MakeDraggable(Frame, Frame)
end

-- Live numbers shown at the end of the watermark, like "144 fps | 38 ms". An empty string takes the segment away.
function Window:SetWatermarkStats(Value)
	local Label = self.WatermarkStats
	if not Label or Label.Text == (Value or "") then
		return
	end
	Label.Text = Value or ""
	self.WatermarkLayout()
end

function Window:_BuildHotkeys()
	local Holder = New("Frame", { Size = Offset(200, 300) }, self.Screen)
	local Head = New("Frame", {
		Bg = "Background",
		Position = Offset(1, 1),
		Size = Offset(88, 25),
		Radius = Metrics.FloatRadius,
		Border = "Outline",
		Active = true,
	}, Holder)
	MakeIcon(Head, "key", 14, "Accent", "Background", { Position = Offset(9, 5) })
	local Text =
		Label(Head, { Text = "Hotkeys", TextSize = 12, Weight = Enum.FontWeight.SemiBold, X = 31, W = 1000, RowH = 25 })
	local function Fit()
		Head.Size = Offset(math.ceil(Text.TextBounds.X) + 41, 25)
	end
	Text:GetPropertyChangedSignal("TextBounds"):Connect(Fit)
	Fit()
	self.Hotkeys = Holder
	self.PlaceNames[Holder] = "Hotkeys"
	self:_MakeDraggable(Head, Holder)
end

-- A panel on the screen listing the latest events, a shot log for one. It is separate from the window, so it stays up
-- with the menu closed, and it can be dragged while the menu is open.
--   options: Title, Icon, Rows, Lifetime (seconds), Width, Empty, Shown (a function: whether the panel is on),
--   feed:Add({ Tag = "HIT", Color = Color3, Text = "...", Detail = "..." }) only stores the entry and may be called
--   from any thread. The panel is drawn by the menu's own frame loop.
function Window:Feed(Options)
	local Menu = self
	local Width, Count, Lifetime = Options.Width or 320, Options.Rows or 8, Options.Lifetime or 12
	local HeadH, RowH = 26, 22

	local Holder = New("Frame", { Name = "Feed", Size = Offset(Width, HeadH), Visible = false }, self.Screen)
	local Card = New("Frame", {
		Bg = "Background",
		Size = Dim2(1, 0, 1, 0),
		Radius = Metrics.FloatRadius,
		Border = "Outline",
		ClipsDescendants = true,
	}, Holder)
	MakeIcon(Card, Options.Icon or "target", 14, "Accent", "Background", { Position = Offset(9, 6) })
	Label(
		Card,
		{ Text = Options.Title or "Log", TextSize = 12, Weight = Enum.FontWeight.SemiBold, X = 31, RowH = HeadH }
	)
	New("Frame", { Bg = "Outline", Position = Offset(0, HeadH), Size = Dim2(1, 0, 0, 1) }, Card)
	local Empty = Label(Card, {
		Fg = "InactiveText",
		Text = Options.Empty or "Nothing yet",
		TextSize = 12,
		X = 10,
		Y = HeadH + 3,
		RowH = RowH,
	})

	-- every row is made now, so that adding an entry later makes no objects
	local Rows = {}
	for Index = 1, Count do
		local Frame = New(
			"Frame",
			{ Position = Offset(0, HeadH + 3 + (Index - 1) * RowH), Size = Dim2(1, 0, 0, RowH), Visible = false },
			Card
		)
		local Row = { Frame = Frame }
		Row.Bar = New("Frame", {
			BackgroundTransparency = 0,
			Position = Offset(1, 4),
			Size = Offset(2, RowH - 8),
			Radius = Metrics.SmallRadius,
		}, Frame)
		Row.Clock = Label(Frame, { Fg = "InactiveText", TextSize = 11, X = 10, W = 52, RowH = RowH })
		Row.Tag = New("TextLabel", {
			TextSize = 11,
			Weight = Enum.FontWeight.SemiBold,
			Position = Offset(64, CapOffset(RowH, 11)),
			Size = Offset(48, RowH),
		}, Frame)
		Row.Text = Label(Frame, { TextSize = 12, X = 114, Right = 62, RowH = RowH, Truncate = Enum.TextTruncate.AtEnd })
		Row.Detail = Label(Frame, { Fg = "InactiveText", TextSize = 11, X = Width - 60, W = 50, RowH = RowH })
		Row.Detail.TextXAlignment = Enum.TextXAlignment.Right
		Rows[Index] = Row
	end

	local Entries, Dirty = {}, true
	local Up = false -- whether the panel is on the screen
	local Feed = { Holder = Holder }

	function Feed:Add(Entry)
		table.insert(Entries, {
			At = os.clock(),
			Clock = os.date("%H:%M:%S"),
			Tag = Entry.Tag or "",
			Color = Entry.Color,
			Text = Entry.Text or "",
			Detail = Entry.Detail or "",
		})
		if #Entries > Count then
			table.remove(Entries, 1)
		end
		Dirty = true
	end

	function Feed:Clear()
		table.clear(Entries)
		Dirty = true
	end

	Jobs[
		function()
			local On = Options.Shown == nil or Options.Shown() == true
			if not On then
				if #Entries > 0 then
					Feed:Clear()
				end
				if Up then
					Up = false
					Holder.Visible = false
				end
				return
			end

			while Entries[1] and os.clock() - Entries[1].At > Lifetime do
				table.remove(Entries, 1)
				Dirty = true
			end

			-- nothing to read and no menu to drag it by: no empty box on the screen
			local Shown = Menu.Visible or #Entries > 0
			if Shown ~= Up then
				Up = Shown
				Holder.Visible = Shown
			end
			if not Shown then
				return
			end

			if Dirty then
				Dirty = false
				for Index, Row in Rows do
					local Entry = Entries[Index]
					Row.Frame.Visible = Entry ~= nil
					if Entry then
						local Color = Entry.Color or Current.Accent
						Row.Bar.BackgroundColor3 = Color
						Row.Tag.TextColor3 = Color
						SetText(Row.Tag, Entry.Tag)
						SetText(Row.Clock, Entry.Clock)
						SetText(Row.Text, Entry.Text)
						SetText(Row.Detail, Entry.Detail)
					end
				end
				Empty.Visible = #Entries == 0
				Holder.Size = Offset(Width, HeadH + 6 + math.max(#Entries, 1) * RowH)
			end
		end
	] =
		true

	self.Feeds = self.Feeds or {}
	table.insert(self.Feeds, Holder)
	self.PlaceNames[Holder] = "Feed " .. (Options.Title or "Log")
	self:_MakeDraggable(Card, Holder, function()
		return Menu.Visible
	end)
	self:_PlaceOverlays()
	return Feed
end

-- An empty square on the screen, outside the menu, for the caller to fill. Dragged while the menu is open, and its
-- place is kept like the window's. options: Name, Size, X, Y (where it starts, in pixels from the top left)
function Window:Panel(Options)
	local Menu = self
	local Holder = New(
		"Frame",
		{ Name = Options.Name, Size = Offset(Options.Size, Options.Size), Visible = false, ZIndex = 0 },
		self.Screen
	)

	self.Squares = self.Squares or {}
	table.insert(self.Squares, { Holder = Holder, X = Options.X, Y = Options.Y })
	self.PlaceNames[Holder] = "Panel " .. Options.Name
	self:_MakeDraggable(Holder, Holder, function()
		return Menu.Visible
	end)
	self:_PlaceOverlays()
	return Holder
end

-- A frame over the whole screen and under everything of the menu's, for the caller to draw marks in. It takes no input.
function Window:Layer(Name)
	return New("Frame", { Name = Name, Size = Dim2(1, 0, 1, 0), ZIndex = 0, Visible = false }, self.Screen)
end

-- A small panel on the screen, outside the menu, showing how one thing stands right now: a heading, who it is about
-- (picture, name, the line under it and a tag) if anyone, and rows of label and value. It is up while it has something
-- to say, or while the menu is open so it can be dragged into place, and its place is kept like the window's.
--   card:Set({ UserId =, Name =, Sub =, Tag =, TagColor =, Rows = { { Label, Value, Color? } } })   card:Set(nil)
-- A row with no value is a heading.
-- options: Title, Icon, Width = 232, Rows = 8 (most shown), LabelWidth = 72, ValueWidth (values right aligned in that
--          width and the labels take the rest), Empty, Shown(), Top (share of the screen height it starts at, on the right)
function Window:Card(Options)
	local Menu = self
	local Width, Count = Options.Width or 232, Options.Rows or 8
	local LabelW, ValueW = Options.LabelWidth or 72, Options.ValueWidth
	local HeadH, RowH, WhoH = 26, 18, 44

	local Holder = New("Frame", { Name = "Card", Size = Offset(Width, HeadH), Visible = false }, self.Screen)
	local Panel = New("Frame", {
		Bg = "Background",
		Size = Dim2(1, 0, 1, 0),
		Radius = Metrics.FloatRadius,
		Border = "Outline",
		ClipsDescendants = true,
	}, Holder)
	MakeIcon(Panel, Options.Icon or "target", 14, "Accent", "Background", { Position = Offset(9, 6) })
	Label(
		Panel,
		{ Text = Options.Title or "Info", TextSize = 12, Weight = Enum.FontWeight.SemiBold, X = 31, RowH = HeadH }
	)
	New("Frame", { Bg = "Outline", Position = Offset(0, HeadH), Size = Dim2(1, 0, 0, 1) }, Panel)
	local Empty = Label(Panel, {
		Fg = "InactiveText",
		Text = Options.Empty or "Nothing yet",
		TextSize = 12,
		X = 10,
		Y = HeadH + 4,
		RowH = RowH,
	})

	-- everything is made now, so that showing something new makes no objects
	local Who = New("Frame", { Position = Offset(0, HeadH + 1), Size = Dim2(1, 0, 0, WhoH), Visible = false }, Panel)
	local Picture =
		New("ImageLabel", { Bg = "Element", Position = Offset(10, 7), Size = Offset(30, 30), Radius = FULL }, Who)
	local Name = Label(Who, {
		Text = "",
		TextSize = 13,
		Weight = Enum.FontWeight.SemiBold,
		X = 48,
		Y = 6,
		Right = 10,
		RowH = 16,
		Truncate = Enum.TextTruncate.AtEnd,
	})
	local Sub = Label(Who, {
		Fg = "InactiveText",
		Text = "",
		TextSize = 11,
		X = 48,
		Y = 22,
		Right = 72,
		RowH = 14,
		Truncate = Enum.TextTruncate.AtEnd,
	})
	local Tag = New("TextLabel", {
		Text = "",
		TextSize = 11,
		Weight = Enum.FontWeight.SemiBold,
		Position = Offset(Width - 78, 22 + CapOffset(14, 11)),
		Size = Offset(68, 14),
		TextXAlignment = Enum.TextXAlignment.Right,
	}, Who)

	local Rows = {}
	for Index = 1, Count do
		local Frame = New("Frame", { Size = Dim2(1, 0, 0, RowH), Visible = false }, Panel)
		local Row = { Frame = Frame, Shown = false }
		Row.Label = Label(Frame, {
			Fg = function()
				return if Row.Heading then Current.Accent elseif ValueW then Current.Text else Current.InactiveText
			end,
			Text = "",
			TextSize = 12,
			X = 10,
			RowH = RowH,
			W = not ValueW and LabelW or nil,
			Right = ValueW and ValueW + 14 or nil,
			Truncate = Enum.TextTruncate.AtEnd,
		})
		Row.Value = New("TextLabel", {
			Fg = function()
				return Row.Color or Current.Text
			end,
			Text = "",
			TextSize = 12,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Position = ValueW and Offset(Width - ValueW - 10, CapOffset(RowH, 12))
				or Offset(14 + LabelW, CapOffset(RowH, 12)),
			Size = ValueW and Offset(ValueW, RowH) or Offset(Width - LabelW - 24, RowH),
			TextXAlignment = ValueW and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left,
		}, Frame)
		Rows[Index] = Row
	end

	local Data, Dirty = nil, true
	local Up, FaceOf = false, nil -- whether the card is on the screen, and whose picture it has
	Bind(Tag, "TextColor3", function()
		return Data and Data.TagColor or Current.Accent
	end)
	local Card = { Holder = Holder }

	function Card:Set(Value)
		Data = Value
		Dirty = true
	end

	Jobs[
		function()
			local On = Options.Shown == nil or Options.Shown() == true
			local Shown = On and (Menu.Visible or Data ~= nil)
			if Shown ~= Up then
				Up = Shown
				Holder.Visible = Shown
			end
			if not Shown then
				return
			end

			-- some cards are set ten times a second with the same rows, so only what differs is written
			if Dirty then
				Dirty = false
				local Y = HeadH + 1
				local Person = Data ~= nil and Data.Name ~= nil
				Who.Visible = Person
				if Person then
					SetText(Name, Data.Name)
					SetText(Sub, Data.Sub or "")
					SetText(Tag, Data.Tag or "")
					Picture.Visible = Data.UserId ~= nil
					if Data.UserId and Data.UserId ~= FaceOf then
						FaceOf = Data.UserId
						Picture.Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48"):format(Data.UserId)
					end
					Name.Position = Offset(Data.UserId and 48 or 10, Name.Position.Y.Offset)
					Sub.Position = Offset(Data.UserId and 48 or 10, Sub.Position.Y.Offset)
					Y += WhoH
				end
				Y += 4
				local Listed = Data and Data.Rows or {}
				for Index, Row in Rows do
					local Entry = Listed[Index]
					if Row.Shown ~= (Entry ~= nil) then
						Row.Shown = Entry ~= nil
						Row.Frame.Visible = Row.Shown
					end
					if Entry then
						-- room above a heading that follows other rows
						if Entry[2] == nil and Index > 1 then
							Y += 7
						end
						if Row.Y ~= Y then
							Row.Y = Y
							Row.Frame.Position = Offset(0, Y)
						end
						SetText(Row.Label, Entry[1])
						SetText(Row.Value, Entry[2] or "")
						Row.Heading, Row.Color = Entry[2] == nil, Entry[3]
						Refresh(Row.Label, false)
						Refresh(Row.Value, false)
						Y += RowH
					end
				end
				Empty.Visible = Data == nil
				if Data == nil then
					Y += RowH
				end
				Holder.Size = Offset(Width, Y + 5)
				Refresh(Tag, false)
			end
		end
	] =
		true

	self.Cards = self.Cards or {}
	table.insert(self.Cards, { Holder = Holder, Top = Options.Top or 0.3, Width = Width })
	self.PlaceNames[Holder] = "Card " .. (Options.Title or "Info")
	self:_MakeDraggable(Panel, Holder, function()
		return Menu.Visible
	end)
	self:_PlaceOverlays()
	return Card
end

-- Everything anchored to the screen is placed at whole pixels, the main defence against blurry text.
function Window:_PlaceOverlays()
	local Size = self.Screen.AbsoluteSize
	if Size.X <= 0 then
		return
	end
	-- what was put somewhere before goes back there, the rest to its own spot
	for Target, Name in self.PlaceNames do
		local At = self.Places[Name]
		if At then
			self.Moved[Target] = true
			Target.Position = self:_Clamped(Target, At[1], At[2])
		end
	end
	if not self.Moved[self.Holder] then
		self.Holder.Position = Offset(Floor(Size.X / 2), Floor(Size.Y / 2))
	end
	if self.Watermark and not self.Moved[self.Watermark] then
		self.Watermark.Position = Offset(Floor((Size.X - self.Watermark.Size.X.Offset) / 2), Size.Y - 44)
	end
	if self.Hotkeys and not self.Moved[self.Hotkeys] then
		self.Hotkeys.Position = Offset(14, Floor((Size.Y - 300) / 2))
	end
	for _, Feed in self.Feeds or {} do
		if not self.Moved[Feed] then
			Feed.Position = Offset(14, math.max(70, Floor(Size.Y * 0.12)))
		end
	end
	for _, Card in self.Cards or {} do
		if not self.Moved[Card.Holder] then
			Card.Holder.Position = Offset(Size.X - Card.Width - 14, math.max(70, Floor(Size.Y * Card.Top)))
		end
	end
	for _, Square in self.Squares or {} do
		if not self.Moved[Square.Holder] then
			Square.Holder.Position = Offset(Square.X, Square.Y)
		end
	end
	if self.NotifyStack and #self.NotifyStack > 0 then
		self:_StackNotifications()
	end
end

return nil
