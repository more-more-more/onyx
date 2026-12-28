-- How columns and sections stack their items
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local IconSet = require("@libraries/Interface/Icons")
local Controls = require("@libraries/Interface/Controls")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Metrics = Theme.Metrics
local Animate, Snap, Place = Animator.Animate, Animator.Snap, Animator.Place
local New = Render.New
local Icons = IconSet.Icons
local Section, Column = Controls.Section, Controls.Column

function Column:Layout(Animated)
	local Y = 0
	for _, Section in self.Sections do
		Section.Y = Y
		-- PlacedY: where it was last put without an animation. Every element added lays the whole column out again.
		if not Section.Dragging and not Section.Dropping and Section.PlacedY ~= Y then
			Section.PlacedY = not Animated and Y or nil
			Place(Section.Root, "Position", Offset(0, Y), Animated, "Settle")
		end
		Y += Section.TotalH + Metrics.SectionGap
	end
	self.ContentH = math.max(0, Y - Metrics.SectionGap)
	self.Scroll.CanvasSize = Offset(0, self.ContentH)
	self:ClampScroll()
end

function Column:ClampScroll()
	-- Uses the window's own height so it's right on the same frame as a resize.
	self.Target =
		math.clamp(self.Target, 0, math.max(0, self.ContentH - (self.Tab.Window.Height - Metrics.TopH - Metrics.Pad)))
end

function Column:ScrollTo(Y)
	self.Target = Y
	self:ClampScroll()
	Animate(self.Scroll, "CanvasPosition", Vec2(0, self.Target), "Soft")
end

function Section:Layout(Animated)
	local Y, Any = Metrics.Pad, false
	for _, Item in self.Items do
		if Item.Visible then
			Item.Y, Any = Y, true
			if Item.PlacedY ~= Y then
				Item.PlacedY = not Animated and Y or nil
				Place(Item.Frame, "Position", Offset(0, Y), Animated)
			end
			Y += Item.Height + Metrics.Gap
		end
	end
	if Any then
		Y -= Metrics.Gap
	end
	self.CardH = Y + Metrics.Pad
	-- A section whose elements are all hidden (DependsOn) shows just its header, like a folded one,
	-- rather than an empty card. It only does so once it has had elements, so building one is quiet.
	if self.Collapsed or (not Any and #self.Items > 0) then
		-- Folded: only the header is left. The card shrinks inside its own clip, then hides.
		self.TotalH = self.HeaderH - 8
		local Card = self.Card
		self.PlacedCard = nil
		if Animated then
			Animate(Card, "Size", Dim2(1, -2, 0, 0), "Smooth", {
				Done = function()
					if self.TotalH == self.HeaderH - 8 then
						Card.Visible = false
					end
				end,
			})
		else
			Snap(Card, "Size", Dim2(1, -2, 0, 0))
			Card.Visible = false
		end
	else
		self.TotalH = self.HeaderH + self.CardH
		self.Card.Visible = true
		if self.PlacedCard ~= self.CardH then
			self.PlacedCard = not Animated and self.CardH or nil
			Place(self.Card, "Size", Dim2(1, -2, 0, self.CardH - 2), Animated)
		end
	end
	if not self.Dragging and self.PlacedH ~= self.TotalH then
		self.PlacedH = not Animated and self.TotalH or nil
		Place(self.Root, "Size", Dim2(1, 0, 0, self.TotalH), Animated)
	end
	if self.Column then
		self.Column:Layout(Animated)
	end
end

-- Turns the chevron by turning each stroke about the icon's centre, so the result never depends on
-- a parent's Rotation carrying over to its children.
local function TurnChevron(Icon, Degrees)
	local Angle = math.rad(Degrees)
	local Cos, Sin = math.cos(Angle), math.sin(Angle)
	for Index, Part in Icon.Parts do
		local Spec = Icons.chevron[Index]
		local W, H = Spec[4], Spec[5]
		local Dx, Dy = Spec[2] + W / 2 - 8, Spec[3] + H / 2 - 8
		local Cx, Cy = 8 + Dx * Cos - Dy * Sin, 8 + Dx * Sin + Dy * Cos
		Part.Position = UDim2.fromScale((Cx - W / 2) / 16, (Cy - H / 2) / 16)
		Part.Rotation = Spec[7] + Degrees
	end
end

-- Folds or unfolds a section made with Collapsible = true.
function Section:SetCollapsed(Collapsed, Animated)
	Collapsed = Collapsed == true
	if Collapsed == (self.Collapsed == true) then
		return
	end
	self.Collapsed = Collapsed
	if self.CollapseFlag then
		self.CollapseFlag.Value = Collapsed
	end
	if Collapsed then
		self.Window:CloseFloating()
	end
	local Chevron = self.Chevron
	if Chevron then
		-- Pointing down when open, right when folded.
		self.ChevronAngle = self.ChevronAngle or 0
		local Goal = Collapsed and -90 or 0
		if Animated == false then
			Snap(self, "ChevronAngle", Goal)
			TurnChevron(Chevron, Goal)
		else
			Animate(self, "ChevronAngle", Goal, "Smooth", {
				Step = function(Value)
					TurnChevron(Chevron, Value)
				end,
			})
		end
	end
	self:Layout(Animated ~= false)
end

function Section:_Item(Height, Kind, Name, Indexed)
	local Frame = New("Frame", { Size = Dim2(1, 0, 0, Height) }, self.Body)
	local Item =
		{ Frame = Frame, Height = Height, Kind = Kind, Name = Name, Section = self, Slots = {}, Visible = true, Y = 0 }
	table.insert(self.Items, Item)
	if Name and Indexed ~= false then
		table.insert(self.Window.Index, Item)
	end
	self:Layout(false)
	return Item
end

return nil
