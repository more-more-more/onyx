-- Fades a whole group of instances at once
local UserInputService = game:GetService("UserInputService")

local State = require("@libraries/Interface/State")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Tracks, Untrack, Animate = Animator.Tracks, Animator.Untrack, Animator.Animate
local NoFade, TEXT_CLASSES, New = Render.NoFade, Render.TEXT_CLASSES, Render.New

local Fader = {}
Fader.__index = Fader

local function NewFader(Root)
	return setmetatable({ Root = Root, Alpha = 1, Entries = nil }, Fader)
end

local function CaptureFade(Root)
	local Entries = {}
	local function Add(Inst, Prop)
		-- A value that's still animating would be restored stale when the fade ends.
		if NoFade[Inst] or (Tracks[Inst] and Tracks[Inst][Prop]) then
			return
		end
		local Base = Inst[Prop]
		if Base < 1 then
			table.insert(Entries, { Inst, Prop, Base })
		end
	end
	local function Visit(Inst)
		if Inst:IsA("GuiObject") then
			if Inst ~= Root and not Inst.Visible then
				return
			end
			Add(Inst, "BackgroundTransparency")
			if TEXT_CLASSES[Inst.ClassName] then
				Add(Inst, "TextTransparency")
			end
			if Inst:IsA("ImageLabel") or Inst:IsA("ViewportFrame") then
				Add(Inst, "ImageTransparency")
			end
		elseif Inst:IsA("UIStroke") or Inst.ClassName == "UIShadow" then
			Add(Inst, "Transparency")
		end
		for _, Child in Inst:GetChildren() do
			Visit(Child)
		end
	end
	Visit(Root)
	return Entries
end

function Fader:_Apply(Alpha)
	local Entries = self.Entries
	if not Entries then
		return
	end
	for _, E in Entries do
		E[1][E[2]] = 1 - (1 - E[3]) * Alpha
	end
end

-- Instant mode: where a fade ends up, with no frames in between.
function Fader:_Jump(Visible, OnDone)
	local Map = Tracks[self]
	if Map and Map.Alpha then
		Untrack(Map.Alpha)
	end
	if self.Entries then
		self:_Apply(1)
		self.Entries = nil
	end
	self.Alpha = Visible and 1 or 0
	self.Root.Visible = Visible
	if OnDone then
		task.defer(OnDone)
	end
end

function Fader:Show(OnDone, Preset)
	if State.Instant then
		return self:_Jump(true, OnDone)
	end
	if not self.Entries then
		self.Entries = CaptureFade(self.Root)
		self.Alpha = 0
		self:_Apply(0)
	end
	self.Root.Visible = true
	Animate(self, "Alpha", 1, Preset or "Smooth", {
		Step = function(Value)
			self:_Apply(Value)
		end,
		Done = function()
			self.Entries = nil
			if OnDone then
				OnDone()
			end
		end,
	})
end

function Fader:Hide(OnDone, Preset)
	if State.Instant then
		return self:_Jump(false, OnDone)
	end
	if not self.Entries then
		self.Entries = CaptureFade(self.Root)
		self.Alpha = 1
	end
	Animate(self, "Alpha", 0, Preset or "Fast", {
		Step = function(Value)
			self:_Apply(Value)
		end,
		Done = function()
			self.Root.Visible = false
			self:_Apply(1)
			self.Entries = nil
			if OnDone then
				OnDone()
			end
		end,
	})
end

-- Fades a whole subtree as one image. Fading objects one by one lets the background show through
-- wherever they overlap or meet, which draws bright seams mid-fade. The content moves into a
-- CanvasGroup only for the length of the fade and back out afterwards, so text stays sharp at rest.
local function NewGroupFader(Host, Content, Margin)
	local Group = New("CanvasGroup", {
		Name = "FadeGroup",
		BackgroundTransparency = 1,
		GroupTransparency = 1,
		Visible = false,
		Position = Offset(-Margin, -Margin),
		Size = Dim2(1, Margin * 2, 1, Margin * 2),
	}, Host)
	local Fader = { Group = Group, Content = Content, Host = Host }
	local RestPosition, RestSize = Content.Position, Content.Size

	-- Roblox drops TextBox focus when an ancestor is reparented, which would end typing in the
	-- search box the moment its fade-in finished. Focus, caret and selection are put back.
	local function Move(Parent)
		local Box = UserInputService:GetFocusedTextBox()
		if not (Box and Box:IsDescendantOf(Content)) then
			Content.Parent = Parent
			return
		end
		local Cursor, Selection = Box.CursorPosition, Box.SelectionStart
		State.Refocusing = Box
		Content.Parent = Parent
		if not Box:IsFocused() then
			Box:CaptureFocus()
			Box.CursorPosition, Box.SelectionStart = Cursor, Selection
		end
		State.Refocusing = nil
	end

	local function Enter()
		if Content.Parent ~= Group then
			-- The group is larger than the host by the shadow margin on every side.
			Content.Position = Offset(Margin, Margin)
			Content.Size = Dim2(1, -Margin * 2, 1, -Margin * 2)
			Move(Group)
		end
		Group.Visible = true
	end

	local Fading = false

	local function Leave()
		if Fading then
			return
		end
		if Content.Parent ~= Host then
			Move(Host)
		end
		Content.Position, Content.Size = RestPosition, RestSize
		Group.Visible = false
	end

	-- Instant mode never moves the content into the group: reparenting a big menu is the slow part.
	local function Jump(Visible, OnDone)
		local Map = Tracks[Group]
		if Map and Map.GroupTransparency then
			Untrack(Map.GroupTransparency)
		end
		Fading = false
		Leave()
		Group.GroupTransparency = 1
		Host.Visible = Visible
		if OnDone then
			task.defer(OnDone)
		end
	end

	function Fader:Show(Finished, Preset)
		if State.Instant then
			return Jump(true, Finished)
		end
		Host.Visible = true
		Enter()
		Fading = true
		Animate(Group, "GroupTransparency", 0, Preset or "Smooth", {
			Done = function()
				Fading = false
				Leave()
				if Finished then
					Finished()
				end
			end,
		})
	end

	function Fader:Hide(Finished, Preset)
		if State.Instant then
			return Jump(false, Finished)
		end
		Enter()
		Fading = true
		Animate(Group, "GroupTransparency", 1, Preset or "Fast", {
			Done = function()
				Fading = false
				Host.Visible = false
				Leave()
				if Finished then
					Finished()
				end
			end,
		})
	end

	return Fader
end

return {
	NewFader = NewFader,
	NewGroupFader = NewGroupFader,
}
