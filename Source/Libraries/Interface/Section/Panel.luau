-- The settings panel behind an element's gear
local Theme = require("@libraries/Interface/Theme")
local Render = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Pointer = require("@libraries/Interface/Pointer")
local Fader = require("@libraries/Interface/Fader")
local Icons = require("@libraries/Interface/Icons")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Round = math.round
local Metrics, Current = Theme.Metrics, Theme.Current
local New = Render.New
local AddShadow = Shading.AddShadow
local ToLayer, IsShown, Hoverable = Pointer.ToLayer, Pointer.IsShown, Pointer.Hoverable
local NewGroupFader = Fader.NewGroupFader
local MakeIcon = Icons.MakeIcon
local Section = Controls.Section
local AddSlot = Inline.AddSlot

-- Element settings: a cog on an element's row opens a floating panel of its own elements, for
-- options that only matter to that element (a glow's size and style, say). The panel is a section
-- without a header, so everything in it builds, saves, searches and animates as it does in a card.
local PANEL_WIDTH = 220 -- default widest a settings panel gets; Settings({ Width = n }) changes it

local function ElementPanel(Group, Owner, Item, Name, Settings)
	if Owner.Panel then
		return Owner.Panel
	end
	if Group.IsPanel then
		error("Blossom: settings panels can't hold settings panels of their own", 3)
	end
	local Menu = Group.Window
	local Hovering = false
	local Panel
	-- Never wider than a column, so it still fits a small window.
	local MaxWidth = type(Settings) == "table" and Settings.Width or PANEL_WIDTH
	local function PanelWidth()
		return Floor(math.min(Menu.ColumnW, MaxWidth))
	end
	local Cog = New("TextButton", { Name = "Settings", Size = Offset(14, 14), ZIndex = 2 }, Item.Frame)
	local Icon = MakeIcon(Cog, "gear", 14, function()
		if Panel and Menu.ShownPanel == Panel then
			return Current.Accent
		end
		return Hovering and Current.Text or Current.InactiveText
	end, "Inline", { ZIndex = 2 })
	-- The other controls draw a border 1px outside their box and the gear doesn't fill its own, so
	-- the cog sits 2px closer to look as far from its neighbour as they are from each other.
	AddSlot(Item, Cog, 14, 14, Metrics.Gap - 2)

	-- The wrapper is what fades and moves; the card inside it is sized by Section:Layout.
	local Wrapper = New(
		"Frame",
		{ Name = "ElementSettings", Size = Offset(PanelWidth(), 10), Visible = false, Active = true },
		Menu.Panels
	)
	local Content = New("Frame", { Size = Dim2(1, 0, 1, 0) }, Wrapper)
	-- A button, so nothing beneath the panel can take the click.
	local Card = New("TextButton", {
		Bg = "Background",
		Position = Offset(1, 1),
		Size = Dim2(1, -2, 0, 0),
		Radius = Metrics.PopupRadius,
		Border = "Outline",
	}, Content)
	AddShadow(Card, "Large")
	local Body =
		New("Frame", { Position = Offset(Metrics.Pad - 1, -1), Size = Dim2(1, -(Metrics.Pad - 1) * 2, 1, 2) }, Card)
	-- Section:Layout sizes a section's Root; here the wrapper follows TotalH instead (see Column below).
	local Spare = New("Frame", { Name = "Spare", Visible = false }, Wrapper)

	Panel = setmetatable({
		Window = Menu,
		Tab = Group.Tab,
		Name = Group.Name,
		Root = Spare,
		Card = Card,
		Body = Body,
		Items = {},
		HeaderH = 0,
		TotalH = 0,
		CardH = 0,
		Y = 0,
		Dragging = false,
		Dropping = false,
		Absent = Item.Absent,
		IsPanel = true,
		Owner = Owner,
		OwnerItem = Item,
		OwnerSection = Group,
		Frame = Wrapper,
		Cog = Cog,
		Slide = 0,
		FlagPrefix = Owner.Flag or (Group.Tab.Name .. "/" .. Group.Name .. "/" .. tostring(Name)),
	}, Section)
	Panel.Column = {
		Layout = function()
			Wrapper.Size = Offset(PanelWidth(), Panel.TotalH)
		end,
	}
	Panel.Fader = NewGroupFader(Wrapper, Content, 16)
	-- Search shows "Tab / Section / Glow" for everything in the panel.
	function Panel:_Item(...)
		local Entry = Section._Item(self, ...)
		Entry.Group = Name
		-- Elements size themselves to the panel, not the column (see trackWidth).
		Entry.CellWidth = PanelWidth() - Metrics.Pad * 2
		return Entry
	end

	-- Hangs below the cog, or above it when there's no room underneath, and moves with it.
	function Panel.Follow()
		local P, S = Cog.AbsolutePosition, Cog.AbsoluteSize
		local Viewport, Size = Menu.Screen.AbsoluteSize, Wrapper.AbsoluteSize
		local Below = ToLayer(Vec2(P.X - 8, P.Y + S.Y + Metrics.Pad))
		local Y = Below.Y
		if Y + Size.Y > Viewport.Y - 8 then
			local Above = ToLayer(Vec2(P.X, P.Y - Metrics.Pad)).Y - Size.Y
			if Above >= 8 then
				Y = Above
			end
		end
		local X = math.clamp(Floor(Below.X), 8, math.max(8, Viewport.X - Size.X - 8))
		Y = math.clamp(Floor(Y), 8, math.max(8, Viewport.Y - Size.Y - 8))
		local Goal = Offset(X, Y + Round(Panel.Slide))
		if Wrapper.Position ~= Goal then
			Wrapper.Position = Goal
		end
	end

	-- Shut once its cog scrolls out of the column, is folded away or is hidden.
	function Panel.InView()
		if not IsShown(Cog) then
			return false
		end
		local Column = Group.Column
		local Scroll = Column and Column.Scroll
		if not Scroll then
			return true
		end
		local Y, Top = Cog.AbsolutePosition.Y, Scroll.AbsolutePosition.Y
		return Y + Cog.AbsoluteSize.Y > Top and Y < Top + Scroll.AbsoluteSize.Y
	end

	function Panel.Paint()
		Icon.Update("Fast")
	end

	Hoverable(Cog, function()
		Hovering = true
		Panel.Paint()
	end, function()
		Hovering = false
		Panel.Paint()
	end)
	Cog.MouseButton1Click:Connect(function()
		if Menu.ShownPanel == Panel then
			Menu:CloseSettings()
		else
			Menu:OpenSettings(Panel)
		end
	end)
	-- Runs before the resize jobs of the panel's own elements, which were added after it.
	table.insert(Menu.ResizeJobs, function()
		Wrapper.Size = Offset(PanelWidth(), Panel.TotalH)
		for _, Entry in Panel.Items do
			Entry.CellWidth = PanelWidth() - Metrics.Pad * 2
		end
	end)
	Panel:Layout(false)
	Owner.Panel = Panel
	-- the panel is outside the tab's page, so the tab keeps a list of them for when it is removed
	Group.Tab.Panels = Group.Tab.Panels or {}
	table.insert(Group.Tab.Panels, Panel)
	return Panel
end

return {
	ElementPanel = ElementPanel,
}
