-- Theme, font and casing changes
local State = require("@libraries/Interface/State")
local ThemeModule = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Controls = require("@libraries/Interface/Controls")

local Themes, Fonts, Current = ThemeModule.Themes, ThemeModule.Fonts, ThemeModule.Current
local Snap = Animator.Snap
local Bound, ByKey, Dynamic, Refresh, ApplyTextSettings =
	Render.Bound, Render.ByKey, Render.Dynamic, Render.Refresh, Render.ApplyTextSettings
local Window = Controls.Window

function Window:ApplyTheme(Name, Silent)
	local Theme = Themes[Name]
	if not Theme then
		return
	end
	for Key, Value in Theme do
		Current[Key] = Value
	end
	self.ThemeName = Name
	-- Off-screen pages take the new colours immediately, so only what's visible animates.
	local Hidden = {}
	for _, Tab in self.Tabs do
		if Tab ~= self.CurrentTab then
			for _, Inst in Tab.Page:GetDescendants() do
				Hidden[Inst] = true
			end
		end
	end
	for Inst in Bound do
		Refresh(Inst, not Hidden[Inst] and "Soft" or false)
	end
	for _, Row in self.ThemeRows do
		Row.Color:Set(Current[Row.Key], 0, true)
	end
	if not Silent then
		self:Notify(('Applied "%s" theme.'):format(Name))
	end
end

-- Dragging a theme colour would otherwise repaint hundreds of instances per mouse movement.
function Window:SetThemeColor(Key, Color)
	Current[Key] = Color
	self.PendingThemeKeys[Key] = true
end

function Window:_FlushThemeColors(Delta)
	self.ThemeClock += Delta
	if next(self.PendingThemeKeys) == nil or self.ThemeClock < 1 / 30 then
		return
	end
	self.ThemeClock = 0
	for Key in self.PendingThemeKeys do
		local Set = ByKey[Key]
		if Set then
			for Inst, Prop in Set do
				Snap(Inst, Prop, Current[Key])
			end
		end
		self.PendingThemeKeys[Key] = nil
	end
	for Inst in Dynamic do
		Refresh(Inst, false)
	end
end

-- Text measured while its font was still downloading comes back too narrow, and a live client
-- doesn't lay that text out again when the font arrives. Two defences:
--   preloadFont: Blossom.new waits (at most a few seconds) for every weight of the font first, so
--     text is measured with the real font from the start;
--   Window:_RemeasureSoon: afterwards the window is nudged 1px wider for a frame and back, a real
--     resize that makes Roblox lay every label out again, as dragging the resize handle would.
local PRELOAD_TIMEOUT = 3
local function PreloadFont(Family)
	local Ok, Provider = pcall(function()
		return game:GetService("ContentProvider")
	end)
	if not Ok or not Provider then
		return
	end
	local Labels = {}
	for _, Weight in { Enum.FontWeight.Regular, Enum.FontWeight.Medium, Enum.FontWeight.SemiBold, Enum.FontWeight.Bold } do
		local Probe = Instance.new("TextLabel")
		Probe.Text = "Blossom"
		Probe.FontFace = Font.new(Family, Weight, Enum.FontStyle.Normal)
		table.insert(Labels, Probe)
	end
	local Done = false
	task.spawn(function()
		pcall(Provider.PreloadAsync, Provider, Labels)
		-- Asking for bounds also waits until the face itself has downloaded.
		pcall(function()
			local Params = Instance.new("GetTextBoundsParams")
			Params.Text, Params.Size, Params.Width = "Blossom", 13, 1000
			Params.Font = Font.new(Family, State.BodyWeight, Enum.FontStyle.Normal)
			game:GetService("TextService"):GetTextBoundsAsync(Params)
		end)
		Done = true
	end)
	local Started = os.clock()
	while not Done and os.clock() - Started < PRELOAD_TIMEOUT do
		task.wait()
	end
	for _, Probe in Labels do
		Probe:Destroy()
	end
end

local NUDGE_PASSES = { 0.1, 0.5, 1.5, 3 }
function Window:_RemeasureSoon()
	self.MeasureToken = {}
	local Token = self.MeasureToken
	task.spawn(function()
		local Started = os.clock()
		for _, At in NUDGE_PASSES do
			local Wait = At - (os.clock() - Started)
			if Wait > 0 then
				task.wait(Wait)
			end
			if self.MeasureToken ~= Token or not self.Screen or not self.Screen.Parent then
				return
			end
			-- Left alone while the user is resizing; their own resize lays everything out anyway.
			if not self.Resizing then
				local Width, Height = self.Width, self.Height
				self:_ApplySize(Width + 1, Height)
				task.wait()
				if self.Width == Width + 1 and self.Height == Height then
					self:_ApplySize(Width, Height)
				end
			end
		end
	end)
end

function Window:SetCasing(Name, Silent)
	State.Casing = Name
	ApplyTextSettings()
	self:_RemeasureSoon()
	if not Silent then
		self:Notify(('Set casing to "%s".'):format(Name))
	end
end

function Window:SetFont(Name)
	State.FontFamily = Fonts[Name] or Name
	ApplyTextSettings()
	self:_RemeasureSoon()
end

function Window:SetTextWeight(Name)
	State.BodyWeight = Enum.FontWeight[Name]
	ApplyTextSettings()
	self:_RemeasureSoon()
end

return {
	PreloadFont = PreloadFont,
}
