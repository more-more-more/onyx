local Icons = require("@libraries/Interface/Icons")
local Controls = require("@libraries/Interface/Controls")

local MakeLogo = Icons.MakeLogo
local Window = Controls.Window

function Window:SetVisible(Visible)
	if self.Visible == Visible then
		return
	end
	self.Visible = Visible
	self:CloseFloating()
	self:_HideTip()
	if not Visible then
		self:CloseSearch()
	end
	self.ModalButton.Visible = Visible
	-- Only the opacity animates. Scaling the window would resize every piece of text with it.
	if Visible then
		self.Fader:Show()
	else
		self.Fader:Hide()
	end
end

-- Swaps the logo beside the title and in the watermark. See the Logo and TintLogo options.
function Window:SetLogo(Logo, Tint)
	self.Logo, self.TintLogo = Logo, Tint == true
	for _, Spot in self.LogoSpots do
		local Old = Spot.Icon
		Spot.Icon = MakeLogo(self, Spot.Parent, Spot.Size, Spot.Position)
		Old.Root:Destroy()
	end
end

-- Whether an open menu frees the cursor. Off, the mouse stays as the game has it: locked to the
-- centre in first person or shift lock, so the menu can only be clicked from third person.
function Window:SetUnlockMouse(Enabled)
	self.UnlockMouse = Enabled == true
	self.ModalButton.Modal = self.UnlockMouse
	if self.UnlockMouseToggle then
		self.UnlockMouseToggle:Set(self.UnlockMouse, true)
	end
end

function Window:Toggle()
	self:SetVisible(not self.Visible)
end

return nil
