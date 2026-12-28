-- Popups, settings panels and key binding
local State = require("@libraries/Interface/State")
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Pointer = require("@libraries/Interface/Pointer")
local Controls = require("@libraries/Interface/Controls")

local Vec2 = Vector2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Metrics = Theme.Metrics
local Animate, Place = Animator.Animate, Animator.Place
local ToLayer = Pointer.ToLayer
local Window, KeyName = Controls.Window, Controls.KeyName

-- keepSettings leaves an element's settings panel open: it follows its cog, so a layout change
-- doesn't strand it.
function Window:CloseFloating(KeepSettings)
	if self.OpenDropdown then
		self.OpenDropdown:Toggle(false)
	end
	self:ClosePopup()
	if not KeepSettings then
		self:CloseSettings()
	end
end

function Window:OpenSettings(Panel)
	if self.ShownPanel == Panel then
		return
	end
	self:CloseFloating()
	self.ShownPanel = Panel
	Panel.OpenedAt = os.clock()
	Panel.Slide = -6
	Panel.Follow()
	Panel.Fader:Show()
	Animate(Panel, "Slide", 0, "Settle", { Step = Panel.Follow })
	Panel.Paint()
end

function Window:CloseSettings()
	local Panel = self.ShownPanel
	if not Panel then
		return
	end
	self.ShownPanel = nil
	-- A list or colour picker opened from inside the panel goes with it.
	local Dropdown = self.OpenDropdown
	if Dropdown and Dropdown.Input:IsDescendantOf(Panel.Frame) then
		Dropdown:Toggle(false)
	end
	local Popup = self.ActivePopup
	if Popup and Popup.Anchor and Popup.Anchor:IsDescendantOf(Panel.Frame) then
		self:ClosePopup()
	end
	if self.Listening and self.Listening.Chip and self.Listening.Chip:IsDescendantOf(Panel.Frame) then
		local Listening = self.Listening
		self.Listening, Listening.Listening = nil, false
		Listening.Refresh()
	end
	Animate(Panel, "Slide", -4, "Fast", { Step = Panel.Follow })
	Panel.Fader:Hide()
	Panel.Paint()
end

function Window:ClosePopup()
	local Popup = self.ActivePopup
	if not Popup then
		return
	end
	self.ActivePopup = nil
	self.LastPopupAnchor, self.LastPopupTime = Popup.Anchor, os.clock()
	if Popup.OnClose then
		Popup.OnClose()
	end
	local Position = Popup.Frame.Position
	Place(Popup.Frame, "Position", Offset(Position.X.Offset, Position.Y.Offset - 4), not State.Instant, "Fast")
	Popup.Fader:Hide()
end

function Window:_OpenPopup(Popup, Anchor, Absolute)
	if self.LastPopupAnchor == Anchor and os.clock() - self.LastPopupTime < 0.2 then
		return false
	end
	self:ClosePopup()
	local Point = ToLayer(Absolute)
	local Viewport, Size = self.Screen.AbsoluteSize, Popup.Frame.Size
	local X = math.clamp(Floor(Point.X), 8, math.max(8, Viewport.X - Size.X.Offset - 8))
	local Y = math.clamp(Floor(Point.Y), 8, math.max(8, Viewport.Y - Size.Y.Offset - 8))
	Popup.Anchor = Anchor
	Popup.Frame.Position = Offset(X, Y - 6)
	Place(Popup.Frame, "Position", Offset(X, Y), not State.Instant, "Settle")
	Popup.Fader:Show()
	self.ActivePopup = Popup
	return true
end

-- One keybind at a time waits for a key; the one that was waiting gives up.
function Window:_Listen(Object)
	local Previous = self.Listening
	if Previous and Previous ~= Object then
		Previous.Listening = false
		Previous.Refresh()
	end
	self.Listening = Object
	Object.Listening = true
	Object.Refresh()
end

local function BindTitle(Bind)
	local BindSection = Bind.Owner and Bind.Owner.Section
	local BindTab = BindSection and BindSection.Tab
	local BindName = Bind.Name or "Keybind"
	if BindTab and BindSection.Name and BindTab.Name then
		return BindName .. " (" .. BindTab.Name .. " > " .. BindSection.Name .. ")"
	end
	return BindName
end

-- Gives a keybind the key the user picked. When something else already has it, asks first: share it,
-- take it away from the others, or leave things as they were.
function Window:_Bind(Object, Key)
	local Own = Object.MirrorOf or Object
	-- the key that opens the menu has to stay a key: cleared, or on a mouse button, the menu could not be closed
	if Own.KeepsKey and not (Key and Key.EnumType == Enum.KeyCode) then
		Object.Refresh()
		return
	end
	local Others, Names, KeepsMenu = {}, {}, false
	if Key and Key ~= Object.Key then
		-- the menu key counts whether or not a settings page with its own keybind was built
		if Key == self.MenuKey and Object ~= self.MenuBind then
			KeepsMenu = true
			table.insert(Names, "Menu Key (opens this menu)")
		end
		for _, Bind in self.Binds do
			if Bind.Key == Key and Bind ~= Object and Bind ~= Own and Bind ~= self.MenuBind and not Bind.MirrorOf then
				table.insert(Others, Bind)
				table.insert(Names, BindTitle(Bind))
			end
		end
	end
	if #Names == 0 then
		Object:Set(Key)
		return
	end
	Object.Refresh()

	local Lines = {}
	for Index, BindName in Names do
		if Index > 4 then
			table.insert(Lines, "and " .. (#Names - 4) .. " more")
			break
		end
		table.insert(Lines, BindName)
	end
	local Buttons = {
		{ Text = "Cancel", Cancel = true },
		{
			Text = "Use Both",
			Primary = KeepsMenu,
			Callback = function()
				Object:Set(Key)
			end,
		},
	}
	-- the menu key is never taken away: without it the menu could not be opened again
	if not KeepsMenu then
		table.insert(Buttons, {
			Text = "Replace",
			Primary = true,
			Callback = function()
				for _, Bind in Others do
					Bind:Set(nil)
				end
				Object:Set(Key)
			end,
		})
	end
	self:Dialog({
		Title = KeyName(Key) .. " is already bound",
		Text = "It is used by:\n"
			.. table.concat(Lines, "\n")
			.. "\n\nBind it to "
			.. (Own.Name or "this")
			.. " as well"
			.. (KeepsMenu and "?" or ", or move it here?"),
		Width = 340,
		Buttons = Buttons,
	})
end

function Window:OpenKeybindMenu(Chip, Object)
	local Menu = self.KeybindMenu
	Menu.Target = Object
	Menu.Paint(false)
	local P, S = Chip.AbsolutePosition, Chip.AbsoluteSize
	self:_OpenPopup(Menu, Chip, Vec2(P.X, P.Y + S.Y + Metrics.Gap))
end

function Window:OpenPicker(Swatch, Color)
	local Picker = self.Picker
	if self.LastPopupAnchor == Swatch and os.clock() - self.LastPopupTime < 0.2 then
		return
	end
	local P, S = Swatch.AbsolutePosition, Swatch.AbsoluteSize
	Picker.Target = Color
	Picker.Sync()
	self:_OpenPopup(Picker, Swatch, Vec2(P.X - 8, P.Y + S.Y + Metrics.Pad))
end

return nil
