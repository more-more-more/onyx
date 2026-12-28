-- A text field whose letters animate as they are typed
local State = require("@libraries/Interface/State")
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Round = math.round
local Metrics = Theme.Metrics
local Jobs, Animate, Snap, Place = Animator.Jobs, Animator.Animate, Animator.Snap, Animator.Place
local SetText, New, CapOffset, Label = Render.SetText, Render.New, Render.CapOffset, Render.Label

-- The TextBox whose focus a fade is carrying across a reparent (see newGroupFader).
State.Refocusing = nil

-- True when a FocusLost should be ignored: the fade is moving the box (signals fired at once),
-- or focus is already back by the time a deferred FocusLost arrives.
local function StillFocused(Box)
	return State.Refocusing == Box or Box:IsFocused()
end

local function CharsOf(Text)
	local Out = {}
	for _, Code in utf8.codes(Text) do
		table.insert(Out, utf8.char(Code))
	end
	return Out
end

local LONG_TEXT = 120 -- bytes, above this a field stops animating its letters

-- A text field whose letters animate: typed ones rise and fade in, deleted ones fade out,
-- and a caret glides to the cursor. The real TextBox sits on top with invisible text to take input.
local function AnimatedInput(Parent, O)
	local Size, RowH = O.TextSize or 13, O.RowH
	local TextY = CapOffset(RowH, Size)
	local Clip = New("Frame", { Name = "Field", Position = O.Position, Size = O.Size, ClipsDescendants = true }, Parent)
	local Holder = New("Frame", { Size = Dim2(1, 0, 1, 0) }, Clip)
	local Selection = New("Frame", {
		Bg = "Accent",
		BackgroundTransparency = 1,
		Position = Offset(0, TextY - 2),
		Size = Offset(0, Size + 4),
		Radius = Metrics.SmallRadius,
	}, Holder)
	local Placeholder = Label(Holder, { Fg = "InactiveText", Text = O.Placeholder or "", TextSize = Size, RowH = RowH })
	local Caret = New("Frame", {
		Name = "Caret",
		Bg = "Text",
		BackgroundTransparency = 1,
		Position = Offset(0, TextY - 1),
		Size = Offset(1, Size + 3),
		ZIndex = 2,
	}, Holder)
	local Box = New("TextBox", {
		Fg = "Text",
		Text = O.Default or "",
		TextSize = Size,
		TextTransparency = 1,
		ClearTextOnFocus = false,
		TextYAlignment = Enum.TextYAlignment.Center,
		Size = Dim2(1, 0, 1, 0),
		ZIndex = 3,
	}, Clip)
	local Input = { Box = Box, Clip = Clip, Placeholder = Placeholder, Glyphs = {}, Labels = {} }
	local Glyphs, Labels = Input.Glyphs, Input.Labels
	local Scroll, Focused, Blink = 0, false, 0
	local Sync

	-- Each letter is its own label, so the text is laid out as the sum of each letter's own width.
	-- A letter is measured once, by a hidden label that only ever shows that letter. Its TextBounds
	-- is therefore never stale for some other text: if Roblox lays it out late (or the font loads or
	-- changes), its TextBounds signal arrives and the field re-lays itself out. Whitespace is measured
	-- between two letters, because TextBounds leaves out trailing spaces.
	local Meters, Advances, MeterWidths = {}, {}, {}
	-- edges[n] is the width of the first n letters. A prefix that didn't change keeps its width.
	local Edges = {}
	local RelayoutQueued = false

	local function Relayout()
		RelayoutQueued = false
		table.clear(Advances)
		table.clear(Edges)
		Sync(false)
	end

	local function Meter(Text)
		local M = Meters[Text]
		if not M then
			M = New(
				"TextLabel",
				{ TextSize = Size, TextTransparency = 1, Position = Offset(0, RowH + 40), Size = Offset(10, RowH) },
				Clip
			)
			-- as is: the drawn letters are not put through the casing either
			M.Text = Text
			Meters[Text] = M
			MeterWidths[M] = M.TextBounds.X
			M:GetPropertyChangedSignal("TextBounds"):Connect(function()
				local Width = M.TextBounds.X
				if Width == MeterWidths[M] then
					return
				end
				MeterWidths[M] = Width
				if not RelayoutQueued then
					RelayoutQueued = true
					task.defer(Relayout)
				end
			end)
		end
		return MeterWidths[M]
	end

	local function AdvanceOf(Char)
		local Width = Advances[Char]
		if Width then
			return Width
		end
		if string.find(Char, "^%s$") then
			Width = Meter("x" .. Char .. "x") - Meter("xx")
		else
			Width = Meter(Char)
		end
		Width = math.max(Width, 0)
		Advances[Char] = Width
		return Width
	end

	local function WidthOf(Count)
		if Count <= 0 then
			return 0
		end
		local Cached = Edges[Count]
		if Cached then
			return Cached
		end
		local X = 0
		for Index = 1, Count do
			X += AdvanceOf(Glyphs[Index])
			if not Edges[Index] then
				Edges[Index] = Round(X)
			end
		end
		return Edges[Count]
	end

	local function CursorIndex()
		local Cursor, Text = Box.CursorPosition, Box.Text
		if Cursor < 1 then
			return #Glyphs
		end
		return math.clamp(utf8.len(Text, 1, math.min(Cursor - 1, #Text)) or #Glyphs, 0, #Glyphs)
	end

	local function RefreshCaret()
		if #Box.Text > LONG_TEXT then
			Snap(Caret, "BackgroundTransparency", 1)
			return
		end
		local X, Total, Room = WidthOf(CursorIndex()), WidthOf(#Glyphs), Clip.AbsoluteSize.X
		-- Scroll only when the text is wider than the field, keeping the caret in view.
		if Room > 0 then
			if Total <= Room - 2 then
				Scroll = 0
			elseif X - Scroll > Room - 2 then
				Scroll = X - Room + 2
			elseif X < Scroll then
				Scroll = X
			end
		end
		Animate(Holder, "Position", Offset(-Scroll, 0), "Smooth")
		Animate(Caret, "Position", Offset(X, TextY - 1), "Follow")
		Blink = 0
		if Focused then
			Snap(Caret, "BackgroundTransparency", 0)
		end
		local Start, Cursor = Box.SelectionStart, Box.CursorPosition
		if Focused and Start ~= -1 and Cursor ~= -1 and Start ~= Cursor then
			local Text = Box.Text
			local A = utf8.len(Text, 1, math.min(math.min(Start, Cursor) - 1, #Text)) or 0
			local B = utf8.len(Text, 1, math.min(math.max(Start, Cursor) - 1, #Text)) or 0
			local X1, X2 = WidthOf(A), WidthOf(B)
			Selection.Position, Selection.Size = Offset(X1, TextY - 2), Offset(X2 - X1, Size + 4)
			Animate(Selection, "BackgroundTransparency", 0.7, "Fast")
		else
			Animate(Selection, "BackgroundTransparency", 1, "Fast")
		end
	end

	-- A label and two animations per letter cost too much for a pasted config, so long text is shown by the box itself
	local Plain = false

	local function SetPlain(On)
		if Plain == On then
			return
		end
		Plain = On
		Box.TextTransparency = On and 0 or 1
		if On then
			for _, Glyph in Labels do
				Glyph:Destroy()
			end
			table.clear(Labels)
			table.clear(Glyphs)
			table.clear(Edges)
			Snap(Placeholder, "TextTransparency", 1)
			Snap(Caret, "BackgroundTransparency", 1)
			Snap(Selection, "BackgroundTransparency", 1)
		end
	end

	function Sync(Animated)
		SetPlain(#Box.Text > LONG_TEXT)
		if Plain then
			return
		end
		local NextGlyphs = CharsOf(Box.Text)
		-- Only the changed middle is replaced, so unchanged letters stay put and never flicker.
		local Head = 0
		while Head < #Glyphs and Head < #NextGlyphs and Glyphs[Head + 1] == NextGlyphs[Head + 1] do
			Head += 1
		end
		local Tail = 0
		while
			Tail < #Glyphs - Head
			and Tail < #NextGlyphs - Head
			and Glyphs[#Glyphs - Tail] == NextGlyphs[#NextGlyphs - Tail]
		do
			Tail += 1
		end
		for Count in Edges do
			if Count > Head then
				Edges[Count] = nil
			end
		end
		for Index = #Glyphs - Tail, Head + 1, -1 do
			local Gone = table.remove(Labels, Index)
			table.remove(Glyphs, Index)
			if Animated then
				Animate(Gone, "Position", Offset(Gone.Position.X.Offset, TextY - 3), "Fast")
				Animate(Gone, "TextTransparency", 1, "Fast", {
					Done = function()
						Gone:Destroy()
					end,
				})
			else
				Gone:Destroy()
			end
		end
		local Fresh = {}
		for Index = Head + 1, #NextGlyphs - Tail do
			local Glyph = New(
				"TextLabel",
				{ Fg = "Text", TextSize = Size, TextTransparency = Animated and 1 or 0, Size = Offset(Size, RowH) },
				Holder
			)
			Glyph.Text = NextGlyphs[Index]
			table.insert(Labels, Index, Glyph)
			table.insert(Glyphs, Index, NextGlyphs[Index])
			Fresh[Glyph] = true
		end
		local X = 0
		for Index, Glyph in Labels do
			local NextX = WidthOf(Index)
			Glyph.Size = Offset(math.max(NextX - X, 1), RowH)
			if Fresh[Glyph] and Animated then
				Glyph.Position = Offset(X, TextY + 5)
				Animate(Glyph, "Position", Offset(X, TextY), "Settle")
				Animate(Glyph, "TextTransparency", 0, "Fast")
			else
				Place(Glyph, "Position", Offset(X, TextY), Animated and not Fresh[Glyph], "Smooth")
			end
			X = NextX
		end
		if #Glyphs == 0 then
			Place(Placeholder, "TextTransparency", 0, Animated, "Fast")
		else
			Snap(Placeholder, "TextTransparency", 1)
		end
		RefreshCaret()
	end

	-- Types the placeholder out one letter at a time; a newer call cancels an older one.
	function Input.TypePlaceholder(Text)
		local Token = {}
		Input.TypeToken = Token
		local Letters = CharsOf(Text or O.Placeholder or "")
		SetText(Placeholder, "")
		-- Driven by the render-step clock like every other animation, so its speed is the same everywhere.
		local Elapsed, Shown = 0, 0
		local function Job(Delta)
			if Input.TypeToken ~= Token then
				Jobs[Job] = nil
				return
			end
			Elapsed += Delta
			local Count = math.min(#Letters, math.floor(Elapsed / 0.018) + 1)
			if Count ~= Shown then
				Shown = Count
				SetText(Placeholder, table.concat(Letters, "", 1, Count))
			end
			if Shown >= #Letters then
				Jobs[Job] = nil
			end
		end
		Jobs[Job] = true
	end

	function Input.Relayout()
		Sync(false)
	end

	Box:GetPropertyChangedSignal("Text"):Connect(function()
		Sync(true)
	end)
	Box:GetPropertyChangedSignal("CursorPosition"):Connect(RefreshCaret)
	Box:GetPropertyChangedSignal("SelectionStart"):Connect(RefreshCaret)
	local BlinkJob = function(Delta)
		Blink += Delta
		local Transparency = (Plain or Blink % 1.06 >= 0.6) and 1 or 0
		if Caret.BackgroundTransparency ~= Transparency then
			Caret.BackgroundTransparency = Transparency
		end
	end
	Box.Focused:Connect(function()
		Focused = true
		Jobs[BlinkJob] = true
		RefreshCaret()
	end)
	Box.FocusLost:Connect(function()
		if StillFocused(Box) then
			return
		end
		Focused = false
		Jobs[BlinkJob] = nil
		Animate(Caret, "BackgroundTransparency", 1, "Fast")
		RefreshCaret()
	end)
	Sync(false)
	return Input
end

return {
	StillFocused = StillFocused,
	AnimatedInput = AnimatedInput,
}
