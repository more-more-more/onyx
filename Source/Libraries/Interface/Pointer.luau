-- Mouse position, dragging and hovering
local UserInputService = game:GetService("UserInputService")

local State = require("@libraries/Interface/State")
local Animator = require("@libraries/Interface/Animator")

local Jobs = Animator.Jobs

local function Clamp01(N)
	return math.clamp(N, 0, 1)
end

local function IsClick(Input)
	return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
end

-- AbsolutePosition and GetMouseLocation use different origins whenever a top bar inset exists.
-- Offsetting by the ScreenGui's own AbsolutePosition puts the pointer in AbsolutePosition space.

local function MousePos()
	local Location = UserInputService:GetMouseLocation()
	if State.ScreenRef then
		return Location + State.ScreenRef.AbsolutePosition
	end
	return Location
end

local function ToLayer(Point)
	return State.ScreenRef and Point - State.ScreenRef.AbsolutePosition or Point
end

local function Inside(Frame, Point, Margin)
	Margin = Margin or 0
	local P, S = Frame.AbsolutePosition, Frame.AbsoluteSize
	return Point.X >= P.X - Margin
		and Point.X <= P.X + S.X + Margin
		and Point.Y >= P.Y - Margin
		and Point.Y <= P.Y + S.Y + Margin
end

-- Polls once per rendered frame, so dragging costs one update per frame however fast the mouse reports.
local function BeginDrag(OnMove, OnEnd, OnFrame)
	State.DragDepth += 1
	local Last
	local function Job(Delta)
		local Point = MousePos()
		if not Last or Point ~= Last then
			Last = Point
			if OnMove then
				OnMove(Point)
			end
		end
		if OnFrame then
			OnFrame(Point, Delta)
		end
	end
	Jobs[Job] = true
	local Ended
	Ended = UserInputService.InputEnded:Connect(function(Input)
		if IsClick(Input) then
			Ended:Disconnect()
			Jobs[Job] = nil
			State.DragDepth = math.max(0, State.DragDepth - 1)
			local Point = MousePos()
			if OnMove and Point ~= Last then
				OnMove(Point)
			end
			if OnEnd then
				OnEnd(Point)
			end
		end
	end)
end

-- Roblox skips MouseLeave on fast movement and fires MouseEnter for covered objects, so hover
-- is confirmed against the pointer every frame instead of trusting those events alone.
local HoverSet = {}

local function IsShown(Inst)
	local Node = Inst
	while Node and Node:IsA("GuiObject") do
		if not Node.Visible then
			return false
		end
		Node = Node.Parent
	end
	return true
end

local function Covered(Inst, Point)
	local Menu = State.Focus
	if not Menu then
		return false
	end
	local Dropdown = Menu.OpenDropdown
	if Dropdown then
		if Inst:IsDescendantOf(Dropdown.Panel) then
			return false
		end
		if Inside(Dropdown.Panel, Point) then
			return true
		end
	end
	local Popup = Menu.ActivePopup
	if Popup and Inside(Popup.Frame, Point) then
		if not Inst:IsDescendantOf(Popup.Frame) then
			return true
		end
	else
		local Shown = Menu.ShownPanel
		if Shown and Inside(Shown.Frame, Point) and not Inst:IsDescendantOf(Shown.Frame) then
			return true
		end
	end
	if Menu.Search and Menu.Search.Open and not Inst:IsDescendantOf(Menu.Search.Overlay) then
		return true
	end
	return false
end

local function Hoverable(Inst, OnEnter, OnLeave)
	local Entered = false
	local function Leave()
		if not Entered then
			return
		end
		Entered = false
		HoverSet[Inst] = nil
		OnLeave()
	end
	Inst.MouseEnter:Connect(function()
		if Entered or Covered(Inst, MousePos()) then
			return
		end
		Entered = true
		HoverSet[Inst] = Leave
		OnEnter()
	end)
	Inst.MouseLeave:Connect(Leave)
	Inst.Destroying:Once(function()
		HoverSet[Inst] = nil
	end)
end

function State.SweepHover()
	if next(HoverSet) == nil then
		return
	end
	local Point = MousePos()
	for Inst, Leave in HoverSet do
		if not Inside(Inst, Point) or not IsShown(Inst) or Covered(Inst, Point) then
			Leave()
		end
	end
end

return {
	Clamp01 = Clamp01,
	IsClick = IsClick,
	MousePos = MousePos,
	ToLayer = ToLayer,
	Inside = Inside,
	BeginDrag = BeginDrag,
	HoverSet = HoverSet,
	IsShown = IsShown,
	Hoverable = Hoverable,
}
