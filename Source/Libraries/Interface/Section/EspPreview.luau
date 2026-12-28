local Players = game:GetService("Players")

local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")
local Slider = require("@libraries/Interface/Section/Slider")
local PreviewRig = require("@libraries/Interface/Section/PreviewRig")

local Vec2 = Vector2.new
local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Metrics = Theme.Metrics
local Jobs = Animator.Jobs
local New, Label = Render.New, Render.Label
local Fire, Changed = Events.Fire, Events.Changed
local IsClick, MousePos, Inside, BeginDrag = Pointer.IsClick, Pointer.MousePos, Pointer.Inside, Pointer.BeginDrag
local Section = Controls.Section
local Register = Inline.Register
local TrackWidth = Slider.TrackWidth

-- A live picture of a player ESP box: what is switched on, in its colors, and where each part sits around the box.
-- The text and the health bar are dragged to another side of the box, and a click on a colored line opens its color.
-- Dragging anywhere else turns the body and the wheel over it zooms; Set(nil) puts the view back with the layout.
--   options: Parts = { Enabled, Box, BoxStyle, BoxFill, Name, Info, Skeleton, HeadDot, Look, Snapline, Arrow, Flags,
--            Warning, Visible, SquadColor, Font, TextSize, Outline, Glow } (the elements that hold those settings)
--   The value is the layout, { Name = "Top", Health = "Left", ... }, saved under the element's flag.
--   object:SetAs("Enemy" | "Visible" | "Aiming" | "Squad") previews the colors of that case.
--   object.OnDraw is called after each redraw.
function Section:EspPreview(Options)
	local Menu, Parts = self.Window, Options.Parts
	-- the preview's height, how tall the body is drawn in it, and where its middle sits
	local Height, Tall, Middle, Fov = 268, 112, 137, 20
	local Item = self:_Item(Height, "EspPreview", Options.Name or "ESP Preview")

	local Defaults = { Name = "Top", Distance = "Bottom", Item = "Bottom", Health = "Left", Flags = "Right" }
	local Sides = { Top = true, Bottom = true, Left = true, Right = true }
	local Object = {
		Item = Item,
		Value = table.clone(Defaults),
		Callback = Options.Callback,
		As = "Enemy",
		Yaw = 0,
		Pitch = 0,
		Zoom = 1,
	}

	local Canvas = New("Frame", {
		Bg = "Background",
		Position = Offset(1, 1),
		Size = Dim2(1, -2, 1, -2),
		Radius = Metrics.CardRadius,
		Border = "Outline",
		ClipsDescendants = true,
	}, Item.Frame)
	local Hit = New("TextButton", { Size = Dim2(1, 0, 1, 0) }, Canvas)
	local Note =
		Label(Canvas, { Fg = "InactiveText", Text = "ESP is off", TextSize = 11, X = 8, Y = 4, RowH = 14, W = 120 })
	Label(Canvas, {
		Fg = "InactiveText",
		Text = "Drag to turn, scroll to zoom",
		TextSize = 10,
		X = 8,
		Y = Height - 20,
		RowH = 14,
		W = 180,
		ZIndex = 9,
	})

	local function Plain(Class, Z)
		local Inst = Instance.new(Class)
		Inst.BorderSizePixel = 0
		Inst.ZIndex = Z
		Inst.Parent = Canvas
		return Inst
	end
	local function Edge(Inst, Color)
		local Stroke = Instance.new("UIStroke")
		Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		Stroke.Color = Color or Color3.new(0, 0, 0)
		Stroke.Thickness = 1
		Stroke.Parent = Inst
		return Stroke
	end
	local function Round(N)
		return math.floor(N + 0.5)
	end
	local function Put(Inst, X, Y, W, H)
		Inst.Position = Offset(Round(X), Round(Y))
		Inst.Size = Offset(Round(W), Round(H))
	end
	local function Join(Inst, Ax, Ay, Bx, By)
		local Dx, Dy = Bx - Ax, By - Ay
		Inst.AnchorPoint = Vec2(0.5, 0.5)
		Put(Inst, (Ax + Bx) / 2, (Ay + By) / 2, math.sqrt(Dx * Dx + Dy * Dy), 1)
		Inst.Rotation = math.deg(math.atan2(Dy, Dx))
	end

	-- the body the parts are drawn over, in a viewport under them
	local Viewport = Plain("ViewportFrame", 1)
	Viewport.BackgroundTransparency = 1
	Viewport.Ambient = Color3.fromRGB(175, 175, 175)
	Viewport.LightColor = Color3.new(1, 1, 1)
	Viewport.LightDirection = Vector3.new(0.4, -0.6, 1)
	local Camera = Instance.new("Camera")
	Camera.FieldOfView = Fov
	Camera.Parent = Viewport
	Viewport.CurrentCamera = Camera
	local World = Instance.new("WorldModel")
	World.Parent = Viewport

	local Rig, Mark = nil, nil
	local Dirty = true -- set when the next look has to draw again
	-- where the box, the joints and the head land, for the view's current width
	local Shape, ShapeWidth = nil, 0

	-- the box's wash deepens towards the feet, and a snapline fades in towards the body
	local function Fade(Inst, From, To, Rotation)
		local Gradient = Instance.new("UIGradient")
		Gradient.Transparency = NumberSequence.new(From, To)
		Gradient.Rotation = Rotation
		Gradient.Parent = Inst
	end
	local Fill = Plain("Frame", 2)
	Fade(Fill, 0.98, 0.66, 90)
	local Snap = Plain("Frame", 3)
	Fade(Snap, 0.85, 0, 0)
	local Box, Halo = {}, {}
	for Index = 1, 8 do
		Box[Index] = Plain("Frame", 5)
		Edge(Box[Index])
		Halo[Index] = Plain("Frame", 4)
		Halo[Index].BackgroundTransparency = 0.78
	end

	local Bones = {}
	for _, Pair in
		{
			{ "Head", "Neck" },
			{ "Neck", "Waist" },
			{ "Neck", "LeftShoulder" },
			{ "LeftShoulder", "LeftElbow" },
			{ "LeftElbow", "LeftWrist" },
			{ "LeftWrist", "LeftHand" },
			{ "Neck", "RightShoulder" },
			{ "RightShoulder", "RightElbow" },
			{ "RightElbow", "RightWrist" },
			{ "RightWrist", "RightHand" },
			{ "Waist", "LeftHip" },
			{ "LeftHip", "LeftKnee" },
			{ "LeftKnee", "LeftAnkle" },
			{ "LeftAnkle", "LeftFoot" },
			{ "Waist", "RightHip" },
			{ "RightHip", "RightKnee" },
			{ "RightKnee", "RightAnkle" },
			{ "RightAnkle", "RightFoot" },
		}
	do
		local Under = Plain("Frame", 3)
		Under.BackgroundColor3 = Color3.new(0, 0, 0)
		table.insert(Bones, { From = Pair[1], To = Pair[2], Frame = Plain("Frame", 4), Under = Under })
	end

	-- copies your character again when it has changed
	local function RefreshRig()
		-- Subject = function() returns the model to copy instead of your own character, the dummy when it gives none
		local Character
		if Options.Subject then
			Character = Options.Subject()
		else
			Character = Players.LocalPlayer.Character
		end
		local Now = PreviewRig.Mark(Character)
		if Rig and Rig.Character == Character and Now == Mark then
			return
		end
		Mark = Now

		local Ok, Built = false, nil
		if Character then
			Ok, Built = pcall(PreviewRig.FromCharacter, Character)
		end
		Built = (Ok and Built) or PreviewRig.Dummy()
		Built.Character = Character

		if Rig then
			Rig.Model:Destroy()
		end
		Rig = Built
		Rig.Model.Parent = World
		Shape = nil
		Dirty = true
	end

	local HeadDot = Plain("Frame", 6)
	HeadDot.BackgroundTransparency = 1
	New("UICorner", { CornerRadius = UDim.new(0.5, 0) }, HeadDot)
	local HeadRing = Edge(HeadDot)
	local Look = Plain("Frame", 6)

	local Arrow = Plain("TextLabel", 6)
	Arrow.BackgroundTransparency = 1
	Arrow.Text, Arrow.TextSize = utf8.char(9664), 14
	Put(Arrow, 6, Height / 2 - 8, 16, 16)

	local HealthBack = Plain("Frame", 6)
	HealthBack.BackgroundColor3 = Color3.new(0, 0, 0)
	local HealthFill = Plain("Frame", 7)
	HealthFill.BackgroundColor3 = Color3.new(1, 1, 1)
	-- the game's red to green bar, as far as the example player's 65 goes
	local HealthColors = Instance.new("UIGradient")
	HealthColors.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 40, 40)),
		ColorSequenceKeypoint.new(0.5 / 0.65, Color3.fromRGB(255, 220, 40)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(197, 230, 46)),
	})
	HealthColors.Parent = HealthFill
	local HealthText = Plain("TextLabel", 8)
	HealthText.BackgroundTransparency = 1
	HealthText.Text = "65"

	-- what can be dragged, the health bar by a wider strip than it is
	local function Handle(Z)
		local Button = Plain("TextButton", Z)
		Button.BackgroundTransparency = 1
		Button.AutoButtonColor = false
		Button.Text = ""
		return Button
	end
	local Texts = { Name = Handle(8), Distance = Handle(8), Item = Handle(8), Flags = Handle(8), Health = Handle(9) }
	local Order = { "Name", "Distance", "Item", "Flags" }

	-- the layout being dragged, shown before it is let go
	local Held = nil
	local Width = 0
	local Segments = {} -- this draw's colored lines, for clicks: { Object, ax, ay, bx, by }

	local function On(Part)
		return Part ~= nil and Part.Value == true
	end

	local function Draw()
		Width = TrackWidth(Menu, Item)
		if not Shape or ShapeWidth ~= Width then
			local View
			View, Shape =
				PreviewRig.Frame(Rig, Width, Height - 2, Tall, Middle, Fov, Object.Yaw, Object.Pitch, Object.Zoom)
			Camera.CFrame = View
			Viewport.Size = Offset(Width, Height - 2)
			ShapeWidth = Width
		end
		local Cx = math.floor(Width / 2)
		local Left, Right, BoxTop, BoxBottom = Shape.Left, Shape.Right, Shape.Top, Shape.Bottom
		local HeadX, HeadY = Shape.HeadX, Shape.HeadY
		local Layout = Held or Object.Value
		table.clear(Segments)

		local Info = (Parts.Info and Parts.Info.Value) or {}
		local Squad, Aiming = Object.As == "Squad", Object.As == "Aiming" and On(Parts.Warning)
		local Override = nil
		if Aiming then
			Override = Parts.Warning.Color.Value
		elseif Object.As == "Visible" and On(Parts.Visible) then
			Override = Parts.Visible.Color.Value
		end
		local function ColorOf(Part, IgnoreOverride)
			if Squad and Parts.SquadColor then
				return Parts.SquadColor.Value
			end
			if Override and not IgnoreOverride then
				return Override
			end
			return Part.Color.Value
		end
		local function Part(Which, Shown, Ax, Ay, Bx, By)
			if Shown then
				table.insert(Segments, { Which, Ax, Ay, Bx, By })
			end
		end

		Note.Visible = not On(Parts.Enabled)

		-- snapline
		local Shown = On(Parts.Snapline)
		Snap.Visible = Shown
		if Shown then
			Snap.BackgroundColor3 = ColorOf(Parts.Snapline)
			Join(Snap, Cx, Height, Cx, BoxBottom)
			Part(Parts.Snapline, true, Cx, Height, Cx, BoxBottom)
		end

		-- box
		Shown = On(Parts.Box)
		local Glow = Parts.Glow == nil or Parts.Glow.Value == true
		local Outline = Parts.Outline == nil or Parts.Outline.Value == true
		Fill.Visible = Shown and Parts.BoxFill ~= nil and Parts.BoxFill.Value == true
		local Corners = Parts.BoxStyle ~= nil and Parts.BoxStyle.Value == "Corners"
		for Index, Segment in Box do
			Segment.Visible = Shown and (Corners or Index <= 4)
			Halo[Index].Visible = Segment.Visible and Glow
		end
		if Shown then
			local Color = ColorOf(Parts.Box)
			Fill.BackgroundColor3, Fill.BackgroundTransparency = Color, 0
			Put(Fill, Left, BoxTop, Right - Left, BoxBottom - BoxTop)
			for _, Segment in Box do
				Segment.BackgroundColor3 = Color
			end
			if Corners then
				local Length = math.floor(math.min(Right - Left, BoxBottom - BoxTop) * 0.25)
				Put(Box[1], Left, BoxTop, Length, 1)
				Put(Box[2], Left, BoxTop, 1, Length)
				Put(Box[3], Right - Length, BoxTop, Length, 1)
				Put(Box[4], Right, BoxTop, 1, Length)
				Put(Box[5], Left, BoxBottom, Length, 1)
				Put(Box[6], Left, BoxBottom - Length, 1, Length)
				Put(Box[7], Right - Length, BoxBottom, Length + 1, 1)
				Put(Box[8], Right, BoxBottom - Length, 1, Length)
			else
				Put(Box[1], Left, BoxTop, Right - Left, 1)
				Put(Box[2], Left, BoxBottom, Right - Left + 1, 1)
				Put(Box[3], Left, BoxTop, 1, BoxBottom - BoxTop)
				Put(Box[4], Right, BoxTop, 1, BoxBottom - BoxTop)
			end
			for Index, Segment in Box do
				local At, Size = Segment.Position, Segment.Size
				Halo[Index].BackgroundColor3 = Color
				Put(Halo[Index], At.X.Offset - 2, At.Y.Offset - 2, Size.X.Offset + 4, Size.Y.Offset + 4)
			end
			Part(Parts.Box, true, Left, BoxTop, Right, BoxTop)
			Part(Parts.Box, true, Left, BoxBottom, Right, BoxBottom)
			Part(Parts.Box, true, Left, BoxTop, Left, BoxBottom)
			Part(Parts.Box, true, Right, BoxTop, Right, BoxBottom)
		end

		-- skeleton
		Shown = On(Parts.Skeleton)
		for _, Bone in Bones do
			Bone.Frame.Visible = Shown
			Bone.Under.Visible = Shown and Outline
			if Shown then
				local From, To = Shape.Points[Bone.From], Shape.Points[Bone.To]
				local Ax, Ay, Bx, By = From[1], From[2], To[1], To[2]
				Bone.Frame.BackgroundColor3 = ColorOf(Parts.Skeleton)
				Join(Bone.Frame, Ax, Ay, Bx, By)
				Join(Bone.Under, Ax, Ay, Bx, By)
				Bone.Under.Size = Bone.Under.Size + Offset(0, 2)
				Part(Parts.Skeleton, true, Ax, Ay, Bx, By)
			end
		end

		-- head dot and view direction
		Shown = On(Parts.HeadDot)
		HeadDot.Visible = Shown
		if Shown then
			HeadRing.Color = ColorOf(Parts.HeadDot, true)
			local Radius = Shape.HeadRadius
			Put(HeadDot, HeadX - Radius, HeadY - Radius, Radius * 2, Radius * 2)
			Part(Parts.HeadDot, true, HeadX - Radius, HeadY, HeadX + Radius, HeadY)
		end
		Shown = On(Parts.Look)
		Look.Visible = Shown
		if Shown then
			Look.BackgroundColor3 = ColorOf(Parts.Look, true)
			Join(Look, HeadX, HeadY, HeadX + 36, HeadY + 8)
			Part(Parts.Look, true, HeadX, HeadY, HeadX + 36, HeadY + 8)
		end

		Shown = On(Parts.Arrow)
		Arrow.Visible = Shown
		if Shown then
			Arrow.TextColor3 = ColorOf(Parts.Arrow, not Aiming)
			Part(Parts.Arrow, true, 8, Height / 2, 20, Height / 2)
		end

		-- text
		local Size = ({ Small = 11, Medium = 12, Large = 14 })[Parts.TextSize and Parts.TextSize.Value or "Medium"]
			or 12
		local FontName = Parts.Font and Parts.Font.Value or "Plex"
		-- the closest built in Roblox fonts to the drawing fonts
		local Family = if FontName == "UI"
			then "SourceSansPro"
			elseif FontName == "System" then "Arial"
			else "Inconsolata"
		local Face = Font.new(`rbxasset://fonts/families/{Family}.json`)
		local function Style(Inst, Text, Color, TextSize)
			Inst.FontFace = Face
			Inst.TextSize = TextSize
			Inst.Text = Text
			Inst.TextColor3 = Color
			Inst.TextStrokeColor3 = Color3.new(0, 0, 0)
			Inst.TextStrokeTransparency = Outline and 0.2 or 1
		end

		-- health
		local HealthShown = Info["Health Bar"] == true
		local HealthSide = Layout.Health
		local Upright = HealthSide == "Left" or HealthSide == "Right"
		for _, Inst in { HealthBack, HealthFill, HealthText, Texts.Health } do
			Inst.Visible = HealthShown
		end
		local Clear = { Top = 0, Bottom = 0, Left = 0, Right = 0 }
		if HealthShown then
			Style(HealthText, "65", Color3.new(1, 1, 1), Size - 1)
			local Tall, Wide = BoxBottom - BoxTop, Right - Left
			HealthText.TextXAlignment = Enum.TextXAlignment.Center
			if Upright then
				Clear[HealthSide] = 25
				local X = if HealthSide == "Left" then Left - 7 else Right + 3
				Put(HealthBack, X, BoxTop - 1, 4, Tall + 2)
				local Filled = Round(Tall * 0.65)
				Put(HealthFill, X + 1, BoxBottom - Filled, 2, Filled)
				HealthColors.Rotation = -90
				Put(HealthText, if HealthSide == "Left" then X - 17 else X + 5, BoxBottom - Filled - Size / 2, 16, Size)
				Put(Texts.Health, if HealthSide == "Left" then X - 18 else X - 4, BoxTop - 1, 26, Tall + 2)
			else
				Clear[HealthSide] = 7
				local Y = if HealthSide == "Top" then BoxTop - 7 else BoxBottom + 3
				Put(HealthBack, Left - 1, Y, Wide + 2, 4)
				Put(HealthFill, Left, Y + 1, Round(Wide * 0.65), 2)
				HealthColors.Rotation = 0
				Put(HealthText, Right + 3, Y - Size / 2 + 2, 16, Size)
				Put(Texts.Health, Left - 1, Y - 4, Wide + 2, 12)
			end
		end

		-- Words = { Name, Item, Flags } shows these in place of the example player's
		local Say = Options.Words or {}
		local Words = {
			Name = {
				On(Parts.Name),
				Say.Name or "PlayerName",
				On(Parts.Name) and ColorOf(Parts.Name, true) or nil,
				Size,
			},
			Distance = { Info.Distance == true, "128 studs", Color3.new(1, 1, 1), Size },
			Item = {
				Info["Held Item"] == true or Info.Attachments == true,
				Say.Item or (Info.Attachments and "M4A1 [ACOG]" or "M4A1"),
				Color3.fromRGB(210, 210, 210),
				Size,
			},
			Flags = { On(Parts.Flags) or Aiming, "", Color3.new(1, 1, 1), Size - 2 },
		}
		local FlagLines = {}
		if Aiming then
			table.insert(FlagLines, "AIMING")
		end
		if On(Parts.Flags) and Say.Flags then
			table.insert(FlagLines, Say.Flags)
		elseif On(Parts.Flags) then
			table.insert(FlagLines, "RELOAD")
			table.insert(FlagLines, "AIM")
			table.insert(FlagLines, "CROUCH")
			table.insert(FlagLines, "LIGHT")
			table.insert(FlagLines, "INVENTORY")
		end
		Words.Flags[2] = table.concat(FlagLines, "\n")
		if Aiming and not On(Parts.Flags) then
			Words.Flags[3] = Parts.Warning.Color.Value
		end

		-- each side is filled from the box outwards in the same order the game draws it
		local Columns = { Top = {}, Bottom = {}, Left = {}, Right = {} }
		for _, Key in Order do
			local Word = Words[Key]
			local Inst = Texts[Key]
			Inst.Visible = Word[1] == true
			if Word[1] then
				local Count, Longest = 0, 0
				for Line in string.gmatch(Word[2], "[^\n]+") do
					Count += 1
					Longest = math.max(Longest, #Line)
				end
				Style(Inst, Word[2], Word[3], Word[4])
				table.insert(
					Columns[Layout[Key]],
					{ Inst = Inst, W = math.ceil(Longest * Word[4] * 0.65) + 6, H = Count * Word[4] }
				)
			end
		end

		for Side, Column in Columns do
			local Total = 0
			for _, Entry in Column do
				Total += Entry.H
			end
			local Y = if Side == "Top"
				then BoxTop - 3 - Clear.Top - Total
				elseif Side == "Bottom" then BoxBottom + 2 + Clear.Bottom
				else BoxTop - 2
			for _, Entry in Column do
				local X, Align = Cx - Entry.W / 2, Enum.TextXAlignment.Center
				if Side == "Left" then
					X, Align = Left - 4 - Clear.Left - Entry.W, Enum.TextXAlignment.Right
				elseif Side == "Right" then
					X, Align = Right + 4 + Clear.Right, Enum.TextXAlignment.Left
				end
				Entry.Inst.TextXAlignment = Align
				Entry.Inst.TextYAlignment = Enum.TextYAlignment.Top
				-- a little taller than the text, as lines that don't fit a label are not drawn
				Put(Entry.Inst, X, Y, Entry.W, Entry.H + 4)
				Y += Entry.H
			end
		end

		if Object.OnDraw then
			Fire(Object.OnDraw)
		end
	end

	function Object:Set(Value, Silent)
		local Layout = table.clone(Defaults)
		if type(Value) == "table" then
			for Key, Side in Value do
				if Defaults[Key] and Sides[Side] then
					Layout[Key] = Side
				end
			end
		end
		Object.Value = Layout
		if Value == nil then
			Object:SetView(0, 0, 1)
		end
		Dirty = true
		if not Silent then
			Changed(Object, Layout)
		end
	end

	-- where the body is looked at from: degrees round, degrees up or down, and how close
	function Object:SetView(Yaw, Pitch, Zoom)
		Object.Yaw, Object.Pitch, Object.Zoom = Yaw % 360, math.clamp(Pitch, -60, 60), math.clamp(Zoom, 0.5, 3)
		Shape = nil
		Dirty = true
	end

	function Object:SetAs(Mode)
		Object.As = Mode
		Dirty = true
	end

	-- the part a click landed nearest to, within a few pixels
	local function PartAt(X, Y)
		local Best, Nearest = nil, 6
		for _, Segment in Segments do
			local Which, Ax, Ay, Bx, By = table.unpack(Segment)
			local Dx, Dy = Bx - Ax, By - Ay
			local Along = math.clamp(((X - Ax) * Dx + (Y - Ay) * Dy) / math.max(Dx * Dx + Dy * Dy, 1), 0, 1)
			local Distance = math.sqrt((X - Ax - Dx * Along) ^ 2 + (Y - Ay - Dy * Along) ^ 2)
			if Distance < Nearest then
				Best, Nearest = Which, Distance
			end
		end
		return Best
	end

	local function OpenColor(Which)
		if Which and Which.Color then
			Menu:OpenPicker(Canvas, Which.Color)
		end
	end

	-- a press that moves turns the body, one that does not is a click on whatever line is there
	Hit.InputBegan:Connect(function(Input)
		if not IsClick(Input) then
			return
		end
		local Start, Moved = MousePos(), false
		local Yaw, Pitch = Object.Yaw, Object.Pitch
		BeginDrag(function(Point)
			Moved = Moved or (Point - Start).Magnitude > 4
			if Moved then
				Object:SetView(Yaw + (Point.X - Start.X) * 0.8, Pitch - (Point.Y - Start.Y) * 0.5, Object.Zoom)
			end
		end, function()
			if not Moved then
				local Point = Start - Canvas.AbsolutePosition
				OpenColor(PartAt(Point.X, Point.Y))
			end
		end)
	end)

	-- the wheel over the picture zooms it instead of scrolling the page
	Menu:_OnWheel(Item, function(Point, Direction)
		if not Item.Visible or self.Collapsed == true or self.Tab ~= Menu.CurrentTab then
			return false
		end
		if not Inside(Canvas, Point) or not Inside(self.Column.Scroll, Point) then
			return false
		end
		Object:SetView(Object.Yaw, Object.Pitch, Object.Zoom * (if Direction > 0 then 1.15 else 1 / 1.15))
		return true
	end)

	for Key, Inst in Texts do
		Inst.InputBegan:Connect(function(Input)
			if not IsClick(Input) then
				return
			end
			local Start, Moved = MousePos(), false
			local function SideAt(Point)
				local X = Point.X - Canvas.AbsolutePosition.X - (Shape.Left + Shape.Right) / 2
				local Y = Point.Y - Canvas.AbsolutePosition.Y - (Shape.Top + Shape.Bottom) / 2
				X, Y = X / ((Shape.Right - Shape.Left) / 2), Y / ((Shape.Bottom - Shape.Top) / 2)
				if math.abs(X) > math.abs(Y) then
					return X < 0 and "Left" or "Right"
				end
				return Y < 0 and "Top" or "Bottom"
			end
			BeginDrag(function(Point)
				Moved = Moved or (Point - Start).Magnitude > 4
				if not Moved then
					return
				end
				local Side = SideAt(Point)
				if not Held or Held[Key] ~= Side then
					Held = table.clone(Object.Value)
					Held[Key] = Side
					Dirty = true
				end
			end, function()
				if Held then
					local Layout = Held
					Held = nil
					Object:Set(Layout)
				elseif not Moved and Key == "Name" then
					OpenColor(Parts.Name)
				end
			end)
		end)
	end

	-- redrawn only when something it shows has changed, and only while it can be seen
	local Last, Wait, Since = "", 0, math.huge
	local Watched = {}
	for _, Key in
		{
			"Enabled",
			"Box",
			"BoxStyle",
			"BoxFill",
			"Name",
			"Info",
			"Skeleton",
			"HeadDot",
			"Look",
			"Snapline",
			"Arrow",
			"Flags",
			"Warning",
			"Visible",
			"SquadColor",
			"Font",
			"TextSize",
			"Outline",
			"Glow",
		}
	do
		if Parts[Key] then
			table.insert(Watched, Parts[Key])
		end
	end
	local function Signature()
		local Out = { tostring(TrackWidth(Menu, Item)) }
		for _, Element in Watched do
			local Value = Element.Value
			if type(Value) == "table" then
				for _, Option in Element.Options do
					table.insert(Out, Value[Option] and "1" or "0")
				end
			else
				table.insert(Out, tostring(Value))
			end
			if Element.Color then
				table.insert(Out, tostring(Element.Color.Value))
			end
		end
		return table.concat(Out, ",")
	end
	local function Update(Delta)
		Wait -= Delta
		Since += Delta
		if not Dirty and Wait > 0 then
			return
		end
		Wait = 1 / 20
		if not Menu.Visible or Item.Section.Tab.Page.Parent ~= Menu.Pages then
			-- looked at again as soon as it is back on screen
			Since = math.huge
			return
		end
		if Since >= 1 then
			Since = 0
			RefreshRig()
		end
		local Now = Signature()
		if Dirty or Now ~= Last then
			Dirty, Last = false, Now
			Draw()
		end
	end
	-- it runs before the first frame that shows the tab, so nothing is copied or drawn until then
	Jobs[Update] = true
	Item.Frame.Destroying:Once(function()
		Jobs[Update] = nil
	end)

	Register(self, Object, Options, Item)
	return Object
end

return nil
