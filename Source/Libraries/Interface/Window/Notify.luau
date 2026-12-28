local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Fader = require("@libraries/Interface/Fader")
local Icons = require("@libraries/Interface/Icons")
local Controls = require("@libraries/Interface/Controls")

local Offset = UDim2.fromOffset
local RGB = Color3.fromRGB
local Floor = math.floor
local Metrics = Theme.Metrics
local Tracks, Untrack, Animate = Animator.Tracks, Animator.Untrack, Animator.Animate
local SetText, New, Label = Render.SetText, Render.New, Render.Label
local NewFader = Fader.NewFader
local MakeIcon = Icons.MakeIcon
local Window = Controls.Window

function Window:Notify(Options)
	if type(Options) == "string" then
		Options = { Text = Options }
	end
	-- One that has gone is kept and shown again: building one is a dozen objects and a shotgun asks for nine at once.
	-- Kept by icon; one with a colour of its own is built for the occasion.
	local Kind = not Options.Color and (Options.Icon or "check")
	self.NotifySpare = self.NotifySpare or {}
	local Spare = Kind and self.NotifySpare[Kind]
	local Card = Spare and table.remove(Spare)
	if Card then
		SetText(Card.Label, Options.Text or "")
		-- its slide out may still be settling, and would carry on from there
		local Map = Tracks[Card.Frame]
		if Map and Map.Position then
			Untrack(Map.Position)
		end
	else
		local Frame = New("Frame", {
			Bg = "Background",
			Size = Offset(60, 28),
			Radius = Metrics.FloatRadius,
			Border = "Outline",
			Visible = false,
		}, self.Notifications)
		MakeIcon(Frame, Options.Icon or "check", 14, function()
			return Options.Color or RGB(112, 205, 132)
		end, "Background", { Position = Offset(8, 7) })
		local Text = Label(
			Frame,
			{ Text = Options.Text, TextSize = 12, X = 28, RowH = 28, W = 340, Truncate = Enum.TextTruncate.AtEnd }
		)
		Card = { Frame = Frame, Label = Text, Fader = NewFader(Frame) }
		Text:GetPropertyChangedSignal("TextBounds"):Connect(function()
			if Card.Fit then
				Card.Fit()
			end
		end)
	end
	local Frame, Text = Card.Frame, Card.Label
	local Entry = { Frame = Frame, Fader = Card.Fader }
	table.insert(self.NotifyStack, 1, Entry)
	local function Fit()
		Frame.Size = Offset(math.min(math.ceil(Text.TextBounds.X), 340) + 38, 28)
		-- Re-centred as the text is measured (a font can finish loading after it appears).
		if Entry.Placed and not Entry.Gone then
			self:_StackNotifications()
		end
	end
	Card.Fit = Fit
	Fit()
	function Entry.Dismiss()
		if Entry.Gone then
			return
		end
		Entry.Gone = true
		table.remove(self.NotifyStack, table.find(self.NotifyStack, Entry))
		local Position = Frame.Position
		Animate(Frame, "Position", Offset(Position.X.Offset, Position.Y.Offset + 12), "Smooth")
		Entry.Fader:Hide(function()
			local List = Kind and (self.NotifySpare[Kind] or {})
			if List and #List < 12 then
				self.NotifySpare[Kind] = List
				table.insert(List, Card)
			else
				Frame:Destroy()
			end
		end)
		self:_StackNotifications()
	end
	self:_StackNotifications()
	Entry.Fader:Show()
	-- Rapid actions shouldn't bury the screen.
	if #self.NotifyStack > 6 then
		self.NotifyStack[#self.NotifyStack].Dismiss()
	end
	task.delay(Options.Duration or 3, Entry.Dismiss)
end

-- Where the newest notification sits: the lower middle of the screen, just above the watermark's spot. A script can
-- set Window.NotifyLimit to a function returning the height (in screen pixels from the top) they have to stay above,
-- for a bar of its own along the bottom of the screen; nothing, or a failing call, leaves the default.
function Window:_NotifyBottom()
	local Bottom = self.Screen.AbsoluteSize.Y - 44 - 8 - 28
	local Limit = self.NotifyLimit
	if Limit then
		local Ok, Y = pcall(Limit)
		if Ok and type(Y) == "number" then
			Bottom = math.min(Bottom, Floor(Y) - 8 - 28)
		end
	end
	return Bottom
end

-- Notifications stack in the lower middle of the screen: the newest at the bottom, older ones pushed up. Each is
-- centred on whole pixels.
function Window:_StackNotifications()
	local Size = self.Screen.AbsoluteSize
	if Size.X <= 0 then
		return
	end
	local Bottom = self:_NotifyBottom()
	self.NotifyBottom = Bottom
	for Index, Item in self.NotifyStack do
		local Frame = Item.Frame
		local X = Floor((Size.X - Frame.Size.X.Offset) / 2)
		local Y = Bottom - (Index - 1) * 36
		if not Item.Placed then
			Item.Placed = true
			Frame.Position = Offset(X, Y + 12)
		end
		Animate(Frame, "Position", Offset(X, Y), "Settle")
	end
end

return nil
