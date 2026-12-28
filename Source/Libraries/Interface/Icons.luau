-- Icons drawn from frames: { shape, x, y, w, h, radius, rotation }
local Render = require("@libraries/Interface/Render")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Round = math.round
local FULL = 99
local Bind, Refresh, New = Render.Bind, Render.Refresh, Render.New

local Icons = {
	target = { { "f", 0.5, 0.5, 15, 15, FULL }, { "h", 3, 3, 10, 10, FULL }, { "f", 4.8, 4.8, 6.4, 6.4, FULL } },
	bullet = { { "f", 1, 4, 3, 8, 1 }, { "f", 5, 4, 6, 8, 1 }, { "f", 8.2, 5.2, 5.6, 5.6, 1, 45 } },
	smile = {
		{ "f", 1, 1, 14, 14, FULL },
		{ "h", 4.4, 5, 2.6, 2.6, FULL },
		{ "h", 9, 5, 2.6, 2.6, FULL },
		{ "h", 4.6, 9.8, 6.8, 2, FULL },
	},
	globe = {
		{ "f", 1, 1, 14, 14, FULL },
		{ "h", 3, 3.2, 4.4, 3, FULL, -20 },
		{ "h", 8.2, 8, 4.6, 3.8, FULL, 20 },
		{ "h", 9.8, 2.8, 2.6, 2, FULL },
		{ "h", 3.4, 9.6, 2.6, 2.6, FULL },
	},
	bomb = { { "f", 1, 4, 11, 11, FULL }, { "f", 9.2, 2.8, 4, 3, 0.5, 45 }, { "f", 12.8, 0.8, 2.4, 2.4, FULL } },
	file = {
		{ "f", 3, 1, 10, 14, 1.5 },
		{ "h", 10.6, -0.8, 4.2, 4.2, 0, 45 },
		{ "h", 5.5, 7.5, 5, 1.1, 0 },
		{ "h", 5.5, 10.3, 5, 1.1, 0 },
	},
	gear = {
		{ "f", 6.5, 0.8, 3, 14.4, 0.6, 0 },
		{ "f", 6.5, 0.8, 3, 14.4, 0.6, 45 },
		{ "f", 6.5, 0.8, 3, 14.4, 0.6, 90 },
		{ "f", 6.5, 0.8, 3, 14.4, 0.6, 135 },
		{ "f", 2.6, 2.6, 10.8, 10.8, FULL },
		{ "h", 5.6, 5.6, 4.8, 4.8, FULL },
	},
	robot = {
		{ "f", 7.2, 2, 1.6, 3.5, 0 },
		{ "f", 6.4, 0.5, 3.2, 3.2, FULL },
		{ "f", 2.2, 5, 11.6, 9.4, 2 },
		{ "f", 0.2, 8, 1.4, 4, 0.5 },
		{ "f", 14.4, 8, 1.4, 4, 0.5 },
		{ "h", 4.6, 7.6, 2.5, 2.5, FULL },
		{ "h", 8.9, 7.6, 2.5, 2.5, FULL },
		{ "h", 5.4, 11.4, 5.2, 1.1, 0 },
	},
	wrench = {
		{ "f", 5.6, 4.2, 3.8, 12.6, 1.4, 45 },
		{ "f", 8.8, 0.8, 6.6, 6.6, FULL },
		{ "h", 11.4, -1.2, 3.2, 5.8, 0, 45 },
	},
	cube = {
		{ "f", 4, 1.1, 8, 13.8, 0, 0 },
		{ "f", 4, 1.1, 8, 13.8, 0, 60 },
		{ "f", 4, 1.1, 8, 13.8, 0, 120 },
		{ "h", 7.5, 8, 1, 6.6, 0, 0 },
		{ "h", 4.6, 2.6, 1, 6.8, 0, 120 },
		{ "h", 10.4, 2.6, 1, 6.8, 0, 60 },
	},
	search = { { "r", 2, 2, 9, 9, FULL, 0, 1.7 }, { "f", 9.6, 11.2, 5.6, 2, FULL, 45 } },
	user = { { "f", 5, 1, 6, 6, FULL }, { "f", 2.5, 8.5, 11, 6.5, 3 } },
	key = {
		{ "f", 1, 8.5, 7, 7, FULL },
		{ "f", 6.2, 5, 9, 2.2, 0.6, -45 },
		{ "f", 11.2, 4.6, 3.4, 2, 0.4, 45 },
		{ "h", 3.1, 10.6, 2.8, 2.8, FULL },
	},
	eye = { { "f", 0.5, 3.5, 15, 9, FULL }, { "h", 4.8, 4.8, 6.4, 6.4, FULL }, { "f", 6.4, 6.4, 3.2, 3.2, FULL } },
	crosshair = {
		{ "r", 3.2, 3.2, 9.6, 9.6, FULL, 0, 1.7 },
		{ "f", 7.2, 0, 1.6, 5, 0 },
		{ "f", 7.2, 11, 1.6, 5, 0 },
		{ "f", 0, 7.2, 5, 1.6, 0 },
		{ "f", 11, 7.2, 5, 1.6, 0 },
	},
	box = { { "f", 0.8, 2, 14.4, 4, 1 }, { "f", 1.8, 7, 12.4, 7.4, 1 }, { "h", 5.8, 8.6, 4.4, 1.5, FULL } },
	bag = { { "r", 5.2, 1.6, 5.6, 6, 2, 0, 1.6 }, { "f", 1.8, 4.8, 12.4, 10.2, 2 }, { "h", 4.6, 8.8, 6.8, 1.5, FULL } },
	car = {
		{ "f", 3.4, 2.6, 9.2, 6, 2 },
		{ "f", 0.8, 6.8, 14.4, 5.2, 1.5 },
		{ "f", 2, 10.6, 3, 3.6, 1 },
		{ "f", 11, 10.6, 3, 3.6, 1 },
		{ "h", 5, 4.2, 6, 2.4, 0.6 },
		{ "h", 2.4, 8.4, 2.4, 1.7, FULL },
		{ "h", 11.2, 8.4, 2.4, 1.7, FULL },
	},
	forward = {
		{ "f", 1, 5, 7.4, 2, FULL, 45 },
		{ "f", 1, 9, 7.4, 2, FULL, -45 },
		{ "f", 7, 5, 7.4, 2, FULL, 45 },
		{ "f", 7, 9, 7.4, 2, FULL, -45 },
	},
	pin = { { "f", 4.9, 6.2, 6.2, 6.2, 0.6, 45 }, { "f", 3, 0.8, 10, 10, FULL }, { "h", 6, 3.8, 4, 4, FULL } },
	skull = {
		{ "f", 1.5, 0.8, 13, 10.6, 5 },
		{ "f", 4.4, 8.6, 7.2, 6.4, 1 },
		{ "h", 3.8, 4.8, 3.2, 3.4, FULL },
		{ "h", 9, 4.8, 3.2, 3.4, FULL },
		{ "h", 7.5, 11.8, 1, 3.2, 0 },
	},
	brush = { { "f", 9, -0.4, 3.2, 10.4, 1.4, 45 }, { "f", 1.6, 8.4, 6, 6, 2 }, { "f", 0.8, 12.2, 4, 2.6, FULL } },
	burst = {
		{ "f", 7.1, 0.6, 1.8, 14.8, FULL, 0 },
		{ "f", 7.1, 0.6, 1.8, 14.8, FULL, 90 },
		{ "f", 7.1, 2.2, 1.8, 11.6, FULL, 45 },
		{ "f", 7.1, 2.2, 1.8, 11.6, FULL, 135 },
	},
	sliders = {
		{ "f", 1, 2.6, 14, 1.6, FULL },
		{ "f", 1, 7.2, 14, 1.6, FULL },
		{ "f", 1, 11.8, 14, 1.6, FULL },
		{ "f", 9.4, 1.4, 4, 4, FULL },
		{ "f", 3, 6, 4, 4, FULL },
		{ "f", 8, 10.6, 4, 4, FULL },
	},
	plus = { { "f", 7, 1.6, 2, 12.8, FULL }, { "f", 1.6, 7, 12.8, 2, FULL } },
	grip = { { "f", 5.5, 11.3, 11, 1.5, FULL, -45 }, { "f", 10.2, 12.7, 5.6, 1.5, FULL, -45 } },
	check = { { "f", 2, 8.4, 6.2, 2, FULL, 45 }, { "f", 5.2, 6.8, 10, 2, FULL, -45 } },
	chevron = { { "f", 1.7, 7.2, 7.6, 2, FULL, 45 }, { "f", 6.7, 7.2, 7.6, 2, FULL, -45 } },
	info = { { "f", 0.5, 0.5, 15, 15, FULL }, { "h", 7, 6.8, 2, 5.6, FULL }, { "h", 7, 3.6, 2, 2, FULL } },
	layout = { { "f", 0.5, 1, 15, 4.5, 1 }, { "f", 0.5, 6.5, 7, 8.5, 1 }, { "f", 8.5, 6.5, 7, 8.5, 1 } },
	reset = {
		{ "r", 2.6, 2.6, 10.8, 10.8, FULL, 0, 1.8 },
		{ "h", 9.5, 0.5, 6, 5.5, 0 },
		{ "f", 9.2, 1.2, 4.6, 4.6, 0.5, 45 },
	},
	logo = (function()
		local Parts = { { "f", 0.6, 0.6, 14.8, 14.8, FULL } }
		for Arm = 0, 2 do
			for Step = 0, 3 do
				local Degrees = Arm * 120 + Step * 42
				local Angle, Radius = math.rad(Degrees), 6.3 - Step * 1.45
				local Cx, Cy = 8 + math.cos(Angle) * Radius, 8 + math.sin(Angle) * Radius
				table.insert(Parts, { "h", Cx - 2, Cy - 0.6, 4, 1.2, FULL, Degrees + 118 })
			end
		end
		table.insert(Parts, { "h", 7, 7, 2, 2, FULL })
		return Parts
	end)(),
}

local function MakeIcon(Parent, Name, Size, Color, Hole, Props)
	Props = Props or {}
	local Root = New("Frame", {
		Name = "Icon",
		Size = Offset(Size, Size),
		Position = Props.Position,
		AnchorPoint = Props.AnchorPoint,
		ZIndex = Props.ZIndex,
	}, Parent)
	local Icon = { Root = Root, Parts = {} }
	if type(Name) == "string" and string.match(Name, "^rbx%a+://") then
		local Image = New("ImageLabel", { Size = Dim2(1, 0, 1, 0), Image = Name, ScaleType = Enum.ScaleType.Fit }, Root)
		Bind(Image, "ImageColor3", Color)
		table.insert(Icon.Parts, Image)
	else
		local Scale = Size / 16
		for _, Part in Icons[Name] or Icons.cube do
			local Kind, X, Y, W, H, Radius, Rotation, Thickness = table.unpack(Part, 1, 8)
			local Frame = New("Frame", {
				Position = UDim2.fromScale(X / 16, Y / 16),
				Size = UDim2.fromScale(W / 16, H / 16),
				Rotation = Rotation or 0,
				Radius = Radius and Radius > 0 and (Radius >= FULL and FULL or math.max(1, Round(Radius * Scale)))
					or nil,
			}, Root)
			if Kind == "r" then
				local Stroke = New("UIStroke", { Thickness = (Thickness or 1.5) * Scale }, Frame)
				Bind(Stroke, "Color", Color)
				table.insert(Icon.Parts, Stroke)
			else
				Frame.BackgroundTransparency = 0
				Bind(Frame, "BackgroundColor3", Kind == "h" and Hole or Color)
				table.insert(Icon.Parts, Frame)
			end
		end
	end
	function Icon.Update(Preset)
		for _, Part in Icon.Parts do
			Refresh(Part, Preset)
		end
	end
	return Icon
end

-- The window logo: a built-in icon name, an image ("rbxassetid://123") or a bare asset id (123).
local WHITE = Color3.new(1, 1, 1)
local function LogoSource(Logo)
	if type(Logo) == "number" or (type(Logo) == "string" and string.match(Logo, "^%d+$")) then
		return "rbxassetid://" .. Logo
	end
	return Logo or "logo"
end

local function MakeLogo(Menu, Parent, Size, Position)
	local Source = LogoSource(Menu.Logo)
	local IsImage = string.match(Source, "^rbx%a+://") ~= nil
	if not IsImage and not Icons[Source] then
		if Menu.WarnedLogo ~= Source then
			Menu.WarnedLogo = Source
			warn(('Blossom: unknown logo "%s", using "logo".'):format(tostring(Source)))
		end
		Source = "logo"
	end
	-- Built-in icons take the accent colour. Images keep their own colours unless TintLogo is set.
	local Color = (IsImage and not Menu.TintLogo) and function()
		return WHITE
	end or "Accent"
	return MakeIcon(Parent, Source, Size, Color, "Background", { Position = Position })
end

return {
	Icons = Icons,
	MakeIcon = MakeIcon,
	MakeLogo = MakeLogo,
}
