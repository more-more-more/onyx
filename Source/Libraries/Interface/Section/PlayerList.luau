local Players = game:GetService("Players")

local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local TextInput = require("@libraries/Interface/TextInput")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")
local Slider = require("@libraries/Interface/Section/Slider")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local FULL = 99
local Metrics, Current = Theme.Metrics, Theme.Current
local Place = Animator.Place
local NoFade, Bind, Refresh, SetText, New, Label =
	Render.NoFade, Render.Bind, Render.Refresh, Render.SetText, Render.New, Render.Label
local CenteredLabel = Render.CenteredLabel
local StillFocused, AnimatedInput = TextInput.StillFocused, TextInput.AnimatedInput
local AddGradient = Shading.AddGradient
local Fire, Changed = Events.Fire, Events.Changed
local Inside, Hoverable = Pointer.Inside, Pointer.Hoverable
local Interactive, Section = Controls.Interactive, Controls.Section
local Register, AddDescription = Inline.Register, Inline.AddDescription
local TrackWidth = Slider.TrackWidth

-- A scrolling list of the players in the server, with a search box and buttons that act on the
-- selected player. Whitelist and Target (or any name in Actions) toggle a tag on that player, shown on
-- their row; names in Momentary (Spectate) only fire the callback. Tags are kept by UserId, so they
-- survive a player leaving and rejoining, and they save in configs as { [UserId] = { Tag = true } }.
-- Filter(player) -> boolean limits which players are listed (call :Refresh() when its answer changes), Empty is the
-- text shown when the list has nobody in it, and Actions = {} leaves out the buttons for a list that only displays.
local PlayerTagStyles = {
	Whitelist = { Text = "Whitelisted", Color = Color3.fromRGB(96, 200, 120) },
	Target = { Text = "Target", Color = Color3.fromRGB(230, 88, 88) },
}
local PLAYER_ROW_H, PLAYER_AVATAR = 30, 20

function Section:PlayerList(Options)
	local Menu, LocalPlayer = self.Window, Players.LocalPlayer
	local Actions = Options.Actions or { "Whitelist", "Target", "Spectate" }
	local Momentary = {}
	for _, Name in Options.Momentary or { "Spectate" } do
		Momentary[Name] = true
	end
	local Searchable = Options.Search ~= false
	local RowH, Gap = PLAYER_ROW_H, 4
	local ListH = Options.Height or 6 * RowH + 4
	local SearchH = Searchable and Metrics.InputH + Gap or 0
	local ActionsTop = SearchH + ListH + Gap
	-- The list's visible height: listH, less a line when the action buttons need two.
	local ListView = ListH
	local Item =
		self:_Item(SearchH + ListH + (#Actions > 0 and Gap + Metrics.ButtonH or 0), "PlayerList", Options.Name, false)
	local Object = { Item = Item, Selected = nil, Tags = {}, Value = {}, Callback = Options.Callback }
	local Rows, Ordered, Buttons = {}, {}, {}
	local Query = ""
	local TextX = 8 + PLAYER_AVATAR + 8

	local function TagStyle(Tag)
		local Style = PlayerTagStyles[Tag] or {}
		local Colors = Options.TagColors
		return Style.Text or Tag, Colors and Colors[Tag] or Style.Color
	end

	-- Search box
	if Searchable then
		local Bar = New("Frame", {
			Bg = "Element",
			Position = Offset(1, 1),
			Size = Dim2(1, -2, 0, Metrics.InputH - 2),
			Radius = Metrics.Radius,
			Border = "Outline",
		}, Item.Frame)
		AddGradient(Bar)
		local Field = AnimatedInput(Bar, {
			Position = Offset(7, 0),
			Size = Dim2(1, -14, 1, 0),
			RowH = Metrics.InputH - 2,
			TextSize = 13,
			Placeholder = Options.Placeholder or "Search players",
		})
		local Stroke, Focused = Bar:FindFirstChildOfClass("UIStroke"), false
		Bind(Stroke, "Color", function()
			return Focused and Current.Accent or Current.Outline
		end)
		Field.Box.Focused:Connect(function()
			Focused = true
			Refresh(Stroke)
		end)
		Field.Box.FocusLost:Connect(function()
			if StillFocused(Field.Box) then
				return
			end
			Focused = false
			Refresh(Stroke)
		end)
		Object.SearchBox = Field.Box
		Field.Box:GetPropertyChangedSignal("Text"):Connect(function()
			Query = string.lower(Field.Box.Text)
			Object:_Arrange()
		end)
	end

	local Frame = New("ScrollingFrame", {
		Bg = "Inline",
		Position = Offset(1, SearchH + 1),
		Size = Dim2(1, -2, 0, ListH - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
		ScrollBarThickness = 0,
		CanvasSize = Offset(0, 0),
	}, Item.Frame)
	local EmptyText = Label(Frame, {
		Fg = "InactiveText",
		Text = Options.Empty or "No players",
		TextSize = 13,
		X = 10,
		Y = 2,
		RowH = Metrics.ListRowH,
		Right = 8,
	})

	-- The list scrolls itself with the wheel. The column behind it is scrolled by the window's own wheel handler, so
	-- without this both moved at once. While the pointer is over a list that has more rows than fit, the list has the
	-- wheel and the column stays put; a list that fits scrolls nothing, so the wheel goes to the column as usual.
	Menu:_OnWheel(Item, function(Point)
		if not Item.Visible or self.Collapsed == true or self.Tab ~= Menu.CurrentTab or not Inside(Frame, Point) then
			return false
		end
		return Frame.AbsoluteCanvasSize.Y > Frame.AbsoluteWindowSize.Y + 1
	end)

	local function TagsOf(Player)
		return Object.Tags[Player.UserId]
	end

	local function IsOn(Tag)
		local Player = Object.Selected
		local Tags = Player and TagsOf(Player)
		return Tags ~= nil and Tags[Tag] == true
	end

	local function PaintActions()
		for _, Entry in Buttons do
			Refresh(Entry.Text, "Fast")
			Refresh(Entry.Stroke, "Fast")
		end
	end

	-- Widths for one line of buttons: each gets its text's natural width plus padding, and the
	-- spare room is shared evenly. Nil when the text can't fit even with tight padding.
	local function LineWidths(Line, Room)
		for _, Pad in { 16, 14 } do
			local Need = Gap * (#Line - 1)
			for _, Entry in Line do
				Need += Entry.Natural + Pad
			end
			if Need <= Room then
				local Spare = Room - Need
				local Each, Extra = Floor(Spare / #Line), Spare % #Line
				local Widths = {}
				for Index, Entry in Line do
					Widths[Index] = Entry.Natural + Pad + Each + ((Index > #Line - Extra) and 1 or 0)
				end
				return Widths
			end
		end
		return nil
	end

	local function LayoutActions()
		local Total, Count = TrackWidth(Menu, Item), #Buttons
		if Count == 0 then
			return
		end
		for _, Entry in Buttons do
			Entry.Natural = math.ceil(Entry.Meter.TextBounds.X)
		end
		-- Lines filled greedily, like chips. Extra lines take their height from the list, so the
		-- element (and whatever sits under it) keeps its size.
		local Lines, Line, Used = {}, {}, 0
		for _, Entry in Buttons do
			local Width = Entry.Natural + 14
			if #Line > 0 and Used + Gap + Width > Total then
				table.insert(Lines, Line)
				Line, Used = {}, 0
			end
			Used += (#Line > 0 and Gap or 0) + Width
			table.insert(Line, Entry)
		end
		table.insert(Lines, Line)
		local ExtraH = (#Lines - 1) * (Metrics.ButtonH + Gap)
		ListView = ListH - ExtraH
		Frame.Size = Dim2(1, -2, 0, ListView - 2)
		for LineIndex, Line in Lines do
			local Widths = LineWidths(Line, Total)
			local Y = ActionsTop - ExtraH + (LineIndex - 1) * (Metrics.ButtonH + Gap)
			local Left = 0
			for Index, Entry in Line do
				-- Still too long on its own line: equal shares, and the label truncates.
				local Width = Widths and Widths[Index]
					or (Floor(Index * (Total + Gap) / #Line) - Gap - Floor((Index - 1) * (Total + Gap) / #Line))
				Entry.Button.Position = Offset(1 + Left, Y + 1)
				Entry.Button.Size = Offset(Width - 2, Metrics.ButtonH - 2)
				Entry.SetWidth(Width - 2)
				Left += Width + Gap
			end
		end
	end

	-- The first tag a player has (in Actions order) names the status shown on their row.
	local function TagLine(Player)
		local Tags = TagsOf(Player)
		if not Tags then
			return nil
		end
		local Names = {}
		for _, Name in Actions do
			if Tags[Name] then
				table.insert(Names, Name)
			end
		end
		for Name in Tags do
			if not table.find(Names, Name) then
				table.insert(Names, Name)
			end
		end
		if #Names == 0 then
			return nil
		end
		local Text, Color = TagStyle(Names[1])
		return #Names > 1 and Text .. " +" .. (#Names - 1) or Text, Color or Current.Accent, Names[1]
	end

	local function LayoutRow(Row)
		local Width = TrackWidth(Menu, Item) - 4
		Row.Button.Size = Offset(Width, RowH)
		local TagW = Row.TagText and math.ceil(Row.TagMeter.TextBounds.X) or 0
		local Reserve = TagW > 0 and TagW + 16 or 8
		Row.Tag.Position = Offset(Width - 8 - TagW, Row.TagY)
		Row.Tag.Size = Offset(TagW, RowH)
		local NameW = math.min(math.ceil(Row.NameMeter.TextBounds.X), math.max(Width - TextX - Reserve, 0))
		Row.Name.Size = Offset(NameW, RowH)
		local HandleX = TextX + NameW + 6
		Row.Handle.Position = Offset(HandleX, Row.HandleY)
		Row.Handle.Size = Offset(math.max(Width - Reserve - HandleX, 0), RowH)
		Row.Handle.Visible = Width - Reserve - HandleX >= 40
	end

	local function PaintRow(Row, Animated)
		local Selected = Object.Selected == Row.Player
		Refresh(Row.Button, Animated and "Fast" or false)
		Place(Row.Button, "BackgroundTransparency", (Selected or Row.Hover) and 0 or 1, Animated, "Fast")
		Place(Row.Bar, "BackgroundTransparency", Selected and 0 or 1, Animated, "Fast")
	end

	local function PaintTag(Row)
		local Text, Color = TagLine(Row.Player)
		Row.TagText, Row.TagColor = Text, Color
		SetText(Row.Tag, Text or "")
		SetText(Row.TagMeter, Text or "")
		Refresh(Row.Tag)
		LayoutRow(Row)
	end

	local function Matches(Player)
		if Query == "" then
			return true
		end
		return string.find(string.lower(Player.DisplayName), Query, 1, true) ~= nil
			or string.find(string.lower(Player.Name), Query, 1, true) ~= nil
	end

	function Object:_Arrange()
		local Y, Count = 2, 0
		for _, Row in Ordered do
			local Show = Matches(Row.Player)
			Row.Button.Visible = Show
			if Show then
				Row.Button.Position = Offset(2, Y)
				Y += RowH
				Count += 1
			end
			LayoutRow(Row)
		end
		Frame.CanvasSize = Offset(0, Y + 2)
		EmptyText.Visible = Count == 0
		SetText(EmptyText, #Ordered > 0 and "No matches" or (Options.Empty or "No players"))
	end

	local function BuildRow(Player)
		local Row = { Player = Player, Hover = false }
		Row.Button = New("TextButton", {
			Bg = function()
				return Object.Selected == Player and Current.HoveredElement:Lerp(Current.Accent, 0.18)
					or Current.HoveredElement
			end,
			BackgroundTransparency = 1,
			Size = Offset(10, RowH),
			Radius = Metrics.SmallRadius,
		}, Frame)
		NoFade[Row.Button] = true
		Row.Bar = New("Frame", {
			Bg = "Accent",
			BackgroundTransparency = 1,
			Position = Offset(2, Floor((RowH - 14) / 2)),
			Size = Offset(2, 14),
		}, Row.Button)
		Row.Avatar = New("ImageLabel", {
			Bg = "Element",
			Position = Offset(8, Floor((RowH - PLAYER_AVATAR) / 2)),
			Size = Offset(PLAYER_AVATAR, PLAYER_AVATAR),
			Radius = FULL,
			Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48"):format(Player.UserId),
		}, Row.Button)
		Row.Name = Label(
			Row.Button,
			{ Text = Player.DisplayName, X = TextX, TextSize = 13, RowH = RowH, Truncate = Enum.TextTruncate.AtEnd }
		)
		Row.Handle = Label(Row.Button, {
			Text = "@" .. Player.Name,
			X = TextX,
			TextSize = 12,
			RowH = RowH,
			Fg = "InactiveText",
			Truncate = Enum.TextTruncate.AtEnd,
		})
		Row.Tag = Label(Row.Button, {
			Text = "",
			X = 0,
			TextSize = 12,
			RowH = RowH,
			W = 10,
			Fg = function()
				return Row.TagColor or Current.InactiveText
			end,
		})
		-- Text is measured by labels that are never resized, because a live client can cap TextBounds
		-- at a label's own width.
		Row.NameMeter =
			Label(Row.Button, { Text = Player.DisplayName, TextSize = 13, W = 1000, RowH = RowH, TextTransparency = 1 })
		Row.TagMeter = Label(Row.Button, { Text = "", TextSize = 12, W = 1000, RowH = RowH, TextTransparency = 1 })
		NoFade[Row.NameMeter], NoFade[Row.TagMeter] = true, true
		Row.HandleY, Row.TagY = Row.Handle.Position.Y.Offset, Row.Tag.Position.Y.Offset
		Row.NameMeter:GetPropertyChangedSignal("TextBounds"):Connect(function()
			LayoutRow(Row)
		end)
		Row.TagMeter:GetPropertyChangedSignal("TextBounds"):Connect(function()
			LayoutRow(Row)
		end)
		Hoverable(Row.Button, function()
			Row.Hover = true
			PaintRow(Row, true)
		end, function()
			Row.Hover = false
			PaintRow(Row, true)
		end)
		Row.Button.MouseButton1Click:Connect(function()
			Object:Select(Object.Selected ~= Player and Player or nil)
		end)
		PaintTag(Row)
		PaintRow(Row, false)
		return Row
	end

	-- Rows follow the server: one per player, sorted by display name. force rebuilds them all.
	local function Sync(Leaving, Force)
		local Present = {}
		for _, Player in Players:GetPlayers() do
			if
				Player ~= Leaving
				and not (Options.ExcludeLocal ~= false and Player == LocalPlayer)
				and (Options.Filter == nil or Options.Filter(Player))
			then
				Present[Player] = true
			end
		end
		for Player, Row in Rows do
			if Force or not Present[Player] then
				Row.Button:Destroy()
				Rows[Player] = nil
			end
		end
		for Player in Present do
			if not Rows[Player] then
				Rows[Player] = BuildRow(Player)
			end
		end
		table.clear(Ordered)
		for _, Row in Rows do
			table.insert(Ordered, Row)
		end
		table.sort(Ordered, function(A, B)
			local X, Y = string.lower(A.Player.DisplayName), string.lower(B.Player.DisplayName)
			if X ~= Y then
				return X < Y
			end
			return A.Player.UserId < B.Player.UserId
		end)
		if Object.Selected and not Rows[Object.Selected] then
			Object.Selected = nil
			PaintActions()
		end
		for _, Row in Ordered do
			PaintRow(Row, false)
		end
		Object:_Arrange()
	end

	local function PlayerFor(Id)
		for _, Player in Players:GetPlayers() do
			if Player.UserId == Id then
				return Player
			end
		end
		return nil
	end

	local function SyncValue()
		local Value = {}
		for Id, Tags in Object.Tags do
			Value[tostring(Id)] = table.clone(Tags)
		end
		Object.Value = Value
	end

	-- Turns a tag on or off without a callback. Returns whether anything changed.
	local function ApplyTag(Id, Tag, State)
		local Tags = Object.Tags[Id]
		if State then
			if Tags and Tags[Tag] then
				return false
			end
			if not Tags then
				Tags = {}
				Object.Tags[Id] = Tags
			end
			Tags[Tag] = true
		else
			if not (Tags and Tags[Tag]) then
				return false
			end
			Tags[Tag] = nil
			if next(Tags) == nil then
				Object.Tags[Id] = nil
			end
		end
		SyncValue()
		for _, Row in Ordered do
			if Row.Player.UserId == Id then
				PaintTag(Row)
			end
		end
		PaintActions()
		return true
	end

	-- player is a Player or a UserId. The callback fires only for players in the server.
	function Object:SetTag(Player, Tag, State, Silent)
		local Id = type(Player) == "number" and Player or Player.UserId
		if State == nil then
			State = true
		end
		State = State and true or false
		if not ApplyTag(Id, Tag, State) then
			return false
		end
		if not Silent then
			local Who = type(Player) == "table" and Player or PlayerFor(Id)
			if Who then
				Changed(Object, Who, Tag, State)
			end
		end
		return true
	end

	function Object:GetTagged(Tag)
		local List = {}
		for _, Row in Ordered do
			local Tags = TagsOf(Row.Player)
			if Tags and Tags[Tag] then
				table.insert(List, Row.Player)
			end
		end
		return List
	end

	function Object:Select(Player)
		local Row = Player and Rows[Player]
		Object.Selected = Row and Player or nil
		for _, Other in Ordered do
			PaintRow(Other, true)
		end
		PaintActions()
		if Row and Row.Button.Visible then
			local Top, View = Row.Button.Position.Y.Offset, ListView - 2
			local At = Frame.CanvasPosition.Y
			if Top < At then
				Frame.CanvasPosition = Vec2(0, math.max(Top - 2, 0))
			elseif Top + RowH > At + View then
				Frame.CanvasPosition = Vec2(0, Top + RowH - View + 2)
			end
		end
		Fire(Options.OnSelect, Object.Selected)
	end

	function Object:Refresh()
		Sync(nil, true)
	end

	-- Loads { [UserId] = { Tag = true } }, as saved in a config; tags missing from it are cleared.
	function Object:Set(Value, Silent)
		local Wanted = {}
		if type(Value) == "table" then
			for Key, Tags in Value do
				local Id = tonumber(Key)
				if Id and type(Tags) == "table" then
					for Tag, On in Tags do
						if On == true then
							Wanted[Id] = Wanted[Id] or {}
							Wanted[Id][Tag] = true
						end
					end
				end
			end
		end
		local Changes = {}
		for Id, Tags in Object.Tags do
			for Tag in Tags do
				if not (Wanted[Id] and Wanted[Id][Tag]) then
					table.insert(Changes, { Id, Tag, false })
				end
			end
		end
		for Id, Tags in Wanted do
			for Tag in Tags do
				if not (Object.Tags[Id] and Object.Tags[Id][Tag]) then
					table.insert(Changes, { Id, Tag, true })
				end
			end
		end
		for _, Change in Changes do
			Object:SetTag(Change[1], Change[2], Change[3], Silent)
		end
	end

	function Object.Display()
		local Count = 0
		for _, Tags in Object.Tags do
			for _ in Tags do
				Count += 1
			end
		end
		return Count .. " tagged"
	end

	-- Buttons for the selected player
	for Index, Name in Actions do
		local Entry = { Name = Name }
		Entry.Button =
			New("TextButton", { Radius = Metrics.Radius, Border = "Outline", BackgroundTransparency = 0 }, Item.Frame)
		Interactive(Entry.Button, "Element", "HoveredElement", "Inline")
		AddGradient(Entry.Button)
		Entry.Stroke = Entry.Button:FindFirstChildOfClass("UIStroke")
		Bind(Entry.Stroke, "Color", function()
			return not Momentary[Name] and IsOn(Name) and Current.Accent or Current.Outline
		end)
		Entry.Text, Entry.SetWidth = CenteredLabel(Entry.Button, 10, {
			Text = Name,
			TextSize = 12,
			RowH = Metrics.ButtonH - 2,
			Fg = function()
				if not Object.Selected then
					return Current.InactiveText
				end
				return not Momentary[Name] and IsOn(Name) and Current.Accent or Current.Text
			end,
		})
		Entry.Meter = Label(
			Entry.Button,
			{ Text = Name, TextSize = 12, W = 1000, RowH = Metrics.ButtonH - 2, TextTransparency = 1 }
		)
		NoFade[Entry.Meter] = true
		Entry.Meter:GetPropertyChangedSignal("TextBounds"):Connect(function()
			LayoutActions()
		end)
		Entry.Button.MouseButton1Click:Connect(function()
			local Player = Object.Selected
			if not Player then
				return
			end
			if Momentary[Name] then
				Changed(Object, Player, Name, true)
			else
				Object:SetTag(Player, Name, not IsOn(Name))
			end
		end)
		Buttons[Index] = Entry
	end

	table.insert(
		Menu.Connections,
		Players.PlayerAdded:Connect(function()
			Sync()
		end)
	)
	table.insert(
		Menu.Connections,
		Players.PlayerRemoving:Connect(function(Player)
			Sync(Player)
		end)
	)
	table.insert(Menu.ResizeJobs, function()
		LayoutActions()
		for _, Row in Ordered do
			LayoutRow(Row)
		end
	end)
	LayoutActions()
	Sync()
	AddDescription(self, Item, Object, Options.Description)
	Register(self, Object, Options, Item)
	return Object
end

return nil
