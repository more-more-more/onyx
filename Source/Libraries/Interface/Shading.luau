-- Gradients, and drop shadows where the client has UIShadow
local Theme = require("@libraries/Interface/Theme")
local Render = require("@libraries/Interface/Render")

local Offset = UDim2.fromOffset
local Current = Theme.Current
local Bind = Render.Bind

local function AddGradient(Inst)
	local Gradient = Instance.new("UIGradient")
	Gradient.Rotation = 90
	Bind(Gradient, "Color", function()
		return ColorSequence.new(Color3.new(1, 1, 1), Current.Gradient)
	end)
	Gradient.Parent = Inst
	return Gradient
end

-- Native UIShadow styles, fitted to the original: a CSS-like blur (2 sigma) with Spread split across both sides.
local Shadows = {
	Large = { Blur = 10, Spread = 0, Transparency = 0.3 }, -- window and popup windows
	PickerKnob = { Blur = 6, Spread = 6, Transparency = 0.5 }, -- colour picker knobs only
}

-- Every shadow and the object it belongs to, so Window:SetShadows can take them off and put them back.
local ShadowParents = setmetatable({}, { __mode = "k" })

-- UIShadow is still rolling out, so clients without it simply draw no shadow.
local ShadowsAvailable = pcall(function()
	Instance.new("UIShadow"):Destroy()
end)

local function AddShadow(Inst, Style)
	if not ShadowsAvailable then
		return nil
	end
	local Preset = Shadows[Style]
	local Shadow = Instance.new("UIShadow")
	Shadow.BlurRadius = UDim.new(0, Preset.Blur)
	Shadow.Spread = Offset(Preset.Spread, Preset.Spread)
	Shadow.Transparency = Preset.Transparency
	Bind(Shadow, "Color", "Shadow")
	Shadow.Parent = Inst
	ShadowParents[Shadow] = Inst
	return Shadow
end

return {
	AddGradient = AddGradient,
	ShadowParents = ShadowParents,
	AddShadow = AddShadow,
}
