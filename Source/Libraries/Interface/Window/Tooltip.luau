local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Pointer = require("@libraries/Interface/Pointer")
local Fader = require("@libraries/Interface/Fader")
local Controls = require("@libraries/Interface/Controls")

local Vec2 = Vector2.new
local Offset = UDim2.fromOffset
local Round = math.round
local Metrics = Theme.Metrics
local Animate = Animator.Animate
local SetText, New = Render.SetText, Render.New
local ToLayer = Pointer.ToLayer
local NewFader = Fader.NewFader
local Window = Controls.Window

local TIP_WIDTH, TIP_DELAY = 220, 0.45

function Window:_Tip()
	if self.Tip then
		return self.Tip
	end
	local Frame = New("Frame", {
		Name = "Tooltip",
		Bg = "Background",
		Radius = Metrics.Radius,
		Border = "Outline",
		Visible = false,
		Size = Offset(40, 24),
		ZIndex = 60,
	}, self.Screen)
	local Text = New("TextLabel", {
		Fg = "Text",
		TextSize = 12,
		TextWrapped = true,
		Position = Offset(8, 6),
		Size = Offset(TIP_WIDTH, 200),
		ZIndex = 61,
	}, Frame)
	local Tip = { Frame = Frame, Text = Text, Fader = NewFader(Frame) }
	function Tip.Fit()
		local Bounds = Text.TextBounds
		Frame.Size = Offset(math.ceil(math.min(Bounds.X, TIP_WIDTH)) + 16, math.ceil(Bounds.Y) + 12)
	end
	Text:GetPropertyChangedSignal("TextBounds"):Connect(Tip.Fit)
	self.Tip = Tip
	return Tip
end

function Window:_ShowTip(Item, Text)
	local Tip = self:_Tip()
	local Token = {}
	Tip.Token, Tip.Owner = Token, Item
	task.delay(TIP_DELAY, function()
		if Tip.Token ~= Token or not self.Visible or not Item.Frame.Visible then
			return
		end
		SetText(Tip.Text, Text)
		Tip.Fit()
		-- Below the element, or above it when there's no room; always inside the screen.
		local P, S, Screen = Item.Frame.AbsolutePosition, Item.Frame.AbsoluteSize, self.Screen.AbsoluteSize
		local Size = Tip.Frame.Size
		local Below = ToLayer(Vec2(P.X, P.Y + S.Y + 6))
		local X = math.clamp(Below.X, 4, math.max(4, Screen.X - Size.X.Offset - 4))
		local Y = Below.Y
		if Y + Size.Y.Offset > Screen.Y - 4 then
			Y = ToLayer(P).Y - Size.Y.Offset - 6
		end
		X, Y = Round(X), Round(Y)
		Tip.Frame.Position = Offset(X, Y + 4)
		Animate(Tip.Frame, "Position", Offset(X, Y), "Smooth")
		Tip.Fader:Show(nil, "Fast")
	end)
end

function Window:_HideTip(Item)
	local Tip = self.Tip
	if not Tip or (Item and Tip.Owner ~= Item) then
		return
	end
	Tip.Token, Tip.Owner = nil, nil
	if Tip.Frame.Visible then
		Tip.Fader:Hide(nil, "Fast")
	end
end

return nil
