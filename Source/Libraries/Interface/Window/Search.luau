local UserInputService = game:GetService("UserInputService")

local State = require("@libraries/Interface/State")
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local TextInput = require("@libraries/Interface/TextInput")
local Pointer = require("@libraries/Interface/Pointer")
local Fader = require("@libraries/Interface/Fader")
local Icons = require("@libraries/Interface/Icons")
local Controls = require("@libraries/Interface/Controls")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Round = math.round
local Metrics = Theme.Metrics
local Animate, Place = Animator.Animate, Animator.Place
local NoFade, Bind, ApplyCase, SetText, New, Label =
	Render.NoFade, Render.Bind, Render.ApplyCase, Render.SetText, Render.New, Render.Label
local CenteredLabel = Render.CenteredLabel
local StillFocused, AnimatedInput = TextInput.StillFocused, TextInput.AnimatedInput
local Hoverable = Pointer.Hoverable
local NewGroupFader = Fader.NewGroupFader
local MakeIcon = Icons.MakeIcon
local Window, KeyName = Controls.Window, Controls.KeyName

-- Scores how well `needle` matches `text`: exact, then prefix, then the start of a word, then anywhere,
-- then the letters in order with gaps ("fvsz" finds "FOV Size"). Returns the score and the matched byte ranges.
local function MatchScore(Text, Needle, ExactOnly)
	local Haystack = string.lower(Text)
	local First, Last = string.find(Haystack, Needle, 1, true)
	if ExactOnly and not First then
		return nil
	end
	if First then
		local WordStart = First == 1 or string.find(string.sub(Haystack, First - 1, First - 1), "[%s%p]") ~= nil
		local Score = (Haystack == Needle and 1000) or (First == 1 and 800) or (WordStart and 600) or (400 - First)
		return Score, { { First, Last } }
	end
	local Ranges, Score, From, Previous = {}, 100, 1, -2
	for Index = 1, #Needle do
		local At = string.find(Haystack, string.sub(Needle, Index, Index), From, true)
		if not At then
			return nil
		end
		local WordStart = At == 1 or string.find(string.sub(Haystack, At - 1, At - 1), "[%s%p]") ~= nil
		Score += (At == Previous + 1 and 12 or 0) + (WordStart and 10 or 0) - math.min(At - From, 6)
		local LastIndex = Ranges[#Ranges]
		if LastIndex and LastIndex[2] == At - 1 then
			LastIndex[2] = At
		else
			table.insert(Ranges, { At, At })
		end
		Previous, From = At, At + 1
	end
	return Score, Ranges
end

function Window:_BuildSearch()
	local Width, Height, Pad = 420, 340, Metrics.Pad
	local RowPitch = 48
	local MAX_ROWS = 40 -- rows built at once; the count still reports every match
	local Host = New("Frame", { Name = "SearchHost", Size = Dim2(1, 0, 1, 0), Visible = false, ZIndex = 20 }, self.Root)
	local Overlay = New("TextButton", {
		BackgroundTransparency = 0.45,
		BackgroundColor3 = Color3.new(0, 0, 0),
		Size = Dim2(1, 0, 1, 0),
		Radius = Metrics.WindowRadius,
	}, Host)
	local Modal = New("TextButton", {
		Bg = "Background",
		Position = self:_ModalPosition(0),
		Size = Offset(Width, Height),
		Radius = Metrics.WindowRadius,
		Border = "Outline",
	}, Overlay)
	Label(Modal, {
		Text = "Search",
		TextSize = 14,
		Weight = Enum.FontWeight.SemiBold,
		X = Pad * 2,
		Y = Pad + 2,
		RowH = 20,
		W = 200,
	})
	-- Right-aligned by measurement, so the count sits on a whole pixel.
	local Count =
		Label(Modal, { Fg = "InactiveText", TextSize = 11, X = Width - Pad * 2 - 120, Y = Pad + 2, RowH = 20, W = 120 })
	local CountY = Count.Position.Y.Offset
	Count:GetPropertyChangedSignal("TextBounds"):Connect(function()
		Count.Position = Offset(Width - Pad * 2 - math.ceil(Count.TextBounds.X), CountY)
	end)
	local Field = New("Frame", {
		Bg = "Inline",
		Position = Offset(Pad * 2 + 1, 43),
		Size = Offset(Width - Pad * 4 - 2, 34),
		Radius = Metrics.PillRadius,
		Border = "Outline",
	}, Modal)
	MakeIcon(Field, "search", 14, "InactiveText", "Inline", { Position = Offset(10, 10) })
	local Input = AnimatedInput(Field, {
		Position = Offset(34, 0),
		Size = Dim2(1, -44, 1, 0),
		RowH = 34,
		TextSize = 13,
		Placeholder = "Type to search...",
	})
	local Box = Input.Box
	local ResultsH = Height - 88 - Pad - 24
	local Results = New("ScrollingFrame", {
		Position = Offset(Pad * 2, 88),
		Size = Offset(Width - Pad * 4 + 6, ResultsH),
		CanvasSize = Offset(0, 0),
		ScrollBarThickness = 2,
		ScrollBarImageTransparency = 0,
	}, Modal)
	Bind(Results, "ScrollBarImageColor3", "Accent")
	Label(Modal, {
		Fg = "InactiveText",
		Text = "\u{2191} \u{2193}  choose      Enter  open      Esc  close",
		TextSize = 11,
		X = Pad * 2,
		Y = Height - Pad - 18,
		RowH = 16,
		W = Width - Pad * 4,
	})
	local Hint =
		CenteredLabel(Modal, Width, { Fg = "InactiveText", Text = "Find any tab, section or setting", Y = 160 })

	local Search = {
		Overlay = Overlay,
		Modal = Modal,
		Fader = NewGroupFader(Host, Overlay, 0),
		Open = false,
		Rows = {},
		Dirty = false,
		Box = Box,
		Input = Input,
		Order = {},
		Selected = 1,
		CountLabel = Count,
	}

	local function GoTo(Entry)
		self:CloseSearch()
		if Entry.Page then
			self:SelectTab(Entry)
			return
		end
		-- An element in a settings panel: go to the element with the cog, then open its panel.
		local Panel = Entry.Section and Entry.Section.IsPanel and Entry.Section or nil
		local Flashed = Entry
		if Panel then
			Entry = Panel.OwnerItem
		end
		local Section = Entry.Section or Entry
		self:SelectTab(Section.Tab)
		if Entry.Section and Section.Collapsed then
			Section:SetCollapsed(false)
		end
		Section.Column:ScrollTo(Section.Y + (Entry.Section and Section.HeaderH + Entry.Y or 0) - 40)
		if Panel then
			self:OpenSettings(Panel)
		end
		local Target = Flashed.Frame or Flashed.Card
		if Target then
			local Flash = New("Frame", {
				Name = "SearchFlash",
				Bg = "Accent",
				BackgroundTransparency = 0.7,
				Position = Offset(-6, -3),
				Size = Dim2(1, 12, 1, 6),
				Radius = Metrics.Radius,
				ZIndex = 0,
			}, Target)
			task.delay(0.2, function()
				Animate(Flash, "BackgroundTransparency", 1, "Soft", {
					Done = function()
						Flash:Destroy()
					end,
				})
			end)
		end
	end

	-- Each measured prefix gets a hidden label of its own that keeps that text. Roblox can lay text out
	-- after it is set, so one shared label read straight after a change can report the previous text's
	-- width. Here a late width arrives as a TextBounds signal and the highlights are placed again.
	local Meters, MeterCount, RemarkQueued = {}, 0, false
	local Remark

	local function WidthOf(Text)
		if Text == "" then
			return 0
		end
		Text = ApplyCase(Text)
		local Meter = Meters[Text]
		if not Meter then
			Meter = {
				Label = New("TextLabel", {
					Text = Text,
					TextSize = 13,
					TextTransparency = 1,
					Position = Offset(0, Height + 40),
					Size = Offset(10, 18),
				}, Modal),
			}
			Meter.Width = Meter.Label.TextBounds.X
			Meters[Text], MeterCount = Meter, MeterCount + 1
			Meter.Label:GetPropertyChangedSignal("TextBounds"):Connect(function()
				local Width = Meter.Label.TextBounds.X
				if Width == Meter.Width then
					return
				end
				Meter.Width = Width
				if not RemarkQueued then
					RemarkQueued = true
					task.defer(Remark)
				end
			end)
		end
		return Round(Meter.Width)
	end

	-- Measured prefixes are kept while their rows are shown, and dropped between searches.
	local function ClearMeters()
		for _, Meter in Meters do
			Meter.Label:Destroy()
		end
		table.clear(Meters)
		MeterCount = 0
	end

	-- Soft highlights behind the matched letters of a result's name.
	local function Mark(Row, Name, Ranges)
		Row.MarkName, Row.MarkRanges = Name, Ranges
		local Hidden = not Row.Revealed
		for _, Old in Row.Marks do
			Old:Destroy()
		end
		Row.Marks = {}
		local Limit = Width - Pad * 4 - 14 - 90
		for _, Range in Ranges do
			local X1, X2 = WidthOf(string.sub(Name, 1, Range[1] - 1)), WidthOf(string.sub(Name, 1, Range[2]))
			if X1 < Limit then
				table.insert(
					Row.Marks,
					New("Frame", {
						Bg = "Accent",
						BackgroundTransparency = Hidden and 1 or 0.72,
						Position = Offset(13 + X1, 5),
						Size = Offset(math.min(X2, Limit) - X1 + 2, 18),
						Radius = Metrics.SmallRadius,
						ZIndex = 1,
					}, Row.Frame)
				)
			end
		end
	end

	function Remark()
		RemarkQueued = false
		for _, Row in Search.Rows do
			if not Row.Retired and Row.MarkName then
				Mark(Row, Row.MarkName, Row.MarkRanges)
			end
		end
	end

	local function PaintSelection(Animated)
		for _, Row in Search.Rows do
			local Selected = Row.Index == Search.Selected
			Place(Row.Frame, "BackgroundTransparency", Selected and 0.35 or 1, Animated, "Fast")
		end
	end

	local function Select(Index, FromKeyboard)
		local Total = #Search.Order
		if Total == 0 then
			return
		end
		Search.Selected = math.clamp(Index, 1, Total)
		PaintSelection(true)
		if FromKeyboard then
			-- Keep the chosen row in view.
			local Top = (Search.Selected - 1) * RowPitch
			local View = Results.CanvasPosition.Y
			if Top < View then
				Animate(Results, "CanvasPosition", Vec2(0, Top), "Smooth")
			elseif Top + RowPitch > View + ResultsH then
				Animate(Results, "CanvasPosition", Vec2(0, Top + RowPitch - ResultsH), "Smooth")
			end
		end
	end
	Search.Select = Select

	local function ValueOf(Entry)
		local Owner = self.FlagOwners[Entry]
		if not Owner then
			return ""
		end
		if Entry.Kind == "Toggle" then
			return Owner.Value and "On" or "Off"
		end
		if Entry.Kind == "Option" then
			return Owner:IsSelected(Entry.Option) and "On" or "Off"
		end
		if Owner.Display then
			return Owner.Display()
		end
		if Entry.Kind == "Colorpicker" then
			return "#" .. Owner.Value:ToHex()
		end
		if Entry.Kind == "Keybind" then
			return KeyName(Owner.Key)
		end
		if Entry.Kind == "Textbox" then
			return Owner.Value
		end
		return ""
	end

	local function MakeRow(Entry, Data, Y)
		local Frame = New("TextButton", {
			Bg = "HoveredElement",
			BackgroundTransparency = 1,
			Position = Offset(10, Y),
			Size = Offset(Width - Pad * 4, 44),
			Radius = Metrics.Radius,
		}, Results)
		NoFade[Frame] = true
		local Row = { Frame = Frame, Y = Y, Retired = false, Marks = {}, Entry = Entry }
		Row.Bar = New("Frame", {
			Bg = "Accent",
			BackgroundTransparency = 1,
			Position = Offset(4, 8),
			Size = Offset(3, 28),
			Radius = Metrics.SmallRadius,
		}, Frame)
		Row.Name = Label(Frame, {
			Text = Data.Name,
			TextSize = 13,
			X = 14,
			Y = 5,
			RowH = 18,
			TextTransparency = 1,
			Right = 96,
			Truncate = Enum.TextTruncate.AtEnd,
			ZIndex = 2,
		})
		Row.Sub = Label(Frame, {
			Fg = "InactiveText",
			Text = Data.Sub,
			TextSize = 11,
			X = 14,
			Y = 22,
			RowH = 16,
			TextTransparency = 1,
			Right = 10,
			Truncate = Enum.TextTruncate.AtEnd,
			ZIndex = 2,
		})
		Row.Value = Label(Frame, {
			Fg = "InactiveText",
			TextSize = 11,
			X = Width - Pad * 4 - 90,
			Y = 6,
			RowH = 16,
			W = 80,
			TextTransparency = 1,
			Truncate = Enum.TextTruncate.AtEnd,
			ZIndex = 2,
		})
		Hoverable(Frame, function()
			if Row.Index then
				Select(Row.Index)
			end
		end, function() end)
		Frame.MouseButton1Click:Connect(function()
			GoTo(Entry)
		end)
		return Row
	end

	local function Sync()
		if MeterCount > 300 then
			ClearMeters()
		end
		local Text = Box.Text
		local Tokens = {}
		for Token in string.gmatch(string.lower(Text), "%S+") do
			table.insert(Tokens, Token)
		end
		local Found, Matched = {}, 0
		if #Tokens > 0 then
			-- A word that appears somewhere as typed only matches that way; letters-in-order matching
			-- is the fallback for words that match nothing directly, so it can't flood good results.
			local Direct = {}
			local function Names()
				local List = {}
				for _, Tab in self.Tabs do
					table.insert(List, Tab.Name)
				end
				for _, Section in self.Sections do
					table.insert(List, Section.Name)
				end
				for _, Item in self.Index do
					if Item.Name then
						table.insert(List, Item.Name)
					end
				end
				return List
			end
			local AllNames = Names()
			for _, Token in Tokens do
				for _, Name in AllNames do
					if string.find(string.lower(Name), Token, 1, true) then
						Direct[Token] = true
						break
					end
				end
			end
			local Position = 0
			local function Consider(Entry, Name, Parts, Kind, Bonus)
				Position += 1
				if not Name then
					return
				end
				local Total, Ranges, Path = 0, {}, nil
				for _, Token in Tokens do
					local Score, Hits = MatchScore(Name, Token, Direct[Token])
					if Score then
						Total += Score
						for _, Range in Hits do
							table.insert(Ranges, Range)
						end
					else
						-- A word can also match where the entry lives, such as its tab or section.
						Path = Path or table.concat(Parts, " ")
						local PathScore = MatchScore(Path, Token, true)
						if not PathScore then
							return
						end
						Total += PathScore * 0.3
					end
				end
				table.insert(Found, {
					Entry = Entry,
					Name = Name,
					Parts = Parts,
					Kind = Kind,
					Score = Total + Bonus,
					Ranges = Ranges,
					Position = Position,
				})
			end
			-- Where an entry lives, from its sidebar category down: "Combat / Rage / Ragebot".
			local function Trail(...)
				local Parts = {}
				for _, Part in { ... } do
					if Part and Part ~= "" then
						table.insert(Parts, Part)
					end
				end
				return Parts
			end
			local function Described(Parts, Kind)
				if #Parts == 0 then
					return Kind
				end
				return table.concat(Parts, " / ") .. "  \u{00B7}  " .. Kind
			end
			for _, Tab in self.Tabs do
				local Parts = Trail(Tab.Category)
				Consider(Tab, Tab.Name, Parts, "Tab", 40)
			end
			for _, Section in self.Sections do
				local Parts = Trail(Section.Tab.Category, Section.Tab.Name)
				Consider(Section, Section.Name, Parts, "Section", 20)
			end
			for _, Item in self.Index do
				-- Elements hidden by DependsOn aren't offered; there'd be nothing to scroll to.
				if Item.Visible ~= false then
					local Parts = Trail(Item.Section.Tab.Category, Item.Section.Tab.Name, Item.Section.Name, Item.Group)
					Consider(Item, Item.Name, Parts, Item.Kind, 0)
				end
			end
			table.sort(Found, function(A, B)
				if A.Score ~= B.Score then
					return A.Score > B.Score
				end
				return A.Position < B.Position
			end)
			Matched = #Found
			while #Found > MAX_ROWS do
				table.remove(Found)
			end
			for _, Data in Found do
				Data.Sub = Described(Data.Parts, Data.Kind)
			end
		end

		local Wanted = {}
		for _, Data in Found do
			Wanted[Data.Entry] = true
		end
		for Entry, Row in Search.Rows do
			if not Wanted[Entry] then
				Search.Rows[Entry] = nil
				Row.Retired = true
				Row.Frame:Destroy()
			end
		end
		local Fresh = 0
		Search.Order = {}
		for Index, Data in Found do
			local Entry, Y = Data.Entry, (Index - 1) * RowPitch
			table.insert(Search.Order, { Entry, Data.Name, Data.Sub })
			local Row = Search.Rows[Entry]
			if Row then
				Row.Y = Y
				Animate(Row.Frame, "Position", Offset(0, Y), "Smooth")
			else
				Row = MakeRow(Entry, Data, Y)
				Search.Rows[Entry] = Row
				Fresh += 1
				task.delay(math.min(Fresh, 8) * 0.025, function()
					if Row.Retired then
						return
					end
					Animate(Row.Frame, "Position", Offset(0, Row.Y), "Smooth")
					Animate(Row.Bar, "BackgroundTransparency", 0, "Smooth")
					Animate(Row.Name, "TextTransparency", 0, "Smooth")
					Animate(Row.Sub, "TextTransparency", 0, "Smooth")
					Animate(Row.Value, "TextTransparency", 0, "Smooth")
					Row.Revealed = true
					for _, Highlight in Row.Marks do
						Animate(Highlight, "BackgroundTransparency", 0.72, "Smooth")
					end
				end)
			end
			Row.Index = Index
			SetText(Row.Value, ValueOf(Entry))
			Mark(Row, Data.Name, Data.Ranges)
		end
		Results.CanvasSize = Offset(0, #Found * RowPitch)
		Search.Selected = 1
		if Results.CanvasPosition.Y > 0 then
			Animate(Results, "CanvasPosition", Vec2(0, 0), "Smooth")
		end
		PaintSelection(false)
		if #Tokens == 0 then
			SetText(Count, "")
		elseif Matched > #Found then
			SetText(Count, ("%d of %d results"):format(#Found, Matched))
		else
			SetText(Count, Matched == 1 and "1 result" or Matched .. " results")
		end
		SetText(Hint, #Tokens == 0 and "Find any tab, section or setting" or "No results")
		Hint.Visible = #Found == 0
	end

	function Search.Choose()
		if Search.Dirty then
			Search.Dirty = false
			Sync()
		end
		local Chosen = Search.Order[Search.Selected]
		if Chosen then
			GoTo(Chosen[1])
		end
	end

	Box:GetPropertyChangedSignal("Text"):Connect(function()
		Search.Dirty = true
	end)
	Box.FocusLost:Connect(function(EnterPressed)
		if not Search.Open or StillFocused(Box) then
			return
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.Escape) then
			self:CloseSearch()
		elseif EnterPressed then
			Search.Choose()
		end
	end)
	Overlay.MouseButton1Click:Connect(function()
		self:CloseSearch()
	end)
	Search.Sync = Sync
	self.Search = Search
end

function Window:OpenSearch()
	local Search = self.Search
	if Search.Open or self.ActiveDialog then
		return
	end
	Search.Open = true
	self:CloseFloating()
	Search.Modal.Position = self:_ModalPosition(10)
	Place(Search.Modal, "Position", self:_ModalPosition(0), not State.Instant, "Smooth")
	Search.Fader:Show()
	Search.Box:CaptureFocus()
	local Text = Search.Box.Text
	if Text == "" then
		Search.Input.TypePlaceholder()
	else
		-- Reopening keeps the last search, selected so typing replaces it, and re-runs it so values
		-- and anything added since are current.
		Search.Box.CursorPosition = #Text + 1
		Search.Box.SelectionStart = 1
		Search.Dirty = true
	end
end

function Window:CloseSearch()
	local Search = self.Search
	if not Search.Open then
		return
	end
	Search.Open = false
	Search.Box:ReleaseFocus()
	Place(Search.Modal, "Position", self:_ModalPosition(7), not State.Instant, "Fast")
	Search.Fader:Hide()
end

return nil
