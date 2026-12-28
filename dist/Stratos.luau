--!nocheck
--!nolint

--[[
    Stratos
    Modified from Citadelle by wis-hh (https://github.com/wis-hh/citadelle), GNU GPL v3.

    @build       "Debug"
    @version     "v0.0.0"
    @generated   "December 28, 2026 at 12:43 AM CST"

     Bundled with darklua. This file is generated, do not
     edit it by hand. Change the sources and rebuild.
--]]

_P = {
    genDate = "December 28, 2026 at 12:43 AM CST",
    cfg = "Debug",
    vers = "v0.0.0"
}

type Filter__DARKLUA_TYPE_a = (Player: Player?, Character: Model, Part: BasePart) -> boolean

type Options__DARKLUA_TYPE_b = {
	Radius: number?,      -- ignore targets farther than this many studs
	Filters: {Filter__DARKLUA_TYPE_a}?,   -- every filter must accept the aim part
	FOV: number?,         -- ignore aim parts farther than this many pixels from the mouse
	Extra: {Model}?,      -- extra non-player models to consider, like zombies
	Mode: string?,        -- "Mouse", "Player" or "Both", see below
	Score: ((Player?, Model, number, number) -> number)?, -- used instead of Mode: (player, model, mouse, studs), lowest wins
	Parts: {string}?,     -- aim part names to look for, default { "HumanoidRootPart" }
	ClosestPart: boolean?
}
local __DIST __DIST={cache={}, load=function(m)if not __DIST.cache[m]then __DIST.cache[m]={c=__DIST[m]()}end return __DIST.cache[m].c end}do function __DIST.a()-- The warning shown before anything else loads: no menu, no hooks, no features exist yet, so this is built from plain
-- instances instead of the menu library. Colors and font match the menu's Slate theme.

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local Colors = {
	Dim = Color3.new(0, 0, 0),
	Card = Color3.fromRGB(28, 29, 31),
	Outline = Color3.fromRGB(52, 54, 58),
	Text = Color3.fromRGB(236, 237, 240),
	Inactive = Color3.fromRGB(150, 152, 158),
	Element = Color3.fromRGB(35, 36, 39),
	Hovered = Color3.fromRGB(58, 60, 64),
	Danger = Color3.fromRGB(214, 92, 84),
	Accent = Color3.fromRGB(104, 150, 222),
}

local InterFont = "rbxassetid://12187365364" -- the menu's Inter
local Fast = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local Warning = {}

-- Waits until the player's character is in the world for the first time: in AR2 that is after the first spawn, when the
-- game has built its own character object and camera around it.
function Warning.WaitForCharacter()
	local LocalPlayer = Players.LocalPlayer

	while true do
		local Character = LocalPlayer.Character
		local Root = Character and Character:FindFirstChild("HumanoidRootPart")

		if Root and Character:IsDescendantOf(workspace) then
			return Character
		end

		if Character then
			Character:WaitForChild("HumanoidRootPart", 5)
			-- it may have a root already and not be in the world yet, and the wait above then returns at once
			task.wait(0.1)
		else
			LocalPlayer.CharacterAdded:Wait()
		end
	end
end

local function New(Class, Properties, Parent)
	local Object = Instance.new(Class)
	for Key, Value in Properties do
		Object[Key] = Value
	end
	Object.Parent = Parent
	return Object
end

local function Round(Parent, Radius)
	New("UICorner", { CornerRadius = UDim.new(0, Radius) }, Parent)
end

local function Stroke(Parent, Color)
	New("UIStroke", { Color = Color, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, Parent)
end

local function Inter(Weight)
	return Font.new(InterFont, Weight)
end

-- Shows the warning and yields until it is answered. Returns true for Continue, false for Cancel.
-- Options: Title, Text, Confirm, Cancel, Delay (seconds before Continue can be pressed), Accent (the title and Confirm
-- color, red unless given), Code (a line shown in a box below the text, selectable so it can be copied by hand),
-- Remember (adds a "Remember my answer" box; the second value returned says whether it was ticked).
function Warning.Ask(Options)
	local Parent = CoreGui
	if typeof(gethui) == "function" then
		pcall(function()
			Parent = gethui()
		end)
	end

	local Screen = New("ScreenGui", {
		Name = "StratosWarning",
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		DisplayOrder = 10000,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, Parent)

	-- Modal frees the mouse in first person so the buttons can be clicked
	local Dim = New("TextButton", {
		Text = "",
		AutoButtonColor = false,
		Modal = true,
		BackgroundColor3 = Colors.Dim,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
	}, Screen)

	-- a CanvasGroup so the whole card fades in and out as one
	local Card = New("CanvasGroup", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 12),
		Size = UDim2.fromOffset(380, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Colors.Card,
		GroupTransparency = 1,
	}, Screen)
	Round(Card, 6)
	Stroke(Card, Colors.Outline)
	New("UIPadding", {
		PaddingTop = UDim.new(0, 18),
		PaddingBottom = UDim.new(0, 16),
		PaddingLeft = UDim.new(0, 18),
		PaddingRight = UDim.new(0, 18),
	}, Card)
	New("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, Card)

	New("TextLabel", {
		LayoutOrder = 1,
		Text = Options.Title or "Warning",
		FontFace = Inter(Enum.FontWeight.Bold),
		TextSize = 17,
		TextColor3 = Options.Accent or Colors.Danger,
		TextXAlignment = Enum.TextXAlignment.Left,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 20),
	}, Card)

	New("TextLabel", {
		LayoutOrder = 2,
		Text = Options.Text or "",
		FontFace = Inter(Enum.FontWeight.Medium),
		TextSize = 14,
		TextColor3 = Colors.Text,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
	}, Card)

	if Options.Code then
		local Box = New("TextBox", {
			LayoutOrder = 3,
			Text = Options.Code,
			Font = Enum.Font.RobotoMono,
			TextSize = 12,
			TextColor3 = Colors.Text,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextEditable = false,
			ClearTextOnFocus = false,
			MultiLine = true,
			BackgroundColor3 = Colors.Element,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
		}, Card)
		Round(Box, 4)
		Stroke(Box, Colors.Outline)
		New("UIPadding", {
			PaddingTop = UDim.new(0, 7),
			PaddingBottom = UDim.new(0, 7),
			PaddingLeft = UDim.new(0, 8),
			PaddingRight = UDim.new(0, 8),
		}, Box)
	end

	local Remember = false

	if Options.Remember then
		local Line = New("TextButton", {
			LayoutOrder = 4,
			Text = "",
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 18),
		}, Card)
		local Box = New("Frame", {
			Position = UDim2.fromOffset(1, 2),
			Size = UDim2.fromOffset(14, 14),
			BackgroundColor3 = Colors.Element,
		}, Line)
		Round(Box, 3)
		Stroke(Box, Colors.Outline)
		local Fill = New("Frame", {
			Position = UDim2.fromOffset(3, 3),
			Size = UDim2.fromOffset(8, 8),
			BackgroundColor3 = Options.Accent or Colors.Danger,
			BackgroundTransparency = 1,
		}, Box)
		Round(Fill, 2)
		New("TextLabel", {
			Text = "Remember my answer",
			FontFace = Inter(Enum.FontWeight.Medium),
			TextSize = 13,
			TextColor3 = Colors.Inactive,
			TextXAlignment = Enum.TextXAlignment.Left,
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(23, 0),
			Size = UDim2.new(1, -23, 1, 0),
		}, Line)

		Line.MouseButton1Click:Connect(function()
			Remember = not Remember
			TweenService:Create(Fill, Fast, { BackgroundTransparency = if Remember then 0 else 1 }):Play()
		end)
	end

	local Row = New("Frame", {
		LayoutOrder = 5,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 32),
	}, Card)
	New("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		Padding = UDim.new(0, 8),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, Row)

	local function Button(Text, Order, Background, Border)
		local Object = New("TextButton", {
			LayoutOrder = Order,
			Text = Text,
			FontFace = Inter(Enum.FontWeight.SemiBold),
			TextSize = 14,
			TextColor3 = Colors.Text,
			AutoButtonColor = false,
			BackgroundColor3 = Background,
			Size = UDim2.fromOffset(110, 32),
		}, Row)
		Round(Object, 4)
		Stroke(Object, Border)
		return Object
	end

	local Cancel = Button(Options.Cancel or "Cancel", 1, Colors.Element, Colors.Outline)
	local Confirm = Button(Options.Confirm or "Continue", 2, Options.Accent or Colors.Danger, Options.Accent or Colors.Danger)

	for _, Object in { Cancel, Confirm } do
		local Base = Object.BackgroundColor3
		Object.MouseEnter:Connect(function()
			TweenService:Create(Object, Fast, { BackgroundColor3 = Base:Lerp(Colors.Hovered, 0.35) }):Play()
		end)
		Object.MouseLeave:Connect(function()
			TweenService:Create(Object, Fast, { BackgroundColor3 = Base }):Play()
		end)
	end

	TweenService:Create(Dim, Fast, { BackgroundTransparency = 0.45 }):Play()
	TweenService:Create(Card, TweenInfo.new(0.2, Enum.EasingStyle.Quad), { GroupTransparency = 0, Position = UDim2.fromScale(0.5, 0.5) }):Play()

	-- Continue waits a few seconds so the warning is read, counting down on the button
	local Answer = nil
	local Delay = Options.Delay or 0
	local Label = Confirm.Text

	task.spawn(function()
		for Left = Delay, 1, -1 do
			if Answer ~= nil then
				return
			end
			Confirm.Text = `{Label} ({Left})`
			Confirm.BackgroundTransparency = 0.5
			task.wait(1)
		end
		Confirm.Text = Label
		Confirm.BackgroundTransparency = 0
		Delay = 0
	end)

	local Done = Instance.new("BindableEvent")

	Confirm.MouseButton1Click:Connect(function()
		if Delay > 0 or Answer ~= nil then
			return
		end
		Answer = true
		Done:Fire()
	end)
	Cancel.MouseButton1Click:Connect(function()
		if Answer ~= nil then
			return
		end
		Answer = false
		Done:Fire()
	end)

	if Answer == nil then
		Done.Event:Wait()
	end
	Done:Destroy()

	TweenService:Create(Dim, Fast, { BackgroundTransparency = 1 }):Play()
	local Out = TweenService:Create(Card, Fast, { GroupTransparency = 1 })
	Out:Play()
	Out.Completed:Wait()
	Screen:Destroy()

	return Answer, Remember
end

return Warning
end function __DIST.b()--[[
	What this executor can do, found out once when the script starts by trying each thing on functions and objects of
	our own. A function that exists but does not work counts as missing.

	Menu elements name what they need (Needs = "Hooks", or { "Hooks", "Upvalues" }) and are not shown without it (see
	Libraries/Interface.luau), and the code behind them leaves alone what it cannot do.
]]


local function Try(Test): boolean
	local Ok, Result = pcall(Test)
	return Ok and Result == true
end

local Support = {}

-- replacing a function of the game, and putting it back
Support.Hooks = Try(function()
	local function Target()
		return 1
	end

	local Original = hookfunction(Target, function()
		return 2
	end)

	-- through pcall, so the compiler cannot put the function's body here in place of the call
	local _, Hooked = pcall(Target)

	if typeof(restorefunction) == "function" then
		restorefunction(Target)
	else
		hookfunction(Target, Original)
	end

	return Hooked == 2 and type(Original) == "function"
end)

-- reading and writing what a function of the game holds on to
Support.Upvalues = Try(function()
	local Held = { 1 }
	local function Read()
		return Held[1]
	end

	if debug.getupvalue(Read, 1) ~= Held or debug.getupvalues(Read)[1] ~= Held or type(debug.getinfo(Read)) ~= "table" then
		return false
	end

	debug.setupvalue(Read, 1, { 2 })

	local _, Value = pcall(Read)
	return Value == 2
end)

-- writing to the game's frozen tables
Support.Readonly = Try(function()
	local Table = table.freeze({})
	setreadonly(Table, false)
	Table[1] = true
	return Table[1] == true
end)

-- the game's loaded modules
Support.Modules = Try(function()
	return type(getloadedmodules) == "function"
end)

Support.Immediate = Try(function()
	return type(DrawingImmediate.GetPaint) == "function"
end)

Support.Drawing = Try(function()
	Drawing.new("Line"):Remove()
	return true
end)

-- anything drawn through Core/Immediate.luau: without immediate drawing it is done with kept drawing objects
Support.Draws = Support.Immediate or Support.Drawing

Support.Files = Try(function()
	return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
		and type(isfolder) == "function" and type(makefolder) == "function"
end)

-- pictures of our own (the logo and the tracer textures)
Support.Assets = Support.Files and Try(function()
	return type(getcustomasset) == "function"
end)

-- debug.getupvalues, or nothing where the executor has none: looking for something in it then just finds nothing
function Support.GetUpvalues(Function)
	return if Support.Upvalues then debug.getupvalues(Function) else {}
end

return Support
end function __DIST.c()--!nocheck
--[[
	Blossom UI Library (single file)

	local Blossom = loadstring(readfile("Blossom.luau"))()      -- executor
	local Blossom = require(path.to.Blossom)                    -- Studio

	local Window = Blossom.new({ Title = "Blossom", Script = "blossom.lua", Build = "operation one" })
	Window:Category("Combat")
	local Rage = Window:Tab({ Name = "Rage", Icon = "target" })
	local Main = Rage:Section({ Name = "Main", Icon = "robot", Side = 1 })
	Main:Toggle({ Name = "Enabled", Default = true, Keybind = Enum.KeyCode.C, Callback = print })

	Elements: Toggle, Slider, RangeSlider, Number, Dropdown, Colorpicker, Keybind, Button,
	          Textbox, Label, Divider, Listbox.
	Toggle and Label also accept Keybind = and Color = for inline controls.
	Every toggle can have a key: right-click its row. The chip shows once a key is set (NoBind = true
	leaves a toggle without one). Binding a key that is already in use asks first.
	Instant (on by default, also a toggle on the settings page) opens and closes things without a
	fade and drags them without smoothing, which is much lighter on a big menu.
	Warning = true (or a string) marks an element as risky: a badge by its name, the reason on hover,
	and on a toggle an amber switch while it is on. The first one turned on also says so once.
	Every element returns an object with .Value and :Set(value, silent).

	Options for Blossom.new: Title, Script, Build, Theme, MenuKey, Font (a font family string),
	Logo (a built-in icon name, "rbxassetid://123" or 123), TintLogo (colour an image logo with the accent),
	Size and MinSize (Vector2), Resizable (default true). Window:SetSize(width, height) resizes from code.
]]


local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local INTER = "rbxassetid://12187365364"
local Vec2, Dim2 = Vector2.new, UDim2.new
local Offset = UDim2.fromOffset
local RGB = Color3.fromRGB
local floor, round = math.floor, math.round
local FULL = 99

-- Spacing rule: Pad around every surface, Gap between stacked items. Sizes are even so centring stays on whole pixels.
local Metrics = {
	Pad = 10, Gap = 6, SectionGap = 10,
	Radius = 2, SmallRadius = 1, CardRadius = 2, PillRadius = 2, PopupRadius = 3, FloatRadius = 3, WindowRadius = 2,
	WindowW = 660, WindowH = 500, MinWindowW = 560, MinWindowH = 380, SidebarW = 160, ContentX = 161, ColumnW = 234,
	TabW = 140, TabH = 28, TabPitch = 32, CategoryToTab = 25, TabToCategory = 25, FirstCategory = 56, SearchH = 28,
	Row = 16, HeaderH = 24, HeaderDescH = 40,
	DividerH = 9, SliderH = 33, DropdownH = 47, InputH = 26, ButtonH = 28, ListRowH = 24,
	ToggleW = 28, ToggleH = 16, ToggleKnob = 10, Knob = 11, PickerKnob = 8, TrackH = 9, TrackY = 24, TrackInset = 5,
	ChipH = 16, ValueChipH = 17, Swatch = 14, ChipGap = 2,
}

local Themes = {
	["Rust Belt"] = {
		Background = RGB(27, 25, 23), Tab = RGB(34, 31, 28), Outline = RGB(68, 58, 48), Inline = RGB(43, 38, 33),
		Text = RGB(234, 226, 212), InactiveText = RGB(138, 126, 110), Accent = RGB(214, 108, 48), Element = RGB(48, 42, 36),
		Gradient = RGB(196, 172, 140), Shadow = RGB(0, 0, 0), HoveredElement = RGB(66, 57, 47),
	},
	["Quarantine"] = {
		Background = RGB(18, 22, 18), Tab = RGB(24, 29, 23), Outline = RGB(52, 64, 46), Inline = RGB(31, 38, 29),
		Text = RGB(222, 234, 208), InactiveText = RGB(112, 130, 100), Accent = RGB(186, 214, 56), Element = RGB(36, 45, 33),
		Gradient = RGB(160, 188, 130), Shadow = RGB(0, 0, 0), HoveredElement = RGB(50, 62, 44),
	},
	["Dead of Night"] = {
		Background = RGB(13, 15, 20), Tab = RGB(18, 21, 28), Outline = RGB(40, 46, 62), Inline = RGB(25, 29, 39),
		Text = RGB(220, 226, 240), InactiveText = RGB(104, 114, 138), Accent = RGB(196, 58, 66), Element = RGB(30, 35, 47),
		Gradient = RGB(128, 140, 176), Shadow = RGB(0, 0, 0), HoveredElement = RGB(44, 51, 68),
	},
	Blossom = {
		Background = RGB(42, 44, 52), Tab = RGB(48, 50, 58), Outline = RGB(65, 68, 80), Inline = RGB(56, 58, 68),
		Text = RGB(232, 234, 245), InactiveText = RGB(126, 130, 148), Accent = RGB(113, 159, 226), Element = RGB(54, 57, 68),
		Gradient = RGB(172, 187, 209), Shadow = RGB(0, 0, 0), HoveredElement = RGB(72, 77, 90),
	},
	Afterglow = {
		Background = RGB(34, 28, 25), Tab = RGB(30, 23, 20), Outline = RGB(60, 46, 38), Inline = RGB(42, 33, 29),
		Text = RGB(240, 232, 226), InactiveText = RGB(140, 122, 110), Accent = RGB(255, 145, 60), Element = RGB(49, 34, 27),
		Gradient = RGB(172, 167, 163), Shadow = RGB(0, 0, 0), HoveredElement = RGB(70, 51, 42),
	},
	Frostbite = {
		Background = RGB(22, 30, 38), Tab = RGB(16, 25, 32), Outline = RGB(42, 58, 72), Inline = RGB(27, 38, 47),
		Text = RGB(228, 240, 248), InactiveText = RGB(114, 136, 152), Accent = RGB(86, 219, 255), Element = RGB(28, 39, 52),
		Gradient = RGB(164, 172, 178), Shadow = RGB(0, 0, 0), HoveredElement = RGB(44, 60, 74),
	},
	Volt = {
		Background = RGB(24, 24, 20), Tab = RGB(18, 18, 14), Outline = RGB(54, 54, 40), Inline = RGB(32, 32, 26),
		Text = RGB(242, 242, 226), InactiveText = RGB(134, 134, 112), Accent = RGB(255, 250, 76), Element = RGB(32, 32, 26),
		Gradient = RGB(170, 170, 158), Shadow = RGB(0, 0, 0), HoveredElement = RGB(58, 58, 44),
	},
	Obsidian = {
		Background = RGB(16, 16, 18), Tab = RGB(12, 11, 14), Outline = RGB(44, 42, 52), Inline = RGB(24, 24, 29),
		Text = RGB(234, 232, 244), InactiveText = RGB(118, 114, 134), Accent = RGB(159, 109, 255), Element = RGB(24, 23, 31),
		Gradient = RGB(166, 164, 175), Shadow = RGB(0, 0, 0), HoveredElement = RGB(236, 240, 248),
	},
	["Sakura Drift"] = {
		Background = RGB(38, 28, 34), Tab = RGB(32, 23, 29), Outline = RGB(70, 50, 62), Inline = RGB(48, 35, 43),
		Text = RGB(248, 234, 242), InactiveText = RGB(150, 122, 138), Accent = RGB(255, 155, 205), Element = RGB(44, 46, 48),
		Gradient = RGB(176, 166, 172), Shadow = RGB(0, 0, 0), HoveredElement = RGB(77, 53, 67),
	},
	["Neon Mirage"] = {
		Background = RGB(22, 16, 34), Tab = RGB(17, 12, 28), Outline = RGB(54, 40, 82), Inline = RGB(32, 23, 48),
		Text = RGB(238, 232, 252), InactiveText = RGB(128, 114, 160), Accent = RGB(255, 86, 255), Element = RGB(30, 21, 46),
		Gradient = RGB(144, 163, 182), Shadow = RGB(0, 0, 0), HoveredElement = RGB(56, 39, 84),
	},
	["Copper Dust"] = {
		Background = RGB(39, 30, 25), Tab = RGB(34, 25, 20), Outline = RGB(72, 54, 42), Inline = RGB(49, 36, 28),
		Text = RGB(244, 232, 220), InactiveText = RGB(148, 124, 104), Accent = RGB(243, 152, 86), Element = RGB(51, 34, 22),
		Gradient = RGB(173, 164, 155), Shadow = RGB(0, 0, 0), HoveredElement = RGB(77, 56, 42),
	},
	Abyss = {
		Background = RGB(12, 20, 28), Tab = RGB(8, 15, 22), Outline = RGB(30, 48, 62), Inline = RGB(18, 30, 40),
		Text = RGB(222, 236, 246), InactiveText = RGB(100, 128, 148), Accent = RGB(52, 176, 238), Element = RGB(16, 28, 38),
		Gradient = RGB(158, 169, 176), Shadow = RGB(0, 0, 0), HoveredElement = RGB(32, 51, 67),
	},
	Porcelain = {
		Background = RGB(250, 248, 244), Tab = RGB(236, 234, 230), Outline = RGB(214, 212, 208), Inline = RGB(255, 255, 255),
		Text = RGB(44, 46, 54), InactiveText = RGB(140, 142, 150), Accent = RGB(133, 176, 255), Element = RGB(255, 255, 255),
		Gradient = RGB(214, 218, 226), Shadow = RGB(120, 120, 120), HoveredElement = RGB(255, 255, 255),
	},
	Graphite = {
		Background = RGB(32, 30, 30), Tab = RGB(40, 40, 40), Outline = RGB(58, 60, 62), Inline = RGB(42, 45, 46),
		Text = RGB(236, 236, 250), InactiveText = RGB(128, 128, 134), Accent = RGB(105, 159, 237), Element = RGB(44, 46, 46),
		Gradient = RGB(190, 190, 190), Shadow = RGB(0, 0, 0), HoveredElement = RGB(67, 70, 72),
	},
	Evergreen = {
		Background = RGB(22, 32, 27), Tab = RGB(17, 26, 21), Outline = RGB(44, 64, 53), Inline = RGB(29, 42, 35),
		Text = RGB(228, 242, 234), InactiveText = RGB(112, 138, 124), Accent = RGB(92, 214, 142), Element = RGB(28, 41, 34),
		Gradient = RGB(162, 174, 167), Shadow = RGB(0, 0, 0), HoveredElement = RGB(46, 68, 56),
	},
	Crimson = {
		Background = RGB(30, 20, 22), Tab = RGB(24, 15, 17), Outline = RGB(64, 40, 44), Inline = RGB(40, 27, 30),
		Text = RGB(246, 232, 234), InactiveText = RGB(146, 116, 122), Accent = RGB(240, 74, 92), Element = RGB(40, 26, 29),
		Gradient = RGB(174, 162, 164), Shadow = RGB(0, 0, 0), HoveredElement = RGB(70, 44, 49),
	},
	["Lavender Haze"] = {
		Background = RGB(36, 33, 48), Tab = RGB(30, 27, 41), Outline = RGB(64, 58, 84), Inline = RGB(45, 41, 60),
		Text = RGB(240, 236, 252), InactiveText = RGB(138, 130, 164), Accent = RGB(180, 152, 255), Element = RGB(44, 40, 59),
		Gradient = RGB(170, 166, 182), Shadow = RGB(0, 0, 0), HoveredElement = RGB(68, 61, 90),
	},
	Lagoon = {
		Background = RGB(18, 32, 34), Tab = RGB(13, 26, 28), Outline = RGB(36, 64, 66), Inline = RGB(24, 42, 44),
		Text = RGB(224, 244, 242), InactiveText = RGB(104, 140, 140), Accent = RGB(46, 214, 190), Element = RGB(23, 41, 43),
		Gradient = RGB(160, 174, 172), Shadow = RGB(0, 0, 0), HoveredElement = RGB(38, 68, 70),
	},
	Twilight = {
		Background = RGB(24, 26, 44), Tab = RGB(19, 20, 36), Outline = RGB(48, 52, 86), Inline = RGB(32, 34, 58),
		Text = RGB(232, 234, 252), InactiveText = RGB(120, 124, 166), Accent = RGB(122, 140, 255), Element = RGB(31, 33, 56),
		Gradient = RGB(164, 166, 184), Shadow = RGB(0, 0, 0), HoveredElement = RGB(50, 54, 92),
	},
	Honey = {
		Background = RGB(28, 24, 18), Tab = RGB(22, 19, 13), Outline = RGB(60, 51, 36), Inline = RGB(37, 32, 24),
		Text = RGB(246, 240, 226), InactiveText = RGB(146, 134, 110), Accent = RGB(240, 182, 64), Element = RGB(36, 31, 23),
		Gradient = RGB(176, 170, 158), Shadow = RGB(0, 0, 0), HoveredElement = RGB(64, 54, 38),
	},
	Matcha = {
		Background = RGB(32, 34, 26), Tab = RGB(26, 28, 20), Outline = RGB(60, 64, 46), Inline = RGB(41, 44, 33),
		Text = RGB(238, 242, 226), InactiveText = RGB(134, 140, 112), Accent = RGB(172, 212, 98), Element = RGB(40, 43, 32),
		Gradient = RGB(170, 174, 160), Shadow = RGB(0, 0, 0), HoveredElement = RGB(64, 68, 49),
	},
	Slate = {
		Background = RGB(28, 29, 31), Tab = RGB(22, 23, 25), Outline = RGB(52, 54, 58), Inline = RGB(36, 37, 40),
		Text = RGB(236, 237, 240), InactiveText = RGB(128, 130, 136), Accent = RGB(132, 142, 160), Element = RGB(35, 36, 39),
		Gradient = RGB(180, 180, 184), Shadow = RGB(0, 0, 0), HoveredElement = RGB(58, 60, 64),
	},
	Glacier = {
		Background = RGB(240, 244, 248), Tab = RGB(226, 232, 239), Outline = RGB(204, 212, 222), Inline = RGB(250, 252, 255),
		Text = RGB(34, 42, 54), InactiveText = RGB(128, 138, 152), Accent = RGB(62, 138, 232), Element = RGB(250, 252, 255),
		Gradient = RGB(208, 216, 228), Shadow = RGB(110, 120, 135), HoveredElement = RGB(255, 255, 255),
	},
	Sandstone = {
		Background = RGB(246, 240, 230), Tab = RGB(234, 226, 213), Outline = RGB(214, 203, 186), Inline = RGB(252, 248, 241),
		Text = RGB(58, 46, 36), InactiveText = RGB(148, 132, 116), Accent = RGB(212, 120, 62), Element = RGB(252, 248, 241),
		Gradient = RGB(222, 212, 198), Shadow = RGB(130, 115, 100), HoveredElement = RGB(255, 252, 246),
	},
}
local ThemeOrder = {
	"Rust Belt", "Quarantine", "Dead of Night",
	"Blossom", "Afterglow", "Frostbite", "Volt", "Obsidian", "Sakura Drift", "Neon Mirage", "Copper Dust", "Abyss", "Porcelain", "Graphite",
	"Evergreen", "Crimson", "Lavender Haze", "Lagoon", "Twilight", "Honey", "Matcha", "Slate", "Glacier", "Sandstone",
}
local ThemeKeys = {
	{ "Background", "Background" }, { "Tab", "Tab" }, { "Outline", "Outline" }, { "Inline", "Inline" },
	{ "Text", "Text" }, { "Inactive Text", "InactiveText" }, { "Accent", "Accent" }, { "Element", "Element" },
	{ "Gradient", "Gradient" }, { "Shadow", "Shadow" }, { "Hovered Element", "HoveredElement" },
}
local Casings = { "Normal", "Lower Case", "Upper Case", "Bold Case" }
local Fonts = {
	Inter = INTER,
	["Builder Sans"] = "rbxasset://fonts/families/BuilderSans.json",
	Roboto = "rbxasset://fonts/families/Roboto.json",
	Montserrat = "rbxasset://fonts/families/Montserrat.json",
	["Source Sans Pro"] = "rbxasset://fonts/families/SourceSansPro.json",
	Ubuntu = "rbxasset://fonts/families/Ubuntu.json",
	Nunito = "rbxasset://fonts/families/Nunito.json",
	Arimo = "rbxasset://fonts/families/Arimo.json",
}
local FontOrder = { "Inter", "Builder Sans", "Roboto", "Montserrat", "Source Sans Pro", "Ubuntu", "Nunito", "Arimo" }
local WeightOrder = { "Regular", "Medium", "SemiBold", "Bold" }

local Current = table.clone(Themes.Blossom)
local Casing = "Normal"
local FontFamily = INTER
local BodyWeight = Enum.FontWeight.SemiBold

-------------------------------------------------------------------------------
-- Animator: one render-step loop driving springs. Retargeting keeps velocity,
-- so interrupted motion stays continuous, and it costs far less than TweenService.
-------------------------------------------------------------------------------

local Presets = {
	Fast = { W = 42, Z = 1 },      -- hover and colour feedback
	Knob = { W = 44, Z = 0.86 },   -- toggles and slider knobs
	Follow = { W = 34, Z = 1 },    -- things attached to the pointer
	Smooth = { W = 26, Z = 1 },    -- layout and popups
	Soft = { W = 19, Z = 1 },      -- page transitions, theme morphs
	Settle = { W = 24, Z = 0.8 },  -- small overshoot for reflow
}

local Active, Tracks, Jobs = {}, {}, {}
local EPS = { number = 0.0015, Color3 = 0.003, UDim2 = 0.4, Vector2 = 0.4 }

local function encode(v)
	local kind = typeof(v)
	if kind == "number" then return { v } end
	if kind == "Color3" then return { v.R, v.G, v.B } end
	if kind == "UDim2" then return { v.X.Scale, v.X.Offset, v.Y.Scale, v.Y.Offset } end
	if kind == "Vector2" then return { v.X, v.Y } end
	error("cannot animate " .. kind)
end

local function decode(kind, x)
	if kind == "number" then return x[1] end
	if kind == "Color3" then return Color3.new(math.clamp(x[1], 0, 1), math.clamp(x[2], 0, 1), math.clamp(x[3], 0, 1)) end
	if kind == "UDim2" then return Dim2(x[1], round(x[2]), x[3], round(x[4])) end
	return Vec2(round(x[1]), round(x[2]))
end

local function untrack(entry)
	entry.Dead = true
	local map = Tracks[entry.Target]
	if map and map[entry.Prop] == entry then
		map[entry.Prop] = nil
		if next(map) == nil then Tracks[entry.Target] = nil end
	end
end

local function animate(target, prop, goal, preset, opts)
	local map = Tracks[target]
	local entry = map and map[prop]
	if not entry then
		local now = target[prop]
		if now == goal and not opts then return end -- already there and still: loading a config asks this of every slider
		if not map then map = {}; Tracks[target] = map end
		local from = encode(now)
		local vel = {}
		for i = 1, #from do vel[i] = 0 end
		entry = { Target = target, Prop = prop, Kind = typeof(goal), X = from, V = vel }
		map[prop] = entry
		table.insert(Active, entry)
	end
	entry.G, entry.Goal = encode(goal), goal
	entry.P = Presets[preset or "Smooth"]
	entry.Done = opts and opts.Done or nil
	entry.Step = opts and opts.Step or nil
end

local function snap(target, prop, value)
	local map = Tracks[target]
	local entry = map and map[prop]
	if entry then untrack(entry) end
	target[prop] = value
end

local function place(target, prop, value, animated, preset)
	if animated then animate(target, prop, value, preset) else snap(target, prop, value) end
end

-- Spring step coefficients for one preset and frame time, written into the preset's own array.
-- They depend only on dt, so they're reused across entries and across frames with the same dt.
local function coefficients(preset, dt)
	local c = preset.C
	if c and preset.Dt == dt then return c end
	if not c then
		c = {}
		preset.C = c
	end
	preset.Dt = dt
	local w, z = preset.W, preset.Z
	if z >= 1 then
		local k = math.exp(-w * dt)
		c[1], c[2], c[3], c[4] = k * (1 + w * dt), k * dt, -k * w * w * dt, k * (1 - w * dt)
	else
		local wd = w * math.sqrt(1 - z * z)
		local k, co, si = math.exp(-z * w * dt), math.cos(wd * dt), math.sin(wd * dt)
		c[1], c[2], c[3], c[4] = k * (co + z * w * si / wd), k * si / wd, -k * w * w * si / wd, k * (co - z * w * si / wd)
	end
	return c
end

local function stepAnimator(dt)
	dt = math.min(dt, 1 / 20)
	local i = 1
	while i <= #Active do
		local e = Active[i]
		if e.Dead then
			Active[i] = Active[#Active]
			Active[#Active] = nil
		else
			local c = coefficients(e.P, dt)
			local x, v, g = e.X, e.V, e.G
			local eps, settled = EPS[e.Kind], true
			local velEps = eps * e.P.W
			for n = 1, #x do
				local d = x[n] - g[n]
				local nv = c[3] * d + c[4] * v[n]
				local nd = c[1] * d + c[2] * v[n]
				x[n], v[n] = g[n] + nd, nv
				local channelEps = (e.Kind == "UDim2" and n % 2 == 1) and 0.0005 or eps
				if math.abs(nd) > channelEps or math.abs(nv) > velEps then settled = false end
			end
			if settled then
				e.Target[e.Prop] = e.Goal
				if e.Step then e.Step(e.Goal) end
				local done = e.Done
				untrack(e)
				Active[i] = Active[#Active]
				Active[#Active] = nil
				if done then task.spawn(done) end
			else
				local value = decode(e.Kind, x)
				if value ~= e.Last then
					e.Last = value
					e.Target[e.Prop] = value
					if e.Step then e.Step(value) end
				end
				i += 1
			end
		end
	end
end

local FrameConnection
local sweepHover
local LoopTime, LoopFrames = 0, 0 -- time spent in the frame loop, read by Blossom.Stats
-- Frame times split by what the user is doing, so a drop can be pinned on Blossom's dragging or on
-- something else that runs while the left button is held. Each entry: { frame time, Blossom time, frames }.
local FrameSplit = { Idle = { 0, 0, 0 }, Held = { 0, 0, 0 }, Drag = { 0, 0, 0 } }
-- How many drags are running (window, section, slider, picker...). Read with Window:IsDragging().
local DragDepth = 0
-- No fades and no smoothing while dragging. Set with Window:SetInstant.
local Instant = true
local StatsWanted = false -- set by the first Blossom.Stats call
local JobBuffer = {}
local function ensureLoop()
	if FrameConnection then return end
	FrameConnection = RunService.RenderStepped:Connect(function(dt)
		local started = os.clock()
		stepAnimator(dt)
		-- Adding a key to a table while iterating it is undefined, and jobs often start other jobs
		-- (a drag that opens something, a callback that notifies). New jobs start next frame.
		table.clear(JobBuffer)
		for job in Jobs do table.insert(JobBuffer, job) end
		for _, job in JobBuffer do
			if Jobs[job] then job(dt) end
		end
		sweepHover()
		local spent = os.clock() - started
		LoopTime += spent
		LoopFrames += 1
		-- the split is only kept while Blossom.Stats is being read: it costs a protected call into the engine per frame
		if StatsWanted then
			local bucket = FrameSplit.Idle
			if DragDepth > 0 then
				bucket = FrameSplit.Drag
			elseif select(2, pcall(UserInputService.IsMouseButtonPressed, UserInputService, Enum.UserInputType.MouseButton1)) == true then
				bucket = FrameSplit.Held
			end
			bucket[1] += dt
			bucket[2] += spent
			bucket[3] += 1
		end
	end)
end

-------------------------------------------------------------------------------
-- Theme, casing and font registries
-------------------------------------------------------------------------------

local Bound, ByKey, Dynamic, Cased, NoFade, Watched = {}, {}, {}, {}, {}, {}

local function resolve(source)
	if type(source) == "function" then return source() end
	return Current[source]
end

local function forget(inst)
	local bindings = Bound[inst]
	if bindings then
		for prop, source in bindings do
			if type(source) == "string" then
				local set = ByKey[source]
				if set then set[inst] = nil end
			end
		end
	end
	-- Animations on a destroyed object would otherwise keep writing to it until they settle.
	local map = Tracks[inst]
	if map then
		for _, entry in map do entry.Dead = true end
	end
	Bound[inst], Dynamic[inst], Cased[inst], Tracks[inst], NoFade[inst], Watched[inst] = nil, nil, nil, nil, nil, nil
end

-- Every registry entry is dropped when its object is destroyed; one listener per object.
local function watch(inst)
	if Watched[inst] then return end
	Watched[inst] = true
	inst.Destroying:Once(function() forget(inst) end)
end

local function bind(inst, prop, source)
	local bindings = Bound[inst]
	if not bindings then
		bindings = {}
		Bound[inst] = bindings
		watch(inst)
	end
	bindings[prop] = source
	if type(source) == "string" then
		local set = ByKey[source]
		if not set then set = {}; ByKey[source] = set end
		set[inst] = prop
	else
		Dynamic[inst] = true
	end
	inst[prop] = resolve(source)
end

local function refresh(inst, preset)
	local bindings = Bound[inst]
	if not bindings then return end
	local tracks = Tracks[inst]
	for prop, source in bindings do
		local value = resolve(source)
		if not (tracks and tracks[prop]) and inst[prop] == value then
			continue -- already showing it, and nothing is animating it elsewhere
		end
		if preset == false or typeof(value) == "ColorSequence" then
			snap(inst, prop, value)
		else
			animate(inst, prop, value, preset or "Fast")
		end
	end
end

local function applyCase(text)
	if Casing == "Lower Case" then return string.lower(text) end
	if Casing == "Upper Case" or Casing == "Bold Case" then return string.upper(text) end
	return text
end

local function fontOf(weight)
	if Casing == "Bold Case" then weight = Enum.FontWeight.Bold end
	return Font.new(FontFamily, weight or BodyWeight, Enum.FontStyle.Normal)
end

local function setText(inst, text, prop)
	prop = prop or "Text"
	local entry = Cased[inst]
	if not entry then entry = {}; Cased[inst] = entry end
	if entry[prop] == text then return end -- shown already; a change of casing writes every text again itself
	entry[prop] = text
	inst[prop] = applyCase(text)
end

local function applyTextSettings()
	for inst, entry in Cased do
		for prop, raw in entry do
			if prop == "Text" or prop == "PlaceholderText" then inst[prop] = applyCase(raw) end
		end
		inst.FontFace = fontOf(entry.Weight)
	end
end

local TEXT_CLASSES = { TextLabel = true, TextButton = true, TextBox = true }

local function new(class, props, parent)
	local inst = Instance.new(class)
	if inst:IsA("GuiObject") then
		inst.BorderSizePixel = 0
		inst.BackgroundTransparency = 1
	end
	if class == "ScrollingFrame" then
		-- Hidden unless a frame asks for one. A zero-thickness bar can still be drawn as a thin
		-- line while its frame sits inside a fading CanvasGroup.
		inst.ScrollBarThickness = 0
		inst.ScrollBarImageTransparency = 1
	end
	if class == "TextButton" then
		inst.AutoButtonColor = false
		inst.Text = ""
	end
	if TEXT_CLASSES[class] then
		if class ~= "TextButton" then
			Cased[inst] = {}
			watch(inst)
		end
		inst.FontFace = fontOf(nil)
		inst.TextSize = 13
		inst.TextXAlignment = Enum.TextXAlignment.Left
		inst.TextYAlignment = Enum.TextYAlignment.Top
	end
	local bg, fg, radius, border
	if props then
		for key, value in props do
			if key == "Bg" then bg = value
			elseif key == "Fg" then fg = value
			elseif key == "Radius" then radius = value
			elseif key == "Border" then border = value
			elseif key == "Weight" then
				Cased[inst].Weight = value
				inst.FontFace = fontOf(value)
			elseif (key == "Text" and class ~= "TextBox" or key == "PlaceholderText") and TEXT_CLASSES[class] then
				setText(inst, value, key)
			else
				inst[key] = value
			end
		end
	end
	if bg then
		if not (props and props.BackgroundTransparency) then inst.BackgroundTransparency = 0 end
		bind(inst, "BackgroundColor3", bg)
	end
	if fg then bind(inst, "TextColor3", fg) end
	if radius then
		local corner = Instance.new("UICorner")
		corner.CornerRadius = radius >= FULL and UDim.new(0.5, 0) or UDim.new(0, radius)
		corner.Parent = inst
	end
	if border then
		local stroke = Instance.new("UIStroke")
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Thickness = 1
		bind(stroke, "Color", border)
		stroke.Parent = inst
	end
	if parent then inst.Parent = parent end
	return inst
end

-- Top-aligned text at a computed whole-pixel offset. Roblox blurs glyphs that land on half pixels,
-- which is what centred alignment produces when the free space is odd.
local function capOffset(rowH, size)
	local capHeight = round(size * 0.7)
	return math.ceil((rowH - capHeight) / 2 - round(size * 0.16))
end

local function label(parent, o)
	local size, rowH = o.TextSize or 12, o.RowH or Metrics.Row
	local x = o.X or 0
	return new("TextLabel", {
		Fg = o.Fg or "Text", Text = o.Text or "", TextSize = size, Weight = o.Weight, TextTruncate = o.Truncate,
		TextTransparency = o.TextTransparency, ZIndex = o.ZIndex,
		Position = Offset(x, (o.Y or 0) + capOffset(rowH, size)),
		Size = o.W and Offset(o.W, rowH) or Dim2(1, -x - (o.Right or 0), 0, rowH),
	}, parent)
end

-- Centres text inside a fixed width using its measured bounds, floored to a whole pixel.
local function centeredLabel(parent, width, o)
	o.Truncate = Enum.TextTruncate.AtEnd
	local text = label(parent, o)
	local y, rowH = text.Position.Y.Offset, o.RowH or Metrics.Row
	local function fit()
		-- The box keeps the full available width. Sizing a truncating label from its own
		-- bounds shrinks it further each time, because truncated text measures narrower.
		text.Size = Offset(width - 12, rowH)
		text.Position = Offset(floor((width - math.min(math.ceil(text.TextBounds.X), width - 12)) / 2), y)
	end
	text:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	fit()
	return text, function(newWidth)
		width = newWidth
		fit()
	end
end

-- The TextBox whose focus a fade is carrying across a reparent (see newGroupFader).
local Refocusing = nil

-- True when a FocusLost should be ignored: the fade is moving the box (signals fired at once),
-- or focus is already back by the time a deferred FocusLost arrives.
local function stillFocused(box)
	return Refocusing == box or box:IsFocused()
end

local function charsOf(text)
	local out = {}
	for _, code in utf8.codes(text) do table.insert(out, utf8.char(code)) end
	return out
end

local LONG_TEXT = 120 -- bytes, above this a field stops animating its letters

-- A text field whose letters animate: typed ones rise and fade in, deleted ones fade out,
-- and a caret glides to the cursor. The real TextBox sits on top with invisible text to take input.
local function animatedInput(parent, o)
	local size, rowH = o.TextSize or 13, o.RowH
	local textY = capOffset(rowH, size)
	local clip = new("Frame", { Name = "Field", Position = o.Position, Size = o.Size, ClipsDescendants = true }, parent)
	local holder = new("Frame", { Size = Dim2(1, 0, 1, 0) }, clip)
	local selection = new("Frame", { Bg = "Accent", BackgroundTransparency = 1, Position = Offset(0, textY - 2), Size = Offset(0, size + 4), Radius = Metrics.SmallRadius }, holder)
	local placeholder = label(holder, { Fg = "InactiveText", Text = o.Placeholder or "", TextSize = size, RowH = rowH })
	local caret = new("Frame", { Name = "Caret", Bg = "Text", BackgroundTransparency = 1, Position = Offset(0, textY - 1), Size = Offset(1, size + 3), ZIndex = 2 }, holder)
	local box = new("TextBox", {
		Fg = "Text", Text = o.Default or "", TextSize = size, TextTransparency = 1, ClearTextOnFocus = false,
		TextYAlignment = Enum.TextYAlignment.Center, Size = Dim2(1, 0, 1, 0), ZIndex = 3,
	}, clip)
	local input = { Box = box, Clip = clip, Placeholder = placeholder, Glyphs = {}, Labels = {} }
	local glyphs, labels = input.Glyphs, input.Labels
	local scroll, focused, blink = 0, false, 0
	local sync

	-- Each letter is its own label, so the text is laid out as the sum of each letter's own width.
	-- A letter is measured once, by a hidden label that only ever shows that letter. Its TextBounds
	-- is therefore never stale for some other text: if Roblox lays it out late (or the font loads or
	-- changes), its TextBounds signal arrives and the field re-lays itself out. Whitespace is measured
	-- between two letters, because TextBounds leaves out trailing spaces.
	local meters, advances, meterWidths = {}, {}, {}
	-- edges[n] is the width of the first n letters. A prefix that didn't change keeps its width.
	local edges = {}
	local relayoutQueued = false

	local function relayout()
		relayoutQueued = false
		table.clear(advances)
		table.clear(edges)
		sync(false)
	end

	local function meter(text)
		local m = meters[text]
		if not m then
			m = new("TextLabel", { TextSize = size, TextTransparency = 1, Position = Offset(0, rowH + 40), Size = Offset(10, rowH) }, clip)
			-- as is: the drawn letters are not put through the casing either
			m.Text = text
			meters[text] = m
			meterWidths[m] = m.TextBounds.X
			m:GetPropertyChangedSignal("TextBounds"):Connect(function()
				local width = m.TextBounds.X
				if width == meterWidths[m] then return end
				meterWidths[m] = width
				if not relayoutQueued then
					relayoutQueued = true
					task.defer(relayout)
				end
			end)
		end
		return meterWidths[m]
	end

	local function advanceOf(char)
		local width = advances[char]
		if width then return width end
		if string.find(char, "^%s$") then
			width = meter("x" .. char .. "x") - meter("xx")
		else
			width = meter(char)
		end
		width = math.max(width, 0)
		advances[char] = width
		return width
	end

	local function widthOf(count)
		if count <= 0 then return 0 end
		local cached = edges[count]
		if cached then return cached end
		local x = 0
		for index = 1, count do
			x += advanceOf(glyphs[index])
			if not edges[index] then edges[index] = round(x) end
		end
		return edges[count]
	end

	local function cursorIndex()
		local cursor, text = box.CursorPosition, box.Text
		if cursor < 1 then return #glyphs end
		return math.clamp(utf8.len(text, 1, math.min(cursor - 1, #text)) or #glyphs, 0, #glyphs)
	end

	local function refreshCaret()
		if #box.Text > LONG_TEXT then
			snap(caret, "BackgroundTransparency", 1)
			return
		end
		local x, total, room = widthOf(cursorIndex()), widthOf(#glyphs), clip.AbsoluteSize.X
		-- Scroll only when the text is wider than the field, keeping the caret in view.
		if room > 0 then
			if total <= room - 2 then
				scroll = 0
			elseif x - scroll > room - 2 then
				scroll = x - room + 2
			elseif x < scroll then
				scroll = x
			end
		end
		animate(holder, "Position", Offset(-scroll, 0), "Smooth")
		animate(caret, "Position", Offset(x, textY - 1), "Follow")
		blink = 0
		if focused then snap(caret, "BackgroundTransparency", 0) end
		local start, cursor = box.SelectionStart, box.CursorPosition
		if focused and start ~= -1 and cursor ~= -1 and start ~= cursor then
			local text = box.Text
			local a = utf8.len(text, 1, math.min(math.min(start, cursor) - 1, #text)) or 0
			local b = utf8.len(text, 1, math.min(math.max(start, cursor) - 1, #text)) or 0
			local x1, x2 = widthOf(a), widthOf(b)
			selection.Position, selection.Size = Offset(x1, textY - 2), Offset(x2 - x1, size + 4)
			animate(selection, "BackgroundTransparency", 0.7, "Fast")
		else
			animate(selection, "BackgroundTransparency", 1, "Fast")
		end
	end

	-- A label and two animations per letter cost too much for a pasted config, so long text is shown by the box itself
	local plain = false

	local function setPlain(on)
		if plain == on then return end
		plain = on
		box.TextTransparency = on and 0 or 1
		if on then
			for _, glyph in labels do glyph:Destroy() end
			table.clear(labels)
			table.clear(glyphs)
			table.clear(edges)
			snap(placeholder, "TextTransparency", 1)
			snap(caret, "BackgroundTransparency", 1)
			snap(selection, "BackgroundTransparency", 1)
		end
	end

	function sync(animated)
		setPlain(#box.Text > LONG_TEXT)
		if plain then return end
		local nextGlyphs = charsOf(box.Text)
		-- Only the changed middle is replaced, so unchanged letters stay put and never flicker.
		local head = 0
		while head < #glyphs and head < #nextGlyphs and glyphs[head + 1] == nextGlyphs[head + 1] do head += 1 end
		local tail = 0
		while tail < #glyphs - head and tail < #nextGlyphs - head and glyphs[#glyphs - tail] == nextGlyphs[#nextGlyphs - tail] do tail += 1 end
		for count in edges do
			if count > head then edges[count] = nil end
		end
		for index = #glyphs - tail, head + 1, -1 do
			local gone = table.remove(labels, index)
			table.remove(glyphs, index)
			if animated then
				animate(gone, "Position", Offset(gone.Position.X.Offset, textY - 3), "Fast")
				animate(gone, "TextTransparency", 1, "Fast", { Done = function() gone:Destroy() end })
			else
				gone:Destroy()
			end
		end
		local fresh = {}
		for index = head + 1, #nextGlyphs - tail do
			local glyph = new("TextLabel", { Fg = "Text", TextSize = size, TextTransparency = animated and 1 or 0, Size = Offset(size, rowH) }, holder)
			glyph.Text = nextGlyphs[index]
			table.insert(labels, index, glyph)
			table.insert(glyphs, index, nextGlyphs[index])
			fresh[glyph] = true
		end
		local x = 0
		for index, glyph in labels do
			local nextX = widthOf(index)
			glyph.Size = Offset(math.max(nextX - x, 1), rowH)
			if fresh[glyph] and animated then
				glyph.Position = Offset(x, textY + 5)
				animate(glyph, "Position", Offset(x, textY), "Settle")
				animate(glyph, "TextTransparency", 0, "Fast")
			else
				place(glyph, "Position", Offset(x, textY), animated and not fresh[glyph], "Smooth")
			end
			x = nextX
		end
		if #glyphs == 0 then
			place(placeholder, "TextTransparency", 0, animated, "Fast")
		else
			snap(placeholder, "TextTransparency", 1)
		end
		refreshCaret()
	end

	-- Types the placeholder out one letter at a time; a newer call cancels an older one.
	function input.TypePlaceholder(text)
		local token = {}
		input.TypeToken = token
		local letters = charsOf(text or o.Placeholder or "")
		setText(placeholder, "")
		-- Driven by the render-step clock like every other animation, so its speed is the same everywhere.
		local elapsed, shown = 0, 0
		local function job(dt)
			if input.TypeToken ~= token then
				Jobs[job] = nil
				return
			end
			elapsed += dt
			local count = math.min(#letters, math.floor(elapsed / 0.018) + 1)
			if count ~= shown then
				shown = count
				setText(placeholder, table.concat(letters, "", 1, count))
			end
			if shown >= #letters then Jobs[job] = nil end
		end
		Jobs[job] = true
	end

	function input.Relayout() sync(false) end

	box:GetPropertyChangedSignal("Text"):Connect(function() sync(true) end)
	box:GetPropertyChangedSignal("CursorPosition"):Connect(refreshCaret)
	box:GetPropertyChangedSignal("SelectionStart"):Connect(refreshCaret)
	local blinkJob = function(dt)
		blink += dt
		local transparency = (plain or blink % 1.06 >= 0.6) and 1 or 0
		if caret.BackgroundTransparency ~= transparency then caret.BackgroundTransparency = transparency end
	end
	box.Focused:Connect(function()
		focused = true
		Jobs[blinkJob] = true
		refreshCaret()
	end)
	box.FocusLost:Connect(function()
		if stillFocused(box) then return end
		focused = false
		Jobs[blinkJob] = nil
		animate(caret, "BackgroundTransparency", 1, "Fast")
		refreshCaret()
	end)
	sync(false)
	return input
end

local function addGradient(inst)
	local gradient = Instance.new("UIGradient")
	gradient.Rotation = 90
	bind(gradient, "Color", function() return ColorSequence.new(Color3.new(1, 1, 1), Current.Gradient) end)
	gradient.Parent = inst
	return gradient
end

-- Native UIShadow styles, fitted to the original: a CSS-like blur (2 sigma) with Spread split across both sides.
local Shadows = {
	Large = { Blur = 10, Spread = 0, Transparency = 0.3 },    -- window and popup windows
	PickerKnob = { Blur = 6, Spread = 6, Transparency = 0.5 }, -- colour picker knobs only
}

-- Every shadow and the object it belongs to, so Window:SetShadows can take them off and put them back.
local ShadowParents = setmetatable({}, { __mode = "k" })

-- UIShadow is still rolling out, so clients without it simply draw no shadow.
local ShadowsAvailable = pcall(function() Instance.new("UIShadow"):Destroy() end)

local function addShadow(inst, style)
	if not ShadowsAvailable then return nil end
	local preset = Shadows[style]
	local shadow = Instance.new("UIShadow")
	shadow.BlurRadius = UDim.new(0, preset.Blur)
	shadow.Spread = Offset(preset.Spread, preset.Spread)
	shadow.Transparency = preset.Transparency
	bind(shadow, "Color", "Shadow")
	shadow.Parent = inst
	ShadowParents[shadow] = inst
	return shadow
end

local function fire(callback, ...)
	if callback then task.spawn(callback, ...) end
end

-- Change listeners (Element:OnChanged). Every value element keeps a list; changed() runs the
-- Callback and each listener with the same arguments, so listeners sit alongside the Callback.
local function currentArgs(object)
	if object.Swatch then return object.Value, object.Alpha end
	if object.Chip ~= nil then return object.Key, object.Mode end
	return object.Value
end

local function dropListener(conn)
	if not conn.Connected then return end
	conn.Connected = false
	local list = conn.List
	local at = list and table.find(list, conn)
	if at then table.remove(list, at) end
end

local function newListener(list, fn, fireNow)
	local conn = { Fn = fn, Connected = true, List = list, FireNow = fireNow == true, Disconnect = dropListener }
	table.insert(list, conn)
	return conn
end

local function addListeners(object)
	object.Listeners = {}
	function object:OnChanged(fn, fireNow)
		local conn = newListener(object.Listeners, fn, fireNow)
		if fireNow then fire(fn, currentArgs(object)) end
		return conn
	end
end

local function changed(object, ...)
	fire(object.Callback, ...)
	-- Cloned: a listener that disconnects itself shouldn't skip the next one. Inner controls that are never
	-- registered (the colour picker's Animations dropdown) have no listeners.
	if not object.Listeners then return end
	for _, conn in table.clone(object.Listeners) do fire(conn.Fn, ...) end
end

-- Hands listeners queued by Window:OnFlag to an element that has just taken their flag.
local function claimFlag(win, flag, object)
	local queued = win.PendingFlags and win.PendingFlags[flag]
	if not queued then return end
	win.PendingFlags[flag] = nil
	for _, conn in queued do
		if conn.Connected then
			conn.List = object.Listeners
			table.insert(object.Listeners, conn)
			if conn.FireNow then fire(conn.Fn, currentArgs(object)) end
		end
	end
end

local function clamp01(n) return math.clamp(n, 0, 1) end

local function isClick(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

-- AbsolutePosition and GetMouseLocation use different origins whenever a top bar inset exists.
-- Offsetting by the ScreenGui's own AbsolutePosition puts the pointer in AbsolutePosition space.
local ScreenRef

local function mousePos()
	local location = UserInputService:GetMouseLocation()
	if ScreenRef then return location + ScreenRef.AbsolutePosition end
	return location
end

local function toLayer(point)
	return ScreenRef and point - ScreenRef.AbsolutePosition or point
end

local function inside(frame, point, margin)
	margin = margin or 0
	local p, s = frame.AbsolutePosition, frame.AbsoluteSize
	return point.X >= p.X - margin and point.X <= p.X + s.X + margin and point.Y >= p.Y - margin and point.Y <= p.Y + s.Y + margin
end

-- Polls once per rendered frame, so dragging costs one update per frame however fast the mouse reports.
local function beginDrag(onMove, onEnd, onFrame)
	DragDepth += 1
	local last
	local function job(dt)
		local point = mousePos()
		if not last or point ~= last then
			last = point
			if onMove then onMove(point) end
		end
		if onFrame then onFrame(point, dt) end
	end
	Jobs[job] = true
	local ended
	ended = UserInputService.InputEnded:Connect(function(input)
		if isClick(input) then
			ended:Disconnect()
			Jobs[job] = nil
			DragDepth = math.max(0, DragDepth - 1)
			local point = mousePos()
			if onMove and point ~= last then onMove(point) end
			if onEnd then onEnd(point) end
		end
	end)
end

-- Roblox skips MouseLeave on fast movement and fires MouseEnter for covered objects, so hover
-- is confirmed against the pointer every frame instead of trusting those events alone.
local Focus
local HoverSet = {}

local function isShown(inst)
	local node = inst
	while node and node:IsA("GuiObject") do
		if not node.Visible then return false end
		node = node.Parent
	end
	return true
end

local function covered(inst, point)
	local win = Focus
	if not win then return false end
	local dropdown = win.OpenDropdown
	if dropdown then
		if inst:IsDescendantOf(dropdown.Panel) then return false end
		if inside(dropdown.Panel, point) then return true end
	end
	local popup = win.ActivePopup
	if popup and inside(popup.Frame, point) then
		if not inst:IsDescendantOf(popup.Frame) then return true end
	else
		local shown = win.ShownPanel
		if shown and inside(shown.Frame, point) and not inst:IsDescendantOf(shown.Frame) then return true end
	end
	if win.Search and win.Search.Open and not inst:IsDescendantOf(win.Search.Overlay) then return true end
	return false
end

local function hoverable(inst, onEnter, onLeave)
	local entered = false
	local function leave()
		if not entered then return end
		entered = false
		HoverSet[inst] = nil
		onLeave()
	end
	inst.MouseEnter:Connect(function()
		if entered or covered(inst, mousePos()) then return end
		entered = true
		HoverSet[inst] = leave
		onEnter()
	end)
	inst.MouseLeave:Connect(leave)
	inst.Destroying:Once(function() HoverSet[inst] = nil end)
end

function sweepHover()
	if next(HoverSet) == nil then return end
	local point = mousePos()
	for inst, leave in HoverSet do
		if not inside(inst, point) or not isShown(inst) or covered(inst, point) then leave() end
	end
end

-------------------------------------------------------------------------------
-- Fader: one animated alpha drives every transparency beneath a root
-------------------------------------------------------------------------------

local Fader = {}
Fader.__index = Fader

local function newFader(root)
	return setmetatable({ Root = root, Alpha = 1, Entries = nil }, Fader)
end

local function captureFade(root)
	local entries = {}
	local function add(inst, prop)
		-- A value that's still animating would be restored stale when the fade ends.
		if NoFade[inst] or (Tracks[inst] and Tracks[inst][prop]) then return end
		local base = inst[prop]
		if base < 1 then table.insert(entries, { inst, prop, base }) end
	end
	local function visit(inst)
		if inst:IsA("GuiObject") then
			if inst ~= root and not inst.Visible then return end
			add(inst, "BackgroundTransparency")
			if TEXT_CLASSES[inst.ClassName] then add(inst, "TextTransparency") end
			if inst:IsA("ImageLabel") or inst:IsA("ViewportFrame") then add(inst, "ImageTransparency") end
		elseif inst:IsA("UIStroke") or inst.ClassName == "UIShadow" then
			add(inst, "Transparency")
		end
		for _, child in inst:GetChildren() do visit(child) end
	end
	visit(root)
	return entries
end

function Fader:_apply(alpha)
	local entries = self.Entries
	if not entries then return end
	for _, e in entries do
		e[1][e[2] ] = 1 - (1 - e[3]) * alpha
	end
end

-- Instant mode: where a fade ends up, with no frames in between.
function Fader:_Jump(Visible, OnDone)
	local Map = Tracks[self]
	if Map and Map.Alpha then untrack(Map.Alpha) end
	if self.Entries then
		self:_apply(1)
		self.Entries = nil
	end
	self.Alpha = Visible and 1 or 0
	self.Root.Visible = Visible
	if OnDone then task.defer(OnDone) end
end

function Fader:Show(onDone, preset)
	if Instant then return self:_Jump(true, onDone) end
	if not self.Entries then
		self.Entries = captureFade(self.Root)
		self.Alpha = 0
		self:_apply(0)
	end
	self.Root.Visible = true
	animate(self, "Alpha", 1, preset or "Smooth", {
		Step = function(value) self:_apply(value) end,
		Done = function()
			self.Entries = nil
			if onDone then onDone() end
		end,
	})
end

function Fader:Hide(onDone, preset)
	if Instant then return self:_Jump(false, onDone) end
	if not self.Entries then
		self.Entries = captureFade(self.Root)
		self.Alpha = 1
	end
	animate(self, "Alpha", 0, preset or "Fast", {
		Step = function(value) self:_apply(value) end,
		Done = function()
			self.Root.Visible = false
			self:_apply(1)
			self.Entries = nil
			if onDone then onDone() end
		end,
	})
end

-- Fades a whole subtree as one image. Fading objects one by one lets the background show through
-- wherever they overlap or meet, which draws bright seams mid-fade. The content moves into a
-- CanvasGroup only for the length of the fade and back out afterwards, so text stays sharp at rest.
local function newGroupFader(host, content, margin)
	local group = new("CanvasGroup", {
		Name = "FadeGroup", BackgroundTransparency = 1, GroupTransparency = 1, Visible = false,
		Position = Offset(-margin, -margin), Size = Dim2(1, margin * 2, 1, margin * 2),
	}, host)
	local fader = { Group = group, Content = content, Host = host }
	local restPosition, restSize = content.Position, content.Size

	-- Roblox drops TextBox focus when an ancestor is reparented, which would end typing in the
	-- search box the moment its fade-in finished. Focus, caret and selection are put back.
	local function move(parent)
		local box = UserInputService:GetFocusedTextBox()
		if not (box and box:IsDescendantOf(content)) then
			content.Parent = parent
			return
		end
		local cursor, selection = box.CursorPosition, box.SelectionStart
		Refocusing = box
		content.Parent = parent
		if not box:IsFocused() then
			box:CaptureFocus()
			box.CursorPosition, box.SelectionStart = cursor, selection
		end
		Refocusing = nil
	end

	local function enter()
		if content.Parent ~= group then
			-- The group is larger than the host by the shadow margin on every side.
			content.Position = Offset(margin, margin)
			content.Size = Dim2(1, -margin * 2, 1, -margin * 2)
			move(group)
		end
		group.Visible = true
	end

	local fading = false

	local function leave()
		if fading then return end
		if content.Parent ~= host then move(host) end
		content.Position, content.Size = restPosition, restSize
		group.Visible = false
	end

	-- Instant mode never moves the content into the group: reparenting a big menu is the slow part.
	local function Jump(Visible, OnDone)
		local Map = Tracks[group]
		if Map and Map.GroupTransparency then untrack(Map.GroupTransparency) end
		fading = false
		leave()
		group.GroupTransparency = 1
		host.Visible = Visible
		if OnDone then task.defer(OnDone) end
	end

	function fader:Show(onDone, preset)
		if Instant then return Jump(true, onDone) end
		host.Visible = true
		enter()
		fading = true
		animate(group, "GroupTransparency", 0, preset or "Smooth", {
			Done = function()
				fading = false
				leave()
				if onDone then onDone() end
			end,
		})
	end

	function fader:Hide(onDone, preset)
		if Instant then return Jump(false, onDone) end
		enter()
		fading = true
		animate(group, "GroupTransparency", 1, preset or "Fast", {
			Done = function()
				fading = false
				host.Visible = false
				leave()
				if onDone then onDone() end
			end,
		})
	end

	return fader
end

-------------------------------------------------------------------------------
-- Icons: drawn from frames on a 16x16 grid, so no decals have to be uploaded
-- { kind, x, y, w, h, radius, rotation }   kind: f = fill, h = hole, r = ring
-------------------------------------------------------------------------------

local Icons = {
	target = { { "f", 0.5, 0.5, 15, 15, FULL }, { "h", 3, 3, 10, 10, FULL }, { "f", 4.8, 4.8, 6.4, 6.4, FULL } },
	bullet = { { "f", 1, 4, 3, 8, 1 }, { "f", 5, 4, 6, 8, 1 }, { "f", 8.2, 5.2, 5.6, 5.6, 1, 45 } },
	smile = {
		{ "f", 1, 1, 14, 14, FULL }, { "h", 4.4, 5, 2.6, 2.6, FULL }, { "h", 9, 5, 2.6, 2.6, FULL },
		{ "h", 4.6, 9.8, 6.8, 2, FULL },
	},
	globe = {
		{ "f", 1, 1, 14, 14, FULL }, { "h", 3, 3.2, 4.4, 3, FULL, -20 }, { "h", 8.2, 8, 4.6, 3.8, FULL, 20 },
		{ "h", 9.8, 2.8, 2.6, 2, FULL }, { "h", 3.4, 9.6, 2.6, 2.6, FULL },
	},
	bomb = { { "f", 1, 4, 11, 11, FULL }, { "f", 9.2, 2.8, 4, 3, 0.5, 45 }, { "f", 12.8, 0.8, 2.4, 2.4, FULL } },
	file = {
		{ "f", 3, 1, 10, 14, 1.5 }, { "h", 10.6, -0.8, 4.2, 4.2, 0, 45 }, { "h", 5.5, 7.5, 5, 1.1, 0 },
		{ "h", 5.5, 10.3, 5, 1.1, 0 },
	},
	gear = {
		{ "f", 6.5, 0.8, 3, 14.4, 0.6, 0 }, { "f", 6.5, 0.8, 3, 14.4, 0.6, 45 }, { "f", 6.5, 0.8, 3, 14.4, 0.6, 90 },
		{ "f", 6.5, 0.8, 3, 14.4, 0.6, 135 }, { "f", 2.6, 2.6, 10.8, 10.8, FULL }, { "h", 5.6, 5.6, 4.8, 4.8, FULL },
	},
	robot = {
		{ "f", 7.2, 2, 1.6, 3.5, 0 }, { "f", 6.4, 0.5, 3.2, 3.2, FULL }, { "f", 2.2, 5, 11.6, 9.4, 2 },
		{ "f", 0.2, 8, 1.4, 4, 0.5 }, { "f", 14.4, 8, 1.4, 4, 0.5 }, { "h", 4.6, 7.6, 2.5, 2.5, FULL },
		{ "h", 8.9, 7.6, 2.5, 2.5, FULL }, { "h", 5.4, 11.4, 5.2, 1.1, 0 },
	},
	wrench = {
		{ "f", 5.6, 4.2, 3.8, 12.6, 1.4, 45 }, { "f", 8.8, 0.8, 6.6, 6.6, FULL },
		{ "h", 11.4, -1.2, 3.2, 5.8, 0, 45 },
	},
	cube = {
		{ "f", 4, 1.1, 8, 13.8, 0, 0 }, { "f", 4, 1.1, 8, 13.8, 0, 60 }, { "f", 4, 1.1, 8, 13.8, 0, 120 },
		{ "h", 7.5, 8, 1, 6.6, 0, 0 }, { "h", 4.6, 2.6, 1, 6.8, 0, 120 }, { "h", 10.4, 2.6, 1, 6.8, 0, 60 },
	},
	search = { { "r", 2, 2, 9, 9, FULL, 0, 1.7 }, { "f", 9.6, 11.2, 5.6, 2, FULL, 45 } },
	user = { { "f", 5, 1, 6, 6, FULL }, { "f", 2.5, 8.5, 11, 6.5, 3 } },
	key = {
		{ "f", 1, 8.5, 7, 7, FULL }, { "f", 6.2, 5, 9, 2.2, 0.6, -45 }, { "f", 11.2, 4.6, 3.4, 2, 0.4, 45 },
		{ "h", 3.1, 10.6, 2.8, 2.8, FULL },
	},
	grip = { { "f", 5.5, 11.3, 11, 1.5, FULL, -45 }, { "f", 10.2, 12.7, 5.6, 1.5, FULL, -45 } },
	check = { { "f", 2, 8.4, 6.2, 2, FULL, 45 }, { "f", 5.2, 6.8, 10, 2, FULL, -45 } },
	chevron = { { "f", 1.7, 7.2, 7.6, 2, FULL, 45 }, { "f", 6.7, 7.2, 7.6, 2, FULL, -45 } },
	info = { { "f", 0.5, 0.5, 15, 15, FULL }, { "h", 7, 6.8, 2, 5.6, FULL }, { "h", 7, 3.6, 2, 2, FULL } },
	layout = { { "f", 0.5, 1, 15, 4.5, 1 }, { "f", 0.5, 6.5, 7, 8.5, 1 }, { "f", 8.5, 6.5, 7, 8.5, 1 } },
	reset = { { "r", 2.6, 2.6, 10.8, 10.8, FULL, 0, 1.8 }, { "h", 9.5, 0.5, 6, 5.5, 0 }, { "f", 9.2, 1.2, 4.6, 4.6, 0.5, 45 } },
	logo = (function()
		local parts = { { "f", 0.6, 0.6, 14.8, 14.8, FULL } }
		for arm = 0, 2 do
			for step = 0, 3 do
				local degrees = arm * 120 + step * 42
				local angle, radius = math.rad(degrees), 6.3 - step * 1.45
				local cx, cy = 8 + math.cos(angle) * radius, 8 + math.sin(angle) * radius
				table.insert(parts, { "h", cx - 2, cy - 0.6, 4, 1.2, FULL, degrees + 118 })
			end
		end
		table.insert(parts, { "h", 7, 7, 2, 2, FULL })
		return parts
	end)(),
}

local function makeIcon(parent, name, size, color, hole, props)
	props = props or {}
	local root = new("Frame", { Name = "Icon", Size = Offset(size, size), Position = props.Position, AnchorPoint = props.AnchorPoint, ZIndex = props.ZIndex }, parent)
	local icon = { Root = root, Parts = {} }
	if type(name) == "string" and string.match(name, "^rbx%a+://") then
		local image = new("ImageLabel", { Size = Dim2(1, 0, 1, 0), Image = name, ScaleType = Enum.ScaleType.Fit }, root)
		bind(image, "ImageColor3", color)
		table.insert(icon.Parts, image)
	else
		local scale = size / 16
		for _, part in Icons[name] or Icons.cube do
			local kind, x, y, w, h, radius, rotation, thickness = table.unpack(part, 1, 8)
			local frame = new("Frame", {
				Position = UDim2.fromScale(x / 16, y / 16), Size = UDim2.fromScale(w / 16, h / 16),
				Rotation = rotation or 0, Radius = radius and radius > 0 and (radius >= FULL and FULL or math.max(1, round(radius * scale))) or nil,
			}, root)
			if kind == "r" then
				local stroke = new("UIStroke", { Thickness = (thickness or 1.5) * scale }, frame)
				bind(stroke, "Color", color)
				table.insert(icon.Parts, stroke)
			else
				frame.BackgroundTransparency = 0
				bind(frame, "BackgroundColor3", kind == "h" and hole or color)
				table.insert(icon.Parts, frame)
			end
		end
	end
	function icon.Update(preset)
		for _, part in icon.Parts do refresh(part, preset) end
	end
	return icon
end

-- The window logo: a built-in icon name, an image ("rbxassetid://123") or a bare asset id (123).
local WHITE = Color3.new(1, 1, 1)
local function logoSource(logo)
	if type(logo) == "number" or (type(logo) == "string" and string.match(logo, "^%d+$")) then
		return "rbxassetid://" .. logo
	end
	return logo or "logo"
end

local function makeLogo(win, parent, size, position)
	local source = logoSource(win.Logo)
	local isImage = string.match(source, "^rbx%a+://") ~= nil
	if not isImage and not Icons[source] then
		if win.WarnedLogo ~= source then
			win.WarnedLogo = source
			warn(('Blossom: unknown logo "%s", using "logo".'):format(tostring(source)))
		end
		source = "logo"
	end
	-- Built-in icons take the accent colour. Images keep their own colours unless TintLogo is set.
	local color = (isImage and not win.TintLogo) and function() return WHITE end or "Accent"
	return makeIcon(parent, source, size, color, "Background", { Position = position })
end

-- Hover and press colours resolved through the theme, so a theme change can't strand a stale colour.
local function interactive(target, base, hover, press, handle)
	local state = { Hover = false, Press = false }
	local source = handle or target
	bind(target, "BackgroundColor3", function()
		if state.Press and press then return Current[press] end
		if state.Hover then return Current[hover or "HoveredElement"] end
		return Current[base]
	end)
	hoverable(source, function() state.Hover = true; refresh(target) end, function() state.Hover, state.Press = false, false; refresh(target) end)
	if source:IsA("GuiButton") then
		source.MouseButton1Down:Connect(function() state.Press = true; refresh(target) end)
		source.MouseButton1Up:Connect(function() state.Press = false; refresh(target) end)
	end
	return state
end

-------------------------------------------------------------------------------
-- Classes
-------------------------------------------------------------------------------

local Window, Tab, Section, Column = {}, {}, {}, {}
Window.__index, Tab.__index, Section.__index, Column.__index = Window, Tab, Section, Column

local function formatNumber(value, decimals)
	if decimals and decimals > 0 then return string.format("%." .. decimals .. "f", value) end
	return tostring(floor(value + 0.5))
end

local ShortKeyNames = {
	LeftShift = "LS", RightShift = "RS", LeftControl = "LC", RightControl = "RC", LeftAlt = "LA", RightAlt = "RA",
	MouseButton1 = "M1", MouseButton2 = "M2", MouseButton3 = "M3", Return = "Ent", Backspace = "Bk",
	One = "1", Two = "2", Three = "3", Four = "4", Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9", Zero = "0",
}

local function keyName(key)
	if key == nil then return "-" end
	return ShortKeyNames[key.Name] or key.Name
end

local function makeChip(parent, text, anchorRight, outerHeight)
	local height = (outerHeight or Metrics.ChipH) - 2
	local chip = new("Frame", {
		Bg = "Element", Radius = Metrics.Radius, Border = "Outline", Size = Offset(16, height),
		AnchorPoint = anchorRight and Vec2(1, 0) or nil,
	}, parent)
	addGradient(chip)
	local caption = label(chip, { Fg = "InactiveText", Text = text, TextSize = 11, X = 4, RowH = height })
	return chip, caption
end

-- Sizes a chip around its text. Widths given to onFit are outer widths, borders included.
local function fitChip(chip, text, minimum, onFit)
	local height = chip.Size.Y.Offset
	local function apply(bounds)
		local width = math.max((minimum or 2) - 2, bounds + 8)
		chip.Size = Offset(width, height)
		text.Position = Offset(floor((width - bounds) / 2), text.Position.Y.Offset)
		if onFit then onFit(width + 2) end
		return width
	end
	local function fit() apply(math.ceil(text.TextBounds.X)) end
	text:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	fit()
	return apply, fit
end

-- Click a slider amount to type a value; Enter or clicking away commits, anything non-numeric reverts.
local function makeEditable(chip, text, read, write, apply, fit)
	local height = chip.Size.Y.Offset
	local hit = new("TextButton", { Size = Dim2(1, 0, 1, 0), ZIndex = 2 }, chip)
	interactive(chip, "Element", nil, nil, hit)
	local editing = false
	local stroke = chip:FindFirstChildOfClass("UIStroke")
	bind(stroke, "Color", function() return editing and Current.Accent or Current.Outline end)
	local box = new("TextBox", {
		Fg = "Text", TextSize = 11, Visible = false, ZIndex = 3, ClearTextOnFocus = false,
		Position = Offset(4, capOffset(height, 11)), Size = Dim2(1, -8, 0, height),
	}, chip)
	box:GetPropertyChangedSignal("Text"):Connect(function()
		if editing then apply(math.ceil(box.TextBounds.X)) end
	end)
	hit.MouseButton1Click:Connect(function()
		editing = true
		refresh(stroke)
		box.Text = read()
		text.Visible, box.Visible = false, true
		box:CaptureFocus()
		box.CursorPosition = #box.Text + 1
		box.SelectionStart = 1
	end)
	box.FocusLost:Connect(function()
		if not editing or stillFocused(box) then return end
		editing = false
		refresh(stroke)
		local number = tonumber(string.match(box.Text, "%-?%d*%.?%d+") or "")
		box.Visible, text.Visible = false, true
		if number then write(number) end
		fit()
	end)
end

-------------------------------------------------------------------------------
-- Column
-------------------------------------------------------------------------------

function Column:Layout(animated)
	local y = 0
	for _, section in self.Sections do
		section.Y = y
		-- PlacedY: where it was last put without an animation. Every element added lays the whole column out again.
		if not section.Dragging and not section.Dropping and section.PlacedY ~= y then
			section.PlacedY = not animated and y or nil
			place(section.Root, "Position", Offset(0, y), animated, "Settle")
		end
		y += section.TotalH + Metrics.SectionGap
	end
	self.ContentH = math.max(0, y - Metrics.SectionGap)
	self.Scroll.CanvasSize = Offset(0, self.ContentH)
	self:ClampScroll()
end

function Column:ClampScroll()
	-- Uses the window's own height so it's right on the same frame as a resize.
	self.Target = math.clamp(self.Target, 0, math.max(0, self.ContentH - (self.Tab.Window.Height - Metrics.Pad * 2)))
end

function Column:ScrollTo(y)
	self.Target = y
	self:ClampScroll()
	animate(self.Scroll, "CanvasPosition", Vec2(0, self.Target), "Soft")
end

-------------------------------------------------------------------------------
-- Section
-------------------------------------------------------------------------------

function Section:Layout(animated)
	local y, any = Metrics.Pad, false
	for _, item in self.Items do
		if item.Visible then
			item.Y, any = y, true
			if item.PlacedY ~= y then
				item.PlacedY = not animated and y or nil
				place(item.Frame, "Position", Offset(0, y), animated)
			end
			y += item.Height + Metrics.Gap
		end
	end
	if any then y -= Metrics.Gap end
	self.CardH = y + Metrics.Pad
	-- A section whose elements are all hidden (DependsOn) shows just its header, like a folded one,
	-- rather than an empty card. It only does so once it has had elements, so building one is quiet.
	if self.Collapsed or (not any and #self.Items > 0) then
		-- Folded: only the header is left. The card shrinks inside its own clip, then hides.
		self.TotalH = self.HeaderH - 8
		local card = self.Card
		self.PlacedCard = nil
		if animated then
			animate(card, "Size", Dim2(1, -2, 0, 0), "Smooth", { Done = function() if self.TotalH == self.HeaderH - 8 then card.Visible = false end end })
		else
			snap(card, "Size", Dim2(1, -2, 0, 0))
			card.Visible = false
		end
	else
		self.TotalH = self.HeaderH + self.CardH
		self.Card.Visible = true
		if self.PlacedCard ~= self.CardH then
			self.PlacedCard = not animated and self.CardH or nil
			place(self.Card, "Size", Dim2(1, -2, 0, self.CardH - 2), animated)
		end
	end
	if not self.Dragging and self.PlacedH ~= self.TotalH then
		self.PlacedH = not animated and self.TotalH or nil
		place(self.Root, "Size", Dim2(1, 0, 0, self.TotalH), animated)
	end
	if self.Column then self.Column:Layout(animated) end
end

-- Turns the chevron by turning each stroke about the icon's centre, so the result never depends on
-- a parent's Rotation carrying over to its children.
local function turnChevron(icon, degrees)
	local angle = math.rad(degrees)
	local cos, sin = math.cos(angle), math.sin(angle)
	for index, part in icon.Parts do
		local spec = Icons.chevron[index]
		local w, h = spec[4], spec[5]
		local dx, dy = spec[2] + w / 2 - 8, spec[3] + h / 2 - 8
		local cx, cy = 8 + dx * cos - dy * sin, 8 + dx * sin + dy * cos
		part.Position = UDim2.fromScale((cx - w / 2) / 16, (cy - h / 2) / 16)
		part.Rotation = spec[7] + degrees
	end
end

-- Folds or unfolds a section made with Collapsible = true.
function Section:SetCollapsed(collapsed, animated)
	collapsed = collapsed == true
	if collapsed == (self.Collapsed == true) then return end
	self.Collapsed = collapsed
	if self.CollapseFlag then self.CollapseFlag.Value = collapsed end
	if collapsed then self.Window:CloseFloating() end
	local chevron = self.Chevron
	if chevron then
		-- Pointing down when open, right when folded.
		self.ChevronAngle = self.ChevronAngle or 0
		local goal = collapsed and -90 or 0
		if animated == false then
			snap(self, "ChevronAngle", goal)
			turnChevron(chevron, goal)
		else
			animate(self, "ChevronAngle", goal, "Smooth", { Step = function(value) turnChevron(chevron, value) end })
		end
	end
	self:Layout(animated ~= false)
end

function Section:_item(height, kind, name, indexed)
	local frame = new("Frame", { Size = Dim2(1, 0, 0, height) }, self.Body)
	local item = { Frame = frame, Height = height, Kind = kind, Name = name, Section = self, Slots = {}, Visible = true, Y = 0 }
	table.insert(self.Items, item)
	if name and indexed ~= false then table.insert(self.Window.Index, item) end
	self:Layout(false)
	return item
end

local function layoutSlots(item)
	local x = 0
	for _, slot in item.Slots do
		if slot.Hidden then continue end
		x += slot.Gap
		slot.Frame.Position = Dim2(1, -x - 1, 0, floor((Metrics.Row - slot.Height) / 2) + 1)
		x += slot.Width
	end
	if item.Label then item.Label.Size = Dim2(1, -(x + Metrics.Gap + (item.Warned and 17 or 0)), 0, Metrics.Row) end
end

local function addSlot(item, frame, width, height, gap)
	local slot = { Frame = frame, Width = width, Height = height, Gap = #item.Slots == 0 and 0 or gap }
	frame.AnchorPoint = Vec2(1, 0)
	table.insert(item.Slots, slot)
	layoutSlots(item)
	return slot
end

local function attachKeybind(section, item, options)
	local win = section.Window
	local object = {
		Owner = item, Key = options.Key, Mode = options.Mode or "Toggle", Listening = false,
		OnPress = options.OnPress, OnRelease = options.OnRelease, Name = options.Name,
	}
	addListeners(object)
	-- An Auto chip (the one every toggle gets) takes no room until it has a key or is waiting for one, and is not
	-- made until then: few of the toggles ever get a key. Its place among the row's controls is kept from the start.
	local chip, text, FitText
	local slot = { Width = 18, Height = Metrics.ChipH, Gap = #item.Slots == 0 and 0 or Metrics.Gap, Hidden = true }
	table.insert(item.Slots, slot)
	object.Chip = false -- still says that this is a keybind
	local function Build()
		chip, text = makeChip(item.Frame, keyName(object.Key), true)
		slot.Frame, slot.Hidden = chip, false
		local button = new("TextButton", { Size = Dim2(1, 0, 1, 0), ZIndex = 2 }, chip)
		FitText = select(2, fitChip(chip, text, 18, function(width)
			slot.Width = width
			layoutSlots(item)
		end))
		interactive(chip, "Element", nil, nil, button)
		bind(text, "TextColor3", function()
			if object.Listening then return Current.Accent end
			return Current.InactiveText
		end)
		button.MouseButton1Click:Connect(function() win:_Listen(object) end)
		button.MouseButton2Click:Connect(function() win:OpenKeybindMenu(chip, object) end)
		object.Chip, object.Label = chip, text
	end
	local function Fold()
		local Hidden = options.Auto == true and object.Key == nil and not object.Listening
		if not chip then
			if not Hidden then Build() end
		elseif slot.Hidden ~= Hidden then
			slot.Hidden = Hidden
			chip.Visible = not Hidden
			if not Hidden then FitText() end
			layoutSlots(item)
		end
	end
	function object.Refresh()
		Fold()
		if chip then
			setText(text, object.Listening and "..." or keyName(object.Key))
			refresh(text)
		end
		if object.OnKeyChanged then object.OnKeyChanged() end
	end
	function object:Set(key, silent)
		object.Key = key
		object.Refresh()
		-- Keybind listeners hear about key and mode changes with (Key, Mode); the press is OnPress.
		if not silent then changed(object, object.Key, object.Mode) end
	end
	Fold()
	table.insert(win.Binds, object)
	return object
end

local function attachColor(section, item, options)
	local win = section.Window
	local color = {
		Value = options.Default or Color3.new(1, 1, 1), Alpha = options.Alpha or 0, Animation = "None",
		Callback = options.Callback, Flag = options.Flag,
	}
	addListeners(color)
	local swatch = new("TextButton", {
		Size = Offset(Metrics.Swatch - 2, Metrics.Swatch - 2), Radius = Metrics.Radius, BackgroundTransparency = 0,
		BackgroundColor3 = color.Value, Border = "Outline",
	}, item.Frame)
	addSlot(item, swatch, Metrics.Swatch, Metrics.Swatch, Metrics.Gap)
	color.Swatch = swatch
	function color:Set(value, alpha, silent)
		color.Value = value
		if alpha ~= nil then color.Alpha = alpha end
		swatch.BackgroundColor3 = value
		if win.Picker.Target == color and win.ActivePopup == win.Picker and not win.Picker.Dragging then win.Picker.Sync() end
		if not silent then changed(color, value, color.Alpha) end
	end
	swatch.MouseButton1Click:Connect(function() win:OpenPicker(swatch, color) end)
	table.insert(win.Colors, color)
	return color
end

local function addInlineControls(section, item, options, name, auto)
	local keybind, color
	if options.Color then
		color = attachColor(section, item, { Default = options.Color, Alpha = options.ColorAlpha, Callback = options.ColorCallback })
	end
	-- Every toggle (auto) has a keybind; on a Label, Keybind = false gives an empty box for a key the user picks.
	if (auto and not options.NoBind) or (not auto and options.Keybind ~= nil) then
		keybind = attachKeybind(section, item, { Key = options.Keybind or nil, Mode = options.KeybindMode, Name = options.KeybindName or name, Auto = auto })
	end
	return keybind, color
end

-- Every element joins configs automatically under Tab/Section/Name unless NoSave is set.
local function register(section, object, options, item)
	local win = section.Window
	win.FlagOwners[item] = object
	if not object.Listeners then addListeners(object) end
	if options.NoSave then return nil end
	-- Elements in a settings panel save under their owner's flag: "Tab/Section/Glow/Glow Size".
	local prefix = section.FlagPrefix or (section.Tab.Name .. "/" .. section.Name)
	local base = options.Flag or (prefix .. "/" .. tostring(options.Name or item.Kind))
	local flag, count = base, 1
	while win.Flags[flag] do
		count += 1
		flag = base .. "#" .. count
	end
	win.Flags[flag] = object
	object.Flag = flag
	claimFlag(win, flag, object)
	return flag
end

-- Description = "...": a smaller line under the element (toggles, labels, keybinds, colour pickers, sliders, range
-- sliders, numbers, dropdowns and segmented bars). It wraps when it's long and the
-- element grows to fit, measured from its own TextBounds like a paragraph. Not a search result.
local DESC_SIZE, DESC_GAP = 11, 3

-- Wrapped text is measured by an invisible copy that is the same width but far taller. A live client
-- only reports the lines that fit inside a label, so a label sized from its own TextBounds would
-- never grow past the height it started at. The copy's Text is kept in step by setWrapped.
local function wrapMeter(body)
	local meter = new("TextLabel", {
		TextSize = body.TextSize, TextWrapped = true, TextTransparency = 1, Text = "",
		Position = body.Position, Size = Dim2(1, 0, 0, 2000),
	}, body.Parent)
	meter.FontFace = body.FontFace
	NoFade[meter] = true
	local entry = Cased[body]
	setText(meter, entry and entry.Text or body.Text)
	if entry and entry.Weight then Cased[meter].Weight = entry.Weight end
	return meter
end

local function setWrapped(body, meter, text)
	setText(body, text)
	setText(meter, text)
end

local function addDescription(section, item, object, text)
	if text == nil or text == "" then return end
	local rowH = item.Height
	local body = new("TextLabel", {
		Fg = "InactiveText", TextSize = DESC_SIZE, TextWrapped = true, Text = text,
		Position = Offset(0, rowH + DESC_GAP), Size = Dim2(1, 0, 0, DESC_SIZE + 2),
	}, item.Frame)
	local meter = wrapMeter(body)
	local function fit()
		local textH = math.max(math.ceil(meter.TextBounds.Y), DESC_SIZE + 2)
		body.Size = Dim2(1, 0, 0, textH)
		local height = rowH + DESC_GAP + textH
		if height ~= item.Height then
			item.Height = height
			item.Frame.Size = Dim2(1, 0, 0, height)
			section:Layout(false)
		end
	end
	meter:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	-- A narrower column wraps onto more lines.
	table.insert(section.Window.ResizeJobs, fit)
	fit()
	object.Description = body
	function object:SetDescription(value)
		setWrapped(body, meter, value)
		fit()
	end
end


-- Element settings: a cog on an element's row opens a floating panel of its own elements, for
-- options that only matter to that element (a glow's size and style, say). The panel is a section
-- without a header, so everything in it builds, saves, searches and animates as it does in a card.
local PANEL_WIDTH = 220 -- default widest a settings panel gets; Settings({ Width = n }) changes it

local function elementPanel(section, owner, item, name, settings)
	if owner.Panel then return owner.Panel end
	if section.IsPanel then error("Blossom: settings panels can't hold settings panels of their own", 3) end
	local win = section.Window
	local hovering = false
	local panel
	-- Never wider than a column, so it still fits a small window.
	local maxWidth = type(settings) == "table" and settings.Width or PANEL_WIDTH
	local function panelWidth() return floor(math.min(win.ColumnW, maxWidth)) end
	local cog = new("TextButton", { Name = "Settings", Size = Offset(14, 14), ZIndex = 2 }, item.Frame)
	local icon = makeIcon(cog, "gear", 14, function()
		if panel and win.ShownPanel == panel then return Current.Accent end
		return hovering and Current.Text or Current.InactiveText
	end, "Inline", { ZIndex = 2 })
	-- The other controls draw a border 1px outside their box and the gear doesn't fill its own, so
	-- the cog sits 2px closer to look as far from its neighbour as they are from each other.
	addSlot(item, cog, 14, 14, Metrics.Gap - 2)

	-- The wrapper is what fades and moves; the card inside it is sized by Section:Layout.
	local wrapper = new("Frame", { Name = "ElementSettings", Size = Offset(panelWidth(), 10), Visible = false, Active = true }, win.Panels)
	local content = new("Frame", { Size = Dim2(1, 0, 1, 0) }, wrapper)
	-- A button, so nothing beneath the panel can take the click.
	local card = new("TextButton", { Bg = "Background", Position = Offset(1, 1), Size = Dim2(1, -2, 0, 0), Radius = Metrics.PopupRadius, Border = "Outline" }, content)
	addShadow(card, "Large")
	local body = new("Frame", { Position = Offset(Metrics.Pad - 1, -1), Size = Dim2(1, -(Metrics.Pad - 1) * 2, 1, 2) }, card)
	-- Section:Layout sizes a section's Root; here the wrapper follows TotalH instead (see Column below).
	local spare = new("Frame", { Name = "Spare", Visible = false }, wrapper)

	panel = setmetatable({
		Window = win, Tab = section.Tab, Name = section.Name, Root = spare, Card = card, Body = body,
		Items = {}, HeaderH = 0, TotalH = 0, CardH = 0, Y = 0, Dragging = false, Dropping = false,
		Absent = item.Absent, IsPanel = true, Owner = owner, OwnerItem = item, OwnerSection = section, Frame = wrapper, Cog = cog, Slide = 0,
		FlagPrefix = owner.Flag or (section.Tab.Name .. "/" .. section.Name .. "/" .. tostring(name)),
	}, Section)
	panel.Column = { Layout = function() wrapper.Size = Offset(panelWidth(), panel.TotalH) end }
	panel.Fader = newGroupFader(wrapper, content, 16)
	-- Search shows "Tab / Section / Glow" for everything in the panel.
	function panel:_item(...)
		local entry = Section._item(self, ...)
		entry.Group = name
		-- Elements size themselves to the panel, not the column (see trackWidth).
		entry.CellWidth = panelWidth() - Metrics.Pad * 2
		return entry
	end

	-- Hangs below the cog, or above it when there's no room underneath, and moves with it.
	function panel.Follow()
		local p, s = cog.AbsolutePosition, cog.AbsoluteSize
		local viewport, size = win.Screen.AbsoluteSize, wrapper.AbsoluteSize
		local below = toLayer(Vec2(p.X - 8, p.Y + s.Y + Metrics.Pad))
		local y = below.Y
		if y + size.Y > viewport.Y - 8 then
			local above = toLayer(Vec2(p.X, p.Y - Metrics.Pad)).Y - size.Y
			if above >= 8 then y = above end
		end
		local x = math.clamp(floor(below.X), 8, math.max(8, viewport.X - size.X - 8))
		y = math.clamp(floor(y), 8, math.max(8, viewport.Y - size.Y - 8))
		local goal = Offset(x, y + round(panel.Slide))
		if wrapper.Position ~= goal then wrapper.Position = goal end
	end

	-- Shut once its cog scrolls out of the column, is folded away or is hidden.
	function panel.InView()
		if not isShown(cog) then return false end
		local column = section.Column
		local scroll = column and column.Scroll
		if not scroll then return true end
		local y, top = cog.AbsolutePosition.Y, scroll.AbsolutePosition.Y
		return y + cog.AbsoluteSize.Y > top and y < top + scroll.AbsoluteSize.Y
	end

	function panel.Paint() icon.Update("Fast") end

	hoverable(cog, function() hovering = true; panel.Paint() end, function() hovering = false; panel.Paint() end)
	cog.MouseButton1Click:Connect(function()
		if win.ShownPanel == panel then win:CloseSettings() else win:OpenSettings(panel) end
	end)
	-- Runs before the resize jobs of the panel's own elements, which were added after it.
	table.insert(win.ResizeJobs, function()
		wrapper.Size = Offset(panelWidth(), panel.TotalH)
		for _, entry in panel.Items do entry.CellWidth = panelWidth() - Metrics.Pad * 2 end
	end)
	panel:Layout(false)
	owner.Panel = panel
	-- the panel is outside the tab's page, so the tab keeps a list of them for when it is removed
	section.Tab.Panels = section.Tab.Panels or {}
	table.insert(section.Tab.Panels, panel)
	return panel
end

function Section:Toggle(options)
	local win, name, section = self.Window, options.Name, self
	local item = self:_item(Metrics.Row, "Toggle", name)
	local toggle = { Value = options.Default == true, Item = item, Callback = options.Callback }
	local hit = new("TextButton", { Position = Offset(0, -3), Size = Dim2(1, 0, 1, 6) }, item.Frame)
	local hovering = false
	local text = label(item.Frame, {
		Text = name, Truncate = Enum.TextTruncate.AtEnd,
		Fg = function()
			if toggle.Value then return Current.Text end
			return hovering and Current.InactiveText:Lerp(Current.Text, 0.45) or Current.InactiveText
		end,
	})
	item.Label = text
	local track = new("Frame", {
		Bg = function()
			if not toggle.Value then return Current.Element end
			return options.Warning and Color3.fromRGB(236, 170, 72) or Current.Accent
		end,
		Size = Offset(Metrics.ToggleW - 2, Metrics.ToggleH - 2), Radius = FULL, Border = "Outline",
	}, item.Frame)
	addGradient(track)
	local knob = new("Frame", {
		Bg = function() return toggle.Value and Current.Text or Current.InactiveText end,
		Size = Offset(Metrics.ToggleKnob, Metrics.ToggleKnob), Radius = FULL,
	}, track)
	addSlot(item, track, Metrics.ToggleW, Metrics.ToggleH, 0)

	local function render(animated)
		local x = toggle.Value and Metrics.ToggleW - 2 - Metrics.ToggleKnob - 2 or 2
		place(knob, "Position", Offset(x, 2), animated, "Knob")
		local preset = animated and "Fast" or false
		refresh(track, preset); refresh(knob, preset); refresh(text, preset)
	end
	local function syncHotkey()
		if toggle.Keybind then win:SetHotkeyActive(toggle.Keybind, toggle.Value) end
	end

	function toggle:Set(value, silent)
		value = value == true
		if value == toggle.Value then return end
		toggle.Value = value
		render(true)
		syncHotkey()
		-- a warning with words of its own says them; the others share one notice, shown once
		if value and type(options.Warning) == "string" then
			win:Notify({ Text = options.Warning, Icon = "info", Color = Color3.fromRGB(236, 170, 72) })
		elseif value and options.Warning and not win.WarningShown then
			win.WarningShown = true
			win:Notify({ Text = "Amber features can be detected or rubberband you.", Icon = "info", Color = Color3.fromRGB(236, 170, 72) })
		end
		if not silent then changed(toggle, value) end
	end

	hoverable(hit, function()
		hovering = true
		refresh(text)
	end, function()
		hovering = false
		refresh(text)
	end)
	hit.MouseButton1Click:Connect(function() toggle:Set(not toggle.Value) end)

	local hotkeyName = options.KeybindName or (name == "Enabled" and self.Name) or name
	options.KeybindName = hotkeyName
	toggle.Keybind, toggle.Color = addInlineControls(self, item, options, hotkeyName, true)
	if toggle.Keybind then
		toggle.Keybind.OnPress = function()
			if toggle.Keybind.Mode == "Hold" then toggle:Set(true) else toggle:Set(not toggle.Value) end
		end
		toggle.Keybind.OnRelease = function()
			if toggle.Keybind.Mode == "Hold" then toggle:Set(false) end
		end
		toggle.Keybind.OnKeyChanged = syncHotkey
	end
	render(false)
	syncHotkey()
	addDescription(self, item, toggle, options.Description)
	local flag = register(self, toggle, options, item)
	if flag and toggle.Keybind then
		win.Flags[flag .. "/Key"] = toggle.Keybind
		claimFlag(win, flag .. "/Key", toggle.Keybind)
	end
	if flag and toggle.Color then
		win.Flags[flag .. "/Color"] = toggle.Color
		claimFlag(win, flag .. "/Color", toggle.Color)
	end
	-- Settings: a cog that opens a panel of extra elements. Settings = function(panel) ... end works too.
	function toggle:Settings(settings) return elementPanel(section, toggle, item, name, settings) end
	if type(options.Settings) == "function" then options.Settings(toggle:Settings()) end
	return toggle
end

function Section:Label(options)
	local name = options.Name or options.Text
	local item = self:_item(Metrics.Row, "Label", name, false)
	local text = label(item.Frame, { Text = name, Truncate = Enum.TextTruncate.AtEnd })
	item.Label = text
	local object = { Item = item, Instance = text }
	function object:Set(value) setText(text, value) end
	object.Keybind, object.Color = addInlineControls(self, item, options, name)
	addDescription(self, item, object, options.Description)
	local section = self
	function object:Settings(settings) return elementPanel(section, object, item, name, settings) end
	if type(options.Settings) == "function" then options.Settings(object:Settings()) end
	return object
end

-- A plain bar, or with text ("Notifications") a heading whose bar runs from the text to the edge.
function Section:Divider(options)
	if type(options) == "string" then options = { Text = options } end
	local caption = options and (options.Text or options.Name)
	if caption == "" then caption = nil end
	local height = caption and Metrics.Row or Metrics.DividerH
	local item = self:_item(height, "Divider", nil, false)
	local barY = floor((height - Metrics.DividerH) / 2)
	local bar = new("Frame", { Bg = "Element", Position = Offset(1, barY + 1), Size = Dim2(1, -2, 0, Metrics.DividerH - 2), Radius = FULL, Border = "Outline" }, item.Frame)
	local object = { Item = item, Bar = bar }
	if caption then
		local text = label(item.Frame, { Text = caption, Fg = "InactiveText", Weight = Enum.FontWeight.SemiBold })
		object.Instance = text
		-- The bar starts a gap after the text, measured from its own bounds so a late layout or a
		-- font change moves it too.
		local function fit()
			local left = math.ceil(text.TextBounds.X) + Metrics.Gap + 2
			text.Size = Offset(left, Metrics.Row)
			bar.Position = Offset(left + 1, barY + 1)
			bar.Size = Dim2(1, -left - 2, 0, Metrics.DividerH - 2)
		end
		text:GetPropertyChangedSignal("TextBounds"):Connect(fit)
		fit()
		function object:Set(value)
			setText(text, value)
			fit()
		end
	end
	return object
end

function Section:Keybind(options)
	local item = self:_item(Metrics.Row, "Keybind", options.Name)
	item.Label = label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd })
	local object = attachKeybind(self, item, { Key = options.Default, Mode = options.Mode, Name = options.Name, OnPress = options.Callback })
	object.Item = item
	addDescription(self, item, object, options.Description)
	register(self, object, options, item)
	return object
end

function Section:Colorpicker(options)
	local item = self:_item(Metrics.Row, "Colorpicker", options.Name, options.Indexed)
	item.Label = label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd })
	local object = attachColor(self, item, options)
	object.Item = item
	addDescription(self, item, object, options.Description)
	register(self, object, options, item)
	return object
end

-- The width an element has to draw in: the column's, or its cell's when it sits in a Row.
local function trackWidth(win, item)
	if item and item.CellWidth then return item.CellWidth - 2 end
	local tab = item and item.Section and item.Section.Tab
	local width = tab and tab.Wide and win.ColumnW * 2 + Metrics.Pad or win.ColumnW
	return width - Metrics.Pad * 2 - 2
end

local function makeTrack(parent)
	local track = new("Frame", {
		Bg = "Element", Position = Offset(1, Metrics.TrackY + 1), Size = Dim2(1, -2, 0, Metrics.TrackH - 2),
		Radius = FULL, Border = "Outline",
	}, parent)
	addGradient(track)
	local fill = new("Frame", { Name = "Fill", Bg = "Accent", Radius = FULL, Size = Dim2(0, 0, 1, 0) }, track)
	addGradient(fill)
	local hit = new("TextButton", { Position = Offset(-4, Metrics.Row), Size = Dim2(1, 8, 0, Metrics.Row + 1), ZIndex = 4 }, parent)
	return track, fill, hit
end

local function makeKnob(track)
	return new("Frame", { Name = "Knob", Bg = "Text", Size = Offset(Metrics.Knob, Metrics.Knob), Radius = FULL, ZIndex = 3 }, track)
end

local function knobPixels(alpha, width)
	return round(Metrics.TrackInset + alpha * (width - Metrics.TrackInset * 2))
end

-- Pixel positions keep the knob centred exactly: the same overhang above and below the track.
local function placeKnob(knob, pixels, animated)
	place(knob, "Position", Offset(pixels - floor(Metrics.Knob / 2), floor((Metrics.TrackH - 2 - Metrics.Knob) / 2)), animated, "Follow")
end

local function alphaAt(track, point)
	local inset = Metrics.TrackInset
	return clamp01((point.X - track.AbsolutePosition.X - inset) / (track.AbsoluteSize.X - inset * 2))
end

function Section:Slider(options)
	local item = self:_item(Metrics.SliderH, "Slider", options.Name)
	local caption = label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd })
	item.Caption = caption -- its width follows the value box, not the inline slots
	local minimum, maximum = options.Min or 0, options.Max or 100
	local decimals, suffix = options.Decimals or 0, options.Suffix or ""
	local slider = { Value = minimum, Item = item, Callback = options.Callback }
	function slider.Display() return formatNumber(slider.Value, decimals) .. suffix end
	local chip, chipText = makeChip(item.Frame, "", true, Metrics.ValueChipH)
	chip.Position = Dim2(1, -1, 0, 0)
	local apply, fit = fitChip(chip, chipText, 24, function(width) caption.Size = Dim2(1, -(width + Metrics.Gap), 0, Metrics.Row) end)
	local track, fill, hit = makeTrack(item.Frame)
	local knob = makeKnob(track)

	local function render(animated)
		local alpha = maximum == minimum and 0 or (slider.Value - minimum) / (maximum - minimum)
		local pixels = knobPixels(alpha, trackWidth(self.Window, item))
		placeKnob(knob, pixels, animated)
		place(fill, "Size", Dim2(0, pixels, 1, 0), animated, "Follow")
	end

	function slider:Set(value, silent, animated)
		local step = 10 ^ -decimals
		value = math.clamp(floor(value / step + 0.5) * step, minimum, maximum)
		local moved = value ~= slider.Value
		slider.Value = value
		setText(chipText, formatNumber(value, decimals) .. suffix)
		render(animated ~= false)
		if moved and not silent then changed(slider, value) end
	end

	makeEditable(chip, chipText, function() return formatNumber(slider.Value, decimals) end, function(number) slider:Set(number) end, apply, fit)

	local function fromMouse(point)
		slider:Set(minimum + (maximum - minimum) * alphaAt(track, point))
	end
	hit.InputBegan:Connect(function(input)
		if not isClick(input) then return end
		fromMouse(mousePos())
		beginDrag(fromMouse)
	end)

	table.insert(self.Window.ResizeJobs, function() render(false) end)
	slider:Set(options.Default or minimum, true, false)
	addDescription(self, item, slider, options.Description)
	register(self, slider, options, item)
	return slider
end

function Section:RangeSlider(options)
	local item = self:_item(Metrics.SliderH, "Range Slider", options.Name)
	local caption = label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd })
	item.Caption = caption -- its width follows the value box, not the inline slots
	local minimum, maximum = options.Min or 0, options.Max or 100
	local decimals, suffix = options.Decimals or 0, options.Suffix or ""
	local default = options.Default or { minimum, maximum }
	local range = { Value = { default[1], default[2] }, Item = item, Callback = options.Callback }
	function range.Display() return formatNumber(range.Value[1], decimals) .. " - " .. formatNumber(range.Value[2], decimals) .. suffix end
	local highChip, highText = makeChip(item.Frame, "", true, Metrics.ValueChipH)
	local lowChip, lowText = makeChip(item.Frame, "", true, Metrics.ValueChipH)
	highChip.Position = Dim2(1, -1, 0, 0)
	local highWidth, lowWidth = 24, 24
	local function layoutChips()
		lowChip.Position = Dim2(1, -(highWidth + Metrics.ChipGap + 1), 0, 0)
		caption.Size = Dim2(1, -(highWidth + lowWidth + Metrics.ChipGap + Metrics.Gap), 0, Metrics.Row)
	end
	local applyHigh, fitHigh = fitChip(highChip, highText, 24, function(width) highWidth = width; layoutChips() end)
	local applyLow, fitLow = fitChip(lowChip, lowText, 24, function(width) lowWidth = width; layoutChips() end)
	local track, fill, hit = makeTrack(item.Frame)
	local lowKnob, highKnob = makeKnob(track), makeKnob(track)

	local function alphaOf(value)
		if maximum == minimum then return 0 end
		return (value - minimum) / (maximum - minimum)
	end

	local function render(animated)
		local width = trackWidth(self.Window, item)
		local low, high = knobPixels(alphaOf(range.Value[1]), width), knobPixels(alphaOf(range.Value[2]), width)
		placeKnob(lowKnob, low, animated)
		placeKnob(highKnob, high, animated)
		place(fill, "Position", Dim2(0, low, 0, 0), animated, "Follow")
		place(fill, "Size", Dim2(0, high - low, 1, 0), animated, "Follow")
	end

	local function snapped(value)
		local step = 10 ^ -decimals
		return math.clamp(floor(value / step + 0.5) * step, minimum, maximum)
	end

	function range:Set(value, silent, animated)
		local first, second = snapped(value[1]), snapped(value[2])
		range.Value = { math.min(first, second), math.max(first, second) }
		setText(lowText, formatNumber(range.Value[1], decimals) .. suffix)
		setText(highText, formatNumber(range.Value[2], decimals) .. suffix)
		render(animated ~= false)
		if not silent then changed(range, range.Value) end
	end


	makeEditable(lowChip, lowText, function() return formatNumber(range.Value[1], decimals) end, function(number)
		range:Set({ math.min(snapped(number), range.Value[2]), range.Value[2] })
	end, applyLow, fitLow)
	makeEditable(highChip, highText, function() return formatNumber(range.Value[2], decimals) end, function(number)
		range:Set({ range.Value[1], math.max(snapped(number), range.Value[1]) })
	end, applyHigh, fitHigh)

	local active = 1
	local function valueAt(point)
		return snapped(minimum + (maximum - minimum) * alphaAt(track, point))
	end
	local function fromMouse(point)
		local value, nextValue = valueAt(point), { range.Value[1], range.Value[2] }
		if active == 1 then
			nextValue[1] = math.min(value, nextValue[2])
		else
			nextValue[2] = math.max(value, nextValue[1])
		end
		-- Every frame of a drag lands here; the callback should only hear about real changes.
		if nextValue[1] == range.Value[1] and nextValue[2] == range.Value[2] then return end
		range:Set(nextValue)
	end
	hit.InputBegan:Connect(function(input)
		if not isClick(input) then return end
		local point = mousePos()
		local value = valueAt(point)
		active = math.abs(value - range.Value[1]) <= math.abs(value - range.Value[2]) and 1 or 2
		fromMouse(point)
		beginDrag(fromMouse)
	end)

	table.insert(self.Window.ResizeJobs, function() render(false) end)
	range:Set(range.Value, true, false)
	addDescription(self, item, range, options.Description)
	register(self, range, options, item)
	return range
end

-- Number: a stepper, [-] value [+]. Holding a button repeats after a delay and speeds up the longer it's
-- held. Click the value to type one; the wheel over the stepper steps too (see Window.WheelTargets).
local HOLD_DELAY, HOLD_SLOW, HOLD_FAST, HOLD_RAMP = 0.4, 0.12, 0.03, 1.6

-- Decimal places a step needs: 1 -> 0, 0.25 -> 2.
local function decimalsOf(step)
	local text = string.format("%.6f", step)
	text = string.gsub(text, "0+$", "")
	local dot = string.find(text, ".", 1, true)
	return dot and #text - dot or 0
end

function Section:Number(options)
	local win = self.Window
	local item = self:_item(Metrics.Row, "Number", options.Name)
	item.Label = label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd })
	local minimum, maximum = options.Min or -math.huge, options.Max or math.huge
	local stepSize = options.Step or 1
	local decimals, suffix = options.Decimals or decimalsOf(stepSize), options.Suffix or ""
	local number = { Value = 0, Item = item, Callback = options.Callback }
	function number.Display() return formatNumber(number.Value, decimals) .. suffix end

	local button = Metrics.ChipH - 2
	local group = new("Frame", { Size = Offset(60, button) }, item.Frame)
	local slot = addSlot(item, group, 60, Metrics.ChipH, Metrics.Gap)
	local minusChip, minusText = makeChip(group, "-")
	local valueChip, valueText = makeChip(group, "")
	local plusChip, plusText = makeChip(group, "+")

	local function layout(valueOuter)
		local valueX = button + 2 + Metrics.ChipGap
		local plusX = valueX + valueOuter + Metrics.ChipGap
		minusChip.Position = Offset(0, 0)
		valueChip.Position = Offset(valueX, 0)
		plusChip.Position = Offset(plusX, 0)
		group.Size = Offset(plusX + button, button)
		slot.Width = plusX + button + 2
		layoutSlots(item)
	end

	local function stepButton(chip, text)
		chip.Size = Offset(button, button)
		local function center()
			text.Position = Offset(floor((button - math.ceil(text.TextBounds.X)) / 2), text.Position.Y.Offset)
		end
		text:GetPropertyChangedSignal("TextBounds"):Connect(center)
		center()
		local hit = new("TextButton", { Size = Dim2(1, 0, 1, 0), ZIndex = 2 }, chip)
		interactive(chip, "Element", nil, nil, hit)
		return hit
	end
	local minusHit, plusHit = stepButton(minusChip, minusText), stepButton(plusChip, plusText)

	local apply, fit = fitChip(valueChip, valueText, 32, layout)

	function number:Set(value, silent)
		value = tonumber(value)
		if not value or value ~= value then return end
		local scale = 10 ^ decimals
		value = math.clamp(floor(value * scale + 0.5) / scale, minimum, maximum)
		local moved = value ~= number.Value
		number.Value = value
		setText(valueText, number.Display())
		if moved and not silent then changed(number, value) end
	end

	local function stepBy(direction)
		number:Set(number.Value + direction * stepSize)
	end

	makeEditable(valueChip, valueText, function() return formatNumber(number.Value, decimals) end, function(typed) number:Set(typed) end, apply, fit)

	-- One step on press, then repeats until the button is released.
	local function press(direction)
		stepBy(direction)
		local held, nextAt = 0, HOLD_DELAY
		beginDrag(nil, nil, function(_, dt)
			held += dt
			while held >= nextAt do
				stepBy(direction)
				nextAt += HOLD_SLOW + (HOLD_FAST - HOLD_SLOW) * clamp01((held - HOLD_DELAY) / HOLD_RAMP)
			end
		end)
	end
	minusHit.InputBegan:Connect(function(input) if isClick(input) then press(-1) end end)
	plusHit.InputBegan:Connect(function(input) if isClick(input) then press(1) end end)

	-- The window offers the wheel to these first, so it steps the number instead of scrolling the column.
	win:_onWheel(item, function(point, direction)
		if not item.Visible or self.Collapsed == true or self.Tab ~= win.CurrentTab or not inside(group, point, 1) then return false end
		stepBy(direction > 0 and 1 or -1)
		return true
	end)

	number:Set(options.Default or 0, true)
	addDescription(self, item, number, options.Description)
	register(self, number, options, item)
	return number
end

-- A dropdown value in any shape people pass: "A", { "A", "B" } or { A = true, B = true }.
local function optionList(value)
	if value == nil then return {} end
	if type(value) ~= "table" then return { value } end
	local list = {}
	for key, item in value do
		if type(key) == "number" then
			table.insert(list, item)
		elseif item == true then
			table.insert(list, key)
		end
	end
	return list
end

-- The option list is its own floating panel above the UI, so opening it never moves the section.
local function buildDropdown(win, parent, options)
	local dropdown = {
		Options = options.Options or {}, Multi = options.Multi == true, Open = false,
		Value = nil, Callback = options.Callback,
	}
	if dropdown.Multi then
		dropdown.Value = {}
		for _, value in optionList(options.Default) do dropdown.Value[value] = true end
	else
		dropdown.Value = optionList(options.Default)[1]
	end

	local input = new("TextButton", {
		Position = Offset(1, (options.Y or 0) + 1), Size = Dim2(1, -2, 0, Metrics.InputH - 2), Radius = Metrics.Radius, BackgroundTransparency = 0,
	}, parent)
	interactive(input, "Element")
	addGradient(input)
	local stroke = new("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1 }, input)
	bind(stroke, "Color", function() return dropdown.Open and Current.Accent or Current.Outline end)
	local value = label(input, { Fg = "InactiveText", TextSize = 13, X = 7, RowH = Metrics.InputH - 2, Right = 28, Truncate = Enum.TextTruncate.AtEnd })
	makeIcon(input, "layout", 14, "InactiveText", "Element", { AnchorPoint = Vec2(1, 0), Position = Dim2(1, -5, 0, 5) })

	local panel = new("TextButton", { Bg = "Background", BackgroundTransparency = 1, Radius = Metrics.Radius, Visible = false, Size = Offset(10, 0) }, win.Dropdowns)
	local panelStroke = new("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1, Transparency = 1 }, panel)
	bind(panelStroke, "Color", "Outline")
	local list = new("ScrollingFrame", { Size = Dim2(1, 0, 1, 0), ScrollBarThickness = 0, CanvasSize = Offset(0, 0) }, panel)
	local rows, panelH, flipped = {}, 0, false
	local stale = false -- the options have changed since the rows were made
	local emptyText = label(panel, { Fg = "InactiveText", Text = options.Empty or "No options", TextSize = 13, X = 9, RowH = Metrics.ListRowH, Right = 8, TextTransparency = 1 })
	dropdown.Reveal = 0

	local function isSelected(option)
		if dropdown.Multi then return dropdown.Value[option] == true end
		return dropdown.Value == option
	end

	local function caption()
		if not dropdown.Multi then return dropdown.Value and tostring(dropdown.Value) or "None" end
		local names = {}
		for _, option in dropdown.Options do
			if dropdown.Value[option] then table.insert(names, tostring(option)) end
		end
		return #names > 0 and table.concat(names, ", ") or "None"
	end

	-- Selection, hover and the panel's reveal are separate numbers combined on every write.
	-- Nothing stores a transparency to restore later, so interrupted animations can't leave stale rows.
	local function applyRow(row)
		local reveal = dropdown.Reveal
		row.Button.BackgroundTransparency = 1 - math.max(row.Sel, row.Hov) * reveal
		row.Bar.BackgroundTransparency = 1 - row.Sel * reveal
		row.Text.TextTransparency = 1 - reveal
	end

	local function applyReveal()
		local reveal = dropdown.Reveal
		panel.BackgroundTransparency = 1 - reveal
		panelStroke.Transparency = 1 - reveal
		emptyText.TextTransparency = 1 - reveal
		for _, row in rows do applyRow(row) end
	end

	local function paint(animated)
		local preset = animated and "Fast" or false
		for _, row in rows do
			local selected = isSelected(row.Option)
			if animated then
				animate(row, "Sel", selected and 1 or 0, "Fast", { Step = function() applyRow(row) end })
			else
				snap(row, "Sel", selected and 1 or 0)
				applyRow(row)
			end
			place(row.Text, "Position", Offset(selected and 17 or 8, row.TextY), animated, "Smooth")
			refresh(row.Text, preset)
			refresh(row.Button, preset)
		end
		setText(value, caption())
	end

	-- The rows of a closed list wait until it is opened: most lists never are, and one that follows the players in the
	-- server changes far more often than it is looked at.
	local function rebuild()
		for _, row in rows do row.Button:Destroy() end
		rows = {}
		local count = #dropdown.Options
		list.CanvasSize = Offset(0, count * Metrics.ListRowH)
		emptyText.Visible = count == 0
		stale = not panel.Visible
		if stale then
			setText(value, caption())
			return
		end
		for index, option in dropdown.Options do
			local row = { Option = option, Sel = 0, Hov = 0, Hovering = false }
			row.Button = new("TextButton", {
				Bg = function() return row.Hovering and Current.Inline or Current.Tab end,
				BackgroundTransparency = 1, Position = Offset(0, (index - 1) * Metrics.ListRowH), Size = Dim2(1, 0, 0, Metrics.ListRowH),
				Radius = (index == 1 or index == count) and Metrics.Radius or nil,
			}, list)
			row.Bar = new("Frame", { Bg = "Accent", BackgroundTransparency = 1, Position = Offset(7, 6), Size = Offset(2, 12) }, row.Button)
			row.Text = label(row.Button, {
				Text = tostring(option), X = 8, TextSize = 13, RowH = Metrics.ListRowH, Right = 18, Truncate = Enum.TextTruncate.AtEnd, TextTransparency = 1,
				Fg = function() return isSelected(option) and Current.Text or Current.InactiveText end,
			})
			row.TextY = row.Text.Position.Y.Offset
			local function step() applyRow(row) end
			hoverable(row.Button, function()
				row.Hovering = true
				refresh(row.Button)
				animate(row, "Hov", 1, "Fast", { Step = step })
			end, function()
				row.Hovering = false
				refresh(row.Button)
				animate(row, "Hov", 0, "Fast", { Step = step })
			end)
			row.Button.MouseButton1Click:Connect(function()
				if dropdown.Multi then
					dropdown.Value[option] = not dropdown.Value[option] or nil
					paint(true)
					changed(dropdown, dropdown.Value)
				else
					dropdown:Set(option)
					dropdown:Toggle(false)
				end
			end)
			table.insert(rows, row)
		end
		paint(false)
	end

	local function measure()
		panelH = math.clamp(#dropdown.Options, 1, options.MaxRows or 10) * Metrics.ListRowH
	end

	-- Called each frame while open, so the panel stays attached while the page scrolls or the window moves.
	local function follow()
		local p, s = input.AbsolutePosition, input.AbsoluteSize
		local screen = win.Screen.AbsolutePosition.Y + win.Screen.AbsoluteSize.Y
		flipped = p.Y + s.Y + 6 + panelH > screen - 8 and p.Y - 6 - panelH > win.Screen.AbsolutePosition.Y + 8
		local goal = toLayer(Vec2(p.X, flipped and p.Y - 6 or p.Y + s.Y + 6))
		panel.AnchorPoint = flipped and Vec2(0, 1) or Vec2(0, 0)
		panel.Position = Offset(goal.X, goal.Y)
	end
	dropdown.Follow = follow

	dropdown.Display = caption

	function dropdown:Toggle(open)
		if open == nil then open = not dropdown.Open end
		if open == dropdown.Open then return end
		dropdown.Open = open
		refresh(stroke)
		local width = input.AbsoluteSize.X
		if open then
			if win.OpenDropdown and win.OpenDropdown ~= dropdown then win.OpenDropdown:Toggle(false) end
			win.OpenDropdown = dropdown
			measure()
			follow()
			panel.Visible = true
			if stale then rebuild() end
			panel.Size = Offset(width, panelH)
			animate(dropdown, "Reveal", 1, "Fast", { Step = applyReveal })
			local selectedIndex = not dropdown.Multi and table.find(dropdown.Options, dropdown.Value)
			local furthest = math.max(0, #dropdown.Options * Metrics.ListRowH - panelH)
			list.CanvasPosition = Vec2(0, selectedIndex and math.clamp(floor((selectedIndex - 1) * Metrics.ListRowH - (panelH - Metrics.ListRowH) / 2), 0, furthest) or 0)
			for index, row in rows do
				local y = (index - 1) * Metrics.ListRowH
				row.Button.Position = Offset(0, y + 6)
				task.delay(math.min(index, 10) * 0.012, function()
					if row.Button.Parent then place(row.Button, "Position", Offset(0, y), dropdown.Open, "Smooth") end
				end)
			end
		else
			if win.OpenDropdown == dropdown then win.OpenDropdown = nil end
			animate(dropdown, "Reveal", 0, "Fast", {
				Step = applyReveal,
				Done = function() panel.Visible = false end,
			})
		end
	end

	function dropdown:Set(newValue, silent)
		if dropdown.Multi then
			dropdown.Value = {}
			for _, option in optionList(newValue) do dropdown.Value[option] = true end
		else
			dropdown.Value = optionList(newValue)[1]
		end
		paint(true)
		if not silent then changed(dropdown, dropdown.Value) end
	end

	function dropdown:SetOptions(newOptions)
		dropdown.Options = newOptions
		rebuild()
		if dropdown.Open then
			measure()
			panel.Size = Offset(input.AbsoluteSize.X, panelH)
		end
	end

	dropdown.Input, dropdown.Panel = input, panel
	-- the list is outside the element's row, so it is taken away with it
	input.Destroying:Once(function()
		forget(dropdown)
		panel:Destroy()
	end)
	input.MouseButton1Click:Connect(function()
		-- The press that closes an open list must not reopen it on release.
		if win.DropdownClosedBy == input and os.clock() - win.DropdownClosedAt < 0.25 then return end
		dropdown:Toggle()
	end)
	rebuild()
	return dropdown
end

function Section:Dropdown(options)
	local item = self:_item(Metrics.DropdownH, "Dropdown", options.Name)
	label(item.Frame, { Text = options.Name, Truncate = Enum.TextTruncate.AtEnd })
	options.Y = Metrics.DropdownH - Metrics.InputH
	local dropdown = buildDropdown(self.Window, item.Frame, options)
	dropdown.Item = item
	addDescription(self, item, dropdown, options.Description)
	register(self, dropdown, options, item)
	return dropdown
end

-- A titled group of pill buttons that wrap onto as many rows as they need. Several can be on at
-- once (Multi, the default) or just one. Each pill is also its own search result.
function Section:Chips(options)
	local win, section, name = self.Window, self, options.Name
	local item = self:_item(Metrics.Row, "Chips", name)
	local multi = options.Multi ~= false
	local stretch = options.Stretch ~= false
	local object = { Item = item, Multi = multi, Options = options.Options or {}, Callback = options.Callback, Pills = {} }
	local pad, pillH, gap = 7, 22, 4
	local top = name and pad + 16 + 5 or pad
	local box = new("Frame", { Bg = "Inline", Position = Offset(1, 1), Size = Dim2(1, -2, 1, -2), Radius = Metrics.Radius, Border = "Outline" }, item.Frame)
	if name then
		label(box, { Text = name, X = pad, Y = pad - 1, RowH = 16, Right = pad, Truncate = Enum.TextTruncate.AtEnd })
	end

	if multi then
		object.Value = {}
		for _, option in optionList(options.Default) do object.Value[option] = true end
	else
		object.Value = optionList(options.Default)[1]
	end

	function object:IsSelected(option)
		if multi then return object.Value[option] == true end
		return object.Value == option
	end

	function object.Display()
		local names = {}
		for _, option in object.Options do
			if object:IsSelected(option) then table.insert(names, tostring(option)) end
		end
		return #names > 0 and table.concat(names, ", ") or "None"
	end

	local function paintPill(pill, preset)
		refresh(pill.Button, preset)
		refresh(pill.Stroke, preset)
		refresh(pill.Text, preset)
	end

	local function paint(animated)
		for _, pill in object.Pills do paintPill(pill, animated and "Fast" or false) end
	end

	-- Pills are sized from their own label's TextBounds. Roblox can lay text out a frame late; the
	-- label's TextBounds signal then arrives and the pills are placed again.
	local layout
	local layoutQueued = false
	local function queueLayout()
		if layoutQueued then return end
		layoutQueued = true
		task.defer(function()
			layoutQueued = false
			if box.Parent then layout(false) end
		end)
	end

	function layout(animated)
		local room = trackWidth(win, item) - pad * 2
		-- Pills wrap onto rows by their natural width. With Stretch (the default) every row is then
		-- widened to fill the group, the spare room shared evenly and each label centred, so rows end
		-- flush instead of ragged and a pill left alone on a row doesn't sit in empty space.
		local rows, current, used = {}, nil, 0
		for _, pill in object.Pills do
			local natural = math.ceil(pill.Text.TextBounds.X) + 14
			pill.Natural = natural
			local width = math.min(natural, room)
			if not current or (used > 0 and used + gap + width > room) then
				current, used = {}, 0
				table.insert(rows, current)
			end
			used += (used > 0 and gap or 0) + width
			table.insert(current, pill)
		end
		local y = top
		for index, list in rows do
			local widths, total = {}, 0
			for i, pill in list do
				widths[i] = math.min(pill.Natural, room)
				total += widths[i]
			end
			local spare = stretch and math.max(0, room - total - gap * (#list - 1)) or 0
			local each, extra = floor(spare / #list), spare % #list
			local x = 0
			for i, pill in list do
				-- Whole pixels: the leftover pixels go to the last pills so the row ends flush.
				local width = widths[i] + each + ((i > #list - extra) and 1 or 0)
				pill.Y = y
				pill.Button.ClipsDescendants = pill.Natural > room
				pill.Button.Size = Offset(width - 2, pillH - 2)
				local textW = pill.Natural - 14
				local textX = pill.Natural > room and 6 or floor((width - 2 - textW) / 2)
				pill.Text.Position = Offset(textX, pill.Text.Position.Y.Offset)
				place(pill.Button, "Position", Offset(pad + x + 1, y + 1), animated, "Smooth")
				x += width + gap
			end
			if index < #rows then y += pillH + gap end
		end
		local inner = #object.Pills > 0 and y + pillH or top - (name and 5 or 0)
		local height = inner + pad + 2
		if height ~= item.Height then
			item.Height = height
			item.Frame.Size = Dim2(1, 0, 0, height)
			section:Layout(animated)
		end
	end

	local function makePill(option)
		local pill = { Option = option, Hover = false, Y = 0 }
		pill.Button = new("TextButton", {
			Bg = function()
				local base = object:IsSelected(option) and Current.Element:Lerp(Current.Accent, 0.14) or Current.Element
				return pill.Hover and base:Lerp(Current.HoveredElement, 0.5) or base
			end,
			Border = function()
				if object:IsSelected(option) then return Current.Accent end
				return pill.Hover and Current.Outline:Lerp(Current.InactiveText, 0.35) or Current.Outline
			end,
			BackgroundTransparency = 0, Radius = Metrics.Radius, Size = Offset(20, pillH - 2), Position = Offset(pad + 1, top + 1),
		}, box)
		pill.Stroke = pill.Button:FindFirstChildOfClass("UIStroke")
		addGradient(pill.Button) -- the same shading as sliders, dropdowns and buttons
		pill.Text = label(pill.Button, {
			-- Not truncated: a truncating label measures its cut-down text, so the pill would shrink
			-- around the ellipsis. A pill wider than the group clips its text instead.
			-- The label is far wider than the pill and never resized with it: a live client can report
			-- TextBounds no wider than the label itself, and a label sized from its own bounds then
			-- stays stuck at whatever width it was first measured at.
			Text = tostring(option), TextSize = 12, X = 6, W = 1000, RowH = pillH - 2,
			Fg = function()
				if object:IsSelected(option) then return Current.Text end
				return pill.Hover and Current.InactiveText:Lerp(Current.Text, 0.45) or Current.InactiveText
			end,
		})
		pill.Text:GetPropertyChangedSignal("TextBounds"):Connect(queueLayout)
		hoverable(pill.Button, function()
			pill.Hover = true
			paintPill(pill, "Fast")
		end, function()
			pill.Hover = false
			paintPill(pill, "Fast")
		end)
		pill.Button.MouseButton1Click:Connect(function()
			if multi then
				object.Value[option] = not object.Value[option] or nil
			elseif object.Value == option then
				return
			else
				object.Value = option
			end
			paint(true)
			changed(object, object.Value)
		end)
		-- The pill's own search entry. Its Y is read when a result is chosen, so it's never stale.
		pill.Entry = setmetatable({ Name = tostring(option), Kind = "Option", Group = name, Section = section, Frame = pill.Button, Option = option }, {
			__index = function(_, key)
				if key == "Y" then return item.Y + 1 + pill.Y end
				if key == "Visible" then return item.Visible end -- hidden with its group
				return nil
			end,
		})
		table.insert(win.Index, pill.Entry)
		win.FlagOwners[pill.Entry] = object
		return pill
	end

	local function build()
		for _, pill in object.Pills do
			local at = table.find(win.Index, pill.Entry)
			if at then table.remove(win.Index, at) end
			win.FlagOwners[pill.Entry] = nil
			pill.Button:Destroy()
		end
		object.Pills = {}
		for _, option in object.Options do table.insert(object.Pills, makePill(option)) end
		paint(false)
	end

	function object:Set(value, silent)
		if multi then
			object.Value = {}
			for _, option in optionList(value) do object.Value[option] = true end
		else
			object.Value = optionList(value)[1]
		end
		paint(true)
		if not silent then changed(object, object.Value) end
	end

	function object:SetOptions(newOptions)
		object.Options = newOptions or {}
		build()
		layout(true)
	end

	build()
	layout(false)
	table.insert(win.ResizeJobs, function() layout(false) end)
	register(self, object, options, item)
	return object
end

function Section:Button(options)
	local item = self:_item(Metrics.ButtonH, "Button", options.Name)
	local win = self.Window
	local button = new("TextButton", { Position = Offset(1, 1), Size = Dim2(1, -2, 0, Metrics.ButtonH - 2), Radius = Metrics.Radius, Border = "Outline", BackgroundTransparency = 0 }, item.Frame)
	interactive(button, "Element", "HoveredElement", "Inline")
	addGradient(button)
	local object = { Item = item, Instance = button, Callback = options.Callback, Armed = false }
	local text, setWidth = centeredLabel(button, trackWidth(win, item), {
		Text = options.Name, TextSize = 13, RowH = Metrics.ButtonH - 2,
		Fg = function() return object.Armed and Current.Accent or Current.Text end,
	})

	-- Confirm = true (or a custom prompt): the first click asks, a second click within
	-- ConfirmTime seconds runs it, and otherwise it quietly resets. While armed the button counts
	-- down: "Confirm? (2.5s)".
	local prompt = options.Confirm == true and "Confirm?" or options.Confirm
	local confirmTime = options.ConfirmTime or 3
	local stroke = button:FindFirstChildOfClass("UIStroke")
	bind(stroke, "Color", function() return object.Armed and Current.Accent or Current.Outline end)

	-- The countdown is its own label, centred from a twin whose digits are all "0". Digits differ in
	-- width, so centring on the live text would nudge it sideways every tenth of a second.
	local countdown, meter
	local width = trackWidth(win, item)
	local function placeCountdown()
		if not countdown then return end
		local inner = width - 12
		countdown.Size = Offset(inner, Metrics.ButtonH - 2)
		meter.Size = countdown.Size
		local shown = math.min(math.ceil(meter.TextBounds.X), inner)
		countdown.Position = Offset(floor((width - shown) / 2), countdown.Position.Y.Offset)
	end
	local function showCountdown(caption)
		if not countdown then
			countdown = label(button, { Text = "", TextSize = 13, RowH = Metrics.ButtonH - 2, Fg = "Accent" })
			meter = label(button, { Text = "", TextSize = 13, RowH = Metrics.ButtonH - 2, TextTransparency = 1 })
			NoFade[meter] = true
			meter:GetPropertyChangedSignal("TextBounds"):Connect(placeCountdown)
		end
		setText(countdown, caption)
		setText(meter, (string.gsub(caption, "%d", "0")))
		placeCountdown()
	end

	table.insert(win.ResizeJobs, function()
		width = trackWidth(win, item)
		setWidth(width)
		placeCountdown()
	end)

	local tick
	local function arm(armed)
		if object.Armed == armed then return end
		object.Armed = armed
		if tick then Jobs[tick] = nil; tick = nil end
		text.Visible = not armed
		if countdown then countdown.Visible = armed end
		refresh(stroke, "Fast")
		refresh(text, "Fast")
		if not armed then return end
		local left, caption = confirmTime, nil
		local function update()
			-- Rounded up to a tenth, so it reads "3.0s" when armed and "0.1s" just before it resets.
			local nextCaption = ("%s (%.1fs)"):format(prompt, math.ceil(math.max(left, 0) * 10 - 1e-6) / 10)
			if nextCaption ~= caption then
				caption = nextCaption
				showCountdown(caption)
			end
		end
		update()
		tick = function(dt)
			left -= dt
			if left <= 0 then arm(false) else update() end
		end
		Jobs[tick] = true
		ensureLoop()
	end
	object.Disarm = function() arm(false) end
	button.Destroying:Once(function()
		if tick then Jobs[tick] = nil; tick = nil end
	end)

	button.MouseButton1Click:Connect(function()
		if prompt and not object.Armed then
			arm(true)
			return
		end
		arm(false)
		fire(object.Callback)
	end)
	return object
end

function Section:Textbox(options)
	local item = self:_item(Metrics.InputH, "Textbox", options.Name or options.Placeholder)
	local frame = new("Frame", { Bg = "Element", Position = Offset(1, 1), Size = Dim2(1, -2, 0, Metrics.InputH - 2), Radius = Metrics.Radius, Border = "Outline" }, item.Frame)
	addGradient(frame)
	local field = animatedInput(frame, {
		Position = Offset(7, 0), Size = Dim2(1, -14, 1, 0), RowH = Metrics.InputH - 2, TextSize = 13,
		Placeholder = options.Placeholder or options.Name or "", Default = options.Default,
	})
	local box = field.Box
	local object = { Item = item, Instance = box, Field = field, Value = box.Text, Callback = options.Callback }
	function object:Set(text, silent)
		box.Text = text
		object.Value = text
		if not silent then changed(object, text) end
	end
	local stroke = frame:FindFirstChildOfClass("UIStroke")
	local focused = false
	bind(stroke, "Color", function() return focused and Current.Accent or Current.Outline end)
	box.Focused:Connect(function() focused = true; refresh(stroke) end)
	box.FocusLost:Connect(function()
		if stillFocused(box) then return end
		focused = false
		refresh(stroke)
		object:Set(box.Text)
	end)
	register(self, object, options, item)
	return object
end

function Section:Listbox(options)
	local height = options.Height or 177
	local item = self:_item(height, "Listbox", options.Name, false)
	local frame = new("ScrollingFrame", {
		Bg = "Inline", Position = Offset(1, 1), Size = Dim2(1, -2, 0, height - 2), Radius = Metrics.Radius, Border = "Outline",
		ScrollBarThickness = 0, CanvasSize = Offset(0, 0),
	}, item.Frame)
	local listbox = { Options = {}, Value = nil, Item = item, Callback = options.Callback }
	addListeners(listbox)
	local rows = {}
	local emptyText = label(frame, { Fg = "InactiveText", Text = options.Empty or "Nothing here yet", TextSize = 13, X = 10, Y = 2, RowH = Metrics.ListRowH, Right = 8 })

	local function paint(animated)
		local preset = animated and "Fast" or false
		for _, row in rows do
			local selected = listbox.Value == row.Option
			refresh(row.Text, preset)
			place(row.Text, "Position", Offset(selected and 17 or 8, row.TextY), animated, "Smooth")
			place(row.Bar, "BackgroundTransparency", selected and 0 or 1, animated, "Fast")
		end
	end

	function listbox:Set(value, silent)
		listbox.Value = value
		paint(true)
		if not silent then changed(listbox, value) end
	end

	function listbox:SetOptions(optionsList)
		for _, row in rows do row.Button:Destroy() end
		rows, listbox.Options = {}, optionsList
		for index, option in optionsList do
			local row = { Option = option }
			row.Button = new("TextButton", {
				Bg = "HoveredElement", BackgroundTransparency = 1, Position = Offset(2, 2 + (index - 1) * Metrics.ListRowH),
				Size = Dim2(1, -4, 0, Metrics.ListRowH), Radius = Metrics.SmallRadius,
			}, frame)
			NoFade[row.Button] = true
			row.Bar = new("Frame", { Bg = "Accent", BackgroundTransparency = 1, Position = Offset(6, 6), Size = Offset(2, 12) }, row.Button)
			row.Text = label(row.Button, {
				Text = option, X = 8, TextSize = 13, RowH = Metrics.ListRowH, Right = 18, Truncate = Enum.TextTruncate.AtEnd,
				Fg = function() return listbox.Value == option and Current.Text or Current.InactiveText end,
			})
			row.TextY = row.Text.Position.Y.Offset
			hoverable(row.Button, function() animate(row.Button, "BackgroundTransparency", 0, "Fast") end, function() animate(row.Button, "BackgroundTransparency", 1, "Fast") end)
			row.Button.MouseButton1Click:Connect(function() listbox:Set(option) end)
			table.insert(rows, row)
		end
		frame.CanvasSize = Offset(0, 4 + #optionsList * Metrics.ListRowH)
		emptyText.Visible = #optionsList == 0
		paint(false)
	end

	listbox:SetOptions(options.Options or {})
	return listbox
end

-- A scrolling grid of cards, each with a picture drawn into its own ViewportFrame.
-- Items are { Key, Name, Color?, Tag?, Note?, Draw?(viewport) }. There are only as many cards as fit in view and a
-- little over: they are moved along as you scroll, so a long list costs no more than a short one.
function Section:Gallery(options)
	local win = self.Window
	local columns, cellH, gap = options.Columns or 4, options.CellHeight or 84, Metrics.Gap
	local height = options.Height or (3 * cellH + 2 * gap)
	local pitch = cellH + gap
	local count = (math.ceil(height / pitch) + 1) * columns
	local item = self:_item(height, "Gallery", options.Name, false)
	local object = { Item = item, Items = {}, Value = nil, Callback = options.Callback }
	addListeners(object)

	local scroll = new("ScrollingFrame", {
		Size = Dim2(1, 0, 1, 0), CanvasSize = Offset(0, 0), ClipsDescendants = true,
		ScrollingDirection = Enum.ScrollingDirection.Y,
	}, item.Frame)
	scroll.ScrollBarThickness, scroll.ScrollBarImageTransparency = 3, 0
	bind(scroll, "ScrollBarImageColor3", "Accent")
	-- in from the edges so the outlines are not clipped, and clear of the scroll bar
	local grid = new("Frame", { Position = Offset(1, 1), Size = Dim2(1, -8, 0, 0) }, scroll)
	local empty = label(item.Frame, { Fg = "InactiveText", Text = options.Empty or "Nothing here yet", TextSize = 13, X = 10, Y = 8, Right = 8 })

	local cards = {}

	local function paint()
		for _, card in cards do
			refresh(card.Button)
			refresh(card.Stroke)
			refresh(card.Name)
		end
	end

	for index = 1, count do
		local card = { Entry = nil, Hover = false }
		local function chosen() return card.Entry ~= nil and card.Entry.Key == object.Value end

		card.Button = new("TextButton", {
			Bg = function() return card.Hover and Current.HoveredElement or Current.Element end,
			Size = Dim2(1 / columns, -math.ceil(gap * (columns - 1) / columns), 0, cellH),
			Radius = Metrics.CardRadius, Visible = false,
		}, grid)
		card.Stroke = new("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1 }, card.Button)
		bind(card.Stroke, "Color", function() return chosen() and Current.Accent or Current.Outline end)
		card.View = new("ViewportFrame", { Position = Offset(4, 9), Size = Dim2(1, -8, 1, -31) }, card.Button)
		card.Name = label(card.Button, {
			X = 8, Y = cellH - 23, TextSize = 11, RowH = 16, Right = 6, Truncate = Enum.TextTruncate.AtEnd,
			Fg = function() return chosen() and Current.Text or Current.InactiveText end,
		})
		card.Tag = label(card.Button, { Fg = "Accent", X = 6, Y = 3, TextSize = 9, RowH = 10, W = 50, Weight = Enum.FontWeight.Bold, ZIndex = 2 })
		card.Note = label(card.Button, { Fg = "InactiveText", X = 6, Y = 3, TextSize = 9, RowH = 10, Right = 6, ZIndex = 2 })
		card.Note.TextXAlignment = Enum.TextXAlignment.Right
		-- the item's own color along the bottom
		card.Bar = new("Frame", { BackgroundTransparency = 0, Position = Dim2(0, 8, 1, -4), Size = Dim2(1, -16, 0, 2), Radius = FULL }, card.Button)

		hoverable(card.Button, function() card.Hover = true; refresh(card.Button) end, function() card.Hover = false; refresh(card.Button) end)
		card.Button.MouseButton1Click:Connect(function()
			if card.Entry then object:Set(card.Entry.Key) end
		end)
		cards[index] = card
	end

	local function fill(card, entry)
		card.Entry = entry
		card.Button.Visible = entry ~= nil
		for _, child in card.View:GetChildren() do child:Destroy() end
		if not entry then return end

		setText(card.Name, entry.Name or "")
		setText(card.Tag, entry.Tag or "")
		setText(card.Note, entry.Note or "")
		card.Bar.Visible = entry.Color ~= nil
		if entry.Color then card.Bar.BackgroundColor3 = entry.Color end
		if entry.Draw then
			local ok, problem = pcall(entry.Draw, card.View)
			if not ok then warn("gallery:", problem) end
		end
		refresh(card.Stroke, false)
		refresh(card.Name, false)
	end

	-- the cards for the rows in view. An item always goes to the same card, so scrolling a row redraws only that row
	local function arrange()
		local first = math.max(0, math.floor(scroll.CanvasPosition.Y / pitch)) * columns
		for index = first + 1, first + count do
			local card = cards[(index - 1) % count + 1]
			local entry = object.Items[index]
			if card.Entry ~= entry then fill(card, entry) end

			if entry then
				local column, row = (index - 1) % columns, math.floor((index - 1) / columns)
				card.Button.Position = Dim2(column / columns, math.ceil(column * gap / columns), 0, row * pitch)
			end
		end
	end
	scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(arrange)

	-- while the pointer is over a grid with more rows than fit, the grid has the wheel and the page stays put
	win:_onWheel(item, function(point)
		if not item.Visible or self.Collapsed == true or self.Tab ~= win.CurrentTab then return false end
		if not inside(scroll, point) or not inside(self.Column.Scroll, point) then return false end
		return scroll.CanvasSize.Y.Offset > height
	end)

	-- a new list starts at the top
	function object:SetItems(items)
		object.Items = items
		for _, card in cards do fill(card, nil) end
		local rows = math.ceil(#items / columns)
		local canvas = math.max(0, rows * pitch - gap + 2)
		grid.Size = Dim2(1, -8, 0, canvas)
		scroll.CanvasSize = Offset(0, canvas)
		scroll.CanvasPosition = Vec2(0, 0)
		empty.Visible = #items == 0
		arrange()
	end

	function object:SetSelected(key)
		object.Value = key
		paint()
	end

	function object:Set(key, silent)
		object:SetSelected(key)
		if not silent then changed(object, key) end
	end

	object:SetItems({})
	return object
end

-- Text that wraps onto as many lines as it needs, with an optional title. Its height follows the
-- text's own TextBounds, so a late layout, a new font or a resize just measures it again.
function Section:Paragraph(options)
	if type(options) == "string" then options = { Text = options } end
	local section, title = self, options.Title
	local item = self:_item(Metrics.Row, "Paragraph", title, false)
	local top = title and Metrics.Row + 3 or 0
	if title then label(item.Frame, { Text = title, Truncate = Enum.TextTruncate.AtEnd }) end
	local body = new("TextLabel", {
		Fg = options.Color and function() return options.Color end or "InactiveText", TextSize = 12, TextWrapped = true,
		Text = options.Text or "", Position = Offset(0, top), Size = Dim2(1, 0, 0, 14),
	}, item.Frame)
	local meter = wrapMeter(body)
	local object = { Item = item, Instance = body }

	local function fit()
		local textH = math.ceil(meter.TextBounds.Y)
		local height = math.max(top + textH, Metrics.Row)
		body.Size = Dim2(1, 0, 0, math.max(textH, 14))
		if height ~= item.Height then
			item.Height = height
			item.Frame.Size = Dim2(1, 0, 0, height)
			section:Layout(false)
		end
	end
	meter:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	-- A narrower column wraps onto more lines; measure again whenever the window is resized too.
	table.insert(self.Window.ResizeJobs, fit)
	fit()

	function object:Set(text)
		setWrapped(body, meter, text)
		fit()
	end
	return object
end

-- Two to five choices side by side in one bar; the selected one carries a highlight that slides.
function Section:Segmented(options)
	local win, name = self.Window, options.Name
	local height = name and Metrics.DropdownH or Metrics.InputH
	local item = self:_item(height, "Segmented", name)
	if name then item.Label = label(item.Frame, { Text = name, Truncate = Enum.TextTruncate.AtEnd }) end
	local barY = height - Metrics.InputH
	local barH = Metrics.InputH - 2
	local bar = new("Frame", { Bg = "Element", Position = Offset(1, barY + 1), Size = Dim2(1, -2, 0, barH), Radius = Metrics.Radius, Border = "Outline" }, item.Frame)
	addGradient(bar)
	local highlight = new("Frame", {
		Bg = function() return Current.Element:Lerp(Current.Accent, 0.22) end, Border = "Accent",
		Radius = Metrics.SmallRadius, Position = Offset(3, 3), Size = Offset(10, barH - 6), Visible = false,
	}, bar)
	local object = { Item = item, Options = options.Options or {}, Value = optionList(options.Default)[1], Callback = options.Callback, Segments = {} }

	-- Segments share the bar equally while every label fits. When some don't, short labels keep just
	-- the room they need and the long ones split what's left, so as little text as possible is cut.
	-- Text is measured by hidden labels that are never resized, because a live client can cap
	-- TextBounds at a label's own width. Edges are whole pixels, so every label lands on the grid.
	local function shares()
		local width, count = trackWidth(win, item), math.max(#object.Options, 1)
		local natural, fixed = {}, {}
		for i = 1, count do
			local segment = object.Segments[i]
			natural[i] = (segment and math.ceil(segment.Meter.TextBounds.X) or 0) + 16
		end
		local room, left = width, count
		local changed = true
		while changed and left > 0 do
			changed = false
			local share = room / left
			for i = 1, count do
				if not fixed[i] and natural[i] <= share then
					fixed[i], room, left, changed = natural[i], room - natural[i], left - 1, true
				end
			end
		end
		local list = {}
		for i = 1, count do list[i] = fixed[i] or room / math.max(left, 1) end
		-- Everything fits: equal widths if the widest label allows it, otherwise each label's own
		-- width plus an even part of the spare room, rather than leaving the spare at the end.
		if left == 0 then
			local widest = 0
			for i = 1, count do widest = math.max(widest, natural[i]) end
			for i = 1, count do list[i] = widest * count <= width and width / count or natural[i] + room / count end
		end
		return list
	end
	local function edges(list, index)
		local before = 0
		for i = 1, index - 1 do before += list[i] end
		return floor(before), floor(before + list[index])
	end

	local function render(animated)
		local list = shares()
		for index, segment in object.Segments do
			local left, right = edges(list, index)
			segment.Button.Position = Offset(left, 0)
			segment.Button.Size = Offset(right - left, barH)
			segment.SetWidth(right - left)
			refresh(segment.Text, animated and "Fast" or false)
		end
		local selected = table.find(object.Options, object.Value)
		if selected then
			local left, right = edges(list, selected)
			local wasHidden = not highlight.Visible
			highlight.Visible = true
			place(highlight, "Position", Offset(left + 3, 3), animated and not wasHidden, "Smooth")
			place(highlight, "Size", Offset(right - left - 6, barH - 6), animated and not wasHidden, "Smooth")
		else
			highlight.Visible = false
		end
	end

	for index, option in object.Options do
		local segment = { Option = option, Hover = false }
		segment.Button = new("TextButton", { Size = Offset(10, barH), ZIndex = 2 }, bar)
		segment.Text, segment.SetWidth = centeredLabel(segment.Button, 10, {
			Text = tostring(option), TextSize = 12, RowH = barH, ZIndex = 2,
			Fg = function()
				if object.Value == option then return Current.Text end
				return segment.Hover and Current.InactiveText:Lerp(Current.Text, 0.45) or Current.InactiveText
			end,
		})
		segment.Meter = label(bar, { Text = tostring(option), TextSize = 12, W = 1000, RowH = barH, TextTransparency = 1 })
		segment.Meter:GetPropertyChangedSignal("TextBounds"):Connect(function() render(false) end)
		hoverable(segment.Button, function() segment.Hover = true; refresh(segment.Text) end, function() segment.Hover = false; refresh(segment.Text) end)
		segment.Button.MouseButton1Click:Connect(function()
			if object.Value == option then return end
			object:Set(option)
		end)
		object.Segments[index] = segment
	end

	function object:Set(value, silent)
		object.Value = optionList(value)[1]
		render(true)
		if not silent then changed(object, object.Value) end
	end

	function object.Display() return object.Value ~= nil and tostring(object.Value) or "None" end

	render(false)
	table.insert(win.ResizeJobs, function() render(false) end)
	addDescription(self, item, object, options.Description)
	register(self, object, options, item)
	return object
end

-- A dropdown of the players in the server that keeps itself up to date. Values are player names,
-- so they save in configs; :GetPlayer() turns the choice back into a Player.
function Section:PlayerDropdown(options)
	local win = self.Window
	local localPlayer = Players.LocalPlayer
	local function names(leaving)
		local list = {}
		for _, player in Players:GetPlayers() do
			if player ~= leaving and not (options.ExcludeSelf and player == localPlayer) then
				table.insert(list, player.Name)
			end
		end
		table.sort(list, function(a, b) return string.lower(a) < string.lower(b) end)
		return list
	end

	local settings = table.clone(options)
	settings.Options = names()
	settings.Empty = options.Empty or "No players"
	-- These are applied once, to the player dropdown itself.
	settings.DependsOn, settings.Tooltip = nil, nil
	local dropdown = self:Dropdown(settings)

	local function update(leaving)
		local list = names(leaving)
		dropdown:SetOptions(list)
		-- Someone who left is dropped from the selection.
		if dropdown.Multi then
			local kept, changed = {}, false
			for name in dropdown.Value do
				if table.find(list, name) then table.insert(kept, name) else changed = true end
			end
			if changed then dropdown:Set(kept) end
		elseif dropdown.Value ~= nil and leaving and dropdown.Value == leaving.Name then
			dropdown:Set(nil)
		end
	end
	table.insert(win.Connections, Players.PlayerAdded:Connect(function() update() end))
	table.insert(win.Connections, Players.PlayerRemoving:Connect(function(player) update(player) end))

	local function playerNamed(name)
		for _, player in Players:GetPlayers() do
			if player.Name == name then return player end
		end
		return nil
	end

	function dropdown:GetPlayer()
		if dropdown.Multi then
			local players = {}
			for name in dropdown.Value do
				local player = playerNamed(name)
				if player then table.insert(players, player) end
			end
			return players
		end
		return dropdown.Value and playerNamed(dropdown.Value) or nil
	end
	return dropdown
end

-- A scrolling list of the players in the server, with a search box and buttons that act on the
-- selected player. Whitelist and Target (or any name in Actions) toggle a tag on that player, shown on
-- their row; names in Momentary (Spectate) only fire the callback. Tags are kept by UserId, so they
-- survive a player leaving and rejoining, and they save in configs as { [UserId] = { Tag = true } }.
-- Filter(player) -> boolean limits which players are listed (call :Refresh() when its answer changes), Empty is the
-- text shown when the list has nobody in it, and Actions = {} leaves out the buttons for a list that only displays.
local PlayerTagStyles = {
	Whitelist = { Text = "Whitelisted", Color = Color3.fromRGB(96, 200, 120) },
	Target = { Text = "Target", Color = Color3.fromRGB(230, 88, 88) },
}
local PLAYER_ROW_H, PLAYER_AVATAR = 30, 20

function Section:PlayerList(options)
	local win, localPlayer = self.Window, Players.LocalPlayer
	local actions = options.Actions or { "Whitelist", "Target", "Spectate" }
	local momentary = {}
	for _, name in options.Momentary or { "Spectate" } do momentary[name] = true end
	local searchable = options.Search ~= false
	local rowH, gap = PLAYER_ROW_H, 4
	local listH = options.Height or 6 * rowH + 4
	local searchH = searchable and Metrics.InputH + gap or 0
	local actionsTop = searchH + listH + gap
	-- The list's visible height: listH, less a line when the action buttons need two.
	local listView = listH
	local item = self:_item(searchH + listH + (#actions > 0 and gap + Metrics.ButtonH or 0), "PlayerList", options.Name, false)
	local object = { Item = item, Selected = nil, Tags = {}, Value = {}, Callback = options.Callback }
	local rows, ordered, buttons = {}, {}, {}
	local query = ""
	local textX = 8 + PLAYER_AVATAR + 8

	local function tagStyle(tag)
		local style = PlayerTagStyles[tag] or {}
		local colors = options.TagColors
		return style.Text or tag, colors and colors[tag] or style.Color
	end

	-- Search box
	if searchable then
		local bar = new("Frame", { Bg = "Element", Position = Offset(1, 1), Size = Dim2(1, -2, 0, Metrics.InputH - 2), Radius = Metrics.Radius, Border = "Outline" }, item.Frame)
		addGradient(bar)
		local field = animatedInput(bar, {
			Position = Offset(7, 0), Size = Dim2(1, -14, 1, 0), RowH = Metrics.InputH - 2, TextSize = 13,
			Placeholder = options.Placeholder or "Search players",
		})
		local stroke, focused = bar:FindFirstChildOfClass("UIStroke"), false
		bind(stroke, "Color", function() return focused and Current.Accent or Current.Outline end)
		field.Box.Focused:Connect(function() focused = true; refresh(stroke) end)
		field.Box.FocusLost:Connect(function()
			if stillFocused(field.Box) then return end
			focused = false
			refresh(stroke)
		end)
		object.SearchBox = field.Box
		field.Box:GetPropertyChangedSignal("Text"):Connect(function()
			query = string.lower(field.Box.Text)
			object:_arrange()
		end)
	end

	local frame = new("ScrollingFrame", {
		Bg = "Inline", Position = Offset(1, searchH + 1), Size = Dim2(1, -2, 0, listH - 2), Radius = Metrics.Radius, Border = "Outline",
		ScrollBarThickness = 0, CanvasSize = Offset(0, 0),
	}, item.Frame)
	local emptyText = label(frame, { Fg = "InactiveText", Text = options.Empty or "No players", TextSize = 13, X = 10, Y = 2, RowH = Metrics.ListRowH, Right = 8 })

	-- The list scrolls itself with the wheel. The column behind it is scrolled by the window's own wheel handler, so
	-- without this both moved at once. While the pointer is over a list that has more rows than fit, the list has the
	-- wheel and the column stays put; a list that fits scrolls nothing, so the wheel goes to the column as usual.
	win:_onWheel(item, function(point)
		if not item.Visible or self.Collapsed == true or self.Tab ~= win.CurrentTab or not inside(frame, point) then return false end
		return frame.AbsoluteCanvasSize.Y > frame.AbsoluteWindowSize.Y + 1
	end)

	local function tagsOf(player)
		return object.Tags[player.UserId]
	end

	local function isOn(tag)
		local player = object.Selected
		local tags = player and tagsOf(player)
		return tags ~= nil and tags[tag] == true
	end

	local function paintActions()
		for _, entry in buttons do
			refresh(entry.Text, "Fast")
			refresh(entry.Stroke, "Fast")
		end
	end

	-- Widths for one line of buttons: each gets its text's natural width plus padding, and the
	-- spare room is shared evenly. Nil when the text can't fit even with tight padding.
	local function lineWidths(line, room)
		for _, pad in { 16, 14 } do
			local need = gap * (#line - 1)
			for _, entry in line do need += entry.Natural + pad end
			if need <= room then
				local spare = room - need
				local each, extra = floor(spare / #line), spare % #line
				local widths = {}
				for index, entry in line do
					widths[index] = entry.Natural + pad + each + ((index > #line - extra) and 1 or 0)
				end
				return widths
			end
		end
		return nil
	end

	local function layoutActions()
		local total, count = trackWidth(win, item), #buttons
		if count == 0 then return end
		for _, entry in buttons do entry.Natural = math.ceil(entry.Meter.TextBounds.X) end
		-- Lines filled greedily, like chips. Extra lines take their height from the list, so the
		-- element (and whatever sits under it) keeps its size.
		local lines, line, used = {}, {}, 0
		for _, entry in buttons do
			local width = entry.Natural + 14
			if #line > 0 and used + gap + width > total then
				table.insert(lines, line)
				line, used = {}, 0
			end
			used += (#line > 0 and gap or 0) + width
			table.insert(line, entry)
		end
		table.insert(lines, line)
		local extraH = (#lines - 1) * (Metrics.ButtonH + gap)
		listView = listH - extraH
		frame.Size = Dim2(1, -2, 0, listView - 2)
		for lineIndex, line in lines do
			local widths = lineWidths(line, total)
			local y = actionsTop - extraH + (lineIndex - 1) * (Metrics.ButtonH + gap)
			local left = 0
			for index, entry in line do
				-- Still too long on its own line: equal shares, and the label truncates.
				local width = widths and widths[index] or (floor(index * (total + gap) / #line) - gap - floor((index - 1) * (total + gap) / #line))
				entry.Button.Position = Offset(1 + left, y + 1)
				entry.Button.Size = Offset(width - 2, Metrics.ButtonH - 2)
				entry.SetWidth(width - 2)
				left += width + gap
			end
		end
	end

	-- The first tag a player has (in Actions order) names the status shown on their row.
	local function tagLine(player)
		local tags = tagsOf(player)
		if not tags then return nil end
		local names = {}
		for _, name in actions do
			if tags[name] then table.insert(names, name) end
		end
		for name in tags do
			if not table.find(names, name) then table.insert(names, name) end
		end
		if #names == 0 then return nil end
		local text, color = tagStyle(names[1])
		return #names > 1 and text .. " +" .. (#names - 1) or text, color or Current.Accent, names[1]
	end

	local function layoutRow(row)
		local width = trackWidth(win, item) - 4
		row.Button.Size = Offset(width, rowH)
		local tagW = row.TagText and math.ceil(row.TagMeter.TextBounds.X) or 0
		local reserve = tagW > 0 and tagW + 16 or 8
		row.Tag.Position = Offset(width - 8 - tagW, row.TagY)
		row.Tag.Size = Offset(tagW, rowH)
		local nameW = math.min(math.ceil(row.NameMeter.TextBounds.X), math.max(width - textX - reserve, 0))
		row.Name.Size = Offset(nameW, rowH)
		local handleX = textX + nameW + 6
		row.Handle.Position = Offset(handleX, row.HandleY)
		row.Handle.Size = Offset(math.max(width - reserve - handleX, 0), rowH)
		row.Handle.Visible = width - reserve - handleX >= 40
	end

	local function paintRow(row, animated)
		local selected = object.Selected == row.Player
		refresh(row.Button, animated and "Fast" or false)
		place(row.Button, "BackgroundTransparency", (selected or row.Hover) and 0 or 1, animated, "Fast")
		place(row.Bar, "BackgroundTransparency", selected and 0 or 1, animated, "Fast")
	end

	local function paintTag(row)
		local text, color = tagLine(row.Player)
		row.TagText, row.TagColor = text, color
		setText(row.Tag, text or "")
		setText(row.TagMeter, text or "")
		refresh(row.Tag)
		layoutRow(row)
	end

	local function matches(player)
		if query == "" then return true end
		return string.find(string.lower(player.DisplayName), query, 1, true) ~= nil or string.find(string.lower(player.Name), query, 1, true) ~= nil
	end

	function object:_arrange()
		local y, count = 2, 0
		for _, row in ordered do
			local show = matches(row.Player)
			row.Button.Visible = show
			if show then
				row.Button.Position = Offset(2, y)
				y += rowH
				count += 1
			end
			layoutRow(row)
		end
		frame.CanvasSize = Offset(0, y + 2)
		emptyText.Visible = count == 0
		setText(emptyText, #ordered > 0 and "No matches" or (options.Empty or "No players"))
	end

	local function buildRow(player)
		local row = { Player = player, Hover = false }
		row.Button = new("TextButton", {
			Bg = function() return object.Selected == player and Current.HoveredElement:Lerp(Current.Accent, 0.18) or Current.HoveredElement end,
			BackgroundTransparency = 1, Size = Offset(10, rowH), Radius = Metrics.SmallRadius,
		}, frame)
		NoFade[row.Button] = true
		row.Bar = new("Frame", { Bg = "Accent", BackgroundTransparency = 1, Position = Offset(2, floor((rowH - 14) / 2)), Size = Offset(2, 14) }, row.Button)
		row.Avatar = new("ImageLabel", {
			Bg = "Element", Position = Offset(8, floor((rowH - PLAYER_AVATAR) / 2)), Size = Offset(PLAYER_AVATAR, PLAYER_AVATAR), Radius = FULL,
			Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48"):format(player.UserId),
		}, row.Button)
		row.Name = label(row.Button, { Text = player.DisplayName, X = textX, TextSize = 13, RowH = rowH, Truncate = Enum.TextTruncate.AtEnd })
		row.Handle = label(row.Button, { Text = "@" .. player.Name, X = textX, TextSize = 12, RowH = rowH, Fg = "InactiveText", Truncate = Enum.TextTruncate.AtEnd })
		row.Tag = label(row.Button, { Text = "", X = 0, TextSize = 12, RowH = rowH, W = 10, Fg = function() return row.TagColor or Current.InactiveText end })
		-- Text is measured by labels that are never resized, because a live client can cap TextBounds
		-- at a label's own width.
		row.NameMeter = label(row.Button, { Text = player.DisplayName, TextSize = 13, W = 1000, RowH = rowH, TextTransparency = 1 })
		row.TagMeter = label(row.Button, { Text = "", TextSize = 12, W = 1000, RowH = rowH, TextTransparency = 1 })
		NoFade[row.NameMeter], NoFade[row.TagMeter] = true, true
		row.HandleY, row.TagY = row.Handle.Position.Y.Offset, row.Tag.Position.Y.Offset
		row.NameMeter:GetPropertyChangedSignal("TextBounds"):Connect(function() layoutRow(row) end)
		row.TagMeter:GetPropertyChangedSignal("TextBounds"):Connect(function() layoutRow(row) end)
		hoverable(row.Button, function() row.Hover = true; paintRow(row, true) end, function() row.Hover = false; paintRow(row, true) end)
		row.Button.MouseButton1Click:Connect(function()
			object:Select(object.Selected ~= player and player or nil)
		end)
		paintTag(row)
		paintRow(row, false)
		return row
	end

	-- Rows follow the server: one per player, sorted by display name. force rebuilds them all.
	local function sync(leaving, force)
		local present = {}
		for _, player in Players:GetPlayers() do
			if player ~= leaving and not (options.ExcludeLocal ~= false and player == localPlayer)
				and (options.Filter == nil or options.Filter(player)) then present[player] = true end
		end
		for player, row in rows do
			if force or not present[player] then
				row.Button:Destroy()
				rows[player] = nil
			end
		end
		for player in present do
			if not rows[player] then rows[player] = buildRow(player) end
		end
		table.clear(ordered)
		for _, row in rows do table.insert(ordered, row) end
		table.sort(ordered, function(a, b)
			local x, y = string.lower(a.Player.DisplayName), string.lower(b.Player.DisplayName)
			if x ~= y then return x < y end
			return a.Player.UserId < b.Player.UserId
		end)
		if object.Selected and not rows[object.Selected] then
			object.Selected = nil
			paintActions()
		end
		for _, row in ordered do paintRow(row, false) end
		object:_arrange()
	end

	local function playerFor(id)
		for _, player in Players:GetPlayers() do
			if player.UserId == id then return player end
		end
		return nil
	end

	local function syncValue()
		local value = {}
		for id, tags in object.Tags do value[tostring(id)] = table.clone(tags) end
		object.Value = value
	end

	-- Turns a tag on or off without a callback. Returns whether anything changed.
	local function applyTag(id, tag, state)
		local tags = object.Tags[id]
		if state then
			if tags and tags[tag] then return false end
			if not tags then
				tags = {}
				object.Tags[id] = tags
			end
			tags[tag] = true
		else
			if not (tags and tags[tag]) then return false end
			tags[tag] = nil
			if next(tags) == nil then object.Tags[id] = nil end
		end
		syncValue()
		for _, row in ordered do
			if row.Player.UserId == id then paintTag(row) end
		end
		paintActions()
		return true
	end

	-- player is a Player or a UserId. The callback fires only for players in the server.
	function object:SetTag(player, tag, state, silent)
		local id = type(player) == "number" and player or player.UserId
		if state == nil then state = true end
		state = state and true or false
		if not applyTag(id, tag, state) then return false end
		if not silent then
			local who = type(player) == "table" and player or playerFor(id)
			if who then changed(object, who, tag, state) end
		end
		return true
	end

	function object:GetTagged(tag)
		local list = {}
		for _, row in ordered do
			local tags = tagsOf(row.Player)
			if tags and tags[tag] then table.insert(list, row.Player) end
		end
		return list
	end

	function object:Select(player)
		local row = player and rows[player]
		object.Selected = row and player or nil
		for _, other in ordered do paintRow(other, true) end
		paintActions()
		if row and row.Button.Visible then
			local top, view = row.Button.Position.Y.Offset, listView - 2
			local at = frame.CanvasPosition.Y
			if top < at then
				frame.CanvasPosition = Vec2(0, math.max(top - 2, 0))
			elseif top + rowH > at + view then
				frame.CanvasPosition = Vec2(0, top + rowH - view + 2)
			end
		end
		fire(options.OnSelect, object.Selected)
	end

	function object:Refresh() sync(nil, true) end

	-- Loads { [UserId] = { Tag = true } }, as saved in a config; tags missing from it are cleared.
	function object:Set(value, silent)
		local wanted = {}
		if type(value) == "table" then
			for key, tags in value do
				local id = tonumber(key)
				if id and type(tags) == "table" then
					for tag, on in tags do
						if on == true then
							wanted[id] = wanted[id] or {}
							wanted[id][tag] = true
						end
					end
				end
			end
		end
		local changes = {}
		for id, tags in object.Tags do
			for tag in tags do
				if not (wanted[id] and wanted[id][tag]) then table.insert(changes, { id, tag, false }) end
			end
		end
		for id, tags in wanted do
			for tag in tags do
				if not (object.Tags[id] and object.Tags[id][tag]) then table.insert(changes, { id, tag, true }) end
			end
		end
		for _, change in changes do object:SetTag(change[1], change[2], change[3], silent) end
	end

	function object.Display()
		local count = 0
		for _, tags in object.Tags do
			for _ in tags do count += 1 end
		end
		return count .. " tagged"
	end

	-- Buttons for the selected player
	for index, name in actions do
		local entry = { Name = name }
		entry.Button = new("TextButton", { Radius = Metrics.Radius, Border = "Outline", BackgroundTransparency = 0 }, item.Frame)
		interactive(entry.Button, "Element", "HoveredElement", "Inline")
		addGradient(entry.Button)
		entry.Stroke = entry.Button:FindFirstChildOfClass("UIStroke")
		bind(entry.Stroke, "Color", function() return not momentary[name] and isOn(name) and Current.Accent or Current.Outline end)
		entry.Text, entry.SetWidth = centeredLabel(entry.Button, 10, {
			Text = name, TextSize = 12, RowH = Metrics.ButtonH - 2,
			Fg = function()
				if not object.Selected then return Current.InactiveText end
				return not momentary[name] and isOn(name) and Current.Accent or Current.Text
			end,
		})
		entry.Meter = label(entry.Button, { Text = name, TextSize = 12, W = 1000, RowH = Metrics.ButtonH - 2, TextTransparency = 1 })
		NoFade[entry.Meter] = true
		entry.Meter:GetPropertyChangedSignal("TextBounds"):Connect(function() layoutActions() end)
		entry.Button.MouseButton1Click:Connect(function()
			local player = object.Selected
			if not player then return end
			if momentary[name] then
				changed(object, player, name, true)
			else
				object:SetTag(player, name, not isOn(name))
			end
		end)
		buttons[index] = entry
	end

	table.insert(win.Connections, Players.PlayerAdded:Connect(function() sync() end))
	table.insert(win.Connections, Players.PlayerRemoving:Connect(function(player) sync(player) end))
	table.insert(win.ResizeJobs, function()
		layoutActions()
		for _, row in ordered do layoutRow(row) end
	end)
	layoutActions()
	sync()
	addDescription(self, item, object, options.Description)
	register(self, object, options, item)
	return object
end

-- Elements side by side: `local row = Section:Row()`, then `row:Slider{...}; row:Slider{...}`.
-- Each element gets a cell of its own; the cells share the row's width, so a hidden one gives its
-- room to the others. Inside a cell, an element works as it does in a section: it's sized from its
-- cell (see trackWidth), it joins search, configs, DependsOn and tooltips under the section's name.
function Section:Row(options)
	options = options or {}
	local section, win = self, self.Window
	local item = self:_item(Metrics.Row, "Row", nil, false)
	local row = { Item = item, Cells = {}, Gap = options.Gap or Metrics.Gap + 2 }

	-- Gives every shown cell its share of the width and the row the tallest cell's height. Cells
	-- whose width changed are drawn again with their own resize jobs.
	local function arrange(animated)
		local shown = {}
		for _, cell in row.Cells do
			if cell.Item and cell.Item.Visible then table.insert(shown, cell) end
		end
		local column = section.Tab and section.Tab.Wide and win.ColumnW * 2 + Metrics.Pad or win.ColumnW
		local total, gap = item.CellWidth or column - Metrics.Pad * 2, row.Gap
		local share = (total - gap * math.max(#shown - 1, 0)) / math.max(#shown, 1)
		local height = 0
		for _, cell in shown do height = math.max(height, cell.Item.Height) end
		for index, cell in shown do
			local left = floor((index - 1) * (share + gap))
			local right = index == #shown and total or floor((index - 1) * (share + gap) + share)
			local width = right - left
			local resized = cell.Item.CellWidth ~= width
			cell.Item.CellWidth = width
			cell.Holder.Size = Offset(width, cell.Item.Height)
			-- Shorter cells sit at the bottom, so a textbox lines up with a dropdown's box beside it.
			place(cell.Holder, "Position", Offset(left, height - cell.Item.Height), animated and not resized)
			if resized then
				for _, job in cell.Jobs do job() end
			end
		end
		local visible = #shown > 0
		local changed = visible ~= item.Visible or (visible and height ~= item.Height)
		item.Visible = visible
		if visible then
			item.Height = height
			item.Frame.Size = Dim2(1, 0, 0, height)
		end
		return changed
	end

	function row:Layout(animated)
		arrange(animated)
		section:Layout(animated)
	end

	local function newCell()
		local cell = { Jobs = {} }
		cell.Holder = new("Frame", { Size = Offset(0, 0) }, item.Frame)
		-- The element sees a section whose fields and methods are the real section's, except that
		-- its item goes in this cell and a change of size lays out the row first.
		cell.Proxy = setmetatable({
			_item = function(_, height, kind, name, indexed)
				local frame = new("Frame", { Size = Dim2(1, 0, 0, height) }, cell.Holder)
				local cellItem = setmetatable({
					Frame = frame, Height = height, Kind = kind, Name = name, Section = cell.Proxy, Slots = {}, Visible = true, Row = row,
				}, { __index = function(_, key) if key == "Y" then return item.Y + cell.Holder.Position.Y.Offset end return nil end })
				cell.Item = cellItem
				if name and indexed ~= false then table.insert(win.Index, cellItem) end
				row:Layout(false)
				return cellItem
			end,
			Layout = function(_, animated) row:Layout(animated) end,
		}, { __index = section, __newindex = section })
		table.insert(row.Cells, cell)
		return cell
	end

	-- row:Slider{...}, row:Toggle{...} and the rest: any element a section can make.
	setmetatable(row, {
		__index = function(_, key)
			local method = Section[key]
			if type(method) ~= "function" or string.sub(key, 1, 1) == "_" then return nil end
			return function(_, ...)
				local cell = newCell()
				local before = #win.ResizeJobs
				local object = method(cell.Proxy, ...)
				for index = before + 1, #win.ResizeJobs do table.insert(cell.Jobs, win.ResizeJobs[index]) end
				if not cell.Item then cell.Holder:Destroy() table.remove(row.Cells, table.find(row.Cells, cell)) end
				row:Layout(false)
				return object
			end
		end,
	})

	-- Registered before any cell's own jobs, so a resize spreads the new width over the cells first.
	table.insert(win.ResizeJobs, function() arrange(false) end)
	item.Visible = false
	section:Layout(false)
	return row
end

-- DependsOn: an element shows only while another one is on. Checked once a frame by the window,
-- which costs a few table reads per dependent element.
local function valueIsOn(value)
	if type(value) == "table" then return next(value) ~= nil end
	return value ~= nil and value ~= false
end

-- missing: the answer while the source element doesn't exist yet.
local function conditionCheck(win, source, wanted, missing)
	if type(source) == "function" then return source end
	local options = optionList(wanted)
	return function()
		local object = type(source) == "string" and win.Flags[source] or source
		if type(object) ~= "table" then return missing end -- not created yet
		local value = object.Value
		if wanted == nil then return valueIsOn(value) end
		for _, option in options do
			if type(value) == "table" then
				if value[option] then return true end
			elseif value == option then
				return true
			end
		end
		return false
	end
end

local function dependsCheck(win, options)
	return conditionCheck(win, options.DependsOn, options.DependsValue, true) -- shown until it exists
end

-- skipLayout: the caller lays the section out itself, after changing several items at once.
local function setItemShown(item, shown, animated, skipLayout)
	if item.Visible == shown then return end
	item.Visible = shown
	item.Fader = item.Fader or newFader(item.Frame)
	if shown then
		item.Frame.Visible = true
		if animated then item.Fader:Show(nil, "Fast") end
	elseif animated then
		item.Fader:Hide(function() if not item.Visible then item.Frame.Visible = false end end, "Fast")
	else
		item.Frame.Visible = false
	end
	local win = item.Section.Window
	if shown then
		win:ClosePopup()
	else
		win:CloseFloating(true)
	end
	if not skipLayout then item.Section:Layout(animated) end
end

local function attachDepends(section, item, options)
	local win = section.Window
	local entry = { Item = item, Check = dependsCheck(win, options) }
	-- A condition that errors leaves the element shown rather than breaking the frame loop.
	function entry:Evaluate()
		local ok, shown = pcall(self.Check)
		return not ok or (shown and true or false)
	end
	function entry:Update(skipLayout)
		setItemShown(self.Item, self:Evaluate(), true, skipLayout)
	end
	table.insert(win.Dependents, entry)
	setItemShown(item, entry:Evaluate(), false)
end

-- Tooltip: a short hint shown after hovering an element for a moment.
local function attachTooltip(win, item, text)
	hoverable(item.Frame, function() if not item.Locked then win:_showTip(item, text) end end, function() win:_hideTip(item) end)
end

-- Locked: a dimmed overlay over the row eats every click, drag and hover, and shows the reason as a
-- tooltip. The lock is on while SetLocked / Locked says so or the LockedWhen condition is true.
local LOCK_DIM = 0.55

local function applyLock(win, item)
	local on = (item.LockManual or item.LockCond) and true or false
	local overlay = item.LockOverlay
	if on == (item.Locked == true) and (overlay or not on) then return end
	local first = not item.LockReady
	item.Locked = on
	if item.Object then item.Object.Locked = on end
	if on then
		win:CloseFloating(true)
		win:_hideTip()
		if not overlay then
			overlay = new("TextButton", { Name = "Locked", Bg = "Background", Size = Dim2(1, 0, 1, 0), ZIndex = 40, Active = true, BackgroundTransparency = 1 }, item.Frame)
			item.LockOverlay = overlay
			hoverable(overlay, function()
				if item.LockedReason and item.LockedReason ~= "" then win:_showTip(item, item.LockedReason) end
			end, function() win:_hideTip(item) end)
		end
		overlay.Visible = true
		place(overlay, "BackgroundTransparency", LOCK_DIM, not first)
	elseif overlay then
		win:_hideTip(item)
		animate(overlay, "BackgroundTransparency", 1, "Fast", { Done = function() if not item.Locked then overlay.Visible = false end end })
	end
end

local function attachLocked(section, item, object, options)
	local win = section.Window
	item.Object = object
	item.LockedReason = options.LockedReason
	item.LockManual = options.Locked == true
	function object:SetLocked(locked, reason)
		if reason ~= nil then item.LockedReason = reason end
		item.LockManual = locked and true or false
		applyLock(win, item)
	end
	if options.LockedWhen ~= nil then
		local entry = { Item = item, Check = conditionCheck(win, options.LockedWhen, options.LockedValue, false) }
		function entry:Evaluate()
			local ok, locked = pcall(self.Check)
			return ok and locked and true or false
		end
		win.Lockers = win.Lockers or {}
		table.insert(win.Lockers, entry)
		item.LockCond = entry:Evaluate()
	end
	object.Locked = false
	applyLock(win, item)
	item.LockReady = true
end

-- Warning: an element that could get the user noticed. Not a dialog: a mark that stays on the row.
local WarningColor = Color3.fromRGB(236, 170, 72)
local WarningText = "This could be detected, and might cause rubberbanding."

local function AttachWarning(Item)
	Item.Warned = true
	local Caption = Item.Label or Item.Caption
	if not Caption then return end
	local Badge = new("Frame", {
		Name = "Warning", BackgroundTransparency = 0, BackgroundColor3 = WarningColor, Size = Offset(12, 12), Radius = FULL,
	}, Item.Frame)
	new("TextLabel", {
		Fg = function() return Color3.fromRGB(30, 22, 10) end, TextSize = 10, Text = "!", Weight = Enum.FontWeight.Bold,
		TextXAlignment = Enum.TextXAlignment.Center, Size = Dim2(1, 0, 1, 0),
	}, Badge)
	-- A live client can go without ever reporting a name's TextBounds, leaving them at 0: the badge then lay on the
	-- name. TextService measures without the label having been drawn, and until either has answered the badge waits.
	local Measured = 0
	local function Follow()
		local Width = Caption.TextBounds.X
		if Width <= 0 then
			local Box = Caption.AbsoluteSize.X
			Width = if Box > 0 then math.min(Measured, Box) else Measured
		end
		Badge.Visible = Width > 0
		Badge.Position = Offset(math.ceil(Width) + 5, floor((Metrics.Row - 12) / 2))
	end
	local function Measure()
		task.spawn(function()
			local Ok, Bounds = pcall(function()
				local Params = Instance.new("GetTextBoundsParams")
				Params.Text, Params.Font, Params.Size, Params.Width = Caption.Text, Caption.FontFace, Caption.TextSize, 1000
				return game:GetService("TextService"):GetTextBoundsAsync(Params)
			end)
			if Ok then
				Measured = Bounds.X
				Follow()
			end
		end)
	end
	Caption:GetPropertyChangedSignal("TextBounds"):Connect(Follow)
	Caption:GetPropertyChangedSignal("Text"):Connect(Measure)
	Caption:GetPropertyChangedSignal("FontFace"):Connect(Measure)
	Follow()
	Measure()
	if Item.Label then layoutSlots(Item) end
end

-- Needs: what the executor has to be able to do for an element to work, a name or a list of names looked up in the
-- window's Supports. One that cannot work is still built, so that what reads its flag finds it, and is then taken off
-- the menu for good: off if it is a toggle, whatever a config says, and not found by search or favourites.
function Window:_unmet(needs)
	if needs == nil or not self.Supports then return false end
	for _, name in if type(needs) == "table" then needs else { needs } do
		if not self.Supports[name] then return true end
	end
	return false
end

function Window:_takeAway(item, object)
	item.Absent, object.Absent = true, true
	if type(object.Value) == "boolean" and object.Set then
		object:Set(false, true)
		function object:Set() end
	end
	item.Visible = false
	item.Frame.Visible = false
	item.Section:Layout(false)
end

-- once the menu is built: a section with nothing left in it goes, and a tab with no section left
function Window:Prune()
	local emptied = {}
	for index = #self.Sections, 1, -1 do
		local section = self.Sections[index]
		local gone = #section.Items > 0
		for _, item in section.Items do
			if not item.Absent then gone = false break end
		end
		if gone then
			table.remove(self.Sections, index)
			section.Root.Visible = false
			local column = section.Column
			table.remove(column.Sections, table.find(column.Sections, section))
			column:Layout(false)
			emptied[section.Tab] = true
		end
	end

	for tab in emptied do
		local left = 0
		for _, column in tab.Columns do left += #column.Sections end
		if left > 0 then continue end

		tab.Button.Visible = false
		table.remove(self.Tabs, table.find(self.Tabs, tab))
		for _, category in self.CategoryList do
			local index = table.find(category.Tabs, tab)
			if index then
				table.remove(category.Tabs, index)
				if #category.Tabs == 0 then
					category.Label.Visible = false
					table.remove(self.CategoryList, table.find(self.CategoryList, category))
				end
				break
			end
		end
		local index = table.find(self.RootTabs, tab)
		if index then table.remove(self.RootTabs, index) end

		if self.CurrentTab == tab then
			tab.Page.Visible = false
			tab.Page.Parent = self.Park
			self.CurrentTab = nil
			if self.Tabs[1] then self:SelectTab(self.Tabs[1], true) end
		end
	end

	if next(emptied) then self:Relayout() end
end

-- Every element accepts DependsOn, Tooltip and Warning, applied after it's built.
for _, method in { "Toggle", "Label", "Keybind", "Colorpicker", "Slider", "RangeSlider", "Number", "Dropdown", "Chips", "Button", "Textbox", "Listbox", "Paragraph", "Segmented", "PlayerDropdown", "PlayerList", "Divider" } do
	local build = Section[method]
	Section[method] = function(section, options, ...)
		local object = build(section, options, ...)
		local item = type(options) == "table" and type(object) == "table" and object.Item
		if item and (section.Absent or section.Window:_unmet(options.Needs)) then
			section.Window:_takeAway(item, object)
		elseif item then
			local Tip = options.Tooltip
			if options.Warning then
				local Reason = type(options.Warning) == "string" and options.Warning or WarningText
				Tip = Tip and (Tip .. "\n\n" .. Reason) or Reason
				AttachWarning(item)
			end
			if Tip then attachTooltip(section.Window, item, Tip) end
			section.Window:_track(method, section, options, object)
			if options.DependsOn ~= nil then attachDepends(section, item, options) end
			attachLocked(section, item, object, options)
		end
		return object
	end
end

function Section:_beginDrag()
	if self.Dropping then return end
	local win, start = self.Window, mousePos()
	local grab = start - self.Root.AbsolutePosition
	local stroke = self.Card:FindFirstChildOfClass("UIStroke")
	local lifted, ghost, ghostFader = false, nil, nil

	local function slotPosition(column)
		return column.Scroll.AbsolutePosition + Vec2(0, self.Y - column.Scroll.CanvasPosition.Y)
	end

	local function targetFor(point)
		local page = self.Tab
		local left, right = page.Columns[1], page.Columns[2]
		local column = left
		if right and point.X >= (left.Scroll.AbsolutePosition.X + left.Scroll.AbsoluteSize.X + right.Scroll.AbsolutePosition.X) / 2 then
			column = right
		end
		local current = table.find(column.Sections, self)
		local index = 1
		for position, other in column.Sections do
			if other ~= self then
				local middle = column.Scroll.AbsolutePosition.Y - column.Scroll.CanvasPosition.Y + other.Y + other.TotalH / 2
				-- A dead zone either side of each midpoint stops sections trading places repeatedly.
				local bias = (current and position < current) and -14 or 14
				if point.Y > middle + bias then index += 1 end
			end
		end
		return column, index
	end

	local function lift()
		lifted = true
		self.Dragging, self.PlacedY, self.PlacedH = true, nil, nil
		win:CloseFloating()
		local absolute, size = self.Root.AbsolutePosition, self.Root.AbsoluteSize
		local layer = toLayer(absolute)
		self.Root.Parent = win.DragLayer
		self.Root.Size = Offset(size.X, self.TotalH)
		self.Root.Position = Offset(layer.X, layer.Y)
		refresh(stroke)
		ghost = new("Frame", {
			Bg = "Accent", BackgroundTransparency = 0.92, Radius = Metrics.CardRadius, Border = "Accent",
			Position = Offset(layer.X, layer.Y), Size = Offset(size.X, self.TotalH), ZIndex = -1,
		}, win.DragLayer)
		ghostFader = newFader(ghost)
		ghost.Visible = false
		ghostFader:Show(nil, "Fast")
	end

	local function move(point)
		if not lifted then
			if (point - start).Magnitude < 5 then return end
			lift()
		end
		local goal = toLayer(point - grab)
		place(self.Root, "Position", Offset(goal.X, goal.Y), not Instant, "Follow")
		local column, index = targetFor(point)
		local current = table.find(column.Sections, self)
		if column ~= self.Column or current ~= index then
			local previous = self.Column
			table.remove(previous.Sections, table.find(previous.Sections, self))
			table.insert(column.Sections, math.min(index, #column.Sections + 1), self)
			self.Column = column
			if previous ~= column then previous:Layout(true) end
			column:Layout(true)
		end
	end

	local function frame(point)
		if not lifted then return end
		-- Scroll the column while the pointer rests near its top or bottom edge.
		local column = self.Column
		local scroll = column.Scroll
		local top, bottom = scroll.AbsolutePosition.Y, scroll.AbsolutePosition.Y + scroll.AbsoluteSize.Y
		if point.X >= scroll.AbsolutePosition.X and point.X <= scroll.AbsolutePosition.X + scroll.AbsoluteSize.X then
			if point.Y < top + 36 then column:ScrollTo(column.Target - 8)
			elseif point.Y > bottom - 36 then column:ScrollTo(column.Target + 8) end
		end
		local slot = toLayer(slotPosition(column))
		animate(ghost, "Position", Offset(slot.X, slot.Y), "Smooth")
	end

	beginDrag(move, function()
		if not lifted then
			-- A press that never moved is a click: it folds a collapsible section.
			if self.Collapsible then self:SetCollapsed(not self.Collapsed) end
			return
		end
		local column = self.Column
		column:Layout(true)
		self.Dragging = false
		self.Dropping = true
		refresh(stroke)
		local goal = toLayer(slotPosition(column))
		local doomed = ghost
		ghostFader:Hide(function() doomed:Destroy() end)
		animate(self.Root, "Position", Offset(goal.X, goal.Y), "Smooth", {
			Done = function()
				self.Dropping = false
				self.Root.Parent = column.Scroll
				self.Root.Size = Dim2(1, 0, 0, self.TotalH)
				self.Root.Position = Offset(0, self.Y)
			end,
		})
	end, frame)
end

-------------------------------------------------------------------------------
-- Tab
-------------------------------------------------------------------------------

-------------------------------------------------------------------------------
-- ESP preview
-------------------------------------------------------------------------------

-- The character drawn in the preview: a copy of your own, stood straight, or a plain blocky one when there is none.
-- A rig is { Model, Limbs = { Name = { CFrame, Size } }, Joints = { Name = Vector3 } }, around a root at the origin
-- that faces -Z.
local PreviewRig = {}

-- each R15 limb: the limb it hangs from, the rig attachment the two share, and what the skeleton calls that joint
PreviewRig.Chain = {
	{ "LowerTorso", "HumanoidRootPart", "RootRigAttachment" },
	{ "UpperTorso", "LowerTorso", "WaistRigAttachment", "Waist" },
	{ "Head", "UpperTorso", "NeckRigAttachment", "Neck" },
	{ "LeftUpperArm", "UpperTorso", "LeftShoulderRigAttachment", "LeftShoulder" },
	{ "LeftLowerArm", "LeftUpperArm", "LeftElbowRigAttachment", "LeftElbow" },
	{ "LeftHand", "LeftLowerArm", "LeftWristRigAttachment", "LeftWrist" },
	{ "RightUpperArm", "UpperTorso", "RightShoulderRigAttachment", "RightShoulder" },
	{ "RightLowerArm", "RightUpperArm", "RightElbowRigAttachment", "RightElbow" },
	{ "RightHand", "RightLowerArm", "RightWristRigAttachment", "RightWrist" },
	{ "LeftUpperLeg", "LowerTorso", "LeftHipRigAttachment", "LeftHip" },
	{ "LeftLowerLeg", "LeftUpperLeg", "LeftKneeRigAttachment", "LeftKnee" },
	{ "LeftFoot", "LeftLowerLeg", "LeftAnkleRigAttachment", "LeftAnkle" },
	{ "RightUpperLeg", "LowerTorso", "RightHipRigAttachment", "RightHip" },
	{ "RightLowerLeg", "RightUpperLeg", "RightKneeRigAttachment", "RightKnee" },
	{ "RightFoot", "RightLowerLeg", "RightAnkleRigAttachment", "RightAnkle" },
}

-- what a copied part is not taken with
PreviewRig.Strip = {
	"BasePart", "JointInstance", "WeldConstraint", "LuaSourceContainer", "Sound", "ParticleEmitter", "Beam", "Trail",
	"LayerCollector", "Light", "ProximityPrompt",
}

-- A still copy of one part, put where the preview wants it. The original is only read.
function PreviewRig.Copy(part, cframe)
	local ok, copy = pcall(part.Clone, part)
	if not ok or not copy then return nil end
	for _, child in copy:GetDescendants() do
		for _, class in PreviewRig.Strip do
			if child:IsA(class) then
				child:Destroy()
				break
			end
		end
	end
	-- the game finds things by their tags, a copy must not turn up as one of its own
	pcall(function()
		local tags = game:GetService("CollectionService")
		local all = copy:GetDescendants()
		table.insert(all, copy)
		for _, inst in all do
			for _, tag in tags:GetTags(inst) do tags:RemoveTag(inst, tag) end
		end
	end)
	copy.Anchored = true
	copy.CFrame = cframe
	return copy
end

-- Your character with its clothes and gear. The limbs are stood straight from the rig attachments, as the game's
-- animations move the joints themselves, and what is worn stays where it is on the limb it is fixed to. What is held
-- is left out. Returns nil for a character that is not whole.
function PreviewRig.FromCharacter(character)
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return nil end

	local real, posed, joints = { HumanoidRootPart = root }, { HumanoidRootPart = CFrame.new() }, {}
	for _, link in PreviewRig.Chain do
		local name, parentName, attachment, joint = link[1], link[2], link[3], link[4]
		local part, parent = character:FindFirstChild(name), real[parentName]
		if not (part and part:IsA("BasePart") and parent) then return nil end

		local from, to = parent:FindFirstChild(attachment), part:FindFirstChild(attachment)
		local own, there
		if from and to then
			own, there = to.CFrame, from.CFrame
		else
			local motor = part:FindFirstChildOfClass("Motor6D")
			if not motor then return nil end
			own, there = motor.C1, motor.C0
		end
		posed[name] = posed[parentName] * there * own:Inverse()
		real[name] = part
		if joint then joints[joint] = (posed[name] * own).Position end
	end

	-- which limb every other part is fixed to, followed through the welds from the limbs outwards
	local links = {}
	local others = {}
	local equipped = character:FindFirstChild("Equipped")
	for _, inst in character:GetDescendants() do
		if inst:IsA("JointInstance") or inst:IsA("WeldConstraint") then
			local a, b = inst.Part0, inst.Part1
			if a and b then
				links[a], links[b] = links[a] or {}, links[b] or {}
				table.insert(links[a], b)
				table.insert(links[b], a)
			end
		elseif inst:IsA("BasePart") and not (equipped and inst:IsDescendantOf(equipped)) then
			table.insert(others, inst)
		end
	end

	local owner, queue = {}, {}
	for name, part in real do
		owner[part] = name
		table.insert(queue, part)
	end
	local head = 1
	while queue[head] do
		local part = queue[head]
		head += 1
		for _, other in links[part] or {} do
			if not owner[other] then
				owner[other] = owner[part]
				table.insert(queue, other)
			end
		end
	end

	local model = Instance.new("Model")
	for name, part in real do
		if name ~= "HumanoidRootPart" then
			local copy = PreviewRig.Copy(part, posed[name])
			if not copy then
				model:Destroy()
				return nil
			end
			copy.Parent = model
		end
	end
	for _, part in others do
		local name = owner[part]
		if part == real[name] or part.Transparency >= 1 then continue end
		if not name then
			-- not welded in any way we can follow: it goes with the nearest limb
			local nearest = math.huge
			for limb, limbPart in real do
				local distance = (limbPart.Position - part.Position).Magnitude
				if distance < nearest then name, nearest = limb, distance end
			end
		end
		local copy = PreviewRig.Copy(part, posed[name] * real[name].CFrame:ToObjectSpace(part.CFrame))
		if copy then copy.Parent = model end
	end

	-- clothes are only drawn on a model with a Humanoid
	for _, child in character:GetChildren() do
		if child:IsA("Clothing") or child:IsA("ShirtGraphic") or child:IsA("BodyColors") then
			child:Clone().Parent = model
		end
	end
	Instance.new("Humanoid").Parent = model

	local limbs = {}
	for name, part in real do
		if name ~= "HumanoidRootPart" then limbs[name] = { CFrame = posed[name], Size = part.Size } end
	end
	return { Model = model, Limbs = limbs, Joints = joints }
end

function PreviewRig.Dummy()
	local model = Instance.new("Model")
	local limbs, joints = {}, {}
	for _, shape in {
		{ "Head", 0, 1.5, 1.2, 1.2 }, { "UpperTorso", 0, 0.1, 2, 1.6 }, { "LowerTorso", 0, -0.9, 2, 0.4 },
		{ "LeftUpperArm", -1.5, 0.3, 1, 1.2 }, { "LeftLowerArm", -1.5, -0.8, 1, 1 }, { "LeftHand", -1.5, -1.5, 1, 0.4 },
		{ "RightUpperArm", 1.5, 0.3, 1, 1.2 }, { "RightLowerArm", 1.5, -0.8, 1, 1 }, { "RightHand", 1.5, -1.5, 1, 0.4 },
		{ "LeftUpperLeg", -0.5, -1.7, 1, 1.2 }, { "LeftLowerLeg", -0.5, -2.85, 1, 1.1 }, { "LeftFoot", -0.5, -3.55, 1, 0.3 },
		{ "RightUpperLeg", 0.5, -1.7, 1, 1.2 }, { "RightLowerLeg", 0.5, -2.85, 1, 1.1 }, { "RightFoot", 0.5, -3.55, 1, 0.3 },
	} do
		local part = Instance.new("Part")
		part.Name = shape[1]
		part.Size = Vector3.new(shape[4], shape[5], shape[1] == "Head" and 1.2 or 1)
		part.CFrame = CFrame.new(shape[2], shape[3], 0)
		part.Anchored = true
		part.Color = Color3.fromRGB(163, 162, 165)
		if shape[1] == "Head" then
			local mesh = Instance.new("SpecialMesh")
			mesh.MeshType = Enum.MeshType.Head
			mesh.Scale = Vector3.new(1.25, 1.25, 1.25)
			mesh.Parent = part
		end
		part.Parent = model
		limbs[shape[1] ] = { CFrame = part.CFrame, Size = part.Size }
	end
	for name, at in {
		Neck = Vector3.new(0, 0.9, 0), Waist = Vector3.new(0, -0.7, 0),
		LeftShoulder = Vector3.new(-1.2, 0.6, 0), LeftElbow = Vector3.new(-1.5, -0.3, 0), LeftWrist = Vector3.new(-1.5, -1.3, 0),
		RightShoulder = Vector3.new(1.2, 0.6, 0), RightElbow = Vector3.new(1.5, -0.3, 0), RightWrist = Vector3.new(1.5, -1.3, 0),
		LeftHip = Vector3.new(-0.5, -1.1, 0), LeftKnee = Vector3.new(-0.5, -2.3, 0), LeftAnkle = Vector3.new(-0.5, -3.4, 0),
		RightHip = Vector3.new(0.5, -1.1, 0), RightKnee = Vector3.new(0.5, -2.3, 0), RightAnkle = Vector3.new(0.5, -3.4, 0),
	} do
		joints[name] = at
	end
	return { Model = model, Limbs = limbs, Joints = joints }
end

-- changes when the character is another one, or wears or holds something else
function PreviewRig.Mark(character)
	if not character then return "" end
	local parts, clothes = 0, ""
	for _, inst in character:GetDescendants() do
		if inst:IsA("BasePart") then
			parts += 1
		elseif inst:IsA("Shirt") then
			clothes ..= inst.ShirtTemplate
		elseif inst:IsA("Pants") then
			clothes ..= inst.PantsTemplate
		end
	end
	return `{parts}{clothes}`
end

-- A camera in front of the rig, turned a little to the side, that draws the body this many pixels tall with its
-- middle at this height in a view this big. Gives back the camera's CFrame and where everything lands on screen.
-- yaw and pitch (degrees) turn the camera further round and up or down about the body's middle, zoom brings it closer.
function PreviewRig.Frame(rig, width, height, tall, middle, fov, yaw, pitch, zoom)
	local bottom, top = math.huge, -math.huge
	local function corners(limb, visit)
		local half = limb.Size / 2
		for index = 0, 7 do
			visit(limb.CFrame * Vector3.new(
				index % 2 == 0 and half.X or -half.X,
				index % 4 < 2 and half.Y or -half.Y,
				index < 4 and half.Z or -half.Z
			))
		end
	end
	for _, limb in rig.Limbs do
		corners(limb, function(point)
			bottom, top = math.min(bottom, point.Y), math.max(top, point.Y)
		end)
	end

	local focal = (height / 2) / math.tan(math.rad(fov / 2))
	local distance = focal * (top - bottom) / tall / (zoom or 1)
	local turn = math.rad(15 + (yaw or 0))
	-- looking back at the front: half a turn from the default, less the turn to the side, then tipped up or down
	local facing = CFrame.Angles(0, math.pi - turn, 0) * CFrame.Angles(math.rad(pitch or 0), 0, 0)
	-- the eye is as far back as that says, and raised or lowered in its own view to keep the body's middle in place
	local eye = CFrame.new(0, (top + bottom) / 2, 0) * facing * Vector3.new(0, (middle - height / 2) * distance / focal, distance)
	local camera = CFrame.new(eye) * facing

	local function screen(point)
		local seen = camera:PointToObjectSpace(point)
		local depth = math.max(-seen.Z, 0.1)
		return width / 2 + seen.X * focal / depth, height / 2 - seen.Y * focal / depth, focal / depth
	end

	local left, high, right, low = math.huge, math.huge, -math.huge, -math.huge
	for _, limb in rig.Limbs do
		corners(limb, function(point)
			local x, y = screen(point)
			left, right = math.min(left, x), math.max(right, x)
			high, low = math.min(high, y), math.max(low, y)
		end)
	end

	local points = {}
	for name, at in rig.Joints do
		local x, y = screen(at)
		points[name] = { x, y }
	end
	-- the ends of the limbs are their middles
	for _, name in { "Head", "LeftHand", "RightHand", "LeftFoot", "RightFoot" } do
		local x, y = screen(rig.Limbs[name].CFrame.Position)
		points[name] = { x, y }
	end

	local headX, headY, scale = screen(rig.Limbs.Head.CFrame.Position)
	return camera, {
		Left = math.floor(left) - 1, Top = math.floor(high) - 1, Right = math.ceil(right) + 1, Bottom = math.ceil(low) + 1,
		Points = points, HeadX = headX, HeadY = headY, HeadRadius = rig.Limbs.Head.Size.Y / 2 * scale,
	}
end

-- A live picture of a player ESP box: what is switched on, in its colors, and where each part sits around the box.
-- The text and the health bar are dragged to another side of the box, and a click on a colored line opens its color.
-- Dragging anywhere else turns the body and the wheel over it zooms; Set(nil) puts the view back with the layout.
--   options: Parts = { Enabled, Box, BoxStyle, BoxFill, Name, Info, Skeleton, HeadDot, Look, Snapline, Arrow, Flags,
--            Warning, Visible, SquadColor, Font, TextSize, Outline, Glow } (the elements that hold those settings)
--   The value is the layout, { Name = "Top", Health = "Left", ... }, saved under the element's flag.
--   object:SetAs("Enemy" | "Visible" | "Aiming" | "Squad") previews the colors of that case.
--   object.OnDraw is called after each redraw.
function Section:EspPreview(options)
	local win, parts = self.Window, options.Parts
	-- the preview's height, how tall the body is drawn in it, and where its middle sits
	local height, tall, middle, fov = 268, 112, 137, 20
	local item = self:_item(height, "EspPreview", options.Name or "ESP Preview")

	local defaults = { Name = "Top", Distance = "Bottom", Item = "Bottom", Health = "Left", Flags = "Right" }
	local sides = { Top = true, Bottom = true, Left = true, Right = true }
	local object = { Item = item, Value = table.clone(defaults), Callback = options.Callback, As = "Enemy", Yaw = 0, Pitch = 0, Zoom = 1 }

	local canvas = new("Frame", {
		Bg = "Background", Position = Offset(1, 1), Size = Dim2(1, -2, 1, -2), Radius = Metrics.CardRadius,
		Border = "Outline", ClipsDescendants = true,
	}, item.Frame)
	local hit = new("TextButton", { Size = Dim2(1, 0, 1, 0) }, canvas)
	local note = label(canvas, { Fg = "InactiveText", Text = "ESP is off", TextSize = 11, X = 8, Y = 4, RowH = 14, W = 120 })
	label(canvas, { Fg = "InactiveText", Text = "Drag to turn, scroll to zoom", TextSize = 10, X = 8, Y = height - 20, RowH = 14, W = 180, ZIndex = 9 })

	local function plain(class, z)
		local inst = Instance.new(class)
		inst.BorderSizePixel = 0
		inst.ZIndex = z
		inst.Parent = canvas
		return inst
	end
	local function edge(inst, color)
		local stroke = Instance.new("UIStroke")
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Color = color or Color3.new(0, 0, 0)
		stroke.Thickness = 1
		stroke.Parent = inst
		return stroke
	end
	local function round(n) return math.floor(n + 0.5) end
	local function put(inst, x, y, w, h)
		inst.Position = Offset(round(x), round(y))
		inst.Size = Offset(round(w), round(h))
	end
	local function join(inst, ax, ay, bx, by)
		local dx, dy = bx - ax, by - ay
		inst.AnchorPoint = Vec2(0.5, 0.5)
		put(inst, (ax + bx) / 2, (ay + by) / 2, math.sqrt(dx * dx + dy * dy), 1)
		inst.Rotation = math.deg(math.atan2(dy, dx))
	end

	-- the body the parts are drawn over, in a viewport under them
	local viewport = plain("ViewportFrame", 1)
	viewport.BackgroundTransparency = 1
	viewport.Ambient = Color3.fromRGB(175, 175, 175)
	viewport.LightColor = Color3.new(1, 1, 1)
	viewport.LightDirection = Vector3.new(0.4, -0.6, 1)
	local camera = Instance.new("Camera")
	camera.FieldOfView = fov
	camera.Parent = viewport
	viewport.CurrentCamera = camera
	local world = Instance.new("WorldModel")
	world.Parent = viewport

	local rig, mark = nil, nil
	local dirty = true -- set when the next look has to draw again
	-- where the box, the joints and the head land, for the view's current width
	local shape, shapeWidth = nil, 0

	-- the box's wash deepens towards the feet, and a snapline fades in towards the body
	local function fade(inst, from, to, rotation)
		local gradient = Instance.new("UIGradient")
		gradient.Transparency = NumberSequence.new(from, to)
		gradient.Rotation = rotation
		gradient.Parent = inst
	end
	local fill = plain("Frame", 2)
	fade(fill, 0.98, 0.66, 90)
	local snap = plain("Frame", 3)
	fade(snap, 0.85, 0, 0)
	local box, halo = {}, {}
	for index = 1, 8 do
		box[index] = plain("Frame", 5)
		edge(box[index])
		halo[index] = plain("Frame", 4)
		halo[index].BackgroundTransparency = 0.78
	end

	local bones = {}
	for _, pair in {
		{ "Head", "Neck" }, { "Neck", "Waist" },
		{ "Neck", "LeftShoulder" }, { "LeftShoulder", "LeftElbow" }, { "LeftElbow", "LeftWrist" }, { "LeftWrist", "LeftHand" },
		{ "Neck", "RightShoulder" }, { "RightShoulder", "RightElbow" }, { "RightElbow", "RightWrist" }, { "RightWrist", "RightHand" },
		{ "Waist", "LeftHip" }, { "LeftHip", "LeftKnee" }, { "LeftKnee", "LeftAnkle" }, { "LeftAnkle", "LeftFoot" },
		{ "Waist", "RightHip" }, { "RightHip", "RightKnee" }, { "RightKnee", "RightAnkle" }, { "RightAnkle", "RightFoot" },
	} do
		local under = plain("Frame", 3)
		under.BackgroundColor3 = Color3.new(0, 0, 0)
		table.insert(bones, { From = pair[1], To = pair[2], Frame = plain("Frame", 4), Under = under })
	end

	-- copies your character again when it has changed
	local function refreshRig()
		-- Subject = function() returns the model to copy instead of your own character, the dummy when it gives none
		local character
		if options.Subject then character = options.Subject() else character = Players.LocalPlayer.Character end
		local now = PreviewRig.Mark(character)
		if rig and rig.Character == character and now == mark then return end
		mark = now

		local ok, built = false, nil
		if character then ok, built = pcall(PreviewRig.FromCharacter, character) end
		built = (ok and built) or PreviewRig.Dummy()
		built.Character = character

		if rig then rig.Model:Destroy() end
		rig = built
		rig.Model.Parent = world
		shape = nil
		dirty = true
	end

	local headDot = plain("Frame", 6)
	headDot.BackgroundTransparency = 1
	new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, headDot)
	local headRing = edge(headDot)
	local look = plain("Frame", 6)

	local arrow = plain("TextLabel", 6)
	arrow.BackgroundTransparency = 1
	arrow.Text, arrow.TextSize = utf8.char(9664), 14
	put(arrow, 6, height / 2 - 8, 16, 16)

	local healthBack = plain("Frame", 6)
	healthBack.BackgroundColor3 = Color3.new(0, 0, 0)
	local healthFill = plain("Frame", 7)
	healthFill.BackgroundColor3 = Color3.new(1, 1, 1)
	-- the game's red to green bar, as far as the example player's 65 goes
	local healthColors = Instance.new("UIGradient")
	healthColors.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 40, 40)),
		ColorSequenceKeypoint.new(0.5 / 0.65, Color3.fromRGB(255, 220, 40)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(197, 230, 46)),
	})
	healthColors.Parent = healthFill
	local healthText = plain("TextLabel", 8)
	healthText.BackgroundTransparency = 1
	healthText.Text = "65"

	-- what can be dragged, the health bar by a wider strip than it is
	local function handle(z)
		local button = plain("TextButton", z)
		button.BackgroundTransparency = 1
		button.AutoButtonColor = false
		button.Text = ""
		return button
	end
	local texts = { Name = handle(8), Distance = handle(8), Item = handle(8), Flags = handle(8), Health = handle(9) }
	local order = { "Name", "Distance", "Item", "Flags" }

	-- the layout being dragged, shown before it is let go
	local held = nil
	local width = 0
	local segments = {} -- this draw's colored lines, for clicks: { Object, ax, ay, bx, by }

	local function on(part) return part ~= nil and part.Value == true end

	local function draw()
		width = trackWidth(win, item)
		if not shape or shapeWidth ~= width then
			local view
			view, shape = PreviewRig.Frame(rig, width, height - 2, tall, middle, fov, object.Yaw, object.Pitch, object.Zoom)
			camera.CFrame = view
			viewport.Size = Offset(width, height - 2)
			shapeWidth = width
		end
		local cx = math.floor(width / 2)
		local left, right, boxTop, boxBottom = shape.Left, shape.Right, shape.Top, shape.Bottom
		local headX, headY = shape.HeadX, shape.HeadY
		local layout = held or object.Value
		table.clear(segments)

		local info = (parts.Info and parts.Info.Value) or {}
		local squad, aiming = object.As == "Squad", object.As == "Aiming" and on(parts.Warning)
		local override = nil
		if aiming then
			override = parts.Warning.Color.Value
		elseif object.As == "Visible" and on(parts.Visible) then
			override = parts.Visible.Color.Value
		end
		local function colorOf(part, ignoreOverride)
			if squad and parts.SquadColor then return parts.SquadColor.Value end
			if override and not ignoreOverride then return override end
			return part.Color.Value
		end
		local function part(which, shown, ax, ay, bx, by)
			if shown then table.insert(segments, { which, ax, ay, bx, by }) end
		end

		note.Visible = not on(parts.Enabled)

		-- snapline
		local shown = on(parts.Snapline)
		snap.Visible = shown
		if shown then
			snap.BackgroundColor3 = colorOf(parts.Snapline)
			join(snap, cx, height, cx, boxBottom)
			part(parts.Snapline, true, cx, height, cx, boxBottom)
		end

		-- box
		shown = on(parts.Box)
		local glow = parts.Glow == nil or parts.Glow.Value == true
		local outline = parts.Outline == nil or parts.Outline.Value == true
		fill.Visible = shown and parts.BoxFill ~= nil and parts.BoxFill.Value == true
		local corners = parts.BoxStyle ~= nil and parts.BoxStyle.Value == "Corners"
		for index, segment in box do
			segment.Visible = shown and (corners or index <= 4)
			halo[index].Visible = segment.Visible and glow
		end
		if shown then
			local color = colorOf(parts.Box)
			fill.BackgroundColor3, fill.BackgroundTransparency = color, 0
			put(fill, left, boxTop, right - left, boxBottom - boxTop)
			for _, segment in box do segment.BackgroundColor3 = color end
			if corners then
				local length = math.floor(math.min(right - left, boxBottom - boxTop) * 0.25)
				put(box[1], left, boxTop, length, 1); put(box[2], left, boxTop, 1, length)
				put(box[3], right - length, boxTop, length, 1); put(box[4], right, boxTop, 1, length)
				put(box[5], left, boxBottom, length, 1); put(box[6], left, boxBottom - length, 1, length)
				put(box[7], right - length, boxBottom, length + 1, 1); put(box[8], right, boxBottom - length, 1, length)
			else
				put(box[1], left, boxTop, right - left, 1); put(box[2], left, boxBottom, right - left + 1, 1)
				put(box[3], left, boxTop, 1, boxBottom - boxTop); put(box[4], right, boxTop, 1, boxBottom - boxTop)
			end
			for index, segment in box do
				local at, size = segment.Position, segment.Size
				halo[index].BackgroundColor3 = color
				put(halo[index], at.X.Offset - 2, at.Y.Offset - 2, size.X.Offset + 4, size.Y.Offset + 4)
			end
			part(parts.Box, true, left, boxTop, right, boxTop)
			part(parts.Box, true, left, boxBottom, right, boxBottom)
			part(parts.Box, true, left, boxTop, left, boxBottom)
			part(parts.Box, true, right, boxTop, right, boxBottom)
		end

		-- skeleton
		shown = on(parts.Skeleton)
		for _, bone in bones do
			bone.Frame.Visible = shown
			bone.Under.Visible = shown and outline
			if shown then
				local from, to = shape.Points[bone.From], shape.Points[bone.To]
				local ax, ay, bx, by = from[1], from[2], to[1], to[2]
				bone.Frame.BackgroundColor3 = colorOf(parts.Skeleton)
				join(bone.Frame, ax, ay, bx, by)
				join(bone.Under, ax, ay, bx, by)
				bone.Under.Size = bone.Under.Size + Offset(0, 2)
				part(parts.Skeleton, true, ax, ay, bx, by)
			end
		end

		-- head dot and view direction
		shown = on(parts.HeadDot)
		headDot.Visible = shown
		if shown then
			headRing.Color = colorOf(parts.HeadDot, true)
			local radius = shape.HeadRadius
			put(headDot, headX - radius, headY - radius, radius * 2, radius * 2)
			part(parts.HeadDot, true, headX - radius, headY, headX + radius, headY)
		end
		shown = on(parts.Look)
		look.Visible = shown
		if shown then
			look.BackgroundColor3 = colorOf(parts.Look, true)
			join(look, headX, headY, headX + 36, headY + 8)
			part(parts.Look, true, headX, headY, headX + 36, headY + 8)
		end

		shown = on(parts.Arrow)
		arrow.Visible = shown
		if shown then
			arrow.TextColor3 = colorOf(parts.Arrow, not aiming)
			part(parts.Arrow, true, 8, height / 2, 20, height / 2)
		end

		-- text
		local size = ({ Small = 11, Medium = 12, Large = 14 })[parts.TextSize and parts.TextSize.Value or "Medium"] or 12
		local fontName = parts.Font and parts.Font.Value or "Plex"
		-- the closest built in Roblox fonts to the drawing fonts
		local family = if fontName == "UI" then "SourceSansPro" elseif fontName == "System" then "Arial" else "Inconsolata"
		local font = Font.new(`rbxasset://fonts/families/{family}.json`)
		local function style(inst, text, color, textSize)
			inst.FontFace = font
			inst.TextSize = textSize
			inst.Text = text
			inst.TextColor3 = color
			inst.TextStrokeColor3 = Color3.new(0, 0, 0)
			inst.TextStrokeTransparency = outline and 0.2 or 1
		end

		-- health
		local healthShown = info["Health Bar"] == true
		local healthSide = layout.Health
		local upright = healthSide == "Left" or healthSide == "Right"
		for _, inst in { healthBack, healthFill, healthText, texts.Health } do inst.Visible = healthShown end
		local clear = { Top = 0, Bottom = 0, Left = 0, Right = 0 }
		if healthShown then
			style(healthText, "65", Color3.new(1, 1, 1), size - 1)
			local tall, wide = boxBottom - boxTop, right - left
			healthText.TextXAlignment = Enum.TextXAlignment.Center
			if upright then
				clear[healthSide] = 25
				local x = if healthSide == "Left" then left - 7 else right + 3
				put(healthBack, x, boxTop - 1, 4, tall + 2)
				local filled = round(tall * 0.65)
				put(healthFill, x + 1, boxBottom - filled, 2, filled)
				healthColors.Rotation = -90
				put(healthText, if healthSide == "Left" then x - 17 else x + 5, boxBottom - filled - size / 2, 16, size)
				put(texts.Health, if healthSide == "Left" then x - 18 else x - 4, boxTop - 1, 26, tall + 2)
			else
				clear[healthSide] = 7
				local y = if healthSide == "Top" then boxTop - 7 else boxBottom + 3
				put(healthBack, left - 1, y, wide + 2, 4)
				put(healthFill, left, y + 1, round(wide * 0.65), 2)
				healthColors.Rotation = 0
				put(healthText, right + 3, y - size / 2 + 2, 16, size)
				put(texts.Health, left - 1, y - 4, wide + 2, 12)
			end
		end

		-- Words = { Name, Item, Flags } shows these in place of the example player's
		local say = options.Words or {}
		local words = {
			Name = { on(parts.Name), say.Name or "PlayerName", on(parts.Name) and colorOf(parts.Name, true) or nil, size },
			Distance = { info.Distance == true, "128 studs", Color3.new(1, 1, 1), size },
			Item = {
				info["Held Item"] == true or info.Attachments == true,
				say.Item or (info.Attachments and "M4A1 [ACOG]" or "M4A1"), Color3.fromRGB(210, 210, 210), size,
			},
			Flags = { on(parts.Flags) or aiming, "", Color3.new(1, 1, 1), size - 2 },
		}
		local flagLines = {}
		if aiming then table.insert(flagLines, "AIMING") end
		if on(parts.Flags) and say.Flags then
			table.insert(flagLines, say.Flags)
		elseif on(parts.Flags) then
			table.insert(flagLines, "RELOAD")
			table.insert(flagLines, "AIM")
			table.insert(flagLines, "CROUCH")
			table.insert(flagLines, "LIGHT")
			table.insert(flagLines, "INVENTORY")
		end
		words.Flags[2] = table.concat(flagLines, "\n")
		if aiming and not on(parts.Flags) then words.Flags[3] = parts.Warning.Color.Value end

		-- each side is filled from the box outwards in the same order the game draws it
		local columns = { Top = {}, Bottom = {}, Left = {}, Right = {} }
		for _, key in order do
			local word = words[key]
			local inst = texts[key]
			inst.Visible = word[1] == true
			if word[1] then
				local count, longest = 0, 0
				for line in string.gmatch(word[2], "[^\n]+") do
					count += 1
					longest = math.max(longest, #line)
				end
				style(inst, word[2], word[3], word[4])
				table.insert(columns[layout[key] ], { Inst = inst, W = math.ceil(longest * word[4] * 0.65) + 6, H = count * word[4] })
			end
		end

		for side, column in columns do
			local total = 0
			for _, entry in column do total += entry.H end
			local y = if side == "Top" then boxTop - 3 - clear.Top - total
				elseif side == "Bottom" then boxBottom + 2 + clear.Bottom
				else boxTop - 2
			for _, entry in column do
				local x, align = cx - entry.W / 2, Enum.TextXAlignment.Center
				if side == "Left" then
					x, align = left - 4 - clear.Left - entry.W, Enum.TextXAlignment.Right
				elseif side == "Right" then
					x, align = right + 4 + clear.Right, Enum.TextXAlignment.Left
				end
				entry.Inst.TextXAlignment = align
				entry.Inst.TextYAlignment = Enum.TextYAlignment.Top
				-- a little taller than the text, as lines that don't fit a label are not drawn
				put(entry.Inst, x, y, entry.W, entry.H + 4)
				y += entry.H
			end
		end

		if object.OnDraw then fire(object.OnDraw) end
	end

	function object:Set(value, silent)
		local layout = table.clone(defaults)
		if type(value) == "table" then
			for key, side in value do
				if defaults[key] and sides[side] then layout[key] = side end
			end
		end
		object.Value = layout
		if value == nil then
			object:SetView(0, 0, 1)
		end
		dirty = true
		if not silent then changed(object, layout) end
	end

	-- where the body is looked at from: degrees round, degrees up or down, and how close
	function object:SetView(yaw, pitch, zoom)
		object.Yaw, object.Pitch, object.Zoom = yaw % 360, math.clamp(pitch, -60, 60), math.clamp(zoom, 0.5, 3)
		shape = nil
		dirty = true
	end

	function object:SetAs(mode)
		object.As = mode
		dirty = true
	end

	-- the part a click landed nearest to, within a few pixels
	local function partAt(x, y)
		local best, nearest = nil, 6
		for _, segment in segments do
			local which, ax, ay, bx, by = table.unpack(segment)
			local dx, dy = bx - ax, by - ay
			local along = math.clamp(((x - ax) * dx + (y - ay) * dy) / math.max(dx * dx + dy * dy, 1), 0, 1)
			local distance = math.sqrt((x - ax - dx * along) ^ 2 + (y - ay - dy * along) ^ 2)
			if distance < nearest then best, nearest = which, distance end
		end
		return best
	end

	local function openColor(which)
		if which and which.Color then win:OpenPicker(canvas, which.Color) end
	end

	-- a press that moves turns the body, one that does not is a click on whatever line is there
	hit.InputBegan:Connect(function(input)
		if not isClick(input) then return end
		local start, moved = mousePos(), false
		local yaw, pitch = object.Yaw, object.Pitch
		beginDrag(function(point)
			moved = moved or (point - start).Magnitude > 4
			if moved then
				object:SetView(yaw + (point.X - start.X) * 0.8, pitch - (point.Y - start.Y) * 0.5, object.Zoom)
			end
		end, function()
			if not moved then
				local point = start - canvas.AbsolutePosition
				openColor(partAt(point.X, point.Y))
			end
		end)
	end)

	-- the wheel over the picture zooms it instead of scrolling the page
	win:_onWheel(item, function(point, direction)
		if not item.Visible or self.Collapsed == true or self.Tab ~= win.CurrentTab then return false end
		if not inside(canvas, point) or not inside(self.Column.Scroll, point) then return false end
		object:SetView(object.Yaw, object.Pitch, object.Zoom * (if direction > 0 then 1.15 else 1 / 1.15))
		return true
	end)

	for key, inst in texts do
		inst.InputBegan:Connect(function(input)
			if not isClick(input) then return end
			local start, moved = mousePos(), false
			local function sideAt(point)
				local x = point.X - canvas.AbsolutePosition.X - (shape.Left + shape.Right) / 2
				local y = point.Y - canvas.AbsolutePosition.Y - (shape.Top + shape.Bottom) / 2
				x, y = x / ((shape.Right - shape.Left) / 2), y / ((shape.Bottom - shape.Top) / 2)
				if math.abs(x) > math.abs(y) then return x < 0 and "Left" or "Right" end
				return y < 0 and "Top" or "Bottom"
			end
			beginDrag(function(point)
				moved = moved or (point - start).Magnitude > 4
				if not moved then return end
				local side = sideAt(point)
				if not held or held[key] ~= side then
					held = table.clone(object.Value)
					held[key] = side
					dirty = true
				end
			end, function()
				if held then
					local layout = held
					held = nil
					object:Set(layout)
				elseif not moved and key == "Name" then
					openColor(parts.Name)
				end
			end)
		end)
	end

	-- redrawn only when something it shows has changed, and only while it can be seen
	local last, wait, since = "", 0, math.huge
	local watched = {}
	for _, key in { "Enabled", "Box", "BoxStyle", "BoxFill", "Name", "Info", "Skeleton", "HeadDot", "Look", "Snapline", "Arrow", "Flags", "Warning", "Visible", "SquadColor", "Font", "TextSize", "Outline", "Glow" } do
		if parts[key] then table.insert(watched, parts[key]) end
	end
	local function signature()
		local out = { tostring(trackWidth(win, item)) }
		for _, element in watched do
			local value = element.Value
			if type(value) == "table" then
				for _, option in element.Options do table.insert(out, value[option] and "1" or "0") end
			else
				table.insert(out, tostring(value))
			end
			if element.Color then table.insert(out, tostring(element.Color.Value)) end
		end
		return table.concat(out, ",")
	end
	local function update(dt)
		wait -= dt
		since += dt
		if not dirty and wait > 0 then return end
		wait = 1 / 20
		if not win.Visible or item.Section.Tab.Page.Parent ~= win.Pages then
			-- looked at again as soon as it is back on screen
			since = math.huge
			return
		end
		if since >= 1 then
			since = 0
			refreshRig()
		end
		local now = signature()
		if dirty or now ~= last then
			dirty, last = false, now
			draw()
		end
	end
	-- it runs before the first frame that shows the tab, so nothing is copied or drawn until then
	Jobs[update] = true
	item.Frame.Destroying:Once(function() Jobs[update] = nil end)

	register(self, object, options, item)
	return object
end

function Tab:Section(options)
	local win = self.Window
	local column = self.Columns[options.Side or 1]
	local headerH = options.Description and Metrics.HeaderDescH or Metrics.HeaderH
	local root = new("Frame", { Name = options.Name, Size = Dim2(1, 0, 0, headerH) }, column.Scroll)
	local header = new("TextButton", { Size = Dim2(1, 0, 0, headerH - 8) }, root)
	local hovering = false
	local titleColor = function() return hovering and Current.Text or Current.InactiveText end
	local icon = makeIcon(header, options.Icon or "cube", 16, titleColor, "Tab")
	local title = label(header, { Text = options.Name, X = 27, Right = options.Collapsible and 20 or 0, Fg = titleColor, Truncate = Enum.TextTruncate.AtEnd })
	local chevron = options.Collapsible and makeIcon(header, "chevron", 12, titleColor, "Tab", {
		AnchorPoint = Vec2(1, 0), Position = Dim2(1, -3, 0, 2),
	}) or nil
	-- wraps onto as many lines as it needs, the header grows with it (see below)
	local about = nil
	if options.Description then
		about = new("TextLabel", {
			Fg = "InactiveText", Text = options.Description, TextSize = 11, TextWrapped = true,
			Position = Offset(0, 18), Size = Dim2(1, 0, 0, 14),
		}, header)
	end
	local section
	local card = new("Frame", {
		Bg = "Inline", Active = true, Position = Offset(1, headerH + 1), Size = Dim2(1, -2, 0, 0),
		Radius = Metrics.CardRadius,
	}, root)
	local stroke = new("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1 }, card)
	bind(stroke, "Color", function() return section and section.Dragging and Current.Accent or Current.Outline end)
	local body = new("Frame", { Position = Offset(Metrics.Pad - 1, -1), Size = Dim2(1, -(Metrics.Pad - 1) * 2, 1, 2) }, card)
	section = setmetatable({
		Window = win, Tab = self, Column = column, Name = options.Name, Root = root, Card = card, Body = body,
		Absent = win:_unmet(options.Needs), -- everything in it is then left out
		Items = {}, HeaderH = headerH, TotalH = headerH, CardH = 0, Y = 0, Dragging = false, Dropping = false, Title = title,
		Collapsible = options.Collapsible == true, Collapsed = false, Chevron = chevron,
	}, Section)
	table.insert(column.Sections, section)
	table.insert(win.Sections, section)
	local function paintHeader()
		icon.Update()
		refresh(title)
		if chevron then chevron.Update() end
	end
	hoverable(header, function() hovering = true; paintHeader() end, function() hovering = false; paintHeader() end)
	header.MouseButton1Down:Connect(function() section:_beginDrag() end)
	if section.Collapsible then
		-- Items are clipped while the card folds, so nothing shows past its edge mid-animation.
		card.ClipsDescendants = true
		if options.NoSave ~= true then
			-- Configs remember whether it's folded.
			local flag = self.Name .. "/" .. tostring(options.Name) .. "/Collapsed"
			section.CollapseFlag = { Root = root, Value = false, Set = function(_, value) section:SetCollapsed(value == true) end }
			win.Flags[flag] = section.CollapseFlag
		end
	end
	section:Layout(false)
	if options.Collapsed then section:SetCollapsed(true, false) end
	if about then
		local meter = wrapMeter(about)
		local function fit()
			local textH = math.max(math.ceil(meter.TextBounds.Y), 14)
			about.Size = Dim2(1, 0, 0, textH)
			local height = Metrics.HeaderDescH + textH - 14
			if height ~= section.HeaderH then
				section.HeaderH = height
				header.Size = Dim2(1, 0, 0, height - 8)
				card.Position = Offset(1, height + 1)
				section:Layout(false)
			end
		end
		meter:GetPropertyChangedSignal("TextBounds"):Connect(fit)
		table.insert(win.ResizeJobs, fit)
		fit()
	end
	return section
end

-------------------------------------------------------------------------------
-- Window
-------------------------------------------------------------------------------

local function guiParent(screen)
	local ok = false
	if typeof(gethui) == "function" then
		ok = pcall(function() screen.Parent = gethui() end)
	end
	if not ok then
		ok = pcall(function() screen.Parent = game:GetService("CoreGui") end)
	end
	if not ok or not screen.Parent then
		screen.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	end
end

local function shift(gui, dy)
	if dy ~= 0 then
		gui.Position = gui.Position + UDim2.fromOffset(0, dy)
	end
end

local function ensure(self)
	self.SidebarStart = self.SidebarStart or self.SidebarY
	self.RootTabs = self.RootTabs or {}     -- tabs with no category
	self.CategoryList = self.CategoryList or {}
end

-- fn(point, direction) is offered the mouse wheel before the page scrolls, for as long as the element exists.
function Window:_onWheel(item, fn)
	self.WheelTargets = self.WheelTargets or {}
	local targets = self.WheelTargets
	table.insert(targets, fn)
	item.Frame.Destroying:Once(function()
		local at = table.find(targets, fn)
		if at then table.remove(targets, at) end
	end)
end

-- Recomputes every header/tab position from scratch, in category order.
function Window:Relayout()
	ensure(self)
	local y = self.SidebarStart
	local hasTabs, afterCategory = false, false

	local function layoutTab(tab)
		y += afterCategory and Metrics.CategoryToTab or Metrics.TabPitch
		afterCategory, hasTabs = false, true
		local top = y - Metrics.TabH / 2
		shift(tab.Button, top - tab.Y)
		tab.Y = top
	end

	for _, tab in self.RootTabs do
		layoutTab(tab)
	end

	for _, category in self.CategoryList do
		local cy = y + (hasTabs and Metrics.TabToCategory or 0)
		shift(category.Label, cy - category.Y)
		category.Y = cy
		y = cy
		afterCategory = true

		for _, tab in category.Tabs do
			layoutTab(tab)
		end
	end

	-- keep the old fields in sync in case anything else reads them
	self.SidebarY, self.SidebarHasTabs, self.SidebarAfterCategory = y, hasTabs, afterCategory

	if self.CurrentTab and self.Indicator then
		place(self.Indicator, "Position", Offset(Metrics.Pad + 1, self.CurrentTab.Y + 1), false, "Soft")
	end

	-- Tabs added after the window was sized (plugins load last) mustn't run under the search box:
	-- grow to the same minimum a resize enforces.
	if self.Holder and self.Height and self.Height < self:_minHeight() then
		if self.Moved[self.Holder] then
			self:SetSize(self.Width, self:_minHeight())
		else
			self:_applySize(self.Width, self:_minHeight())
		end
	end
end

function Window:Category(name)
	ensure(self)

	for _, existing in self.CategoryList do
		if existing.Name == name then
			self.LastCategory = existing
			return existing
		end
	end

	-- created at y = 0; Relayout moves it into place
	local category = {
		Name = name,
		Y = 0,
		Tabs = {},
		Label = label(self.Sidebar, { Fg = "InactiveText", Text = name, TextSize = 11, Weight = Enum.FontWeight.Medium, X = Metrics.Pad + 1, RowH = 14, Y = -7, W = 120 }),
	}
	table.insert(self.CategoryList, category)
	self.LastCategory = category
	self:Relayout()
	return category
end

function Window:Tab(options)
	ensure(self)

	local category = options.Category and self:Category(options.Category) or self.LastCategory

	local tab = setmetatable({ Window = self, Name = options.Name, Category = category and category.Name or nil, Y = 0 }, Tab)
	-- Wide = true: one column across the page, for content that needs the room (Section:Gallery)
	tab.Wide = options.Wide == true
	local columnW = tab.Wide and self.ColumnW * 2 + Metrics.Pad or self.ColumnW
	local button = new("TextButton", { Position = Offset(Metrics.Pad, tab.Y), Size = Offset(Metrics.TabW, Metrics.TabH), ZIndex = 2 }, self.Sidebar)
	tab.Button = button
	local hovering = false
	local isActive = function() return self.CurrentTab == tab end
	local color = function() return (isActive() or hovering) and Current.Text or Current.InactiveText end
	local hole = function() return isActive() and Current.Inline or Current.Background end
	tab.Icon = makeIcon(button, options.Icon or "cube", 16, color, hole, { Position = Offset(6, 6) })
	tab.Label = label(button, { Text = options.Name, X = 33, TextSize = 13, RowH = Metrics.TabH, Fg = color, Right = 6, Truncate = Enum.TextTruncate.AtEnd })
	tab.LabelY = tab.Label.Position.Y.Offset

	-- built in the park, SelectTab brings it into the window (see where Park is made)
	tab.Page = new("Frame", { Name = options.Name, Size = Dim2(1, 0, 1, 0), Visible = false }, self.Park)
	tab.Columns = {}
	for index = 1, tab.Wide and 1 or 2 do
		local scroll = new("ScrollingFrame", {
			Position = Offset(Metrics.Pad + (index - 1) * (self.ColumnW + Metrics.Pad), 0),
			Size = Dim2(0, columnW, 1, 0), ScrollBarThickness = 0, CanvasSize = Offset(0, 0),
			ScrollingEnabled = not UserInputService.MouseEnabled, ClipsDescendants = true,
		}, tab.Page)
		local column = setmetatable({ Scroll = scroll, Sections = {}, Target = 0, ContentH = 0, Tab = tab, ShowTop = false, ShowBottom = false }, Column)
		local function edge(position, rotation)
			local frame = new("Frame", { Bg = "Tab", BackgroundTransparency = 1, Position = position, Size = Offset(columnW, 14), ZIndex = 4 }, tab.Page)
			new("UIGradient", { Rotation = rotation, Transparency = NumberSequence.new(1, 0) }, frame)
			return frame
		end
		local edgeX = Metrics.Pad + (index - 1) * (self.ColumnW + Metrics.Pad)
		column.FadeTop, column.FadeBottom = edge(Offset(edgeX, 0), 270), edge(Dim2(0, edgeX, 1, -14), 90)
		table.insert(self.Columns, column)
		tab.Columns[index] = column
	end

	local function paint()
		tab.Icon.Update()
		refresh(tab.Label)
		animate(tab.Label, "Position", Offset(hovering and not isActive() and 35 or 33, tab.LabelY), "Smooth")
	end
	tab.Paint = paint
	hoverable(button, function() hovering = true; paint() end, function() hovering = false; paint() end)
	button.MouseButton1Click:Connect(function() self:SelectTab(tab) end)
	table.insert(self.Tabs, tab)

	table.insert(category and category.Tabs or self.RootTabs, tab)
	self:Relayout() -- positions the button, and moves any tabs below it down

	if not self.CurrentTab then self:SelectTab(tab, true) end
	return tab
end

function Window:SelectTab(tab, instant)
	if self.CurrentTab == tab then return end
	local previous = self.CurrentTab
	self.CurrentTab = tab
	self:CloseFloating()
	if previous then
		previous.Page.Visible = false
		previous.Page.Parent = self.Park
		previous.Paint()
	end
	tab.Page.Parent = self.Pages
	tab.Page.Visible = true
	tab.Paint()
	self.Indicator.Visible = true
	place(self.Indicator, "Position", Offset(Metrics.Pad + 1, tab.Y + 1), not instant, "Soft")
	if not instant then
		self.Veil.BackgroundTransparency = 0
		animate(self.Veil, "BackgroundTransparency", 1, "Soft")
		tab.Page.Position = Offset(0, 10)
		animate(tab.Page, "Position", Offset(0, 0), "Soft")
	end
end

function Window:SetHotkeyActive(object, active)
	local entry = self.HotkeyEntries[object]
	local shouldShow = active and object.Key ~= nil
	if shouldShow and not entry then
		local frame = new("Frame", { Bg = "Background", Size = Offset(40, 24), Radius = Metrics.FloatRadius, Border = "Outline", Visible = false }, self.Hotkeys)
		new("Frame", { Bg = "Accent", Position = Offset(1, 5), Size = Offset(2, 14), Radius = Metrics.SmallRadius }, frame)
		-- Wider than any key name: the frame is sized from this label's bounds, so the label is not.
		local text = label(frame, { TextSize = 12, X = Metrics.Pad, W = 1000, RowH = 24, Weight = Enum.FontWeight.SemiBold })
		entry = { Frame = frame, Label = text, Fader = newFader(frame) }
		self.HotkeyEntries[object] = entry
		table.insert(self.HotkeyOrder, object)
		text:GetPropertyChangedSignal("TextBounds"):Connect(function()
			frame.Size = Offset(math.ceil(text.TextBounds.X) + Metrics.Pad * 2, 24)
		end)
		setText(text, (object.Name or "Key") .. " - " .. keyName(object.Key))
		frame.Size = Offset(math.ceil(text.TextBounds.X) + Metrics.Pad * 2, 24)
		frame.Position = Offset(-14, 33 * #self.HotkeyOrder + 1)
		entry.Fader:Show()
	elseif entry and shouldShow then
		setText(entry.Label, (object.Name or "Key") .. " - " .. keyName(object.Key))
		return
	elseif entry then
		self.HotkeyEntries[object] = nil
		table.remove(self.HotkeyOrder, table.find(self.HotkeyOrder, object))
		animate(entry.Frame, "Position", Offset(-14, entry.Frame.Position.Y.Offset), "Smooth")
		entry.Fader:Hide(function() entry.Frame:Destroy() end)
	else
		return
	end
	for index, key in self.HotkeyOrder do
		animate(self.HotkeyEntries[key].Frame, "Position", Offset(1, 33 * index + 1), "Settle")
	end
end

function Window:Notify(options)
	if type(options) == "string" then options = { Text = options } end
	-- One that has gone is kept and shown again: building one is a dozen objects and a shotgun asks for nine at once.
	-- Kept by icon; one with a colour of its own is built for the occasion.
	local kind = not options.Color and (options.Icon or "check")
	self.NotifySpare = self.NotifySpare or {}
	local spare = kind and self.NotifySpare[kind]
	local card = spare and table.remove(spare)
	if card then
		setText(card.Label, options.Text or "")
		-- its slide out may still be settling, and would carry on from there
		local map = Tracks[card.Frame]
		if map and map.Position then untrack(map.Position) end
	else
		local frame = new("Frame", { Bg = "Background", Size = Offset(60, 28), Radius = Metrics.FloatRadius, Border = "Outline", Visible = false }, self.Notifications)
		makeIcon(frame, options.Icon or "check", 14, function() return options.Color or RGB(112, 205, 132) end, "Background", { Position = Offset(8, 7) })
		local text = label(frame, { Text = options.Text, TextSize = 12, X = 28, RowH = 28, W = 340, Truncate = Enum.TextTruncate.AtEnd })
		card = { Frame = frame, Label = text, Fader = newFader(frame) }
		text:GetPropertyChangedSignal("TextBounds"):Connect(function() if card.Fit then card.Fit() end end)
	end
	local frame, text = card.Frame, card.Label
	local entry = { Frame = frame, Fader = card.Fader }
	table.insert(self.NotifyStack, 1, entry)
	local function fit()
		frame.Size = Offset(math.min(math.ceil(text.TextBounds.X), 340) + 38, 28)
		-- Re-centred as the text is measured (a font can finish loading after it appears).
		if entry.Placed and not entry.Gone then self:_stackNotifications() end
	end
	card.Fit = fit
	fit()
	function entry.Dismiss()
		if entry.Gone then return end
		entry.Gone = true
		table.remove(self.NotifyStack, table.find(self.NotifyStack, entry))
		local position = frame.Position
		animate(frame, "Position", Offset(position.X.Offset, position.Y.Offset + 12), "Smooth")
		entry.Fader:Hide(function()
			local list = kind and (self.NotifySpare[kind] or {})
			if list and #list < 12 then
				self.NotifySpare[kind] = list
				table.insert(list, card)
			else
				frame:Destroy()
			end
		end)
		self:_stackNotifications()
	end
	self:_stackNotifications()
	entry.Fader:Show()
	-- Rapid actions shouldn't bury the screen.
	if #self.NotifyStack > 6 then self.NotifyStack[#self.NotifyStack].Dismiss() end
	task.delay(options.Duration or 3, entry.Dismiss)
end

-- Where the newest notification sits: the lower middle of the screen, just above the watermark's spot. A script can
-- set Window.NotifyLimit to a function returning the height (in screen pixels from the top) they have to stay above,
-- for a bar of its own along the bottom of the screen; nothing, or a failing call, leaves the default.
function Window:_notifyBottom()
	local bottom = self.Screen.AbsoluteSize.Y - 44 - 8 - 28
	local limit = self.NotifyLimit
	if limit then
		local ok, y = pcall(limit)
		if ok and type(y) == "number" then bottom = math.min(bottom, floor(y) - 8 - 28) end
	end
	return bottom
end

-- Notifications stack in the lower middle of the screen: the newest at the bottom, older ones pushed up. Each is
-- centred on whole pixels.
function Window:_stackNotifications()
	local size = self.Screen.AbsoluteSize
	if size.X <= 0 then return end
	local bottom = self:_notifyBottom()
	self.NotifyBottom = bottom
	for index, item in self.NotifyStack do
		local frame = item.Frame
		local x = floor((size.X - frame.Size.X.Offset) / 2)
		local y = bottom - (index - 1) * 36
		if not item.Placed then
			item.Placed = true
			frame.Position = Offset(x, y + 12)
		end
		animate(frame, "Position", Offset(x, y), "Settle")
	end
end

-------------------------------------------------------------------------------
-- Tooltips: one shared hint box, shown once the pointer rests on an element
-------------------------------------------------------------------------------

local TIP_WIDTH, TIP_DELAY = 220, 0.45

function Window:_tip()
	if self.Tip then return self.Tip end
	local frame = new("Frame", { Name = "Tooltip", Bg = "Background", Radius = Metrics.Radius, Border = "Outline", Visible = false, Size = Offset(40, 24), ZIndex = 60 }, self.Screen)
	local text = new("TextLabel", { Fg = "Text", TextSize = 12, TextWrapped = true, Position = Offset(8, 6), Size = Offset(TIP_WIDTH, 200), ZIndex = 61 }, frame)
	local tip = { Frame = frame, Text = text, Fader = newFader(frame) }
	function tip.Fit()
		local bounds = text.TextBounds
		frame.Size = Offset(math.ceil(math.min(bounds.X, TIP_WIDTH)) + 16, math.ceil(bounds.Y) + 12)
	end
	text:GetPropertyChangedSignal("TextBounds"):Connect(tip.Fit)
	self.Tip = tip
	return tip
end

function Window:_showTip(item, text)
	local tip = self:_tip()
	local token = {}
	tip.Token, tip.Owner = token, item
	task.delay(TIP_DELAY, function()
		if tip.Token ~= token or not self.Visible or not item.Frame.Visible then return end
		setText(tip.Text, text)
		tip.Fit()
		-- Below the element, or above it when there's no room; always inside the screen.
		local p, s, screen = item.Frame.AbsolutePosition, item.Frame.AbsoluteSize, self.Screen.AbsoluteSize
		local size = tip.Frame.Size
		local below = toLayer(Vec2(p.X, p.Y + s.Y + 6))
		local x = math.clamp(below.X, 4, math.max(4, screen.X - size.X.Offset - 4))
		local y = below.Y
		if y + size.Y.Offset > screen.Y - 4 then y = toLayer(p).Y - size.Y.Offset - 6 end
		x, y = round(x), round(y)
		tip.Frame.Position = Offset(x, y + 4)
		animate(tip.Frame, "Position", Offset(x, y), "Smooth")
		tip.Fader:Show(nil, "Fast")
	end)
end

function Window:_hideTip(item)
	local tip = self.Tip
	if not tip or (item and tip.Owner ~= item) then return end
	tip.Token, tip.Owner = nil, nil
	if tip.Frame.Visible then tip.Fader:Hide(nil, "Fast") end
end

-------------------------------------------------------------------------------
-- Dialogs: a title, wrapped text and a row of buttons over a dimmed window
-------------------------------------------------------------------------------

-- The shorthand form: Confirm / Cancel labels and one Callback(accepted).
local function dialogButtons(options)
	if options.Buttons then return options.Buttons end
	local callback = options.Callback
	local list = {}
	if options.Cancel ~= false then
		table.insert(list, { Text = options.Cancel or "Cancel", Cancel = true, Callback = function() fire(callback, false) end })
	end
	table.insert(list, { Text = options.Confirm or "Confirm", Primary = true, Delay = options.Delay, Callback = function() fire(callback, true) end })
	return list
end

function Window:Dialog(options)
	options = options or {}
	local handle = { Options = options, Closed = false }
	function handle.Close()
		if handle.Closed then return end
		handle.Closed = true
		local queued = table.find(self.DialogQueue, handle)
		if queued then table.remove(self.DialogQueue, queued) end
		if handle.Shut then handle.Shut() end
	end
	if self.ActiveDialog then
		table.insert(self.DialogQueue, handle)
	else
		self:_openDialog(handle)
	end
	return handle
end

function Window:_openDialog(handle)
	local options, pad = handle.Options, Metrics.Pad
	local width = options.Width or 320
	self.ActiveDialog = handle
	self:CloseSearch()
	self:CloseFloating()
	self:_hideTip()

	local host = new("Frame", { Name = "DialogHost", Size = Dim2(1, 0, 1, 0), Visible = false, ZIndex = 25 }, self.Root)
	local overlay = new("TextButton", {
		BackgroundTransparency = 0.45, BackgroundColor3 = Color3.new(0, 0, 0), Size = Dim2(1, 0, 1, 0), Radius = Metrics.WindowRadius,
	}, host)
	local modal = new("TextButton", { Bg = "Background", Size = Offset(width, 120), Radius = Metrics.WindowRadius, Border = "Outline" }, overlay)
	label(modal, { Text = options.Title or "", TextSize = 14, Weight = Enum.FontWeight.SemiBold, X = pad * 2, Y = pad + 2, RowH = 20, W = width - pad * 4, Truncate = Enum.TextTruncate.AtEnd })
	local body = new("TextLabel", {
		Fg = "InactiveText", TextSize = 13, TextWrapped = true, Text = options.Text or "",
		Position = Offset(pad * 2, 42), Size = Offset(width - pad * 4, 200),
	}, modal)
	local fader = newGroupFader(host, overlay, 0)
	local buttons, height = {}, 120

	local function spot(offsetY)
		return Offset(floor((self.Width - width) / 2), floor((self.Height - height) / 2) + offsetY)
	end

	-- Buttons sit right-aligned on the last row; everything is placed from measured text.
	local function layout()
		local textH = (options.Text and options.Text ~= "") and math.ceil(body.TextBounds.Y) or 0
		local rowY = 42 + textH + (textH > 0 and 18 or 4)
		height = rowY + 28 + pad * 2
		modal.Size = Offset(width, height)
		local x = width - pad * 2
		for index = #buttons, 1, -1 do
			local b = buttons[index]
			b.Width = math.max(b.Width or 0, 76, math.ceil(b.Text.TextBounds.X) + 28)
			x -= b.Width
			b.Button.Position = Offset(x + 1, rowY + 1)
			b.Button.Size = Offset(b.Width - 2, 26)
			b.Text.Position = Offset(floor((b.Width - 2 - math.ceil(b.Text.TextBounds.X)) / 2), b.TextY)
			x -= 6
		end
		if handle.Shown then place(modal, "Position", spot(0), not Instant, "Smooth") end
	end
	handle.Place = function() modal.Position = spot(0) end

	local function press(b)
		if not b.Enabled or handle.Closed then return end
		handle.Close()
		fire(b.Spec.Callback)
	end
	handle.Accept = function()
		local chosen = nil
		for _, b in buttons do if b.Spec.Primary then chosen = b end end
		press(chosen or buttons[#buttons])
	end
	handle.Dismiss = function()
		if options.Dismissable == false then return end
		for _, b in buttons do
			if b.Spec.Cancel then press(b); return end
		end
		handle.Close()
	end

	for index, spec in dialogButtons(options) do
		local b = { Spec = spec, Enabled = true, Hover = false }
		local primary = spec.Primary == true
		b.Button = new("TextButton", {
			Bg = function()
				local base = (primary and b.Enabled) and Current.Element:Lerp(Current.Accent, 0.25) or Current.Element
				return (b.Hover and b.Enabled) and base:Lerp(Current.HoveredElement, 0.5) or base
			end,
			Border = function() return (primary and b.Enabled) and Current.Accent or Current.Outline end,
			BackgroundTransparency = 0, Radius = Metrics.Radius, Size = Offset(74, 26),
		}, modal)
		addGradient(b.Button)
		b.Stroke = b.Button:FindFirstChildOfClass("UIStroke")
		b.Fill = new("Frame", { Bg = "Accent", BackgroundTransparency = 0.75, Size = Dim2(0, 0, 1, 0), Radius = Metrics.Radius, Visible = false }, b.Button)
		b.Text = label(b.Button, {
			Text = spec.Text or "OK", TextSize = 13, RowH = 26,
			Fg = function() return b.Enabled and Current.Text or Current.InactiveText end,
		})
		b.TextY = b.Text.Position.Y.Offset
		b.Text:GetPropertyChangedSignal("TextBounds"):Connect(layout)
		local function paint()
			refresh(b.Button, "Fast")
			refresh(b.Stroke, "Fast")
			refresh(b.Text, "Fast")
		end
		hoverable(b.Button, function() b.Hover = true; paint() end, function() b.Hover = false; paint() end)
		b.Button.MouseButton1Click:Connect(function() press(b) end)

		-- Delay: the button counts down, filling as it goes, before it can be pressed.
		local delay = tonumber(spec.Delay)
		if delay and delay > 0 then
			b.Enabled, b.Remaining = false, delay
			b.Fill.Visible = true
			setText(b.Text, ("%s (%d)"):format(spec.Text or "OK", math.ceil(delay)))
			local shown = math.ceil(delay)
			local function tick(dt)
				if handle.Closed then Jobs[tick] = nil; return end
				b.Remaining -= dt
				b.Fill.Size = Dim2(math.clamp(1 - b.Remaining / delay, 0, 1), 0, 1, 0)
				if b.Remaining <= 0 then
					Jobs[tick] = nil
					b.Enabled = true
					setText(b.Text, spec.Text or "OK")
					animate(b.Fill, "BackgroundTransparency", 1, "Fast")
					paint()
				elseif math.ceil(b.Remaining) ~= shown then
					shown = math.ceil(b.Remaining)
					setText(b.Text, ("%s (%d)"):format(spec.Text or "OK", shown))
				end
			end
			Jobs[tick] = true
		end
		buttons[index] = b
	end
	handle.Buttons = buttons
	body:GetPropertyChangedSignal("TextBounds"):Connect(layout)
	layout()

	overlay.MouseButton1Click:Connect(function() handle.Dismiss() end)

	handle.Shut = function()
		if self.ActiveDialog == handle then self.ActiveDialog = nil end
		place(modal, "Position", spot(7), not Instant, "Fast")
		fader:Hide(function()
			host:Destroy()
			local nextDialog = table.remove(self.DialogQueue, 1)
			if nextDialog and not self.ActiveDialog then self:_openDialog(nextDialog) end
		end)
	end

	handle.Shown = true
	modal.Position = spot(10)
	place(modal, "Position", spot(0), not Instant, "Smooth")
	fader:Show()
end

function Window:ApplyTheme(name, silent)
	local theme = Themes[name]
	if not theme then return end
	for key, value in theme do Current[key] = value end
	self.ThemeName = name
	-- Off-screen pages take the new colours immediately, so only what's visible animates.
	local hidden = {}
	for _, tab in self.Tabs do
		if tab ~= self.CurrentTab then
			for _, inst in tab.Page:GetDescendants() do hidden[inst] = true end
		end
	end
	for inst in Bound do refresh(inst, not hidden[inst] and "Soft" or false) end
	for _, row in self.ThemeRows do row.Color:Set(Current[row.Key], 0, true) end
	if not silent then self:Notify(('Applied "%s" theme.'):format(name)) end
end

-- Dragging a theme colour would otherwise repaint hundreds of instances per mouse movement.
function Window:SetThemeColor(key, color)
	Current[key] = color
	self.PendingThemeKeys[key] = true
end

function Window:_flushThemeColors(dt)
	self.ThemeClock += dt
	if next(self.PendingThemeKeys) == nil or self.ThemeClock < 1 / 30 then return end
	self.ThemeClock = 0
	for key in self.PendingThemeKeys do
		local set = ByKey[key]
		if set then
			for inst, prop in set do snap(inst, prop, Current[key]) end
		end
		self.PendingThemeKeys[key] = nil
	end
	for inst in Dynamic do refresh(inst, false) end
end

-- Text measured while its font was still downloading comes back too narrow, and a live client
-- doesn't lay that text out again when the font arrives. Two defences:
--   preloadFont: Blossom.new waits (at most a few seconds) for every weight of the font first, so
--     text is measured with the real font from the start;
--   Window:_remeasureSoon: afterwards the window is nudged 1px wider for a frame and back, a real
--     resize that makes Roblox lay every label out again, as dragging the resize handle would.
local PRELOAD_TIMEOUT = 3
local function preloadFont(family)
	local ok, provider = pcall(function() return game:GetService("ContentProvider") end)
	if not ok or not provider then return end
	local labels = {}
	for _, weight in { Enum.FontWeight.Regular, Enum.FontWeight.Medium, Enum.FontWeight.SemiBold, Enum.FontWeight.Bold } do
		local probe = Instance.new("TextLabel")
		probe.Text = "Blossom"
		probe.FontFace = Font.new(family, weight, Enum.FontStyle.Normal)
		table.insert(labels, probe)
	end
	local done = false
	task.spawn(function()
		pcall(provider.PreloadAsync, provider, labels)
		-- Asking for bounds also waits until the face itself has downloaded.
		pcall(function()
			local params = Instance.new("GetTextBoundsParams")
			params.Text, params.Size, params.Width = "Blossom", 13, 1000
			params.Font = Font.new(family, BodyWeight, Enum.FontStyle.Normal)
			game:GetService("TextService"):GetTextBoundsAsync(params)
		end)
		done = true
	end)
	local started = os.clock()
	while not done and os.clock() - started < PRELOAD_TIMEOUT do task.wait() end
	for _, probe in labels do probe:Destroy() end
end

local NUDGE_PASSES = { 0.1, 0.5, 1.5, 3 }
function Window:_remeasureSoon()
	self.MeasureToken = {}
	local token = self.MeasureToken
	task.spawn(function()
		local started = os.clock()
		for _, at in NUDGE_PASSES do
			local wait = at - (os.clock() - started)
			if wait > 0 then task.wait(wait) end
			if self.MeasureToken ~= token or not self.Screen or not self.Screen.Parent then return end
			-- Left alone while the user is resizing; their own resize lays everything out anyway.
			if not self.Resizing then
				local width, height = self.Width, self.Height
				self:_applySize(width + 1, height)
				task.wait()
				if self.Width == width + 1 and self.Height == height then self:_applySize(width, height) end
			end
		end
	end)
end

function Window:SetCasing(name, silent)
	Casing = name
	applyTextSettings()
	self:_remeasureSoon()
	if not silent then self:Notify(('Set casing to "%s".'):format(name)) end
end

function Window:SetFont(name)
	FontFamily = Fonts[name] or name
	applyTextSettings()
	self:_remeasureSoon()
end

function Window:SetTextWeight(name)
	BodyWeight = Enum.FontWeight[name]
	applyTextSettings()
	self:_remeasureSoon()
end

-- keepSettings leaves an element's settings panel open: it follows its cog, so a layout change
-- doesn't strand it.
function Window:CloseFloating(keepSettings)
	if self.OpenDropdown then self.OpenDropdown:Toggle(false) end
	self:ClosePopup()
	if not keepSettings then self:CloseSettings() end
end

function Window:OpenSettings(panel)
	if self.ShownPanel == panel then return end
	self:CloseFloating()
	self.ShownPanel = panel
	panel.OpenedAt = os.clock()
	panel.Slide = -6
	panel.Follow()
	panel.Fader:Show()
	animate(panel, "Slide", 0, "Settle", { Step = panel.Follow })
	panel.Paint()
end

function Window:CloseSettings()
	local panel = self.ShownPanel
	if not panel then return end
	self.ShownPanel = nil
	-- A list or colour picker opened from inside the panel goes with it.
	local dropdown = self.OpenDropdown
	if dropdown and dropdown.Input:IsDescendantOf(panel.Frame) then dropdown:Toggle(false) end
	local popup = self.ActivePopup
	if popup and popup.Anchor and popup.Anchor:IsDescendantOf(panel.Frame) then self:ClosePopup() end
	if self.Listening and self.Listening.Chip and self.Listening.Chip:IsDescendantOf(panel.Frame) then
		local listening = self.Listening
		self.Listening, listening.Listening = nil, false
		listening.Refresh()
	end
	animate(panel, "Slide", -4, "Fast", { Step = panel.Follow })
	panel.Fader:Hide()
	panel.Paint()
end

function Window:ClosePopup()
	local popup = self.ActivePopup
	if not popup then return end
	self.ActivePopup = nil
	self.LastPopupAnchor, self.LastPopupTime = popup.Anchor, os.clock()
	if popup.OnClose then popup.OnClose() end
	local position = popup.Frame.Position
	place(popup.Frame, "Position", Offset(position.X.Offset, position.Y.Offset - 4), not Instant, "Fast")
	popup.Fader:Hide()
end

function Window:_openPopup(popup, anchor, absolute)
	if self.LastPopupAnchor == anchor and os.clock() - self.LastPopupTime < 0.2 then return false end
	self:ClosePopup()
	local point = toLayer(absolute)
	local viewport, size = self.Screen.AbsoluteSize, popup.Frame.Size
	local x = math.clamp(floor(point.X), 8, math.max(8, viewport.X - size.X.Offset - 8))
	local y = math.clamp(floor(point.Y), 8, math.max(8, viewport.Y - size.Y.Offset - 8))
	popup.Anchor = anchor
	popup.Frame.Position = Offset(x, y - 6)
	place(popup.Frame, "Position", Offset(x, y), not Instant, "Settle")
	popup.Fader:Show()
	self.ActivePopup = popup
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
	if BindTab and BindSection.Name and BindTab.Name then return BindName .. " (" .. BindTab.Name .. " > " .. BindSection.Name .. ")" end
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
		{ Text = "Use Both", Primary = KeepsMenu, Callback = function() Object:Set(Key) end },
	}
	-- the menu key is never taken away: without it the menu could not be opened again
	if not KeepsMenu then
		table.insert(Buttons, { Text = "Replace", Primary = true, Callback = function()
			for _, Bind in Others do Bind:Set(nil) end
			Object:Set(Key)
		end })
	end
	self:Dialog({
		Title = keyName(Key) .. " is already bound",
		Text = "It is used by:\n" .. table.concat(Lines, "\n") .. "\n\nBind it to " .. (Own.Name or "this") .. " as well" .. (KeepsMenu and "?" or ", or move it here?"),
		Width = 340,
		Buttons = Buttons,
	})
end

function Window:OpenKeybindMenu(chip, object)
	local menu = self.KeybindMenu
	menu.Target = object
	menu.Paint(false)
	local p, s = chip.AbsolutePosition, chip.AbsoluteSize
	self:_openPopup(menu, chip, Vec2(p.X, p.Y + s.Y + Metrics.Gap))
end

function Window:OpenPicker(swatch, color)
	local picker = self.Picker
	if self.LastPopupAnchor == swatch and os.clock() - self.LastPopupTime < 0.2 then return end
	local p, s = swatch.AbsolutePosition, swatch.AbsoluteSize
	picker.Target = color
	picker.Sync()
	self:_openPopup(picker, swatch, Vec2(p.X - 8, p.Y + s.Y + Metrics.Pad))
end

function Window:_clamped(target, x, y)
	local screen, size, anchor = self.Screen.AbsoluteSize, target.AbsoluteSize, target.AnchorPoint
	local keep = math.min(60, size.X)
	local left = math.clamp(x - anchor.X * size.X, keep - size.X, math.max(keep - size.X, screen.X - keep))
	local top = math.clamp(y - anchor.Y * size.Y, 0, math.max(0, screen.Y - 30))
	return Offset(round(left + anchor.X * size.X), round(top + anchor.Y * size.Y))
end

function Window:_modalPosition(offsetY)
	return Offset(floor((self.Width - 420) / 2), floor((self.Height - 340) / 2) + offsetY)
end

-- Sizes stay even so a centre anchor still lands on whole pixels.
local function evenClamp(value, minimum, maximum)
	local clamped = math.clamp(floor(value), minimum, math.max(minimum, maximum))
	return clamped - clamped % 2
end

-- The tab list and search box must both fit, however many tabs were added.
function Window:_minHeight()
	local needed = math.ceil(self.SidebarY + Metrics.TabH / 2 + Metrics.Gap + Metrics.SearchH + Metrics.Pad)
	return evenClamp(math.max(self.MinSize.Y, needed + needed % 2), 0, math.huge)
end

function Window:_applySize(width, height)
	self.Width, self.Height = width, height
	self.ColumnW = (width - Metrics.ContentX - Metrics.Pad * 3) / 2
	self.Holder.Size = Offset(width, height)
	self.Park.Size = Offset(width - Metrics.ContentX, height - Metrics.Pad * 2)
	for _, tab in self.Tabs do
		local columnW = tab.Wide and self.ColumnW * 2 + Metrics.Pad or self.ColumnW
		for index, column in tab.Columns do
			local x = Metrics.Pad + (index - 1) * (self.ColumnW + Metrics.Pad)
			column.Scroll.Position = Offset(x, 0)
			column.Scroll.Size = Dim2(0, columnW, 1, 0)
			column.FadeTop.Position, column.FadeTop.Size = Offset(x, 0), Offset(columnW, 14)
			column.FadeBottom.Position, column.FadeBottom.Size = Dim2(0, x, 1, -14), Offset(columnW, 14)
			column:ClampScroll()
			if column.Scroll.CanvasPosition.Y > column.Target then
				snap(column.Scroll, "CanvasPosition", Vec2(0, column.Target))
			end
		end
	end
	for _, job in self.ResizeJobs do job() end
	if self.Search and not self.Search.Open then self.Search.Modal.Position = self:_modalPosition(0) end
end

-- Resizes from code, keeping the window's top-left corner where it is.
function Window:SetSize(width, height)
	width = evenClamp(width, self.MinSize.X, math.huge)
	height = evenClamp(height, self:_minHeight(), math.huge)
	local position = self.Holder.Position
	snap(self.Holder, "Position", Offset(position.X.Offset + (width - self.Width) / 2, position.Y.Offset + (height - self.Height) / 2))
	self.Moved[self.Holder] = true
	self:_applySize(width, height)
	if self.Places.Window then
		self:_notePlace(self.Holder)
		self:_savePlaces()
	end
end

function Window:_beginResize(axisX, axisY, onEnd)
	if self.Search.Open then return end
	self:CloseFloating()
	local start, startW, startH = mousePos(), self.Width, self.Height
	local minHeight = self:_minHeight()
	local position = self.Holder.Position
	local left, top = position.X.Offset - startW / 2, position.Y.Offset - startH / 2
	beginDrag(function(point)
		local delta, screen = point - start, self.Screen.AbsoluteSize
		local width = axisX == 1 and evenClamp(startW + delta.X, self.MinSize.X, screen.X - left - 4) or startW
		local height = axisY == 1 and evenClamp(startH + delta.Y, minHeight, screen.Y - top - 4) or startH
		if width == self.Width and height == self.Height then return end
		self.Moved[self.Holder] = true
		snap(self.Holder, "Position", Offset(left + width / 2, top + height / 2))
		self:_applySize(width, height)
		self:_notePlace(self.Holder)
	end, function()
		self:_savePlaces()
		if onEnd then onEnd() end
	end)
end

function Window:_buildResize()
	local hovering, resizing = 0, false
	local color = function() return (hovering > 0 or resizing) and Current.InactiveText or Current.Outline end
	local grip = makeIcon(self.Root, "grip", 12, color, "Tab", { AnchorPoint = Vec2(1, 1), Position = Dim2(1, -2, 1, -2), ZIndex = 15 })
	local function handle(name, position, size, anchor, axisX, axisY)
		local button = new("TextButton", { Name = name, AnchorPoint = anchor, Position = position, Size = size, ZIndex = 16 }, self.Root)
		hoverable(button, function() hovering += 1; grip.Update() end, function() hovering -= 1; grip.Update() end)
		button.MouseButton1Down:Connect(function()
			resizing, self.Resizing = true, true
			grip.Update()
			self:_beginResize(axisX, axisY, function()
				resizing, self.Resizing = false, false
				grip.Update()
			end)
		end)
		table.insert(self.ResizeHandles, button)
	end
	handle("ResizeRight", Dim2(1, 3, 0, 12), Dim2(0, 6, 1, -30), Vec2(1, 0), 1, 0)
	handle("ResizeBottom", Dim2(0, 12, 1, 3), Dim2(1, -30, 0, 6), Vec2(0, 1), 0, 1)
	handle("ResizeCorner", Dim2(1, 3, 1, 3), Offset(18, 18), Vec2(1, 1), 1, 1)
end

function Window:IsDragging()
	return DragDepth > 0
end

-- Turns the window and popup shadows off or on. UIShadow is new, and its blur can cost a lot to draw
-- on some machines; this is also a quick way to see whether it's behind a frame-rate drop.
function Window:SetShadows(enabled)
	self.ShadowsOff = not enabled
	for shadow, parent in ShadowParents do
		shadow.Parent = enabled and parent or nil
	end
end

function Window:SetInstant(Enabled)
	Instant = Enabled == true
end

function Window:_makeDraggable(handle, target, allowed)
	handle.InputBegan:Connect(function(input)
		if not isClick(input) then return end
		local start, origin = mousePos(), target.Position
		if allowed and not allowed(start) then return end
		beginDrag(function(point)
			local delta = point - start
			if delta.Magnitude < 1 and not self.Moved[target] then return end
			self.Moved[target] = true
			local goal = self:_clamped(target, origin.X.Offset + delta.X, origin.Y.Offset + delta.Y)
			self:_notePlace(target, goal)
			place(target, "Position", goal, not Instant, "Follow")
		end, function()
			if self.Moved[target] then self:_savePlaces() end
		end)
	end)
end

-- Input can reach the window background through anything above it, so check the pointer directly.
function Window:_overControl(point)
	if self.Search.Open then return true end
	if self.OpenDropdown and inside(self.OpenDropdown.Panel, point) then return true end
	if self.ActivePopup and inside(self.ActivePopup.Frame, point) then return true end
	if self.ShownPanel and inside(self.ShownPanel.Frame, point) then return true end
	if inside(self.SearchButton, point) then return true end
	for _, handle in self.ResizeHandles do
		if inside(handle, point) then return true end
	end
	for _, tab in self.Tabs do
		if inside(tab.Button, point) then return true end
	end
	if self.CurrentTab then
		for _, column in self.CurrentTab.Columns do
			if inside(column.Scroll, point) then
				for _, section in column.Sections do
					if inside(section.Root, point) then return true end
				end
			end
		end
	end
	return false
end

function Window:_popupFrame(width, height)
	local wrapper = new("Frame", { Size = Offset(width, height), Visible = false, Active = true }, self.Popups)
	-- A button, so nothing beneath the popup can take the click.
	local body = new("TextButton", { Bg = "Background", Size = Dim2(1, 0, 1, 0), Radius = Metrics.PopupRadius, Border = "Outline" }, wrapper)
	addShadow(body, "Large")
	local controls = {}
	self:_makeDraggable(body, wrapper, function(point)
		for _, control in controls do
			if inside(control, point, 6) then return false end
		end
		return true
	end)
	return wrapper, body, controls
end

function Window:_buildKeybindMenu()
	local pad, gap, rowH = Metrics.Pad, Metrics.Gap, Metrics.InputH
	local width = 202
	local inner = width - pad * 2
	local half = (inner - gap) / 2
	local frame, body, controls = self:_popupFrame(width, pad * 2 + rowH * 2 + gap)
	local menu = { Frame = frame, Fader = newGroupFader(frame, body, 16), Target = nil }
	local pill = new("Frame", { Bg = "Accent", Size = Offset(half - 2, rowH - 2), Position = Offset(pad + half + gap + 1, pad + 1), Radius = Metrics.Radius, Border = "Outline" }, body)
	addGradient(pill)
	local onToggle = new("TextButton", { Position = Offset(pad, pad), Size = Offset(half, rowH), ZIndex = 2 }, body)
	centeredLabel(onToggle, half, { Text = "On Toggle", RowH = rowH })
	local onHold = new("TextButton", { Position = Offset(pad + half + gap, pad), Size = Offset(half, rowH), ZIndex = 2 }, body)
	centeredLabel(onHold, half, { Text = "On Hold", RowH = rowH })
	local reset = new("TextButton", { Position = Offset(pad + 1, pad + rowH + gap + 1), Size = Offset(inner - 2, rowH - 2), Radius = Metrics.Radius, Border = "Outline", BackgroundTransparency = 0 }, body)
	interactive(reset, "Element")
	addGradient(reset)
	table.insert(controls, onToggle)
	table.insert(controls, onHold)
	table.insert(controls, reset)
	local center = floor(inner / 2)
	makeIcon(reset, "reset", 14, "Text", "Element", { Position = Offset(center - 32, 5) })
	label(reset, { Text = "Reset", X = center - 12, RowH = rowH - 2, W = 50 })

	function menu.Paint(animated)
		local target = menu.Target
		if not target then return end
		local x = target.Mode == "Hold" and pad + half + gap or pad
		place(pill, "Position", Offset(x + 1, pad + 1), animated, "Knob")
	end
	onToggle.MouseButton1Click:Connect(function()
		if menu.Target then menu.Target.Mode = "Toggle"; menu.Paint(true); changed(menu.Target, menu.Target.Key, menu.Target.Mode) end
	end)
	onHold.MouseButton1Click:Connect(function()
		if menu.Target then menu.Target.Mode = "Hold"; menu.Paint(true); changed(menu.Target, menu.Target.Key, menu.Target.Mode) end
	end)
	reset.MouseButton1Click:Connect(function()
		local target = menu.Target
		if target and not (target.MirrorOf or target).KeepsKey then target:Set(nil) end
		self:ClosePopup()
	end)
	self.KeybindMenu = menu
end

function Window:_buildPicker()
	local pad, gap = Metrics.Pad, Metrics.Gap
	local width = 216
	local svW, svH, barW = width - pad * 3 - 12, 168, 12
	local alphaY = pad + svH + pad
	local labelY = alphaY + barW + pad
	local inputY = labelY + Metrics.Row + gap
	local frame, body, controls = self:_popupFrame(width, inputY + Metrics.InputH + pad)
	local picker = { Frame = frame, Fader = newGroupFader(frame, body, 16), Target = nil, H = 0, S = 0, V = 1, Alpha = 0, Dragging = false }

	local sv = new("Frame", { BackgroundTransparency = 0, Position = Offset(pad + 1, pad + 1), Size = Offset(svW - 2, svH - 2), Radius = Metrics.Radius, Border = "Outline" }, body)
	local white = new("Frame", { BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1), Size = Dim2(1, 0, 1, 0), Radius = Metrics.Radius }, sv)
	new("UIGradient", { Transparency = NumberSequence.new(0, 1) }, white)
	local black = new("Frame", { BackgroundTransparency = 0, BackgroundColor3 = Color3.new(0, 0, 0), Size = Dim2(1, 0, 1, 0), Radius = Metrics.Radius }, sv)
	new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, black)

	local function ringKnob(parent)
		local size = Metrics.PickerKnob
		local knob = new("Frame", { Name = "Knob", BackgroundTransparency = 0, AnchorPoint = Vec2(0.5, 0.5), Size = Offset(size, size), Radius = FULL, ZIndex = 3 }, parent)
		local ring = new("UIStroke", { Thickness = 2 }, knob)
		bind(ring, "Color", "Text")
		addShadow(knob, "PickerKnob")
		return knob
	end
	local svKnob = ringKnob(sv)
	picker.SVKnob = svKnob
	-- The knob's centre travels 6px inside each edge, matching the original.
	local INSET = (Metrics.PickerKnob + 4) / 2 - 1
	local function along(scale) return round(INSET - INSET * 2 * scale) end
	local function fromPointer(position, origin, length)
		return clamp01((position - origin - INSET) / (length - INSET * 2))
	end

	local hue = new("Frame", { BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1), Position = Offset(pad * 2 + svW + 1, pad + 1), Size = Offset(barW - 2, svH - 2), Radius = Metrics.Radius, Border = "Outline" }, body)
	local keys = {}
	for index = 0, 6 do
		table.insert(keys, ColorSequenceKeypoint.new(index / 6, Color3.fromHSV((index / 6) % 1, 1, 1)))
	end
	new("UIGradient", { Rotation = 90, Color = ColorSequence.new(keys) }, hue)
	local hueKnob = ringKnob(hue)

	local alphaBar = new("Frame", { Bg = "Background", Position = Offset(pad + 1, alphaY + 1), Size = Offset(width - pad * 2 - 2, barW - 2), Radius = Metrics.Radius, Border = "Outline" }, body)
	-- A CanvasGroup is the only container whose UICorner clips its children, so the square
	-- checker cells stay inside the rounded ends.
	local alphaClip = new("CanvasGroup", { Name = "AlphaClip", BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1), Size = Dim2(1, 0, 1, 0), Radius = Metrics.Radius }, alphaBar)
	for column = 0, 48 do
		for row = 0, 2 do
			if (column + row) % 2 == 1 then
				new("Frame", { BackgroundTransparency = 0, BackgroundColor3 = RGB(190, 190, 190), Position = Offset(column * 4, row * 4), Size = Offset(4, 4) }, alphaClip)
			end
		end
	end
	local alphaFill = new("Frame", { BackgroundTransparency = 0, Size = Dim2(1, 0, 1, 0) }, alphaClip)
	new("UIGradient", { Transparency = NumberSequence.new(0, 1) }, alphaFill)
	local alphaKnob = ringKnob(alphaBar)

	label(body, { Text = "Animations", X = pad, Y = labelY })
	local holder = new("Frame", { Position = Offset(pad, inputY), Size = Offset(width - pad * 2, Metrics.InputH) }, body)
	for _, control in { sv, hue, alphaBar, holder } do table.insert(controls, control) end

	local function paint()
		local color = Color3.fromHSV(picker.H, picker.S, picker.V)
		local pure = Color3.fromHSV(picker.H, 1, 1)
		sv.BackgroundColor3 = pure
		svKnob.BackgroundColor3 = color
		svKnob.Position = Dim2(picker.S, along(picker.S), 1 - picker.V, along(1 - picker.V))
		hueKnob.Position = Dim2(0.5, 0, picker.H, along(picker.H))
		hueKnob.BackgroundColor3 = pure
		alphaFill.BackgroundColor3 = color
		alphaKnob.Position = Dim2(picker.Alpha, along(picker.Alpha), 0.5, 0)
		alphaKnob.BackgroundColor3 = color
	end

	local function commit()
		paint()
		if picker.Target then picker.Target:Set(Color3.fromHSV(picker.H, picker.S, picker.V), picker.Alpha) end
	end

	function picker.Sync()
		local target = picker.Target
		if not target then return end
		local h, s, v = target.Value:ToHSV()
		if s > 0 and v > 0 then picker.H = h end
		picker.S, picker.V, picker.Alpha = s, v, target.Alpha or 0
		paint()
		if picker.Animation then picker.Animation:Set(target.Animation or "None", true) end
	end

	-- Each hit area overhangs its control so knobs resting on an edge can still be grabbed.
	local function dragArea(area, knob, update)
		local hit = new("TextButton", { Position = Offset(-6, -6), Size = Dim2(1, 12, 1, 12), ZIndex = 5 }, area)
		hit.InputBegan:Connect(function(input)
			if not isClick(input) then return end
			picker.Dragging = true
			update(mousePos())
			beginDrag(update, function() picker.Dragging = false end)
		end)
	end
	dragArea(sv, svKnob, function(point)
		picker.S = fromPointer(point.X, sv.AbsolutePosition.X, sv.AbsoluteSize.X)
		picker.V = 1 - fromPointer(point.Y, sv.AbsolutePosition.Y, sv.AbsoluteSize.Y)
		commit()
	end)
	dragArea(hue, hueKnob, function(point)
		picker.H = math.min(fromPointer(point.Y, hue.AbsolutePosition.Y, hue.AbsoluteSize.Y), 0.9999)
		commit()
	end)
	dragArea(alphaBar, alphaKnob, function(point)
		picker.Alpha = fromPointer(point.X, alphaBar.AbsolutePosition.X, alphaBar.AbsoluteSize.X)
		commit()
	end)

	self.Picker = picker
	picker.Animation = buildDropdown(self, holder, {
		Options = { "None", "Rainbow", "Pulse" }, Default = "None", MaxRows = 3,
		Callback = function(value)
			local target = picker.Target
			if not target then return end
			target.Animation = value
			-- an element and its copy in Favourites go together
			local twin = target.MirrorOf or target.Mirror
			if twin then twin.Animation = value end
		end,
	})
	picker.OnClose = function() picker.Animation:Toggle(false) end
end

-- Scores how well `needle` matches `text`: exact, then prefix, then the start of a word, then anywhere,
-- then the letters in order with gaps ("fvsz" finds "FOV Size"). Returns the score and the matched byte ranges.
local function matchScore(text, needle, exactOnly)
	local haystack = string.lower(text)
	local first, last = string.find(haystack, needle, 1, true)
	if exactOnly and not first then return nil end
	if first then
		local wordStart = first == 1 or string.find(string.sub(haystack, first - 1, first - 1), "[%s%p]") ~= nil
		local score = (haystack == needle and 1000) or (first == 1 and 800) or (wordStart and 600) or (400 - first)
		return score, { { first, last } }
	end
	local ranges, score, from, previous = {}, 100, 1, -2
	for index = 1, #needle do
		local at = string.find(haystack, string.sub(needle, index, index), from, true)
		if not at then return nil end
		local wordStart = at == 1 or string.find(string.sub(haystack, at - 1, at - 1), "[%s%p]") ~= nil
		score += (at == previous + 1 and 12 or 0) + (wordStart and 10 or 0) - math.min(at - from, 6)
		local last_ = ranges[#ranges]
		if last_ and last_[2] == at - 1 then last_[2] = at else table.insert(ranges, { at, at }) end
		previous, from = at, at + 1
	end
	return score, ranges
end

function Window:_buildSearch()
	local width, height, pad = 420, 340, Metrics.Pad
	local rowPitch = 48
	local MAX_ROWS = 40 -- rows built at once; the count still reports every match
	local host = new("Frame", { Name = "SearchHost", Size = Dim2(1, 0, 1, 0), Visible = false, ZIndex = 20 }, self.Root)
	local overlay = new("TextButton", {
		BackgroundTransparency = 0.45, BackgroundColor3 = Color3.new(0, 0, 0), Size = Dim2(1, 0, 1, 0), Radius = Metrics.WindowRadius,
	}, host)
	local modal = new("TextButton", {
		Bg = "Background", Position = self:_modalPosition(0), Size = Offset(width, height), Radius = Metrics.WindowRadius, Border = "Outline",
	}, overlay)
	label(modal, { Text = "Search", TextSize = 14, Weight = Enum.FontWeight.SemiBold, X = pad * 2, Y = pad + 2, RowH = 20, W = 200 })
	-- Right-aligned by measurement, so the count sits on a whole pixel.
	local count = label(modal, { Fg = "InactiveText", TextSize = 11, X = width - pad * 2 - 120, Y = pad + 2, RowH = 20, W = 120 })
	local countY = count.Position.Y.Offset
	count:GetPropertyChangedSignal("TextBounds"):Connect(function()
		count.Position = Offset(width - pad * 2 - math.ceil(count.TextBounds.X), countY)
	end)
	local field = new("Frame", { Bg = "Inline", Position = Offset(pad * 2 + 1, 43), Size = Offset(width - pad * 4 - 2, 34), Radius = Metrics.PillRadius, Border = "Outline" }, modal)
	makeIcon(field, "search", 14, "InactiveText", "Inline", { Position = Offset(10, 10) })
	local input = animatedInput(field, { Position = Offset(34, 0), Size = Dim2(1, -44, 1, 0), RowH = 34, TextSize = 13, Placeholder = "Type to search..." })
	local box = input.Box
	local resultsH = height - 88 - pad - 24
	local results = new("ScrollingFrame", {
		Position = Offset(pad * 2, 88), Size = Offset(width - pad * 4 + 6, resultsH), CanvasSize = Offset(0, 0),
		ScrollBarThickness = 2, ScrollBarImageTransparency = 0,
	}, modal)
	bind(results, "ScrollBarImageColor3", "Accent")
	label(modal, { Fg = "InactiveText", Text = "\u{2191} \u{2193}  choose      Enter  open      Esc  close", TextSize = 11, X = pad * 2, Y = height - pad - 18, RowH = 16, W = width - pad * 4 })
	local hint = centeredLabel(modal, width, { Fg = "InactiveText", Text = "Find any tab, section or setting", Y = 160 })

	local search = {
		Overlay = overlay, Modal = modal, Fader = newGroupFader(host, overlay, 0), Open = false, Rows = {}, Dirty = false,
		Box = box, Input = input, Order = {}, Selected = 1, CountLabel = count,
	}

	local function goTo(entry)
		self:CloseSearch()
		if entry.Page then
			self:SelectTab(entry)
			return
		end
		-- An element in a settings panel: go to the element with the cog, then open its panel.
		local panel = entry.Section and entry.Section.IsPanel and entry.Section or nil
		local flashed = entry
		if panel then entry = panel.OwnerItem end
		local section = entry.Section or entry
		self:SelectTab(section.Tab)
		if entry.Section and section.Collapsed then section:SetCollapsed(false) end
		section.Column:ScrollTo(section.Y + (entry.Section and section.HeaderH + entry.Y or 0) - 40)
		if panel then self:OpenSettings(panel) end
		local target = flashed.Frame or flashed.Card
		if target then
			local flash = new("Frame", {
				Name = "SearchFlash",
				Bg = "Accent", BackgroundTransparency = 0.7, Position = Offset(-6, -3), Size = Dim2(1, 12, 1, 6), Radius = Metrics.Radius, ZIndex = 0,
			}, target)
			task.delay(0.2, function()
				animate(flash, "BackgroundTransparency", 1, "Soft", { Done = function() flash:Destroy() end })
			end)
		end
	end

	-- Each measured prefix gets a hidden label of its own that keeps that text. Roblox can lay text out
	-- after it is set, so one shared label read straight after a change can report the previous text's
	-- width. Here a late width arrives as a TextBounds signal and the highlights are placed again.
	local meters, meterCount, remarkQueued = {}, 0, false
	local remark

	local function widthOf(text)
		if text == "" then return 0 end
		text = applyCase(text)
		local meter = meters[text]
		if not meter then
			meter = { Label = new("TextLabel", { Text = text, TextSize = 13, TextTransparency = 1, Position = Offset(0, height + 40), Size = Offset(10, 18) }, modal) }
			meter.Width = meter.Label.TextBounds.X
			meters[text], meterCount = meter, meterCount + 1
			meter.Label:GetPropertyChangedSignal("TextBounds"):Connect(function()
				local width = meter.Label.TextBounds.X
				if width == meter.Width then return end
				meter.Width = width
				if not remarkQueued then
					remarkQueued = true
					task.defer(remark)
				end
			end)
		end
		return round(meter.Width)
	end

	-- Measured prefixes are kept while their rows are shown, and dropped between searches.
	local function clearMeters()
		for _, meter in meters do meter.Label:Destroy() end
		table.clear(meters)
		meterCount = 0
	end

	-- Soft highlights behind the matched letters of a result's name.
	local function mark(row, name, ranges)
		row.MarkName, row.MarkRanges = name, ranges
		local hidden = not row.Revealed
		for _, old in row.Marks do old:Destroy() end
		row.Marks = {}
		local limit = width - pad * 4 - 14 - 90
		for _, range in ranges do
			local x1, x2 = widthOf(string.sub(name, 1, range[1] - 1)), widthOf(string.sub(name, 1, range[2]))
			if x1 < limit then
				table.insert(row.Marks, new("Frame", {
					Bg = "Accent", BackgroundTransparency = hidden and 1 or 0.72, Position = Offset(13 + x1, 5), Size = Offset(math.min(x2, limit) - x1 + 2, 18),
					Radius = Metrics.SmallRadius, ZIndex = 1,
				}, row.Frame))
			end
		end
	end

	function remark()
		remarkQueued = false
		for _, row in search.Rows do
			if not row.Retired and row.MarkName then mark(row, row.MarkName, row.MarkRanges) end
		end
	end

	local function paintSelection(animated)
		for _, row in search.Rows do
			local selected = row.Index == search.Selected
			place(row.Frame, "BackgroundTransparency", selected and 0.35 or 1, animated, "Fast")
		end
	end

	local function select(index, fromKeyboard)
		local total = #search.Order
		if total == 0 then return end
		search.Selected = math.clamp(index, 1, total)
		paintSelection(true)
		if fromKeyboard then
			-- Keep the chosen row in view.
			local top = (search.Selected - 1) * rowPitch
			local view = results.CanvasPosition.Y
			if top < view then
				animate(results, "CanvasPosition", Vec2(0, top), "Smooth")
			elseif top + rowPitch > view + resultsH then
				animate(results, "CanvasPosition", Vec2(0, top + rowPitch - resultsH), "Smooth")
			end
		end
	end
	search.Select = select

	local function valueOf(entry)
		local owner = self.FlagOwners[entry]
		if not owner then return "" end
		if entry.Kind == "Toggle" then return owner.Value and "On" or "Off" end
		if entry.Kind == "Option" then return owner:IsSelected(entry.Option) and "On" or "Off" end
		if owner.Display then return owner.Display() end
		if entry.Kind == "Colorpicker" then return "#" .. owner.Value:ToHex() end
		if entry.Kind == "Keybind" then return keyName(owner.Key) end
		if entry.Kind == "Textbox" then return owner.Value end
		return ""
	end

	local function makeRow(entry, data, y)
		local frame = new("TextButton", {
			Bg = "HoveredElement", BackgroundTransparency = 1, Position = Offset(10, y), Size = Offset(width - pad * 4, 44), Radius = Metrics.Radius,
		}, results)
		NoFade[frame] = true
		local row = { Frame = frame, Y = y, Retired = false, Marks = {}, Entry = entry }
		row.Bar = new("Frame", { Bg = "Accent", BackgroundTransparency = 1, Position = Offset(4, 8), Size = Offset(3, 28), Radius = Metrics.SmallRadius }, frame)
		row.Name = label(frame, { Text = data.Name, TextSize = 13, X = 14, Y = 5, RowH = 18, TextTransparency = 1, Right = 96, Truncate = Enum.TextTruncate.AtEnd, ZIndex = 2 })
		row.Sub = label(frame, { Fg = "InactiveText", Text = data.Sub, TextSize = 11, X = 14, Y = 22, RowH = 16, TextTransparency = 1, Right = 10, Truncate = Enum.TextTruncate.AtEnd, ZIndex = 2 })
		row.Value = label(frame, { Fg = "InactiveText", TextSize = 11, X = width - pad * 4 - 90, Y = 6, RowH = 16, W = 80, TextTransparency = 1, Truncate = Enum.TextTruncate.AtEnd, ZIndex = 2 })
		hoverable(frame, function()
			if row.Index then select(row.Index) end
		end, function() end)
		frame.MouseButton1Click:Connect(function() goTo(entry) end)
		return row
	end

	local function sync()
		if meterCount > 300 then clearMeters() end
		local text = box.Text
		local tokens = {}
		for token in string.gmatch(string.lower(text), "%S+") do table.insert(tokens, token) end
		local found, matched = {}, 0
		if #tokens > 0 then
			-- A word that appears somewhere as typed only matches that way; letters-in-order matching
			-- is the fallback for words that match nothing directly, so it can't flood good results.
			local direct = {}
			local function names()
				local list = {}
				for _, tab in self.Tabs do table.insert(list, tab.Name) end
				for _, section in self.Sections do table.insert(list, section.Name) end
				for _, item in self.Index do if item.Name then table.insert(list, item.Name) end end
				return list
			end
			local allNames = names()
			for _, token in tokens do
				for _, name in allNames do
					if string.find(string.lower(name), token, 1, true) then direct[token] = true break end
				end
			end
			local position = 0
			local function consider(entry, name, parts, kind, bonus)
				position += 1
				if not name then return end
				local total, ranges, path = 0, {}, nil
				for _, token in tokens do
					local score, hits = matchScore(name, token, direct[token])
					if score then
						total += score
						for _, range in hits do table.insert(ranges, range) end
					else
						-- A word can also match where the entry lives, such as its tab or section.
						path = path or table.concat(parts, " ")
						local pathScore = matchScore(path, token, true)
						if not pathScore then return end
						total += pathScore * 0.3
					end
				end
				table.insert(found, { Entry = entry, Name = name, Parts = parts, Kind = kind, Score = total + bonus, Ranges = ranges, Position = position })
			end
			-- Where an entry lives, from its sidebar category down: "Combat / Rage / Ragebot".
			local function trail(...)
				local parts = {}
				for _, part in { ... } do
					if part and part ~= "" then table.insert(parts, part) end
				end
				return parts
			end
			local function described(parts, kind)
				if #parts == 0 then return kind end
				return table.concat(parts, " / ") .. "  \u{00B7}  " .. kind
			end
			for _, tab in self.Tabs do
				local parts = trail(tab.Category)
				consider(tab, tab.Name, parts, "Tab", 40)
			end
			for _, section in self.Sections do
				local parts = trail(section.Tab.Category, section.Tab.Name)
				consider(section, section.Name, parts, "Section", 20)
			end
			for _, item in self.Index do
				-- Elements hidden by DependsOn aren't offered; there'd be nothing to scroll to.
				if item.Visible ~= false then
					local parts = trail(item.Section.Tab.Category, item.Section.Tab.Name, item.Section.Name, item.Group)
					consider(item, item.Name, parts, item.Kind, 0)
				end
			end
			table.sort(found, function(a, b)
				if a.Score ~= b.Score then return a.Score > b.Score end
				return a.Position < b.Position
			end)
			matched = #found
			while #found > MAX_ROWS do table.remove(found) end
			for _, data in found do data.Sub = described(data.Parts, data.Kind) end
		end

		local wanted = {}
		for _, data in found do wanted[data.Entry] = true end
		for entry, row in search.Rows do
			if not wanted[entry] then
				search.Rows[entry] = nil
				row.Retired = true
				row.Frame:Destroy()
			end
		end
		local fresh = 0
		search.Order = {}
		for index, data in found do
			local entry, y = data.Entry, (index - 1) * rowPitch
			table.insert(search.Order, { entry, data.Name, data.Sub })
			local row = search.Rows[entry]
			if row then
				row.Y = y
				animate(row.Frame, "Position", Offset(0, y), "Smooth")
			else
				row = makeRow(entry, data, y)
				search.Rows[entry] = row
				fresh += 1
				task.delay(math.min(fresh, 8) * 0.025, function()
					if row.Retired then return end
					animate(row.Frame, "Position", Offset(0, row.Y), "Smooth")
					animate(row.Bar, "BackgroundTransparency", 0, "Smooth")
					animate(row.Name, "TextTransparency", 0, "Smooth")
					animate(row.Sub, "TextTransparency", 0, "Smooth")
					animate(row.Value, "TextTransparency", 0, "Smooth")
					row.Revealed = true
					for _, highlight in row.Marks do animate(highlight, "BackgroundTransparency", 0.72, "Smooth") end
				end)
			end
			row.Index = index
			setText(row.Value, valueOf(entry))
			mark(row, data.Name, data.Ranges)
		end
		results.CanvasSize = Offset(0, #found * rowPitch)
		search.Selected = 1
		if results.CanvasPosition.Y > 0 then animate(results, "CanvasPosition", Vec2(0, 0), "Smooth") end
		paintSelection(false)
		if #tokens == 0 then
			setText(count, "")
		elseif matched > #found then
			setText(count, ("%d of %d results"):format(#found, matched))
		else
			setText(count, matched == 1 and "1 result" or matched .. " results")
		end
		setText(hint, #tokens == 0 and "Find any tab, section or setting" or "No results")
		hint.Visible = #found == 0
	end

	function search.Choose()
		if search.Dirty then
			search.Dirty = false
			sync()
		end
		local chosen = search.Order[search.Selected]
		if chosen then goTo(chosen[1]) end
	end

	box:GetPropertyChangedSignal("Text"):Connect(function() search.Dirty = true end)
	box.FocusLost:Connect(function(enterPressed)
		if not search.Open or stillFocused(box) then return end
		if UserInputService:IsKeyDown(Enum.KeyCode.Escape) then
			self:CloseSearch()
		elseif enterPressed then
			search.Choose()
		end
	end)
	overlay.MouseButton1Click:Connect(function() self:CloseSearch() end)
	search.Sync = sync
	self.Search = search
end

function Window:OpenSearch()
	local search = self.Search
	if search.Open or self.ActiveDialog then return end
	search.Open = true
	self:CloseFloating()
	search.Modal.Position = self:_modalPosition(10)
	place(search.Modal, "Position", self:_modalPosition(0), not Instant, "Smooth")
	search.Fader:Show()
	search.Box:CaptureFocus()
	local text = search.Box.Text
	if text == "" then
		search.Input.TypePlaceholder()
	else
		-- Reopening keeps the last search, selected so typing replaces it, and re-runs it so values
		-- and anything added since are current.
		search.Box.CursorPosition = #text + 1
		search.Box.SelectionStart = 1
		search.Dirty = true
	end
end

function Window:CloseSearch()
	local search = self.Search
	if not search.Open then return end
	search.Open = false
	search.Box:ReleaseFocus()
	place(search.Modal, "Position", self:_modalPosition(7), not Instant, "Fast")
	search.Fader:Hide()
end

function Window:SetVisible(visible)
	if self.Visible == visible then return end
	self.Visible = visible
	self:CloseFloating()
	self:_hideTip()
	if not visible then self:CloseSearch() end
	self.ModalButton.Visible = visible
	-- Only the opacity animates. Scaling the window would resize every piece of text with it.
	if visible then
		self.Fader:Show()
	else
		self.Fader:Hide()
	end
end

-- Swaps the logo beside the title and in the watermark. See the Logo and TintLogo options.
function Window:SetLogo(logo, tint)
	self.Logo, self.TintLogo = logo, tint == true
	for _, spot in self.LogoSpots do
		local old = spot.Icon
		spot.Icon = makeLogo(self, spot.Parent, spot.Size, spot.Position)
		old.Root:Destroy()
	end
end

-- Whether an open menu frees the cursor. Off, the mouse stays as the game has it: locked to the
-- centre in first person or shift lock, so the menu can only be clicked from third person.
function Window:SetUnlockMouse(enabled)
	self.UnlockMouse = enabled == true
	self.ModalButton.Modal = self.UnlockMouse
	if self.UnlockMouseToggle then self.UnlockMouseToggle:Set(self.UnlockMouse, true) end
end

function Window:Toggle()
	self:SetVisible(not self.Visible)
end

local ConfigMemory = {}
-- Where everything the menu saves is kept: Blossom.new's Folder moves it all, ConfigFolder the configs alone.
local DataFolder, ConfigFolder = "Blossom", "Blossom"
local function configPath(name) return ConfigFolder .. "/" .. name .. ".json" end
local function dataPath(name) return DataFolder .. "/" .. name end

-- makes a folder, and the ones above it
local function ensureFolder(path)
	if typeof(isfolder) ~= "function" or typeof(makefolder) ~= "function" then return end
	local made
	for part in string.gmatch(path, "[^/]+") do
		made = made and made .. "/" .. part or part
		if not isfolder(made) then makefolder(made) end
	end
end

-- An element's value in the form configs store it.
local function encodeValue(object)
	local value = object.Value
	if object.Swatch then
		value = { Color = object.Value:ToHex(), Alpha = object.Alpha, Animation = if object.Animation ~= "None" then object.Animation else nil }
	elseif object.Chip ~= nil then
		value = { Key = object.Key and object.Key.Name or false, Mode = object.Mode }
	elseif object.Multi then
		local list = {}
		for option, enabled in object.Value do
			if enabled then table.insert(list, option) end
		end
		value = list
	end
	return value
end

-- One bad entry (an old format, a removed key name) shouldn't stop the rest from loading.
local function decodeInto(object, value)
	pcall(function()
		if object.Swatch then
			-- a color saved with no animation stops the one it has
			object.Animation = if value.Animation == "Rainbow" or value.Animation == "Pulse" then value.Animation else "None"
			object:Set(Color3.fromHex(value.Color), value.Alpha)
		elseif object.Chip ~= nil then
			-- a config cannot leave the menu without a key to open it
			if object.KeepsKey and not (value.Key and not string.find(value.Key, "MouseButton", 1, true)) then return end
			object.Mode = value.Mode or object.Mode
			local key = nil
			if value.Key then
				key = string.find(value.Key, "MouseButton", 1, true) and Enum.UserInputType[value.Key] or Enum.KeyCode[value.Key]
			end
			object:Set(key)
		else
			object:Set(value)
		end
	end)
end

-- Sets every element there is from values by flag, the rest are put in Missing. The theme goes first: choosing one
-- sets every color, which the saved colors then change.
local function applyValues(flags, values, missing)
	for pass = 1, 2 do
		for flag, value in values do
			local object = flags[flag]
			if object then
				if (object.Early == true) == (pass == 1) then decodeInto(object, value) end
			elseif pass == 2 then
				missing[flag] = value
			end
		end
	end
end

function Window:_serialize()
	local data = {}
	-- Values for elements that aren't built right now (a plugin that's off) stay in the config.
	for flag, value in self.UnclaimedValues do data[flag] = value end
	for flag, object in self.Flags do
		local value = encodeValue(object)
		if value ~= nil then data[flag] = value end
	end
	return HttpService:JSONEncode(data)
end

function Window:_deserialize(json)
	local ok, data = pcall(HttpService.JSONDecode, HttpService, json)
	if not ok or type(data) ~= "table" then return false end
	-- values with no element yet are kept for one that appears later, such as one in a plugin that's off for now
	applyValues(self.Flags, data, self.UnclaimedValues)
	return true
end

-- The element registered under a flag, or nil.
function Window:GetFlag(flag)
	return self.Flags[flag]
end

-- Like element:OnChanged, by flag name. If nothing owns the flag yet the listener is queued and
-- attached by register/claimFlag when it appears, so load order between files doesn't matter.
function Window:OnFlag(flag, fn, fireNow)
	local object = self.Flags[flag]
	if object and object.OnChanged then return object:OnChanged(fn, fireNow) end
	self.PendingFlags = self.PendingFlags or {}
	local queue = self.PendingFlags[flag]
	if not queue then
		queue = {}
		self.PendingFlags[flag] = queue
	end
	return newListener(queue, fn, fireNow)
end

function Window:ListConfigs()
	local names = {}
	if typeof(listfiles) == "function" and typeof(isfolder) == "function" and isfolder(ConfigFolder) then
		local shared = ConfigFolder == DataFolder -- the menu's own files are not configs
		for _, path in listfiles(ConfigFolder) do
			local name = string.match(path, "([^/\\]+)%.json$")
			if name and not (shared and (name == "favourites" or name == "plugins" or name == "layout")) then table.insert(names, name) end
		end
	else
		for name in ConfigMemory do table.insert(names, name) end
	end
	table.sort(names)
	return names
end

local function writeConfig(name, json)
	if typeof(writefile) == "function" then
		ensureFolder(ConfigFolder)
		writefile(configPath(name), json)
	else
		ConfigMemory[name] = json
	end
end

function Window:SaveConfig(name)
	writeConfig(name, self:_serialize())
end

-- A config's text as it is stored, or nil.
function Window:ReadConfig(name)
	if typeof(readfile) == "function" and typeof(isfile) == "function" and isfile(configPath(name)) then
		return readfile(configPath(name))
	end
	return ConfigMemory[name]
end

function Window:LoadConfig(name)
	local json = self:ReadConfig(name)
	if json then return self:_deserialize(json) end
	return false
end

function Window:DeleteConfig(name)
	if typeof(delfile) == "function" and typeof(isfile) == "function" and isfile(configPath(name)) then
		delfile(configPath(name))
	end
	ConfigMemory[name] = nil
end

local AutoloadMemory

local function readAutoload()
	if typeof(readfile) == "function" and typeof(isfile) == "function" then
		local path = dataPath("autoload.txt")
		return isfile(path) and readfile(path) or nil
	end
	return AutoloadMemory
end

local function writeAutoload(name)
	if typeof(writefile) ~= "function" then
		AutoloadMemory = name
	elseif name then
		ensureFolder(DataFolder)
		writefile(dataPath("autoload.txt"), name)
	elseif typeof(delfile) == "function" and typeof(isfile) == "function" and isfile(dataPath("autoload.txt")) then
		delfile(dataPath("autoload.txt"))
	end
end

-------------------------------------------------------------------------------
-- Element menu: right-click any element for Reset, Favourite and Copy Flag. A favourite shows a
-- mirror of the element in the Favourites tab, linked to it in both directions.
-------------------------------------------------------------------------------

-- Where the window and the panels on screen were put, kept between runs on its own, not as part of a config:
-- { Window = { x, y, width, height }, Watermark = { x, y }, ... }
local LayoutStore = { Path = "Blossom/layout.json", Memory = {} }

function LayoutStore.read()
	local data = LayoutStore.Memory
	if typeof(readfile) == "function" and typeof(isfile) == "function" and isfile(LayoutStore.Path) then
		local ok, decoded = pcall(function() return HttpService:JSONDecode(readfile(LayoutStore.Path)) end)
		data = ok and type(decoded) == "table" and decoded or {}
	end
	local places = {}
	for name, at in data do
		if type(at) == "table" and type(at[1]) == "number" and type(at[2]) == "number" then places[name] = table.clone(at) end
	end
	return places
end

function LayoutStore.write(places)
	if typeof(writefile) ~= "function" then
		LayoutStore.Memory = table.clone(places)
		return
	end
	pcall(function()
		ensureFolder(DataFolder)
		writefile(LayoutStore.Path, HttpService:JSONEncode(places))
	end)
end

-- Notes where something with a place name has been put; _savePlaces writes it down.
function Window:_notePlace(target, position)
	local name = self.PlaceNames[target]
	if not name then return end
	position = position or target.Position
	local at = { position.X.Offset, position.Y.Offset }
	if target == self.Holder then at[3], at[4] = self.Width, self.Height end
	self.Places[name] = at
end

function Window:_savePlaces()
	LayoutStore.write(self.Places)
end

local FavouritesStore = { Path = "Blossom/favourites.json", Memory = {} }

function FavouritesStore.read()
	if typeof(readfile) == "function" and typeof(isfile) == "function" then
		if not isfile(FavouritesStore.Path) then return {} end
		local ok, data = pcall(function() return HttpService:JSONDecode(readfile(FavouritesStore.Path)) end)
		local list = {}
		if ok and type(data) == "table" then
			for _, flag in data do
				if type(flag) == "string" then table.insert(list, flag) end
			end
		end
		return list
	end
	return table.clone(FavouritesStore.Memory)
end

function FavouritesStore.write(list)
	if typeof(writefile) ~= "function" then
		FavouritesStore.Memory = table.clone(list)
		return
	end
	ensureFolder(DataFolder)
	writefile(FavouritesStore.Path, HttpService:JSONEncode(list))
end

-- Values are flat lists and maps, so a shallow copy is a full one.
local function copyValue(value)
	if type(value) == "table" then return table.clone(value) end
	return value
end

local function snapshotOf(object)
	if object.Swatch then return { Value = object.Value, Alpha = object.Alpha, Animation = object.Animation } end
	if object.Chip ~= nil then return { Key = object.Key, Mode = object.Mode } end
	return { Value = copyValue(object.Value) }
end

local function restoreFrom(object, snapshot, silent)
	if object.Swatch then
		object.Animation = snapshot.Animation
		object:Set(snapshot.Value, snapshot.Alpha, silent)
	elseif object.Chip ~= nil then
		object.Mode = snapshot.Mode
		object:Set(snapshot.Key)
	else
		object:Set(copyValue(snapshot.Value), silent)
	end
end

-- Shared configs hold only what differs from how the menu starts: the whole of it is too long to paste into a text box.
-- the value a config would store for an element nobody has touched
local function encodeDefault(object)
	local snapshot = object.ResetTo
	if object.Swatch then return { Color = snapshot.Value:ToHex(), Alpha = snapshot.Alpha } end
	if object.Chip ~= nil then return { Key = snapshot.Key and snapshot.Key.Name or false, Mode = snapshot.Mode } end
	if object.Multi then
		local list = {}
		for option, enabled in snapshot.Value do
			if enabled then table.insert(list, option) end
		end
		return list
	end
	return snapshot.Value
end

local function sameValue(a, b)
	if type(a) ~= "table" or type(b) ~= "table" then return a == b end
	if #a > 0 or #b > 0 then
		-- the options of a multi select come in no particular order
		a, b = table.clone(a), table.clone(b)
		table.sort(a, function(x, y) return tostring(x) < tostring(y) end)
		table.sort(b, function(x, y) return tostring(x) < tostring(y) end)
	end
	for key, value in a do
		if not sameValue(value, b[key]) then return false end
	end
	for key in b do
		if a[key] == nil then return false end
	end
	return true
end

-- A shared config is a short code, CT2:<toggles on>:<toggles off>:<the other values as JSON>. Only what differs
-- from how the menu starts is in it, and each setting is named by four characters worked out from its flag.
local SHARE_PREFIX = "CT2:"
local SHARE_DIGITS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"

local function shortName(flag)
	local hash = 7
	for index = 1, #flag do
		hash = (hash * 131 + string.byte(flag, index)) % 16777213
	end

	local out = ""
	for _ = 1, 4 do
		local digit = hash % 64
		out ..= string.sub(SHARE_DIGITS, digit + 1, digit + 1)
		hash = math.floor(hash / 64)
	end
	return out
end

-- four characters -> the flag, false when two flags come to the same ones: those are written out in full
local function shortNames(flags)
	local map = {}
	for flag in flags do
		local short = shortName(flag)
		if map[short] == nil then map[short] = flag else map[short] = false end
	end
	return map
end

-- how a value is written in the code: colors and keys as one string
local function packValue(object, value)
	if object.Swatch then
		if value.Animation then return `{value.Color}:{value.Alpha or 0}:{value.Animation}` end
		return if (value.Alpha or 0) == 0 then value.Color else `{value.Color}:{value.Alpha}`
	end
	if object.Chip ~= nil then
		return `{value.Key or ""}:{value.Mode or ""}`
	end
	if type(value) == "number" then
		return math.round(value * 10000) / 10000
	end
	return value
end

local function unpackValue(object, value)
	if object.Swatch then
		local color, alpha, animation = string.match(value, "^(%x+):?([^:]*):?(.*)$")
		return { Color = color, Alpha = tonumber(alpha) or 0, Animation = animation }
	end
	if object.Chip ~= nil then
		local key, mode = string.match(value, "^([^:]*):(.*)$")
		return { Key = key ~= "" and key or false, Mode = mode ~= "" and mode or nil }
	end
	return value
end

-- The code to share for a config, or for the settings as they are when no name is given.
function Window:ExportConfig(name)
	local json = name and self:ReadConfig(name) or self:_serialize()
	local ok, data = pcall(HttpService.JSONDecode, HttpService, json)
	if not ok or type(data) ~= "table" then return nil end

	local names = shortNames(self.Flags)
	local on, off, rest = {}, {}, {}

	for flag, value in data do
		-- which sections are folded is how your menu looks, not a setting
		if string.find(flag, "/Collapsed$") then continue end

		-- a config keeps the values of settings this menu no longer has, the code leaves those behind
		local object = self.Flags[flag]
		if not object then continue end
		if object.ThemeKey then
			-- a color is left out when it is the one the config's theme gives
			local drop = self.ThemeDropdown
			local theme = Themes[drop and data[drop.Flag] or self.ThemeName]
			local given = theme and theme[object.ThemeKey]
			if given and (value.Alpha or 0) == 0 and not value.Animation and value.Color == given:ToHex() then continue end
		elseif object.ResetTo then
			if sameValue(value, encodeDefault(object)) then continue end
		elseif type(value) == "table" and next(value) == nil then
			continue
		end

		local short = shortName(flag)
		local key = if names[short] == flag then short else "=" .. flag
		if type(value) == "boolean" and key == short then
			table.insert(value and on or off, key)
		else
			rest[key] = packValue(object, value)
		end
	end

	table.sort(on)
	table.sort(off)
	local tail = next(rest) and HttpService:JSONEncode(rest) or ""
	return `{SHARE_PREFIX}{table.concat(on)}:{table.concat(off)}:{tail}`
end

-- the values in a code, by flag, or nil when it is not one
local function readCode(flags, text)
	local on, off, tail = string.match(text, "CT2:([%w%-_]*):([%w%-_]*):(.*)")
	if not on or #on % 4 ~= 0 or #off % 4 ~= 0 then return nil end

	-- anything typed or quoted around a pasted code is left out
	local rest = {}
	local open = string.find(tail, "^%s*{")
	if open then
		local body = string.match(tail, "^%s*(%b{})")
		if not body then return nil end
		local ok, data = pcall(HttpService.JSONDecode, HttpService, body)
		if not ok or type(data) ~= "table" then return nil end
		rest = data
	elseif tail ~= "" and not string.find(tail, "^[%s`\"']") then
		-- not the end of a code, and not something said after one
		return nil
	end

	local names = shortNames(flags)
	local values = {}
	local named = on ~= "" or off ~= "" or next(rest) ~= nil
	for short in string.gmatch(on, "....") do
		if names[short] then values[names[short] ] = true end
	end
	for short in string.gmatch(off, "....") do
		if names[short] then values[names[short] ] = false end
	end
	for key, value in rest do
		if string.sub(key, 1, 1) == "=" then
			local flag = string.sub(key, 2)
			local object = flags[flag]
			values[flag] = if object and type(value) == "string" then unpackValue(object, value) else value
		elseif names[key] then
			local object = flags[names[key] ]
			local ok, unpacked = pcall(unpackValue, object, value)
			if ok then values[names[key] ] = unpacked end
		end
	end
	-- an empty code means "all at default"; one full of names none of which are known here is not for this menu
	if named and next(values) == nil then return nil end
	return values
end

-- Loads text from somewhere else and saves it as a config: a code, an older export, or a whole config file. Returns
-- the name it was given, or nil when the text is none of these. A config that is already there is never written over.
function Window:ImportConfig(name, text)
	if type(text) ~= "string" then return nil end

	-- older: an export made before the menu's own settings were saved, which says nothing about them
	local changes, values, older
	if string.find(text, SHARE_PREFIX, 1, true) then
		changes, values = true, readCode(self.Flags, text)
	else
		local ok, data = pcall(HttpService.JSONDecode, HttpService, text)
		if not ok or type(data) ~= "table" then return nil end
		changes = data.Format == "Changes"
		older = true
		values = data
		if changes then values = data.Values end
	end
	if type(values) ~= "table" then return nil end

	local known = false
	for flag in values do
		if self.Flags[flag] then known = true break end
	end
	-- an export with nothing changed is still one
	if not known and not (changes and next(values) == nil) then return nil end

	-- it becomes a file name, so nothing that means something in a path
	name = string.gsub(name or "", '[\\/:*?"<>|%.%c]', "")
	name = string.match(name, "^%s*(.-)%s*$")
	if name == "" then name = "Imported" end

	local taken = {}
	for _, other in self:ListConfigs() do taken[string.lower(other)] = true end
	local free, n = name, 1
	while taken[string.lower(free)] do
		n += 1
		free = name .. " " .. n
	end

	-- what an export leaves out was at its default there, so it goes back to it here
	if changes then
		local drop = self.ThemeDropdown
		if drop and not older then
			-- every color goes to the theme's, the code then changes the ones it names
			local theme = values[drop.Flag] or drop.ResetTo.Value
			self:ApplyTheme(theme, true)
			drop:Set(theme, true)
			for _, object in self.Flags do
				if object.ThemeKey then object.Animation = "None" end
			end
		end

		for flag, object in self.Flags do
			if values[flag] ~= nil or not object.ResetTo or object.ThemeKey or object == drop then continue end
			if older and object.Menu then continue end
			pcall(restoreFrom, object, object.ResetTo)
		end
		table.clear(self.UnclaimedValues)
	end
	applyValues(self.Flags, values, self.UnclaimedValues)

	self:SaveConfig(free)
	return free
end

local MenuKinds = {
	Toggle = true, Keybind = true, Colorpicker = true, Slider = true, RangeSlider = true, Dropdown = true,
	PlayerDropdown = true, Chips = true, Button = true, Textbox = true, Listbox = true, Segmented = true,
	Number = true, PlayerList = true,
}

function Section:_removeItem(item)
	local win = self.Window
	local at = table.find(self.Items, item)
	if at then table.remove(self.Items, at) end
	at = table.find(win.Index, item)
	if at then table.remove(win.Index, at) end
	win.FlagOwners[item], win.MenuOwners[item] = nil, nil
	item.Frame:Destroy()
	self:Layout(false)
end

function Section:_destroy()
	local win, column = self.Window, self.Column
	local at = table.find(column.Sections, self)
	if at then table.remove(column.Sections, at) end
	at = table.find(win.Sections, self)
	if at then table.remove(win.Sections, at) end
	self.Root:Destroy()
	column:Layout(true)
end

-- Called for every element as it is built (see the wrapper around the Section methods).
function Window:_track(method, section, options, object)
	if not MenuKinds[method] then return end
	local item = object.Item
	self.MenuOwners[item] = object
	object.MenuSpec = { Method = method, Section = section, Options = options }
	if type(object.Set) ~= "function" then return end
	object.ResetTo = snapshotOf(object)
	if object.Color then object.Color.ResetTo = snapshotOf(object.Color) end
	if object.Keybind then object.Keybind.ResetTo = snapshotOf(object.Keybind) end
	-- Back to the value it was made with, silently for nothing: the callback fires like any change.
	function object:Reset()
		restoreFrom(object, object.ResetTo)
		if object.Color then restoreFrom(object.Color, object.Color.ResetTo) end
		if object.Keybind then restoreFrom(object.Keybind, object.Keybind.ResetTo) end
	end
	local flag = object.Flag
	if flag and self.FavouritesOn and not self.FavMirrors[flag] and table.find(self.Favourites, flag) then
		table.insert(self.FavQueue, object)
		-- Restored once the script that builds the menu has finished, so the tab comes last.
		if #self.FavQueue == 1 then
			task.defer(function()
				local queue = self.FavQueue
				self.FavQueue = {}
				if self.Screen.Parent == nil then return end
				table.sort(queue, function(a, b) return table.find(self.Favourites, a.Flag) < table.find(self.Favourites, b.Flag) end)
				for _, queued in queue do
					local ok, err = pcall(self._mirror, self, queued)
					if not ok then warn("Blossom: could not restore favourite " .. tostring(queued.Flag) .. ": " .. tostring(err)) end
				end
			end)
		end
	end
end

-- Builds the Favourites copy of an element and links the two.
function Window:_mirror(object)
	local spec, flag = object.MenuSpec, object.Flag
	if not (spec and flag and self.FavouritesOn) or self.FavMirrors[flag] then return end
	local source = spec.Section
	local title = source.Tab.Name .. " / " .. source.Name
	local tab = self.FavTab
	if not tab then
		tab = self:Tab({ Name = "Favourites", Icon = "layout" })
		self.FavTab = tab
	end
	local group = self.FavGroups[title]
	if not group then
		local side = #tab.Columns[1].Sections <= #tab.Columns[2].Sections and 1 or 2
		group = { Section = tab:Section({ Name = title, Side = side, NoSave = true }), Count = 0, Title = title }
		self.FavGroups[title] = group
	end

	local busy = false
	local mirror
	local function push()
		if busy or not mirror then return end
		busy = true
		local ok, err = pcall(function() restoreFrom(mirror, snapshotOf(object), true) end)
		busy = false
		if not ok then warn("Blossom: favourite sync failed: " .. tostring(err)) end
	end
	local function pull()
		if busy or not mirror then return end
		busy = true
		local ok, err = pcall(function() restoreFrom(object, snapshotOf(mirror)) end)
		busy = false
		if not ok then warn("Blossom: favourite sync failed: " .. tostring(err)) end
	end

	local settings = table.clone(spec.Options)
	settings.NoSave, settings.Flag, settings.DependsOn, settings.DependsValue = true, nil, nil, nil
	settings.Settings, settings.Color, settings.ColorCallback, settings.Keybind, settings.Callback = nil, nil, nil, nil, pull
	settings.NoBind = true -- right-clicking the copy works on the original's key
	if type(settings.Options) == "table" then settings.Options = table.clone(object.Options or settings.Options) end
	if spec.Method == "Keybind" then settings.Callback = nil end
	-- A player list is kept up to date by the original; the copy just follows its options.
	local method = spec.Method == "PlayerDropdown" and "Dropdown" or spec.Method
	local before = #self.ResizeJobs
	mirror = group.Section[method](group.Section, settings)
	local jobs = {}
	for index = before + 1, #self.ResizeJobs do table.insert(jobs, self.ResizeJobs[index]) end
	for index = #self.Index, 1, -1 do
		if self.Index[index].Section == group.Section then table.remove(self.Index, index) end
	end
	group.Count += 1
	mirror.MirrorOf = object
	function mirror:Reset() object:Reset() end
	if mirror.Chip ~= nil then mirror.OnKeyChanged = pull end

	local previous = { Set = rawget(object, "Set"), Callback = object.Callback, OnKeyChanged = object.OnKeyChanged, SetOptions = rawget(object, "SetOptions") }
	object.Set = function(self, ...)
		local result = previous.Set(self, ...)
		push()
		return result
	end
	object.Callback = function(...)
		push()
		if previous.Callback then previous.Callback(...) end
	end
	if object.Chip ~= nil then
		object.OnKeyChanged = function()
			if previous.OnKeyChanged then previous.OnKeyChanged() end
			push()
		end
	end
	if previous.SetOptions and mirror.SetOptions then
		object.SetOptions = function(self, list)
			previous.SetOptions(self, list)
			mirror:SetOptions(table.clone(list or {}))
			push()
		end
	end
	object.Mirror = mirror
	self.FavMirrors[flag] = { Object = object, Mirror = mirror, Group = group, Previous = previous, Jobs = jobs }
	push()
end

function Window:_unmirror(flag)
	local record = self.FavMirrors[flag]
	if not record then return end
	self.FavMirrors[flag] = nil
	local object, mirror, group, previous = record.Object, record.Mirror, record.Group, record.Previous
	object.Set, object.Callback, object.OnKeyChanged, object.SetOptions = previous.Set, previous.Callback, previous.OnKeyChanged, previous.SetOptions
	object.Mirror = nil
	local item = mirror.Item
	if self.OpenDropdown == mirror then mirror:Toggle(false) end
	local popup = self.ActivePopup
	if popup and popup.Anchor and popup.Anchor:IsDescendantOf(item.Frame) then self:ClosePopup() end
	if self.Listening == mirror then self.Listening = nil end
	for _, list in { self.Binds, self.Colors } do
		local at = table.find(list, mirror)
		if at then table.remove(list, at) end
	end
	for _, pill in mirror.Pills or {} do self.FlagOwners[pill.Entry] = nil end
	if typeof(mirror.Panel) == "Instance" then mirror.Panel:Destroy() end
	for _, job in record.Jobs do
		local at = table.find(self.ResizeJobs, job)
		if at then table.remove(self.ResizeJobs, at) end
	end
	for index = #(self.Lockers or {}), 1, -1 do
		if self.Lockers[index].Item == item then table.remove(self.Lockers, index) end
	end
	group.Section:_removeItem(item)
	group.Count -= 1
	if group.Count <= 0 then
		group.Section:_destroy()
		self.FavGroups[group.Title] = nil
	end
end

-- Window:Favourite(element, true/false) adds or removes it; with no state it flips. Returns the new state.
function Window:Favourite(element, state)
	if type(element) == "string" then element = self.Flags[element] end
	if type(element) ~= "table" then return false end
	element = element.MirrorOf or element
	local flag = element.Flag
	if not flag or not self.FavouritesOn or not element.MenuSpec or element.MenuSpec.Method == "PlayerList" then return false end
	local at = table.find(self.Favourites, flag)
	if state == nil then state = at == nil end
	if state and not at then
		table.insert(self.Favourites, flag)
		self:_mirror(element)
		FavouritesStore.write(self.Favourites)
	elseif not state and at then
		table.remove(self.Favourites, at)
		self:_unmirror(flag)
		FavouritesStore.write(self.Favourites)
	end
	return state == true
end

function Window:IsFavourite(element)
	if type(element) == "string" then element = self.Flags[element] end
	element = type(element) == "table" and (element.MirrorOf or element) or nil
	return element ~= nil and element.Flag ~= nil and table.find(self.Favourites, element.Flag) ~= nil
end

function Window:_buildElementMenu()
	local pad, gap, rowH = Metrics.Pad, Metrics.Gap, Metrics.InputH
	local width = 172
	local inner = width - pad * 2
	local frame, body, controls = self:_popupFrame(width, pad * 2 + rowH)
	local menu = { Frame = frame, Fader = newGroupFader(frame, body, 16), Target = nil, Rows = {}, Width = width }
	local function addRow(id, icon, text, run)
		local button = new("TextButton", { Size = Offset(inner - 2, rowH - 2), Radius = Metrics.Radius, Border = "Outline", BackgroundTransparency = 0, Visible = false }, body)
		interactive(button, "Element")
		addGradient(button)
		table.insert(controls, button)
		makeIcon(button, icon, 14, "Text", "Element", { Position = Offset(8, 5) })
		local caption = label(button, { Text = text, X = 28, RowH = rowH - 2, Right = 6, Truncate = Enum.TextTruncate.AtEnd })
		button.MouseButton1Click:Connect(function()
			local target = menu.Target
			self:ClosePopup()
			if target then run(target) end
		end)
		menu.Rows[id] = { Button = button, Caption = caption }
	end
	local function BindOf(Target) return (Target.MirrorOf or Target).Keybind end
	addRow("Bind", "key", "Set Keybind", function(Target)
		local Bind = BindOf(Target)
		self:_Listen(Bind)
		-- a Favourites copy has no chip of its own to show that it is waiting
		if Target.MirrorOf then self:Notify({ Title = "Keybind", Text = "Press a key for " .. (Bind.Name or "it") .. ". Escape clears it." }) end
	end)
	addRow("Mode", "gear", "Mode: Toggle", function(Target)
		local Bind = BindOf(Target)
		Bind.Mode = Bind.Mode == "Hold" and "Toggle" or "Hold"
		changed(Bind, Bind.Key, Bind.Mode)
	end)
	addRow("Unbind", "reset", "Clear Keybind", function(Target) BindOf(Target):Set(nil) end)
	addRow("Reset", "reset", "Reset", function(target) target:Reset() end)
	addRow("Favourite", "check", "Favourite", function(target) self:Favourite(target) end)
	addRow("Copy", "file", "Copy Flag", function(target)
		local owner = target.MirrorOf or target
		if owner.Flag and typeof(setclipboard) == "function" then setclipboard(owner.Flag) end
	end)
	self.ElementMenu = menu
end

function Window:OpenElementMenu(object, point)
	local menu = self.ElementMenu
	local owner = object.MirrorOf or object
	local entries = {}
	local Bind = owner.Keybind
	if Bind then
		table.insert(entries, "Bind")
		setText(menu.Rows.Bind.Caption, Bind.Key and ("Key: " .. keyName(Bind.Key)) or "Set Keybind")
		if Bind.Key then
			table.insert(entries, "Mode")
			table.insert(entries, "Unbind")
			setText(menu.Rows.Mode.Caption, "Mode: " .. Bind.Mode)
		end
	end
	if object.Reset then table.insert(entries, "Reset") end
	-- A player list keeps its own player tracking, so it isn't copied into Favourites.
	if self.FavouritesOn and owner.Flag and owner.MenuSpec and owner.MenuSpec.Method ~= "PlayerList" then table.insert(entries, "Favourite") end
	if owner.Flag and typeof(setclipboard) == "function" then table.insert(entries, "Copy") end
	if #entries == 0 then return false end
	local pad, gap, rowH = Metrics.Pad, Metrics.Gap, Metrics.InputH
	menu.Target = object
	for _, row in menu.Rows do row.Button.Visible = false end
	for index, id in entries do
		local row = menu.Rows[id]
		row.Button.Position = Offset(pad + 1, pad + 1 + (index - 1) * (rowH + gap))
		row.Button.Visible = true
	end
	setText(menu.Rows.Favourite.Caption, self:IsFavourite(owner) and "Unfavourite" or "Favourite")
	menu.Frame.Size = Offset(menu.Width, pad * 2 + #entries * rowH + (#entries - 1) * gap)
	return self:_openPopup(menu, object.Item.Frame, point + Vec2(2, 2))
end

-- The element row under a right-click, if there is one. Rows are skipped when something sits on top
-- (a dialog, search, a popup, an open list) and the keybind chips keep their own menu.
function Window:_elementMenuAt(point)
	if not self.Visible or self.ActiveDialog or self.Search.Open or self.Listening or not self.CurrentTab then return false end
	if self.ActivePopup and inside(self.ActivePopup.Frame, point, 6) then return false end
	local dropdown = self.OpenDropdown
	if dropdown and inside(dropdown.Panel, point) then return false end
	local panel = self.ShownPanel
	local inPanel = panel and inside(panel.Frame, point)
	local found, area = nil, math.huge
	for item, object in self.MenuOwners do
		local frame = item.Frame
		if item.Visible and not item.Locked and frame.Parent and inside(frame, point) and isShown(frame) then
			local usable
			if inPanel then
				usable = frame:IsDescendantOf(panel.Frame)
			else
				usable = frame:IsDescendantOf(self.CurrentTab.Page) and not (panel and frame:IsDescendantOf(panel.Frame))
				-- Not the part of a row that has scrolled out of its column.
				local node = frame.Parent
				while usable and node and node ~= self.CurrentTab.Page do
					if node:IsA("ScrollingFrame") and not inside(node, point) then usable = false end
					node = node.Parent
				end
			end
			if usable then
				local chip = object.Chip or (object.Keybind and object.Keybind.Chip)
				if chip and chip.Visible and inside(chip, point) then return false end
				local size = frame.AbsoluteSize
				if size.X * size.Y < area then found, area = object, size.X * size.Y end
			end
		end
	end
	if not found then return false end
	if dropdown then dropdown:Toggle(false) end
	self:_hideTip()
	return self:OpenElementMenu(found, point)
end


-------------------------------------------------------------------------------
-- Plugins: every .lua file in the Plugins folder runs once the menu is built, with a Plugin object
-- as its argument. Each plugin may make one tab, which goes under a "Plugins" category; the
-- category only exists while some plugin has a tab. Plugins can be turned off on the Settings
-- page, which removes their tab and everything they connected through the Plugin object.
-------------------------------------------------------------------------------

local PLUGIN_FOLDER = "Blossom/Plugins"
local PLUGIN_CATEGORY = "Plugins"
-- The names of plugins the user turned off, saved so they stay off.
local PluginStore = { Path = "Blossom/plugins.json", Memory = {} }

function PluginStore.read()
	if typeof(readfile) == "function" and typeof(isfile) == "function" then
		if not isfile(PluginStore.Path) then return {} end
		local ok, data = pcall(function() return HttpService:JSONDecode(readfile(PluginStore.Path)) end)
		local off = {}
		if ok and type(data) == "table" and type(data.Disabled) == "table" then
			for _, name in data.Disabled do
				if type(name) == "string" then off[name] = true end
			end
		end
		return off
	end
	return table.clone(PluginStore.Memory)
end

function PluginStore.write(off)
	if typeof(writefile) ~= "function" then
		PluginStore.Memory = table.clone(off)
		return
	end
	local list = {}
	for name in off do table.insert(list, name) end
	table.sort(list)
	ensureFolder(DataFolder)
	writefile(PluginStore.Path, HttpService:JSONEncode({ Disabled = list }))
end

-- What Plugin.Window offers: enough to talk to the rest of the menu, but not to build tabs.
local PluginWindowMethods = {
	Notify = true, Dialog = true, GetFlag = true, OnFlag = true, SelectTab = true, SetVisible = true,
	SaveConfig = true, LoadConfig = true, ListConfigs = true,
}

local function pluginNameOf(path)
	return string.match(path, "([^/\\]+)%.luau?$")
end

-- Finds plugins: those passed to Blossom.new({ Plugins = { Name = function(Plugin) end } }), then
-- the files in the Plugins folder. Keeps the entries of plugins already known.
function Window:_scanPlugins()
	local found, seen = {}, {}
	local function add(name, fields)
		if seen[name] then return end
		seen[name] = true
		local plugin = self.PluginByName[name] or { Name = name, Loaded = false, Cleanup = {} }
		plugin.Source, plugin.Path = fields.Source, fields.Path
		self.PluginByName[name] = plugin
		table.insert(found, plugin)
	end
	for name, source in self.PluginSources do
		if type(name) == "string" then add(name, { Source = source }) end
	end
	if self.PluginFolderOn and typeof(listfiles) == "function" and typeof(isfolder) == "function" then
		if not isfolder(PLUGIN_FOLDER) and typeof(makefolder) == "function" then
			-- Made up front so users can find where scripts go.
			pcall(ensureFolder, PLUGIN_FOLDER)
		end
		local ok, paths = pcall(listfiles, PLUGIN_FOLDER)
		if ok and type(paths) == "table" then
			for _, path in paths do
				local name = pluginNameOf(path)
				if name then add(name, { Path = path }) end
			end
		end
	end
	table.sort(found, function(a, b) return string.lower(a.Name) < string.lower(b.Name) end)
	-- Plugins whose file is gone are unloaded and forgotten.
	for name, plugin in self.PluginByName do
		if not seen[name] then
			self:UnloadPlugin(name)
			self.PluginByName[name] = nil
		end
	end
	self.Plugins = found
end

local function runCleanup(plugin)
	local jobs = plugin.Cleanup
	plugin.Cleanup = {}
	for index = #jobs, 1, -1 do
		local job = jobs[index]
		local ok, err = pcall(function()
			if type(job) == "function" then
				job()
			elseif type(job) == "thread" then
				task.cancel(job)
			else
				job:Disconnect()
			end
		end)
		if not ok then warn(("Blossom: plugin %s cleanup failed: %s"):format(plugin.Name, tostring(err))) end
	end
end

-- The object a plugin script receives as `...` (or as the argument of a function it returns).
function Window:_pluginContext(plugin)
	local win = self
	local context = { Name = plugin.Name, Path = plugin.Path }
	context.Window = setmetatable({}, {
		__index = function(_, key)
			if key == "Flags" then return win.Flags end
			if PluginWindowMethods[key] then
				return function(_, ...) return win[key](win, ...) end
			end
			return nil
		end,
		__newindex = function() error("Plugin.Window is read-only", 2) end,
	})
	-- The plugin's one tab, under the Plugins category. Asking again returns the same tab.
	function context:Tab(options)
		if plugin.Tab then
			warn(("Blossom: plugin %s already has a tab; each plugin gets one"):format(plugin.Name))
			return plugin.Tab
		end
		options = table.clone(options or {})
		options.Name = options.Name or plugin.Name
		options.Category = PLUGIN_CATEGORY
		-- Tabs the menu script adds later shouldn't fall into the Plugins category.
		local last = win.LastCategory
		local tab = win:Tab(options)
		win.LastCategory = last
		tab.Plugin = plugin
		plugin.Tab = tab
		return tab
	end
	-- Connections, threads and functions handed over here are undone when the plugin unloads.
	function context:Connect(signal, fn)
		local connection = signal:Connect(fn)
		table.insert(plugin.Cleanup, connection)
		return connection
	end
	function context:Spawn(fn, ...)
		local thread = task.spawn(fn, ...)
		table.insert(plugin.Cleanup, thread)
		return thread
	end
	function context:OnUnload(fn)
		table.insert(plugin.Cleanup, fn)
	end
	function context:IsLoaded()
		return plugin.Loaded and plugin.Context == context
	end
	return context
end

function Window:_pluginStatus(plugin)
	local row = self.PluginRows and self.PluginRows[plugin.Name]
	if not row then return end
	local text
	if plugin.Error then
		text = "Error: " .. plugin.Error
	elseif plugin.Loaded then
		text = plugin.Tab and ("Loaded, in the %s tab"):format(plugin.Tab.Name) or "Loaded, no tab"
	else
		text = "Off"
	end
	row.Toggle:Set(plugin.Loaded or (plugin.Error ~= nil and not self.PluginsOff[plugin.Name]), true)
	row.Toggle:SetDescription(text)
end

-- Runs a plugin. Returns true if it loaded, or false and the error.
function Window:LoadPlugin(name)
	local plugin = self.PluginByName[name]
	if not plugin then return false, "no plugin named " .. tostring(name) end
	if plugin.Loaded then return true end
	local chunk, err = nil, nil
	if type(plugin.Source) == "function" then
		chunk = plugin.Source
	else
		local text = plugin.Source
		if plugin.Path then
			local ok, result = pcall(readfile, plugin.Path)
			if ok then text = result else err = tostring(result) end
		end
		if text and not err then
			if typeof(loadstring) ~= "function" then
				err = "this executor has no loadstring"
			else
				chunk, err = loadstring(text, "=" .. name)
			end
		end
	end
	if chunk then
		local context = self:_pluginContext(plugin)
		plugin.Loaded, plugin.Context, plugin.Error = true, context, nil
		local resizeMark, connectionMark = #self.ResizeJobs, #self.Connections
		local ok, result = pcall(chunk, context)
		if ok and type(result) == "function" then ok, result = pcall(result, context) end
		-- What the plugin's elements registered while it ran, removed again when it unloads.
		plugin.ResizeJobs = table.move(self.ResizeJobs, resizeMark + 1, #self.ResizeJobs, 1, {})
		plugin.Connections = table.move(self.Connections, connectionMark + 1, #self.Connections, 1, {})
		if ok then
			-- Values from a config loaded before the plugin was, or from before it was turned off.
			for flag, object in self.Flags do
				local value = self.UnclaimedValues[flag]
				if value ~= nil and plugin.Tab and self:_ownedByTab(object, plugin.Tab) then
					self.UnclaimedValues[flag] = nil
					decodeInto(object, value)
				end
			end
			self:_pluginStatus(plugin)
			return true
		end
		err = result
		self:UnloadPlugin(name)
	end
	plugin.Error = tostring(err)
	warn(("Blossom: plugin %s failed: %s"):format(name, plugin.Error))
	self:Notify({ Text = ('Plugin "%s" failed to load.'):format(name), Icon = "cube" })
	self:_pluginStatus(plugin)
	return false, plugin.Error
end

-- Stops a plugin: runs its OnUnload functions, disconnects what it connected through the Plugin
-- object and removes its tab. Its settings are kept and come back when it loads again.
function Window:UnloadPlugin(name)
	local plugin = self.PluginByName[name]
	if not plugin or not plugin.Loaded then return end
	plugin.Loaded, plugin.Context = false, nil
	runCleanup(plugin)
	for _, connection in plugin.Connections or {} do
		pcall(function() connection:Disconnect() end)
		local at = table.find(self.Connections, connection)
		if at then table.remove(self.Connections, at) end
	end
	for _, job in plugin.ResizeJobs or {} do
		local at = table.find(self.ResizeJobs, job)
		if at then table.remove(self.ResizeJobs, at) end
	end
	plugin.Connections, plugin.ResizeJobs = nil, nil
	if plugin.Tab then
		self:_removeTab(plugin.Tab)
		plugin.Tab = nil
	end
	self:_pluginStatus(plugin)
end

-- Turns a plugin on or off and remembers the choice.
function Window:SetPluginEnabled(name, enabled)
	if not self.PluginByName[name] then return false end
	self.PluginsOff[name] = (not enabled) or nil
	PluginStore.write(self.PluginsOff)
	if enabled then
		return self:LoadPlugin(name)
	end
	self.PluginByName[name].Error = nil
	self:UnloadPlugin(name)
	return true
end

-- Looks for new or removed files, then runs every plugin that's on (already running ones restart).
function Window:ReloadPlugins()
	for _, plugin in self.Plugins do self:UnloadPlugin(plugin.Name) end
	self:_scanPlugins()
	self:_syncPluginRows()
	for _, plugin in self.Plugins do
		plugin.Error = nil
		if not self.PluginsOff[plugin.Name] then self:LoadPlugin(plugin.Name) end
	end
	for _, plugin in self.Plugins do self:_pluginStatus(plugin) end
end

-- True when an element (or a section, column or entry) lives inside the tab's page or a settings panel of the tab.
function Window:_ownedByTab(value, tab)
	if type(value) ~= "table" then return false end
	local page = tab.Page
	for _, key in { "Frame", "Swatch", "Chip", "Root", "Scroll" } do
		local inst = rawget(value, key)
		if typeof(inst) == "Instance" then
			if inst:IsDescendantOf(page) then return true end
			for _, panel in tab.Panels or {} do
				if inst:IsDescendantOf(panel.Frame) then return true end
			end
		end
	end
	-- a keybind with no key may have no chip, so its row is what says where it belongs
	local item = rawget(value, "Item") or rawget(value, "Owner")
	return type(item) == "table" and item ~= value and self:_ownedByTab(item, tab)
end

-- Takes a tab out of the window with everything the window tracked for its elements.
function Window:_removeTab(tab)
	local function owned(value) return self:_ownedByTab(value, tab) end
	local function prune(list)
		if not list then return end
		for index = #list, 1, -1 do
			if owned(list[index]) then table.remove(list, index) end
		end
	end
	self:CloseFloating()
	if self.Search and self.Search.Open then self:CloseSearch() end
	if self.Listening and owned(self.Listening) then self.Listening = nil end

	for flag, record in self.FavMirrors do
		if owned(record.Object) then self:_unmirror(flag) end
	end
	prune(self.FavQueue)
	for flag, object in self.Flags do
		if owned(object) then
			-- Its value waits for the element to come back; outside listeners wait for its flag.
			local value = encodeValue(object)
			if value ~= nil then self.UnclaimedValues[flag] = value end
			if object.Listeners then
				for _, conn in object.Listeners do
					if conn.Connected then
						self.PendingFlags = self.PendingFlags or {}
						self.PendingFlags[flag] = self.PendingFlags[flag] or {}
						conn.List = self.PendingFlags[flag]
						table.insert(conn.List, conn)
					end
				end
			end
			self.Flags[flag] = nil
		end
	end
	for _, bind in table.clone(self.Binds) do
		if owned(bind) and self.HotkeyEntries[bind] then self:SetHotkeyActive(bind, false) end
	end
	prune(self.Binds)
	prune(self.Colors)
	prune(self.Index)
	prune(self.Dependents)
	prune(self.Lockers)
	prune(self.Sections)
	prune(self.Columns)
	for _, map in { self.FlagOwners, self.MenuOwners } do
		for key in map do
			if owned(key) then map[key] = nil end
		end
	end

	local at = table.find(self.Tabs, tab)
	if at then table.remove(self.Tabs, at) end
	for _, category in self.CategoryList do
		local index = table.find(category.Tabs, tab)
		if index then
			table.remove(category.Tabs, index)
			-- An empty category goes too, so "Plugins" only shows while a plugin has a tab.
			if #category.Tabs == 0 then
				category.Label:Destroy()
				table.remove(self.CategoryList, table.find(self.CategoryList, category))
				if self.LastCategory == category then self.LastCategory = self.CategoryList[#self.CategoryList] end
			end
			break
		end
	end
	at = table.find(self.RootTabs, tab)
	if at then table.remove(self.RootTabs, at) end

	if self.CurrentTab == tab then
		self.CurrentTab = nil
		local fallback = self.Tabs[1]
		if fallback then
			self:SelectTab(fallback, true)
		else
			self.Indicator.Visible = false
		end
	end
	tab.Button:Destroy()
	tab.Page:Destroy()
	for _, panel in tab.Panels or {} do
		-- a fade still running would put the content back into a frame that is gone
		forget(panel)
		forget(panel.Fader.Group)
		panel.Frame:Destroy()
	end
	self:Relayout()
end

-- The Plugins section on the Settings page: a toggle per plugin, with its status underneath.
function Window:_syncPluginRows()
	local section = self.PluginSection
	if not section then return end
	self.PluginRows = self.PluginRows or {}
	for name, row in self.PluginRows do
		if not self.PluginByName[name] then
			section:_removeItem(row.Toggle.Item)
			self.PluginRows[name] = nil
		end
	end
	for _, plugin in self.Plugins do
		if not self.PluginRows[plugin.Name] then
			local name = plugin.Name
			local toggle = section:Toggle({
				Name = name, Default = not self.PluginsOff[name], NoSave = true, Description = "Off",
				Callback = function(value) self:SetPluginEnabled(name, value) end,
			})
			self.PluginRows[name] = { Toggle = toggle }
			self:_pluginStatus(plugin)
		end
	end
	local empty = self.PluginEmpty and self.PluginEmpty.Item
	if empty and empty.Visible ~= (#self.Plugins == 0) then setItemShown(empty, #self.Plugins == 0, true) end
end

function Window:_buildPluginSection(tab)
	local section = tab:Section({ Name = "Plugins", Icon = "cube", Side = 2 })
	self.PluginSection = section
	section:Button({ Name = "Reload Plugins", Callback = function() self:ReloadPlugins() end })
	self.PluginEmpty = section:Paragraph({ Text = "No plugins yet. Put .lua files in " .. PLUGIN_FOLDER .. " and press Reload." })
	self:_syncPluginRows()
end

function Window:BuildSettings(tab)
	local selected
	local saved = readAutoload()
	local autoloadOn, autoloadName = saved ~= nil, saved
	local autoloadList
	local profiles = tab:Section({ Name = "Profiles", Icon = "cube", Side = 1 })
	profiles:Label({ Name = "Configs" })
	local listbox = profiles:Listbox({ Height = 177, Empty = "No configs yet", Options = self:ListConfigs(), Callback = function(value) selected = value end })
	local nameBox = profiles:Textbox({ Placeholder = "Config name", NoSave = true })
	local function refreshList()
		local names = self:ListConfigs()
		listbox:SetOptions(names)
		autoloadList:SetOptions(names)
	end
	profiles:Button({ Name = "Create", Callback = function()
		local name = nameBox.Instance.Text
		if name == "" then self:Notify({ Text = "Enter a config name first." }); return end
		if table.find(self:ListConfigs(), name) then self:Notify(('"%s" exists, use Overwrite.'):format(name)); return end
		self:SaveConfig(name)
		refreshList()
		self:Notify(('Created "%s".'):format(name))
	end })
	profiles:Button({ Name = "Load", Callback = function()
		if selected and self:LoadConfig(selected) then self:Notify(('Loaded "%s".'):format(selected)) end
	end })
	profiles:Button({ Name = "Delete", Callback = function()
		if selected then
			self:DeleteConfig(selected)
			self:Notify(('Deleted "%s".'):format(selected))
			selected = nil
			listbox:Set(nil, true)
			refreshList()
		end
	end })
	profiles:Button({ Name = "Overwrite", Callback = function()
		if selected then
			self:SaveConfig(selected)
			self:Notify(('Overwrote "%s".'):format(selected))
		end
	end })

	-- configs as text, to share them or move them to another computer
	profiles:Divider()
	local importBox = profiles:Textbox({ Placeholder = "Copy a config, press Import", NoSave = true })
	profiles:Button({ Name = "Import", Callback = function()
		-- what is in the box, else the clipboard where it can be read
		local text = importBox.Instance.Text
		if text == "" and typeof(getclipboard) == "function" then
			local ok, clip = pcall(getclipboard)
			if ok and type(clip) == "string" then text = clip end
		end
		local name = self:ImportConfig(nameBox.Instance.Text, text)
		if not name then
			self:Notify({ Text = text == "" and "Paste a config into the box first." or "That text is not a config for this menu." })
			return
		end
		importBox:Set("", true)
		refreshList()
		self:Notify(('Imported "%s" and loaded it.'):format(name))
	end })
	profiles:Button({ Name = "Export", Callback = function()
		-- the selected config, or with none selected the settings as they are now
		local json = self:ExportConfig(selected)
		if not json then return end
		local what = selected and ('"%s"'):format(selected) or "your current settings"
		if typeof(setclipboard) == "function" and pcall(setclipboard, json) then
			self:Notify(("Copied %s to the clipboard."):format(what))
		else
			importBox:Set(json, true)
			self:Notify({ Text = "No clipboard here. Copy it from the box." })
		end
	end })

	local function storeAutoload() writeAutoload(autoloadOn and autoloadName or nil) end
	local autoload = tab:Section({ Name = "Autoload", Icon = "cube", Side = 1 })
	autoload:Toggle({ Name = "Load on start", Default = autoloadOn, NoSave = true, Callback = function(value)
		autoloadOn = value
		storeAutoload()
	end })
	autoloadList = autoload:Dropdown({ Name = "Config", Options = self:ListConfigs(), Default = saved, Empty = "No configs yet", NoSave = true, Callback = function(value)
		autoloadName = value
		storeAutoload()
	end })

	local theming = tab:Section({ Name = "Theming", Icon = "cube", Side = 2 })
	-- Each callback acts only on a change, so loading a config that says what is already so does nothing.
	local themeDrop = theming:Dropdown({ Name = "Theme", Options = ThemeOrder, Default = self.ThemeName, MaxRows = 11, Callback = function(value)
		if value ~= self.ThemeName then self:ApplyTheme(value) end
	end })
	themeDrop.Early, themeDrop.Menu = true, true
	self.ThemeDropdown = themeDrop
	theming:Dropdown({ Name = "Casing", Options = Casings, Default = "Normal", Callback = function(value)
		if value ~= Casing then self:SetCasing(value) end
	end }).Menu = true
	theming:Divider()
	for _, pair in ThemeKeys do
		local key = pair[2]
		local color = theming:Colorpicker({ Name = pair[1], Default = Current[key], Callback = function(value) self:SetThemeColor(key, value) end })
		color.ThemeKey, color.Menu = key, true
		table.insert(self.ThemeRows, { Key = key, Color = color })
	end

	local menu = tab:Section({ Name = "Menu", Icon = "cube", Side = 2 })
	local menuBind = menu:Keybind({ Name = "Menu Key", Default = self.MenuKey })
	menuBind.OnKeyChanged = function() self.MenuKey = menuBind.Key end
	menuBind.KeepsKey, menuBind.Menu = true, true
	self.MenuBind = menuBind
	menu:Toggle({ Name = "Watermark", Default = true, Callback = function(value) self.Watermark.Visible = value end }).Menu = true
	menu:Toggle({ Name = "Hotkey List", Default = true, Callback = function(value) self.Hotkeys.Visible = value end }).Menu = true
	self.UnlockMouseToggle = menu:Toggle({
		Name = "Unlock Mouse", Default = self.UnlockMouse,
		Tooltip = "Frees the cursor while the menu is open, even in first person.",
		Callback = function(value) self:SetUnlockMouse(value) end,
	})
	self.UnlockMouseToggle.Menu = true
	menu:Toggle({
		Name = "Instant Menu", Default = Instant,
		Tooltip = "Opens and closes without a fade and drags without smoothing. Lighter on your frame rate; turn off for the animations.",
		Callback = function(Value) self:SetInstant(Value) end,
	})
	if self.Version then menu:Paragraph({ Title = "Version", Text = self.Version }) end
	menu:Dropdown({ Name = "Font", Options = FontOrder, Default = "Inter", Callback = function(value)
		if (Fonts[value] or value) ~= FontFamily then self:SetFont(value) end
	end }).Menu = true
	menu:Dropdown({ Name = "Text Weight", Options = WeightOrder, Default = BodyWeight.Name, Callback = function(value)
		if value ~= BodyWeight.Name then self:SetTextWeight(value) end
	end }).Menu = true

	if self.PluginsOn then self:_buildPluginSection(tab) end

	if saved then
		task.defer(function()
			if self:LoadConfig(saved) then self:Notify(('Autoloaded "%s".'):format(saved)) end
		end)
	end
end

function Window:_buildWatermark(options)
	local player = Players.LocalPlayer
	local frame = new("Frame", { Bg = "Background", Size = Offset(298, 28), Radius = Metrics.FloatRadius, Border = "Outline", Active = true }, self.Screen)
	table.insert(self.LogoSpots, { Parent = frame, Size = 16, Position = Offset(8, 6), Icon = makeLogo(self, frame, 16, Offset(8, 6)) })
	local function text(value, size, weight)
		-- Never resized from their own bounds, which a live client can cap at the label's width.
		return label(frame, { Text = value, TextSize = size, Weight = weight, RowH = 28, W = 1000 })
	end
	local function sep()
		return new("Frame", { Bg = "Outline", Position = Offset(0, 7), Size = Offset(1, 14) }, frame)
	end
	local first, firstSep = text(options.Script or "blossom.lua", 12, Enum.FontWeight.Medium), sep()
	local second, secondSep = text(options.Build or "release", 12, Enum.FontWeight.SemiBold), sep()
	local userIcon = makeIcon(frame, "user", 13, "Text", "Background")
	local third = text(("%s (@%s)"):format(player.DisplayName, player.Name), 11, Enum.FontWeight.SemiBold)
	-- A last segment for live numbers (frame rate, ping), empty and hidden until Window:SetWatermarkStats gives it text.
	local fourthSep = sep()
	local fourth = text("", 11, Enum.FontWeight.SemiBold)
	fourthSep.Visible, fourth.Visible = false, false
	local function layout()
		local x = 31
		for _, entry in { { first, firstSep }, { second, secondSep } } do
			local width = math.ceil(entry[1].TextBounds.X)
			entry[1].Position = Offset(x, entry[1].Position.Y.Offset)
			x += width + 8
			entry[2].Position = Offset(x, 7)
			x += 9
		end
		userIcon.Root.Position = Offset(x, 7)
		x += 20
		local width = math.ceil(third.TextBounds.X)
		third.Position = Offset(x, third.Position.Y.Offset)
		x += width
		local hasStats = fourth.Text ~= ""
		fourthSep.Visible, fourth.Visible = hasStats, hasStats
		if hasStats then
			fourthSep.Position = Offset(x + 8, 7)
			fourth.Position = Offset(x + 17, fourth.Position.Y.Offset)
			x += 17 + math.ceil(fourth.TextBounds.X)
		end
		frame.Size = Offset(x + Metrics.Pad, 28)
		self:_placeOverlays()
	end
	for _, entry in { first, second, third, fourth } do
		entry:GetPropertyChangedSignal("TextBounds"):Connect(layout)
	end
	self.Watermark = frame
	self.PlaceNames[frame] = "Watermark"
	self.WatermarkLayout = layout
	self.WatermarkStats = fourth
	self:_makeDraggable(frame, frame)
end

-- Live numbers shown at the end of the watermark, like "144 fps | 38 ms". An empty string takes the segment away.
function Window:SetWatermarkStats(value)
	local label = self.WatermarkStats
	if not label or label.Text == (value or "") then return end
	label.Text = value or ""
	self.WatermarkLayout()
end

function Window:_buildHotkeys()
	local holder = new("Frame", { Size = Offset(200, 300) }, self.Screen)
	local head = new("Frame", { Bg = "Background", Position = Offset(1, 1), Size = Offset(88, 25), Radius = Metrics.FloatRadius, Border = "Outline", Active = true }, holder)
	makeIcon(head, "key", 14, "Accent", "Background", { Position = Offset(9, 5) })
	local text = label(head, { Text = "Hotkeys", TextSize = 12, Weight = Enum.FontWeight.SemiBold, X = 31, W = 1000, RowH = 25 })
	local function fit() head.Size = Offset(math.ceil(text.TextBounds.X) + 41, 25) end
	text:GetPropertyChangedSignal("TextBounds"):Connect(fit)
	fit()
	self.Hotkeys = holder
	self.PlaceNames[holder] = "Hotkeys"
	self:_makeDraggable(head, holder)
end

-- A panel on the screen listing the latest events, a shot log for one. It is separate from the window, so it stays up
-- with the menu closed, and it can be dragged while the menu is open.
--   options: Title, Icon, Rows, Lifetime (seconds), Width, Empty, Shown (a function: whether the panel is on),
--   feed:Add({ Tag = "HIT", Color = Color3, Text = "...", Detail = "..." }) only stores the entry and may be called
--   from any thread. The panel is drawn by the menu's own frame loop.
function Window:Feed(options)
	local win = self
	local width, count, lifetime = options.Width or 320, options.Rows or 8, options.Lifetime or 12
	local headH, rowH = 26, 22

	local holder = new("Frame", { Name = "Feed", Size = Offset(width, headH), Visible = false }, self.Screen)
	local card = new("Frame", {
		Bg = "Background", Size = Dim2(1, 0, 1, 0), Radius = Metrics.FloatRadius, Border = "Outline", ClipsDescendants = true,
	}, holder)
	makeIcon(card, options.Icon or "target", 14, "Accent", "Background", { Position = Offset(9, 6) })
	label(card, { Text = options.Title or "Log", TextSize = 12, Weight = Enum.FontWeight.SemiBold, X = 31, RowH = headH })
	new("Frame", { Bg = "Outline", Position = Offset(0, headH), Size = Dim2(1, 0, 0, 1) }, card)
	local empty = label(card, { Fg = "InactiveText", Text = options.Empty or "Nothing yet", TextSize = 12, X = 10, Y = headH + 3, RowH = rowH })

	-- every row is made now, so that adding an entry later makes no objects
	local rows = {}
	for index = 1, count do
		local frame = new("Frame", { Position = Offset(0, headH + 3 + (index - 1) * rowH), Size = Dim2(1, 0, 0, rowH), Visible = false }, card)
		local row = { Frame = frame }
		row.Bar = new("Frame", { BackgroundTransparency = 0, Position = Offset(1, 4), Size = Offset(2, rowH - 8), Radius = Metrics.SmallRadius }, frame)
		row.Clock = label(frame, { Fg = "InactiveText", TextSize = 11, X = 10, W = 52, RowH = rowH })
		row.Tag = new("TextLabel", {
			TextSize = 11, Weight = Enum.FontWeight.SemiBold, Position = Offset(64, capOffset(rowH, 11)), Size = Offset(48, rowH),
		}, frame)
		row.Text = label(frame, { TextSize = 12, X = 114, Right = 62, RowH = rowH, Truncate = Enum.TextTruncate.AtEnd })
		row.Detail = label(frame, { Fg = "InactiveText", TextSize = 11, X = width - 60, W = 50, RowH = rowH })
		row.Detail.TextXAlignment = Enum.TextXAlignment.Right
		rows[index] = row
	end

	local entries, dirty = {}, true
	local up = false -- whether the panel is on the screen
	local feed = { Holder = holder }

	function feed:Add(entry)
		table.insert(entries, {
			At = os.clock(), Clock = os.date("%H:%M:%S"),
			Tag = entry.Tag or "", Color = entry.Color, Text = entry.Text or "", Detail = entry.Detail or "",
		})
		if #entries > count then table.remove(entries, 1) end
		dirty = true
	end

	function feed:Clear()
		table.clear(entries)
		dirty = true
	end

	Jobs[function()
		local on = options.Shown == nil or options.Shown() == true
		if not on then
			if #entries > 0 then feed:Clear() end
			if up then
				up = false
				holder.Visible = false
			end
			return
		end

		while entries[1] and os.clock() - entries[1].At > lifetime do
			table.remove(entries, 1)
			dirty = true
		end

		-- nothing to read and no menu to drag it by: no empty box on the screen
		local shown = win.Visible or #entries > 0
		if shown ~= up then
			up = shown
			holder.Visible = shown
		end
		if not shown then return end

		if dirty then
			dirty = false
			for index, row in rows do
				local entry = entries[index]
				row.Frame.Visible = entry ~= nil
				if entry then
					local color = entry.Color or Current.Accent
					row.Bar.BackgroundColor3 = color
					row.Tag.TextColor3 = color
					setText(row.Tag, entry.Tag)
					setText(row.Clock, entry.Clock)
					setText(row.Text, entry.Text)
					setText(row.Detail, entry.Detail)
				end
			end
			empty.Visible = #entries == 0
			holder.Size = Offset(width, headH + 6 + math.max(#entries, 1) * rowH)
		end
	end] = true

	self.Feeds = self.Feeds or {}
	table.insert(self.Feeds, holder)
	self.PlaceNames[holder] = "Feed " .. (options.Title or "Log")
	self:_makeDraggable(card, holder, function() return win.Visible end)
	self:_placeOverlays()
	return feed
end

-- An empty square on the screen, outside the menu, for the caller to fill. Dragged while the menu is open, and its
-- place is kept like the window's. options: Name, Size, X, Y (where it starts, in pixels from the top left)
function Window:Panel(options)
	local win = self
	local holder = new("Frame", { Name = options.Name, Size = Offset(options.Size, options.Size), Visible = false, ZIndex = 0 }, self.Screen)

	self.Squares = self.Squares or {}
	table.insert(self.Squares, { Holder = holder, X = options.X, Y = options.Y })
	self.PlaceNames[holder] = "Panel " .. options.Name
	self:_makeDraggable(holder, holder, function() return win.Visible end)
	self:_placeOverlays()
	return holder
end

-- A frame over the whole screen and under everything of the menu's, for the caller to draw marks in. It takes no input.
function Window:Layer(name)
	return new("Frame", { Name = name, Size = Dim2(1, 0, 1, 0), ZIndex = 0, Visible = false }, self.Screen)
end

-- A small panel on the screen, outside the menu, showing how one thing stands right now: a heading, who it is about
-- (picture, name, the line under it and a tag) if anyone, and rows of label and value. It is up while it has something
-- to say, or while the menu is open so it can be dragged into place, and its place is kept like the window's.
--   card:Set({ UserId =, Name =, Sub =, Tag =, TagColor =, Rows = { { Label, Value, Color? } } })   card:Set(nil)
-- A row with no value is a heading.
-- options: Title, Icon, Width = 232, Rows = 8 (most shown), LabelWidth = 72, ValueWidth (values right aligned in that
--          width and the labels take the rest), Empty, Shown(), Top (share of the screen height it starts at, on the right)
function Window:Card(options)
	local win = self
	local width, count = options.Width or 232, options.Rows or 8
	local labelW, valueW = options.LabelWidth or 72, options.ValueWidth
	local headH, rowH, whoH = 26, 18, 44

	local holder = new("Frame", { Name = "Card", Size = Offset(width, headH), Visible = false }, self.Screen)
	local panel = new("Frame", {
		Bg = "Background", Size = Dim2(1, 0, 1, 0), Radius = Metrics.FloatRadius, Border = "Outline", ClipsDescendants = true,
	}, holder)
	makeIcon(panel, options.Icon or "target", 14, "Accent", "Background", { Position = Offset(9, 6) })
	label(panel, { Text = options.Title or "Info", TextSize = 12, Weight = Enum.FontWeight.SemiBold, X = 31, RowH = headH })
	new("Frame", { Bg = "Outline", Position = Offset(0, headH), Size = Dim2(1, 0, 0, 1) }, panel)
	local empty = label(panel, { Fg = "InactiveText", Text = options.Empty or "Nothing yet", TextSize = 12, X = 10, Y = headH + 4, RowH = rowH })

	-- everything is made now, so that showing something new makes no objects
	local who = new("Frame", { Position = Offset(0, headH + 1), Size = Dim2(1, 0, 0, whoH), Visible = false }, panel)
	local picture = new("ImageLabel", { Bg = "Element", Position = Offset(10, 7), Size = Offset(30, 30), Radius = FULL }, who)
	local name = label(who, { Text = "", TextSize = 13, Weight = Enum.FontWeight.SemiBold, X = 48, Y = 6, Right = 10, RowH = 16, Truncate = Enum.TextTruncate.AtEnd })
	local sub = label(who, { Fg = "InactiveText", Text = "", TextSize = 11, X = 48, Y = 22, Right = 72, RowH = 14, Truncate = Enum.TextTruncate.AtEnd })
	local tag = new("TextLabel", {
		Text = "", TextSize = 11, Weight = Enum.FontWeight.SemiBold, Position = Offset(width - 78, 22 + capOffset(14, 11)),
		Size = Offset(68, 14), TextXAlignment = Enum.TextXAlignment.Right,
	}, who)

	local rows = {}
	for index = 1, count do
		local frame = new("Frame", { Size = Dim2(1, 0, 0, rowH), Visible = false }, panel)
		local row = { Frame = frame, Shown = false }
		row.Label = label(frame, {
			Fg = function() return if row.Heading then Current.Accent elseif valueW then Current.Text else Current.InactiveText end, Text = "", TextSize = 12, X = 10, RowH = rowH,
			W = not valueW and labelW or nil, Right = valueW and valueW + 14 or nil, Truncate = Enum.TextTruncate.AtEnd,
		})
		row.Value = new("TextLabel", {
			Fg = function() return row.Color or Current.Text end, Text = "", TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd,
			Position = valueW and Offset(width - valueW - 10, capOffset(rowH, 12)) or Offset(14 + labelW, capOffset(rowH, 12)),
			Size = valueW and Offset(valueW, rowH) or Offset(width - labelW - 24, rowH),
			TextXAlignment = valueW and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left,
		}, frame)
		rows[index] = row
	end

	local data, dirty = nil, true
	local up, faceOf = false, nil -- whether the card is on the screen, and whose picture it has
	bind(tag, "TextColor3", function() return data and data.TagColor or Current.Accent end)
	local card = { Holder = holder }

	function card:Set(value)
		data = value
		dirty = true
	end

	Jobs[function()
		local on = options.Shown == nil or options.Shown() == true
		local shown = on and (win.Visible or data ~= nil)
		if shown ~= up then
			up = shown
			holder.Visible = shown
		end
		if not shown then return end

		-- some cards are set ten times a second with the same rows, so only what differs is written
		if dirty then
			dirty = false
			local y = headH + 1
			local person = data ~= nil and data.Name ~= nil
			who.Visible = person
			if person then
				setText(name, data.Name)
				setText(sub, data.Sub or "")
				setText(tag, data.Tag or "")
				picture.Visible = data.UserId ~= nil
				if data.UserId and data.UserId ~= faceOf then
					faceOf = data.UserId
					picture.Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48"):format(data.UserId)
				end
				name.Position = Offset(data.UserId and 48 or 10, name.Position.Y.Offset)
				sub.Position = Offset(data.UserId and 48 or 10, sub.Position.Y.Offset)
				y += whoH
			end
			y += 4
			local listed = data and data.Rows or {}
			for index, row in rows do
				local entry = listed[index]
				if row.Shown ~= (entry ~= nil) then
					row.Shown = entry ~= nil
					row.Frame.Visible = row.Shown
				end
				if entry then
					-- room above a heading that follows other rows
					if entry[2] == nil and index > 1 then y += 7 end
					if row.Y ~= y then
						row.Y = y
						row.Frame.Position = Offset(0, y)
					end
					setText(row.Label, entry[1])
					setText(row.Value, entry[2] or "")
					row.Heading, row.Color = entry[2] == nil, entry[3]
					refresh(row.Label, false)
					refresh(row.Value, false)
					y += rowH
				end
			end
			empty.Visible = data == nil
			if data == nil then y += rowH end
			holder.Size = Offset(width, y + 5)
			refresh(tag, false)
		end
	end] = true

	self.Cards = self.Cards or {}
	table.insert(self.Cards, { Holder = holder, Top = options.Top or 0.3, Width = width })
	self.PlaceNames[holder] = "Card " .. (options.Title or "Info")
	self:_makeDraggable(panel, holder, function() return win.Visible end)
	self:_placeOverlays()
	return card
end

-- Everything anchored to the screen is placed at whole pixels, the main defence against blurry text.
function Window:_placeOverlays()
	local size = self.Screen.AbsoluteSize
	if size.X <= 0 then return end
	-- what was put somewhere before goes back there, the rest to its own spot
	for target, name in self.PlaceNames do
		local at = self.Places[name]
		if at then
			self.Moved[target] = true
			target.Position = self:_clamped(target, at[1], at[2])
		end
	end
	if not self.Moved[self.Holder] then self.Holder.Position = Offset(floor(size.X / 2), floor(size.Y / 2)) end
	if self.Watermark and not self.Moved[self.Watermark] then
		self.Watermark.Position = Offset(floor((size.X - self.Watermark.Size.X.Offset) / 2), size.Y - 44)
	end
	if self.Hotkeys and not self.Moved[self.Hotkeys] then self.Hotkeys.Position = Offset(14, floor((size.Y - 300) / 2)) end
	for _, feed in self.Feeds or {} do
		if not self.Moved[feed] then feed.Position = Offset(14, math.max(70, floor(size.Y * 0.12))) end
	end
	for _, card in self.Cards or {} do
		if not self.Moved[card.Holder] then card.Holder.Position = Offset(size.X - card.Width - 14, math.max(70, floor(size.Y * card.Top))) end
	end
	for _, square in self.Squares or {} do
		if not self.Moved[square.Holder] then square.Holder.Position = Offset(square.X, square.Y) end
	end
	if self.NotifyStack and #self.NotifyStack > 0 then self:_stackNotifications() end
end

local LastWindow

function Window:Destroy()
	DragDepth = 0
	for _, plugin in self.Plugins or {} do
		if plugin.Loaded then
			plugin.Loaded = false
			runCleanup(plugin)
		end
	end
	for _, connection in self.Connections do connection:Disconnect() end
	table.clear(Jobs)
	table.clear(JobBuffer)
	table.clear(HoverSet)
	for _, entry in Active do entry.Dead = true end
	table.clear(Active)
	table.clear(Tracks)
	if FrameConnection then
		FrameConnection:Disconnect()
		FrameConnection = nil
	end
	if Focus == self then Focus = nil end
	if ScreenRef == self.Screen then ScreenRef = nil end
	self.Screen:Destroy()
	-- held on to, the closed window would stay in memory until the next one is made
	if LastWindow == self then LastWindow = nil end
	local globalEnv = typeof(getgenv) == "function" and getgenv() or nil
	if globalEnv and globalEnv.__BlossomWindow == self then globalEnv.__BlossomWindow = nil end
end

local Blossom = { Themes = Themes, ThemeOrder = ThemeOrder, Metrics = Metrics, Fonts = Fonts }

-- Diagnostics: how big the library's own bookkeeping is and what its frame loop costs. Numbers that
-- keep climbing while nothing is being added to the UI point at a leak.
local function countKeys(map)
	local n = 0
	for _ in map do n += 1 end
	return n
end

function Blossom.Stats(win)
	StatsWanted = true
	local stats = {
		Animations = #Active, Jobs = countKeys(Jobs), Tracked = countKeys(Tracks), Bound = countKeys(Bound),
		Dynamic = countKeys(Dynamic), Cased = countKeys(Cased), Hovered = countKeys(HoverSet),
		LoopMs = LoopFrames > 0 and LoopTime / LoopFrames * 1000 or 0,
	}
	LoopTime, LoopFrames = 0, 0
	-- Fps and Blossom's own ms per frame: idle, left button held outside any Blossom drag, dragging.
	for name, bucket in FrameSplit do
		if bucket[3] > 0 then
			stats[name .. "Fps"] = math.floor(bucket[3] / bucket[1] + 0.5)
			stats[name .. "BlossomMs"] = bucket[2] / bucket[3] * 1000
		end
		bucket[1], bucket[2], bucket[3] = 0, 0, 0
	end
	if win then
		stats.ResizeJobs, stats.Index, stats.Dependents = #win.ResizeJobs, #win.Index, #win.Dependents
		stats.Connections = #win.Connections
		local all = win.Screen and win.Screen:GetDescendants() or {}
		stats.Instances, stats.CanvasGroups = #all, 0
		for _, inst in all do
			if inst.ClassName == "CanvasGroup" then stats.CanvasGroups += 1 end
		end
	end
	return stats
end

-- Prints Blossom.Stats every few seconds: Blossom.Profile(Window) to start, Blossom.Profile() to stop.
local ProfileThread
function Blossom.Profile(win, every)
	if ProfileThread then task.cancel(ProfileThread); ProfileThread = nil end
	if not win then return end
	ProfileThread = task.spawn(function()
		while true do
			task.wait(every or 5)
			local stats, parts = Blossom.Stats(win), {}
			for key, value in stats do
				local text = (key == "LoopMs" or string.find(key, "BlossomMs", 1, true)) and ("%.3f"):format(value) or tostring(value)
				table.insert(parts, ("%s=%s"):format(key, text))
			end
			table.sort(parts)
			print("[Blossom] " .. table.concat(parts, " "))
		end
	end)
end

-- True while any Blossom drag is running: the window, a section, a slider, the colour picker.
-- Scripts that act while the left mouse button is held can skip their work then.
function Blossom.IsDragging()
	return DragDepth > 0
end

function Blossom.new(options)
	options = options or {}
	DataFolder = options.Folder or "Blossom"
	ConfigFolder = options.ConfigFolder or DataFolder
	LayoutStore.Path, FavouritesStore.Path = dataPath("layout.json"), dataPath("favourites.json")
	PluginStore.Path, PLUGIN_FOLDER = dataPath("plugins.json"), dataPath("Plugins")
	local globalEnv = typeof(getgenv) == "function" and getgenv() or nil
	local previous = LastWindow or (globalEnv and globalEnv.__BlossomWindow)
	if previous then pcall(previous.Destroy, previous) end
	if options.Theme and Themes[options.Theme] then
		for key, value in Themes[options.Theme] do Current[key] = value end
	end
	if options.Font then FontFamily = Fonts[options.Font] or options.Font end
	preloadFont(FontFamily)
	local minSize = options.MinSize or Vec2(Metrics.MinWindowW, Metrics.MinWindowH)
	minSize = Vec2(minSize.X - minSize.X % 2, minSize.Y - minSize.Y % 2)
	local startSize = options.Size or Vec2(Metrics.WindowW, Metrics.WindowH)
	local startW, startH = evenClamp(startSize.X, minSize.X, math.huge), evenClamp(startSize.Y, minSize.Y, math.huge)
	local win = setmetatable({
		Width = startW, Height = startH, MinSize = minSize, ColumnW = (startW - Metrics.ContentX - Metrics.Pad * 3) / 2,
		ResizeJobs = {}, ResizeHandles = {},
		Version = options.Version,
		Supports = options.Supports,
		Title = options.Title or "Blossom", Logo = options.Logo, TintLogo = options.TintLogo == true, Tabs = {}, Sections = {}, Columns = {}, Index = {}, Binds = {}, Colors = {}, Flags = {},
		ThemeRows = {}, HotkeyEntries = {}, HotkeyOrder = {}, NotifyStack = {}, Connections = {}, Jobs = {}, Moved = {}, PendingThemeKeys = {}, FlagOwners = {},
		ThemeClock = 0, SidebarY = Metrics.FirstCategory, SidebarHasTabs = false, SidebarAfterCategory = false,
		Visible = true, ThemeName = options.Theme or "Blossom", MenuKey = options.MenuKey or Enum.KeyCode.RightShift,
		LastPopupTime = 0, DropdownClosedAt = 0, Dependents = {}, DialogQueue = {},
		Places = LayoutStore.read(), PlaceNames = {},
	}, Window)
	win.FavouritesOn = options.Favourites ~= false
	win.Favourites, win.FavMirrors, win.FavGroups, win.FavQueue, win.MenuOwners = win.FavouritesOn and FavouritesStore.read() or {}, {}, {}, {}, {}
	-- Plugins = false turns them off; a table adds plugins written in the menu script itself.
	win.PluginsOn = options.Plugins ~= false
	win.PluginSources = type(options.Plugins) == "table" and options.Plugins or {}
	win.PluginFolderOn = win.PluginsOn
	win.Plugins, win.PluginByName, win.PluginsOff, win.UnclaimedValues = {}, {}, PluginStore.read(), {}
	ensureLoop()
	LastWindow, Focus = win, win
	if globalEnv then globalEnv.__BlossomWindow = win end

	local screen = new("ScreenGui", { Name = "Blossom", ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 100 })
	guiParent(screen)
	win.Screen = screen
	ScreenRef = screen

	-- the size it was left at, as far as this screen has room for it
	local left = win.Places.Window
	if left and type(left[3]) == "number" and type(left[4]) == "number" then
		local room = screen.AbsoluteSize
		win.Width = evenClamp(math.min(left[3], room.X > 0 and room.X - 8 or left[3]), minSize.X, math.huge)
		win.Height = evenClamp(math.min(left[4], room.Y > 0 and room.Y - 8 or left[4]), minSize.Y, math.huge)
		win.ColumnW = (win.Width - Metrics.ContentX - Metrics.Pad * 3) / 2
		startW, startH = win.Width, win.Height
	end

	local holder = new("Frame", {
		Name = "Window", AnchorPoint = Vec2(0.5, 0.5), Size = Offset(win.Width, win.Height), ZIndex = 10,
	}, screen)
	win.Holder = holder
	win.PlaceNames[holder] = "Window"
	local root = new("Frame", { Bg = "Background", Active = true, Size = Dim2(1, 0, 1, 0), Radius = Metrics.WindowRadius, Border = "Outline" }, holder)
	addShadow(root, "Large")
	win.Root = root
	win.Fader = newGroupFader(holder, root, 24)
	-- A Modal button frees the cursor from first-person camera lock while the menu is open.
	-- UnlockMouse = false leaves the cursor as the game has it (locked in first person).
	win.UnlockMouse = options.UnlockMouse ~= false
	Instant = options.Instant ~= false
	win.ModalButton = new("TextButton", { Modal = win.UnlockMouse, Size = Offset(1, 1) }, holder)

	local sidebar = new("Frame", { Size = Dim2(0, Metrics.SidebarW, 1, 0) }, root)
	win.Sidebar = sidebar
	win.LogoSpots = {}
	table.insert(win.LogoSpots, { Parent = sidebar, Size = 20, Position = Offset(Metrics.Pad * 2, 15), Icon = makeLogo(win, sidebar, 20, Offset(Metrics.Pad * 2, 15)) })
	label(sidebar, { Text = win.Title, TextSize = 16, Weight = Enum.FontWeight.Bold, X = 51, Y = 11, RowH = 28, W = 85 })
	win.Indicator = new("Frame", { Bg = "Inline", Size = Offset(Metrics.TabW - 2, Metrics.TabH - 2), Radius = Metrics.PillRadius, Border = "Outline", Visible = false }, sidebar)
	local searchButton = new("TextButton", {
		Position = Dim2(0, Metrics.Pad + 1, 1, -(Metrics.Pad + Metrics.SearchH) + 1), Size = Offset(Metrics.TabW - 2, Metrics.SearchH - 2), Radius = Metrics.PillRadius, Border = "Outline", BackgroundTransparency = 0,
	}, sidebar)
	interactive(searchButton, "Inline")
	win.SearchButton = searchButton
	makeIcon(searchButton, "search", 14, "InactiveText", "Inline", { Position = Offset(6, 6) })
	win.SearchLabel = label(searchButton, { Fg = "InactiveText", Text = "Search...", X = 30, RowH = Metrics.SearchH - 2, Right = 6 })
	searchButton.MouseButton1Click:Connect(function() win:OpenSearch() end)

	new("Frame", { Bg = "Outline", Position = Offset(Metrics.SidebarW, 0), Size = Dim2(0, 1, 1, 0) }, root)
	local content = new("Frame", { Bg = "Tab", Position = Offset(Metrics.ContentX, 0), Size = Dim2(1, -Metrics.ContentX, 1, 0), Radius = Metrics.WindowRadius }, root)
	new("Frame", { Name = "CornerPatch", Bg = "Tab", Size = Dim2(0, 12, 1, 0) }, content)
	win.Pages = new("Frame", {
		Name = "Pages", Position = Offset(0, Metrics.Pad), Size = Dim2(1, 0, 1, -Metrics.Pad * 2), ClipsDescendants = true,
	}, content)
	win.Veil = new("Frame", { Bg = "Tab", BackgroundTransparency = 1, Size = Dim2(1, 0, 1, 0), ZIndex = 5 }, win.Pages)

	-- Where the tabs that aren't open wait. Roblox repositions every descendant of the window when it moves and walks
	-- them all when it is shown, and with every tab inside that was thousands of objects a frame while dragging. The
	-- park never moves or shows, and is the size of the page area so that parked pages measure the same.
	win.Park = new("Frame", {
		Name = "Park", Visible = false, Size = Offset(startW - Metrics.ContentX, startH - Metrics.Pad * 2),
	}, screen)

	win.DragLayer = new("Frame", { Name = "Drag", Size = Dim2(1, 0, 1, 0), ZIndex = 30 }, screen)
	-- Settings panels sit under popups and dropdown lists, which can open from inside them.
	win.Panels = new("Frame", { Name = "Panels", Size = Dim2(1, 0, 1, 0), ZIndex = 38 }, screen)
	win.Popups = new("Frame", { Name = "Popups", Size = Dim2(1, 0, 1, 0), ZIndex = 40 }, screen)
	win.Dropdowns = new("Frame", { Name = "Dropdowns", Size = Dim2(1, 0, 1, 0), ZIndex = 45 }, screen)
	win.Notifications = new("Frame", { Name = "Notifications", Size = Dim2(1, 0, 1, 0), ZIndex = 50 }, screen)

	win:_buildWatermark(options)
	win:_buildHotkeys()
	win:_buildKeybindMenu()
	win:_buildElementMenu()
	win:_buildPicker()
	win:_buildSearch()
	table.insert(win.ResizeJobs, function()
		if win.ActiveDialog and win.ActiveDialog.Place then win.ActiveDialog.Place() end
	end)
	if options.Resizable ~= false then win:_buildResize() end
	win:_placeOverlays()
	win.WatermarkLayout()
	table.insert(win.Connections, screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() win:_placeOverlays() end))

	win:_makeDraggable(root, holder, function(point) return not win:_overControl(point) end)

	table.insert(win.Connections, UserInputService.InputBegan:Connect(function(input, processed)
		if isClick(input) then
			local point = mousePos()
			local dropdown = win.OpenDropdown
			local overDropdown = dropdown and inside(dropdown.Panel, point)
			if dropdown and not overDropdown then
				if inside(dropdown.Input, point) then
					win.DropdownClosedBy, win.DropdownClosedAt = dropdown.Input, os.clock()
				end
				dropdown:Toggle(false)
			end
			local overPopup = win.ActivePopup and inside(win.ActivePopup.Frame, point, 6)
			if win.ActivePopup and not overDropdown and not overPopup then
				win:ClosePopup()
			end
			local panel = win.ShownPanel
			if panel and not overDropdown and not overPopup and not inside(panel.Frame, point, 6) and not inside(panel.Cog, point, 3) then
				win:CloseSettings()
			end
			win:_hideTip()
		end
		-- An open dialog takes Enter (its main button) and Escape (cancel) before anything else.
		local dialog = win.ActiveDialog
		if dialog and win.Visible and input.UserInputType == Enum.UserInputType.Keyboard then
			if input.KeyCode == Enum.KeyCode.Escape then
				dialog.Dismiss()
				return
			elseif (input.KeyCode == Enum.KeyCode.Return or input.KeyCode == Enum.KeyCode.KeypadEnter)
				and not processed and not UserInputService:GetFocusedTextBox()
			then
				dialog.Accept()
				return
			end
		end
		local search = win.Search
		if search.Open and input.UserInputType == Enum.UserInputType.Keyboard then
			if input.KeyCode == Enum.KeyCode.Down or input.KeyCode == Enum.KeyCode.Up then
				search.Select(search.Selected + (input.KeyCode == Enum.KeyCode.Down and 1 or -1), true)
				return
			elseif input.KeyCode == Enum.KeyCode.Escape then
				win:CloseSearch()
				return
			elseif input.KeyCode == Enum.KeyCode.Return and not search.Box:IsFocused() then
				search.Choose()
				return
			end
		end
		if input.KeyCode == Enum.KeyCode.F and win.Visible and not search.Open
			and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
			win:OpenSearch()
			return
		end
		local listening = win.Listening
		if listening then
			local isKey = input.UserInputType == Enum.UserInputType.Keyboard
			local isMouse = input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3
			if isKey or isMouse then
				win.Listening = nil
				listening.Listening = false
				local Key = nil
				if not (isKey and input.KeyCode == Enum.KeyCode.Escape) then
					Key = isKey and input.KeyCode or input.UserInputType
				end
				win:_Bind(listening, Key)
			elseif isClick(input) then
				win.Listening = nil
				listening.Listening = false
				listening.Refresh()
			end
			return
		end
		if input.KeyCode == Enum.KeyCode.Escape and win.OpenDropdown then
			win.OpenDropdown:Toggle(false)
			return
		end
		if input.KeyCode == Enum.KeyCode.Escape and win.ShownPanel then
			win:CloseSettings()
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseButton2 and win:_elementMenuAt(mousePos()) then return end
		if processed then return end
		if input.KeyCode == win.MenuKey then win:Toggle() end
		for _, object in win.Binds do
			if object.Key and not object.Owner.Locked and (object.Key == input.KeyCode or object.Key == input.UserInputType) then
				fire(object.OnPress)
			end
		end
	end))

	table.insert(win.Connections, UserInputService.InputEnded:Connect(function(input)
		for _, object in win.Binds do
			if object.Key and (object.Key == input.KeyCode or object.Key == input.UserInputType) then
				fire(object.OnRelease)
			end
		end
	end))

	table.insert(win.Connections, UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseWheel or not win.Visible or win.Search.Open or not win.CurrentTab then return end
		local point = mousePos()
		local dropdown = win.OpenDropdown
		if dropdown then
			if inside(dropdown.Panel, point) then return end
			dropdown:Toggle(false)
		end
		for _, target in win.WheelTargets or {} do
			if target(point, input.Position.Z) then return end
		end
		local panel, popup = win.ShownPanel, win.ActivePopup
		if win.ActiveDialog or (panel and inside(panel.Frame, point)) or (popup and inside(popup.Frame, point)) then return end
		for _, column in win.CurrentTab.Columns do
			if inside(column.Scroll, point) then
				column:ScrollTo(column.Target - input.Position.Z * 60)
			end
		end
	end))

	local clock, colorClock = 0, 0
	local function perFrame(dt)
		clock += dt
		colorClock += dt
		win:_flushThemeColors(dt)
		-- the bar they stay above can move (an item equipped makes it taller)
		if win.NotifyLimit and #win.NotifyStack > 0 and win:_notifyBottom() ~= win.NotifyBottom then
			win:_stackNotifications()
		end
		-- With the menu closed nothing of it is seen, so the passes over its elements wait for it to open again
		local shown = win.Visible
		if win.OpenDropdown then win.OpenDropdown.Follow() end
		if shown and win.CurrentTab then
			for _, column in win.CurrentTab.Columns do
				local y = column.Scroll.CanvasPosition.Y
				local showTop, showBottom = y > 1, y < column.ContentH - column.Scroll.AbsoluteSize.Y - 1
				if showTop ~= column.ShowTop then
					column.ShowTop = showTop
					animate(column.FadeTop, "BackgroundTransparency", showTop and 0 or 1, "Fast")
				end
				if showBottom ~= column.ShowBottom then
					column.ShowBottom = showBottom
					animate(column.FadeBottom, "BackgroundTransparency", showBottom and 0 or 1, "Fast")
				end
			end
		end
		if win.Search.Dirty then
			win.Search.Dirty = false
			win.Search.Sync()
		end
		local panel = win.ShownPanel
		if panel then
			-- A moment's grace on opening: search opens a panel while its column is still scrolling to it.
			if os.clock() - panel.OpenedAt > 0.6 and not panel.InView() then
				win:CloseSettings()
			else
				panel.Follow()
			end
		end
		-- Every element whose condition changed is shown or hidden first, then each section is laid
		-- out once. One at a time, a row whose cells all hide together would stretch the last cell
		-- across the row for a moment, as if its neighbours were gone while they're still fading.
		local sections
		if shown then
			for _, entry in win.Dependents do
				if entry:Evaluate() ~= entry.Item.Visible then
					entry:Update(true)
					sections = sections or {}
					sections[entry.Item.Section] = true
				end
			end
		end
		if sections then
			for section in sections do section:Layout(true) end
		end
		if win.Lockers then
			for _, entry in win.Lockers do
				local locked = entry:Evaluate()
				if locked ~= entry.Item.LockCond then
					entry.Item.LockCond = locked
					applyLock(win, entry.Item)
				end
			end
		end
		if colorClock >= 1 / 30 then
			colorClock = 0
			for _, color in win.Colors do
				if color.MirrorOf then continue end -- a copy in Favourites follows its element
				if color.Animation == "Rainbow" then
					local _, s, v = color.Value:ToHSV()
					color:Set(Color3.fromHSV((clock * 0.25) % 1, math.max(s, 0.5), math.max(v, 0.6)))
				elseif color.Animation == "Pulse" then
					local h, s = color.Value:ToHSV()
					color:Set(Color3.fromHSV(h, s, 0.65 + math.sin(clock * 4) * 0.35))
				end
			end
		end
	end
	Jobs[perFrame] = true
	table.insert(win.Jobs, perFrame)

	-- Elements are added after this returns; the passes measure them once the font is in.
	win:_remeasureSoon()
	holder.Visible, win.Visible = false, false
	win.Watermark.Visible, win.Hotkeys.Visible = false, false
	if win.PluginsOn then win:_scanPlugins() end
	-- Plugins run once the menu script has built its own tabs, so their category comes last.
	task.defer(function()
		if win.Screen.Parent == nil or not win.PluginsOn then return end
		for _, plugin in win.Plugins do
			if not win.PluginsOff[plugin.Name] then win:LoadPlugin(plugin.Name) end
		end
	end)
	task.defer(function()
		if win.Screen.Parent == nil then return end
		win:SetVisible(true)
		newFader(win.Watermark):Show()
		newFader(win.Hotkeys):Show()
	end)

	return win
end

return Blossom
end function __DIST.d()
local Support = __DIST.load('b')

if Support.Files and not isfolder("Stratos") then
	makefolder("Stratos")
end

local Icons = {}

-- an executor that cannot load pictures of our own does without them
if Support.Assets then
	for name, bytes in {["TracerFlame"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\3\0\0\0004\152\1284\0\0\1 PLTEx\0\0\174\17\0\145\6\0\198\24\0\130\0\0\248\162\17\248s\0\231C\0\248\208B\244d\0\248\131\3\216#\0\248\147\10\2242\0\240V\0\210 \0\248\232\167\160\8\0\248\196\34\235P\0\248\178\24\2248\0\224(\0\248\246\205\248\184 \248\227\139\248\216e\248\224t\248\2085\248p\0\248\240\179\168\16\0\175\18\0\184\24\0\160\8\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0f\31[4\0\0\0`tRNS\0L'k\17\255\238\175\255\217\255\136\255\153\204w\2552\255\187\255\170\145\255\255\255\255\255\255\221\255*\17f\17\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0i\216\249\229\0\0\13\252IDATx\218\173\156\231z\2356\12\134\173mY\203\178F\188\146\156\244\254/\178\152$%[\164rZ\255\236S\189\1\193\5|\0\207\225\0\1914\142\146\170\153\138\161m\2192?\193\175\134_^\22yv<\31\179\188H\250\190\143\248\23\199\233\225\245\7\128\174j\10$\148\159J\200\203\225\13\160\223\0\176\9\1970X\19NK\192\183\23\208G\9\19\138\161\204\133p*[\3\128\15{\5\188\249\30\156\208\211 \16\1&\16\162>\229\251\1\232F$\204M\3& \1\17y\233\0\162\200\11\16BW\129+\219\18\28I\132\223\0\0141\18\18\154\12  \2LP@\151D\222IP70a*`2\217\17\10\168\18!\244\219\0\26D\132\227\160\245\128\4\240\163\0\26!\244q\1885\2\26\0049:\169\148\0S)\128i\238\136\208\199\219\6\160\00911dU# c\192\0&\16\193\251\189!\240\170&\1928\18\160-d\16!@\138\0084a\198\229\128\128\11\1\202\150L\0\128\247{!Dl\2\0022\6\192\154&/\132\1D\232\29\192\229I\0\216\151E\3\128>>\236\0X\11\234\236r\92\0\130\6\28t\0083.Gp\193\243\14\128\17\247%zq\207\8b\217\2160\0118\130\227\227q>^\209\4\2\4\135\176\244!\204\193\253v;\31/h\194P\204\232\196\16\128w\20-E\0\92\143\143\243\249|\127\162\9-;!h@\175\6\128\11`\4\183\175\175\243\3M\1441\196\129\0250S\128;\26\0\143\243\199\199\215\237\254\28i)\132\188\200\171(\225e\216\162\11\192\128\143\143\0154\129\1980\7\1\238F\176\128\175\27\0jt\2LC\234\255\222N\1n\4p\193\7\254nwt\2\1B\155\153\214\192<\209\193\12.\184\159\23\1289\8\232#\185\29\200\0\246!:A\0U\16\128\223\203\34\194\173\252||) \2515\224\132\128\155\5\156\246\0z\5\180\12\16\31~\220x\26\167\29\128\196\2\234l\9\248\220\5p-\200d\25\208,\236\3\188\248\192\206\130\25\130\159 \128INd\216\204_\235i\140\21140\134N\22\18\174\131\227\1317\3\236&\1\244^B\172W<_\10x$\195y\130\187\233\169+\209O\224y\128\11^.\0058\147\239\15 \192v\188\214r\162\240\245\184\197\16\19\212\11h\2\157I7\4\240\137\34\132\13_\170\27yC\227R\192{\225\6\128\139\0\2w\180.\5\157\202:\187\194\205\4\7+\172$\0\208\21\237\189\164e)\216\197\128\203\241|\188\211R,\233\138\238\152\176=\6\140\16\18>\214\240T\163\235\253x'\0\222-\240\19O\166\1583!\146\131\177E\19\16p\228\205PLDH\18/\192\18\248z\5\192\147\0\224\132\162i\154\153L\216\4(!\161\219\5\239\6\0\192T\224\137\130N\128_\24 \132nF/\16\224\162\128\137\8^\128\156\2054\136iP\192S\1\211\212P\172\179\15\208\20\12\184^.\4\128H\169@G&\158P%u\188\128N \192\232\2B\193Rj'\194\5\140\4\24\216\132\189\128N\1350^\17pR\2\7K^\0\143\193\5d\12h\135\1\1\222x\241\13\224z\189f5\2\152\192\128\195o\0008\2\1\180\4\240\132\236\11\192 +q\5H\246\1~\222\2\208\7\254\211\221\157\133!_\2\232\251\169\10Z\208k\226\209\230\188\157!L\171O2\141S\179\0310)\224x\165Y,\249\251@\208\157\242V\192\1498Q\156t\166\243\132F \223\239\6\20\24-\227\153h\0\19\156'\201\30\0\254?\4\200\0040\214\28\177\139\1\222[ZOf\3\184?\254\7@\182\31\144n\0h\18~\5\192\173\192\0\25\1\166n3\3\250\29\128\14\143\196Sv\5\0\159\136\237@\147 \233\163?\226\215X\139r\1503y\224\19W\17\140\128\0\190\252y\25)\213\4\144) \3\2\235\144\182\162\9\184?5\241\148E\164\6x\14D\155\250J\136q5\153+8\144\254~\226K\189p#i\242\205q\214\213\230\206s%\223{F`\142\162\0093\6\140\14F\147\189\235\159\247k\24\177\220i\146\252\195\247*@\216\216\194s\28\9\128s6\10\178\178\218(\24\246\239o\198h\154\242``\128\34\12\132'\6\224~\191\0050\218\1\198\5(\3-\0\26^\209\247\169o\13\144\1(D!\160^\0~\216\1~\0\238\161\150\149,\4\156^-H\183\8\146\181U~@\191mB\170\10N\209\130\162\184\0068\17b\236\1412\187y2z\224\1529B\148\206C\191IHUz\24X\145<\185Nlt%\139\9\241V\164-\17*\11\146\14@\2263\138\175\224\247\214\4\20fA;\153\92\128\174\3\13n$\224\127\191\156U\217\197\131HDU\3\224k\181\0161iC\21\4\23t$\203\150\6\12860\128B\3\140\13\212\132W\2\186@\132@\6\144\9\178\157\225W\34\4\148\24Z\16\239Nv\30\129\11 7\208\129\130\242*\252>YM2\132\151\11\201nd\250\192\2 \1868\145F+I\199\187\131)\149e<\176(\156\179\174k\00051\248l\2135\245\30\192b*\14197\130$\206g]K\1689\217\219\225u\25Y\0\250\204\5dN\148d\174\135\151\141`\206\18\250\222\1\140L\2009\206\155\196\132\13\128\26\208\186\128Q\0e\235\92\145\27\128\210gAi-X\205\163\250`X\2j\215\7\160\233\1\192\92\242k'\246t\156\177\34\253\6@\19)\211\128\223\255\172\151\162\156\135D\248T\192I\0\181\172\4\190$5Jy\183\155'&\240/\151\1963\147udV\210\214^\208\237l\190\2079V\150\165\140\235\211\8\204\253\235\161\196K\209\18r\7\192\155\9}#;\250\221\129B\187\9\0084\19\92\162\176\0\220\138\192,U\30\222<\210*\145/\212\128Z\1\180\178JU\1847NeV/tO\243\193h\1-\254\215\214\163\14K\145\197\8\154T\232\145\237\204\2437\232\161\182u\177H\1289\139\162I\231\178\0(W((\233\219\212vSG\254\224\8\9\191\191\10\0s\5M\157\163\216\167\230%N\136\5\223_\12`\162:\24\173\130-\21\169\183&\136 \8Y\183\21\231q\141p\198\148\250\227|G\194Y\1\26\202X6\229m-\19%/\0R`\154Y\5\144\16\160\219\0`!n\174<\18\191\138H\175>P\17i&\9g;\210U\229\194\8\1380\9\8\184\18\0\3\4\186\223\3\1812-\14\2404\26\192PT*c\249\1\34\238\151.\128\132\180\169\194Zb\231\2076b\149\198\169r[\215k@G\135y\0 +Y\1O\7\0[-\148\180.\0018\132\231\157\1384(\10s\168\216\7\1\179\3\128\173p7\154.\3\226\157\0Y\7O\208T\169BR\226Q\22H\187\23C 1\18R\174;)\170\232\132\166\10\165\156\6`\18\158+I\2117\30\195T%Q\180C\27\239\164\220\201#\184\163\172|cY\185z\127\29x\1GT\215\191x\12\92*\243\215\137\254+\224\192I\231lei\1\220\127\0030i\171\241\129\2\154$T6^\236&\209\181a\22\0040\160\8\23\4p\165\169\18M\153\215\129\150\7\166*l\130\164\174,>\2125/\229\179;\143\129\194\175&\191\164\4\26u_\167\161\225H=\14\148<y\20\1485\176\186\127;\159\31\166J\19\2\152\220m\210c\21\203\3`\2\222\13E\21\212\144\172\8\210p\169\136.W\217O\249\192\27\178\15\214\142q9\204R\241C\0\212Y\30\0236\129\243\182`\245\26\131\29\1749R\128\177\222\210\251\0\147\156\204(\7>\176H\194\149\162]\21|\206\191\248X\226\10\199\237F\197\231r;D[\153@\0\186]\24\240\184=\142\166h\137\167R\154\166\1611\200\193\198\21\14\2P\245z\166\1319\246V\204\0240s\2G\170.\152\240\2\240\31M8\143\211&@\242o\159&\137J\136\11\0U\20\165a*\216\25\11\188\247\3\5\238\234\3\216Q\168)R\152Q\237\0\152\184]g\225\130u\34*Q\12\147Lc\26\251\228\168\200\149\227H\221\167\2399\206\17@\26ok9\145\1826Q\233\150\1394\92\225\24\180\151$}/\229\164\169lf\184\31\233z\146\165|\21i}(l\133\231\149\192\181\17s\170rs\22']\163*\235N\149\235\5\192Zd\239|Ow\131\13\247m\182EKh=\136T$}\231\251\193\166}\156l\205\174\166\188\2\172\191\31\134\161u\219\137$\215r\244\200\21@\227l\190\19\176\187\173\213 E$Qm\137\210\139a9\17\154*H\197\151\254\188\228\157\34\137N\149Qoh\1\176\203-\224\155\211\165\142j\206\220\226W\230\14@K\206\189\234\145o\0\29E\1623\9A\212#\2009\147\2\140\138&\223\175\1\137\0\26\2331|\7\136}\0\215\130w\128yi\193\203\16\184\230\238\0\196\5o\1\166\180\233N\163\164\140\212\220G]\142\234C\211\25\23y\143\1\202Zy\22\29@\189\4D\190cDR>\14\144\12 \27\23\0O\217_r\13)\2523\0\2198\174\153\219\29\216\135\2061\141\176\6c\192\11 \208?\0179\0t\225\197\12\193\168\218\251\186H\228b\30_\0i8DsR.\172\22\215N\139e\31\0\28LG\216\192\210\254u\9\232\227\208\173\204\233;\139\243\28\161\185\128>\14\2\180\9d\146\190@\188\13, \222\1H-\128\2\188%\128v`\26\6$\28\165f\151\191\5t\24\34R\23\204\223\2\160\241\129J\92\127\13\224H}\164!d\191\6\252p\223\3M\194\243o\0\2108!\210\193\2\16o_\233\203\200\164\24\184H\198\173\27\11@\186\7\208H\1945r\235\134\187\18\211\16B\244\249\150\19\247\209\5tR\226\242\19\22\0\242\194h\1\17\159\227\222\248p\5p\183s\149\232\189\18\10\239*\241\1\3\174\206\161\218\255\2\144[/:gb\223s\129'\14\205\194`4\164% r\227\131@\132\154\179\138u\189.\206D7@\240\198\200\210R\134\128\209\0lug\187\226x\176%\1307\128\132\162\24O\173\205\2\134\13@\18\6\244+\192\248\247\0<\16.\227\184\30B\228\7\20040\0Zx\150\0\19\230y\230A\156 +i\180\128\206\0\226\216\151\179a\172C\221`\180\31\169\178!\128\206\246\245\249v$'+\146\185g\14\128J\174;\0R\243\27T\24\183\0\211\147\23\188a{I\188\169\222h\227\196Y{\242v\156\139\145$\222'\23`Z\234\130y3\154`\229}\183h+\25_\186'\247\151 \195\188_\192\218@\195\9\215\142\220?\162\218\235\226\253\130\233d\218\0030\239z\22\25\203 &\244\251\0\1527\202r\146\170/\151\200v\1x=\131\13|Cq\213\183,\7\29\195\14\128\138\130+\0\142a\23\128\239\216j\1\248\228\134\172]O\24\172\184\171m\166\25\213\15\219b\223\19\6+\177\23\154\250J\229\187\13\246\180\173\227E\237S\205l\221{\151\19T\1\192y<)\128\138\141\131\152\144\238{\0051i\163k&\15\172\164\2319\142\131a\1306S\148\242\28I\250)r\18\211\162P\208\154:\237 \242 \138\27\9\248\13C\151D\129\184Y\250\11%\234\22\0\220\181\164\194\216\14\134\237\141mt\16|\24\149K\217\152\194\21.\246t\175\132\165K\180\169\135N\5\1P\200\198/\0\140\14`\183\246Z\204p\0\2424\143\34o\243\150\164KV]\20\127\254,]\146\154\215,\147\1\28\21\0J\1444Q\1603\249\15\255\249\254VB\186\0\192\134T\192\253\14j\26?\168\17\19\240\158\248\142\21`\162\200\212\0x?)\224\241x\220A\222>\0251\5kN\209w\239\0\226\29\128\204\1T!\192b\8O\248\30TUg\8+\0_X\10p\158\1470\0\1585\221\239\226D3\4\215\7\230\194S\0\247l\155i\28q\18\158\188\14t\22\168\133Af\225\159\149(\229T\13\25p\161\159k@\226\22\173V\162\150V)\26#\137j\176B.$\3~\22\128C\250\166AQ\203\158\172\230i\15\135m\210\220\172\154\233\1794S\184\181\29\16x\28\168 \23m\213:\196\0n\34\248\180\197\251\0195/L*\200\201^\218<\141:}\133\161/\235\184\179E\11~\17\189Y\237}\6\136\34\10\193\226h\239F\221\201\189'o\16\3f\238\196\160\6E\189\222%\194\136\162o\223\247\166\163\134\21Q\27d\153 \201\4\138\190\238\186\153\222\203\146\164j\27\28\23\253\133\135\141\239\229JA)\9\0\159x\29\188m\238\11\188\139\195%\128\162\234'\206\221\203+\211\216\223%\219\243\149\132\29\242m\238\0\186$\218\7\144\251\128\21\197-@\26(r\193\141\180\13\136\188\0\190\144&\2\148\11@\178\3\224<m\148n\30\247\181q\18\233\22\244\190\245\213c@\218\153\214\207\149\189\149kyYh\191\255=\160\215\194\136\26p*_\0\201f\233\154\12\1446\28m\167Z\190\249\22\192F\191\182\221E\173\1822\157\176\17\238\23\0\153\193AZ\227\0240\172\158lo\3t\9\25\0FU\175\15\231=\0c\128\136\226\27\128\159m@\226<\1806O\247\223\191\253\247H\15\246\31\0158\253\238\31\15\248\207\255\250\128m\17\253=\224_\21\213r\209\10\191<.\0\0\0\0IEND\174B`\130",["TracerMatrix"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\10\228IDATx\218\237]-\151\229\198\17\189\214\17(1\13\219e\14\12\0923/\203\134y\152O\152\161\161\243\15b#;,f\14\139a\254\129\189\204\11\29\150\192\176\192\236\162\204C\171b2\144\158\212\234\238\234\170\254\208[o\206<\159\153\227\157\237\145Z\173\238\170[\247V\213~0\227\240!\231\11\0\216\249\242\199,\255\207\206\200}\28\5#\221\2358W\235\17~\158\227\9\1287\24\0010^\5\19\92\190\239\163\8\140\151\235T\174\223-\163\196\9\2367#0\200{\254\229\231\225\216\235S\146iTr\5~^\127\253Cppk\128\240\9\8\192+\252\211\249\155\23 \0/\183\139\167G\241\190\6\254\4x{jyU\200{\18\10\158W\27\229\188\130.\184\5C\251\248\235\194\145\159YGE&`\155\132t\27DW\143\229+v\198\27\17N\250\244\234\237(\185\30dZ=\202\153@\252\240\184\27\211?`\20=t\182Q\193\4HY\238\163U$\225\185\181Q\206\232\15\34\166\248\197j\189\158\172\203\207 \188\196\197{\182\143\0146\238U\228\182\169Q&K\200\222\210#j\23cv^\31\149\92\1\201\137p\1343\178\142\10&\224\254\146\252\230\194\157\194\145\157`\26\213G\150\137\132mU\242\9\205\186\242\10\172F\201\176\184\2\182`\139!\178\220^\245\244\30\182XF\5#\250\162\219\167\241\0\11^4z:\250\130\219\167=\189\21[d:#\223\211\211\230\229\216\2499<\171a\216\188]\209\2066yz\219\217\233P\247\137\221\152r&Q;\129\146\15\181\156\0\169\136\128\210\184\160kpS\233h\198\177\133\183U\251\236wn\246\244*\182(2\197d\192\3l\192\22\92\190\2d\192\3\22l\145X\1\237\24Q\244\253\198\157\145\134-\18\128D\246\243\210\155\149-Bb\175\28'@\222>e!@\183\155\27\210&\234N\224j\229\135\195\4\166\205\2263N\13L\150\155\223\129\2405\2381\225\21\158\131p\193=\24\211\138\137\249\188\9\16\8#\6\140\193\136q\221\189\0235J*\250\92_\1\129\240\20?b\4\225\15\1526';\224;\140 \252\30\175qI\5\153m^\193\136;\199\207\19\128a\253\25apB\147\134\159N\176\240\140\9\15\9\183r\194\4\142\167\245\250\18\166\245'\195Y\1\250\187\192\3\34(u\189\220\176=9\214\149\224\179'\192\17WJM\162\163\140\9\92\188x\198=\255\2119+\224\218\129\171!\250\211\193\18~\6\6\227a\245\225\167\217\1\6\214[\248\187\253r\174)\142;#\255@\222\196\25\185\222\255z\10&'\250\225z\8\30\187F'D8\147\1795Ko\1753g\9L8\28\172\0\23?;E\9\11\133-\255\28\207\192\2487~\3\194\5\223\20/}\3\189`L0^u,\130\184\9\9\192\247+2z\6\6c\1362\31\181,\194v\189N\136w\143\22\129\206c\17:#\186?\141E\232\5\216<5\245\255,?H\247.\181\2i\2\1909\174\159\6\201\191\221\169\230c\153\12\157\197\34\244&F\1432\143b\177^\176\220\250\139\213\18>\219v\243\136\175\240:#*\1606z\193E{\127\21,\2\210\20919\142\1684<\165r\241zy\223S`@\184\161UHN \155nU\207\194\176\129\155$\34\162\8\141V\27\15\239\135\152Vl\201rpz}\255\159\29\240\192_\148\141\149~\250\239V\132\253\17F\188\193\253\26\244\178\180\2\228\196D;6\26\214\253P\190\22\195\10\249i\205I\16\226\2\194\151 \16\190=\24\145\207A \252\25\1753\247\3\1\24A\184\195S\140\248;\128\7\220\135,C\239!\160\235\169\1596L8\202j\135\201\22\176\227Y#,C\127X\168\253\253\176\179\9\151\175\146\237\200zX\219E9\189\201\3\15Tu\2229\5pn\203\15\12\225$\186\168\167\26<\31P\23\21\145'\253\139\130\197\228\24\161#eI\133\252\24yhb\135:\20gH.\219\224\193\241\137\180\158\0.\138\13\92\203B\142U\12\188\225\30\27\127z\176\132\127u\252!gC\243\191\225\30\19\254\129\143W\127\192\184\195\11\252k\191V\175R0S\3_8\9\220C\192\15\236\206(\12\207e:\158\147\193\201\221!\165ia[XZ\129=\21mZ=\0G\213\160\152\22\198\2\174\224\195\9\11^f*<\31\4L@\135\239\172$w \202\182(\168x\216v\190\156\23\225~\241zP)\146\198\226\158\251I\207\166# \233\195sQCx-shv\244\225\242\217\190\142\190s|i\234Z\208Pq\202\135\231\160\134\2<\160\249p\218\8M\11j(\192\0036\31\158\131\26\178\240\128\197\135\0319\19\01354\194\3CC\150 \137\0072|\184\0175d\227\129\180\15\167\2\212\144\137\7R>\220\181\2336\212\144\141\7,>|\191\172\142\26\10\240\128\197\135K\1Z\0265\24\241\192n\189\134\128f|\240\14\92,\242\15\211\219\151k\141\142\203N\226\1\255\244\146\160\159S$\1379\30\200\239\215\224\92<0aX\133\1708A\225\166\128\179BW\239\227\166t:\159\251KC\17y\25:\237\225\128\25\146\12\137\236\233\217\1\29z\229\192\190Kb\185\8\193\171\206\227\7\200X9\144\206Ex\136\241\132VO\239*\1\28U\2x}\250t.\194\155\248\10\232\158^\175/ S.\194\134\27:\207\211\239\7\134\15\167\224\152[\147V\2|\170;\150\139\208\140\31`1,1\230\34\252\138\242\7\142\252\0\7te\158\152a\206E\232E~\0\27\228\216==GY\127\10\128\201\20\132n\34\229\157\203\15\232\245\5\215()\157\139\176\237\157<~\192Z_`\201E(\226\7\216X9\192\134\92\4\145\31\144\19\210\237\245\5\1903J\228\34\132\128$\12\188K*\7\210d\7\167\18\24(\184X\0099\227\147\29b.\130\132\136\210\228K\248\10R\186Z2\23\161\183\200*\21\245\5j.\194\237\234\11\198[\215\23\24s\17\206\172/0\229\34\156Y_`\202E8\187\190\128\29<\240\171\200'\164\214\19\208\234\11\212\92\1323\235\11L\185\8g\214\23\164r\17nP_`\204E\184U}\129\152\139 \173@\1743\138\159\250\157O\241s\17X\1757\212\234\6r\234\13\19\5\14=\208@\9\208^\151\127\13>\27\146edU\186\168X\230\7\216+S\161h%!\151\224'+?\192f~ S\228n\205\15\92r\215\1605?\144-\242\159\193\15\20\0238\180\226\7\232=\173/h\199\15\20o\194V\252@E\133E=?\192\229\217\245\237\248\1\174\1751\169\225\7\184\166\190\192\174\4X\157\145\154\222\31KhL\250\239L<\160\214.\246\209F0\28\205\131,E\143\20\184)\206A\197\20]\2144?@\129\164\231\202\184\172\165\247\167{\6P\149^\16\20\204\244j\0B\2\247S\174\23\192\229\201\206\232G\180,\253U/\248\214\209\11\190_\245\2\224\1414\129\250~D\21zA\171~D\133zA\171~D'\233\5\239Q?\162\10\189\160U?\162b\189\160M?\162b\189\160e?\162B\189\160M?\162\10\189 \183\31\145\0929\16\138\215,\233\5\189V\13\151i\21\228\8Q(\157,\239G\148\174\28p\245\2\202-p\2246\149\3\1\225\17\191\246\156\255\31\205\227\252d\254a\158\231\183\243\15\243\127\231\183\243\127\230\223\206Of\154){Tuh\22\203:\204\26U\218\18J\207\0204\230\19v\133Y\243\236\241\224!\179b\27U\208\147\202\156)\136\162|\194\134\149\3\183\173/\176e\29\14m\232zk\214aa>a\179\202\1\219\168\174\34\232\138g\10\230\141\170\182\132?\205o\231y\158\231\183\243\255\230y\254\221<nv\2066\170\248\24\0262\5Q\144Oh\239G\180`\30r\146\224\253L\193\227\168\253j\15G\197\160\164\31\145\181,\210\205\174\247s\0088\157\212\170\196\244^\179\4\22\168\12>\180\151\128.\223\1475\166\23\184\0176\34\11.\239G\228\174\148\218y\208\6o\242\250\17\165;\17\239\4\207\137\253\136N\212\11\244\152\158\3k\222T/ sL\127\146^P\214\143\232\255I/(\235G\212P/\208\251\17\229\247'l\220\143\136\163\25c\141\244\2k?\162\211\244\2[?\34\249)\27\233\5\182\230x\198\206\0026\189\160\1430\34lj\15\168\243\139!\182\160\156\142\205z\19\224\197TO\9A\203\208\2350\23\146\197\148\128\144\253H\233\5\10Ec\201%\180\160\134&z\129\212\163(\133\26x\251\179Q/\200\225\7\150\136\255NE\13(\173/\176f\19\234\168\161J/\200\225\205\165.\134\213zA*\192\182\161\134\247\177\190\192\26\11\218PC\133^\144cn\165.\134\21z\129\174\16\233\168\225\202\151\23\233\5\2501L\163\134\235\133\155\232\5\2415\208P\3o\127.\210\11\180|B\155\18P\161\23h\157\5lJ@\133^p\204\163\137\5\230f%\160\212\14\132\145\30\0119\4\178\18\16{\5\20_\197XF\229\23AM\0gu)\160v\249\3z\127\194x\167\161\226\252\1k\127B\6\225\143\248\10O1\226E\164,>#\127\160\164?\161\166\4\236\168a\216\34\174\229\170\203\207\14\244mi\127B-m\191\10\15\1685\1\9%\128\178PC\195\254\132\3p\203\254\132\154\0180E\19:Lx ^\19\192\209\196\253P\9\224D,EvK\168\245'Lw)\160,\174\161\168?a\186\179\192b%\154\224\1K\127\194P\9\224\154\252\1\27\17\175\233\5\199D\241l<`\237O\200N!_8\205\138\252\1k\127B]/(\200-/\233O\200BvM6\30\176u\26\34U/\160r~\160\182\255\128\2196)\155\31x\236?\240\216\127\224\177\255\192c\255\129\199\254\3m\235\0112\248\1\203?'\196\21\253\7v\190\92\192\3]\173\236v\6O\184C\178x\159\222\188\250\130,~\0\134\158\0017\173/\24o]_\160\241\0037\168/\2161\237\145\241\224[\213\23X\248\129\211\235\11t~\224\198x\128\222\133\29\176\254\251\5\205\235\11,\252\192\169\245\5Z\207\128\147\235\0114~\224\198\245\5\18?pr}\193\177\137\143\204\15X\241\128,q\139\242=\9\245\247\156\141\7t\145_x\5,n\187\188\222\3aS\165\224j\191\0\28\181;\226\183\24~B\0\0\0\0IEND\174B`\130",["lightning_1"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\1\0\0\0\0@\8\6\0\0\0\245]\169\190\0\0(\127IDATx\218\237\157\233\179%\197y\230\127\153Ug\187[\2394\208\141\160\217\26$\4\2$\1290\146\176d\131%\203\182F\227\136q\132\198\142\137\2490\243\213\127\205|\152\249\228q\204(f\28\10\135\228\9\143\4B\3Z0\208\13\136\6\154\134n\186\213\244F\239\203]\206VU9\31\234\173\170\204\172\172s\27h\154{\205\169\136\19\231\238\247\156\202|\183\231}\222'\149y\2190\189\166\215:\184\20\160Q\242\12\10E\132B\203\215\181\252\140\178~\199\0\6C\6d\129g\3d\242s\159\201+\158\238\171\233\181\238\140\1912\250\200\251\92\215\28\128!C\1610\242\219\185\209\23\142\194X\207S\0070\189\166\215:0\254\168|\182\31!\7\144\27\191\193\144\2ii\238\133k\200\29\3\159e'0u\0\211k-_E\170\175@\210\253\220\224cy\228\31S:\2\237\153x\145\234'\0244F2\129\234\251\0\233\212\1L\175\233\181v\141_{\17\1910\254\150\227\8\170\159-\12\188\168\2373\207)\20_\2110\205\2\166\14`z\173\23\227\207\141]\211\178\140\191\133\166M\196<1\243e&\0161\135\166U\254\238\144\19\244y\143\148>J\140\223Hfa\166\24\192\244\154^\235\193\248[\165\241k\218\165\19\232r\11\155y\146\136/\0- \2\230\128\182\252\189\8x\1413\252w\150y\11CR\254}\227d\7\211\12`zM\1755n\252m1\2546\138\136\152\0056\242\4\17?\4z\192Y`\12,\201\199\9\176\13x\140m\92\34\225\34\3~o\225\0\159\249k\234\0\166\215\2183\254\10\213oYi\127e\252\154\22\154\30s\220O\139\239H\196\255)K\252\150\140\1)K$,bH\232\178\147\5~\128\226N\218\220\196\128\223\127\150S\254\169\3\152^\235\193\248\237\154\223\142\250-b\230\233q;s|\137\22\223\2\238\5\246p\137\127f\133w0\130\250CJ\198\152!'HY&b\129\1G\165%Xt\8\140\229\12\166]\128\2335\189\214\140\241\187\245~G\162~\1519\238g\129\31\2\15K\205\255\6+\252#}\142\136Q\23=\255\20\200\200X\225\10/cHIY\193\144\150\198o\28\0070\205\0\166\215\244\186\238\198\175,Zo\216\248\219%\232\0231\203<\15\3\143\1\167\129g\185\194\191\176\194\1\178\210\184\19\239\145z\31W\206!\127\224e\2S\0070\189\166\215\0261\254NY\2 \237=\197\14\137\242\207p\134\255M\194\133\210\1923\198\24\198\158\225\167B\6\178\141\127\154\5L\29\192\244Z\163\198o\131}\185\3h\177\153.\187\152\227>\224\1 e\196I\18.Z\134?\0108\0\219\216\167\195@S\0070\189\214L\205?\201\248s\195\239H\218\191\192\6\30\167\195\247\129]\228\237\190\253\0129\142aL\198\152\140!\134Q\249\185\177p\0S\166\250.\240WE\254)\0060\189X\143\0032\147.\179\134_w\213\231o2\254\2\241\7M\155mt\248C`7\240\6\240:\203\188\1932o\1471\34c$\209\127$\209\127l\25~\234\25\186\169}\254\25_\231\169\3X_F\175>\196\198X\139\237-\229L\245\133\137>\29Z\220@\143\219Q\180\232q;p\15p\142\21\254\23W\216C\202\10\25\0031\250\161e\252\137\151\254\219F\207:j\251\233\171X\231k\242>\166\14`\253\24~a<\172\226\8L\0\2202k\238}\20\14\160\226\246\231\245~\204&\182\240\0201\223\1\230\129\25`+\240\34\3\142\146pY\234\247\145S\247g\226\0\220\154\223\172\179^\191\191\214\202\163(+\235\253(y\159\31+\27\152:\128\245\183\25\252\207\169\9` \131\175\238\244\155Y3\209\191\26\223mYd\159\150D\252;\136\249.9\193\231\16p\10x\1551\191a\196i\137\238#\1782\242\143<\227O=\146\143Y\135\163\207*0\221Hm\1621\159g\248X\239s\234\0\214\199f\168\171\225\1326F5\254Z!\221J\220\193\167\27\1\253\232\239;\129\220\17\180\216\204\6\30\1\238\2\14\177\194\127\163\207\17 c\204\5\18.\5\234\253\196#\255\216\247a\1899z\127\22\194\15193\165\200I\145\1(\178\1433\206<u\0k\219\248\181e,\213\166(\230\223]\243/\162^*\143b;\184\243\240\159f\252\167\204\0t-\3\232r\27\155\2496\240g\2423{X\230M\198\92\176\162\254\168\161\229\151x\145?\251W$u\230:\0%\206\221\144Z\162f\25\6}\149\153\158\227(\226\9u\164b:4\241i\161\228\174\2\14\14`\22\210\1913\22\240\165<Y\172\181 z\161,7\160-e\159\252=\245\184\157-\252\16\248c\242\241\221_p\133\231IY\145\223\205,b\2078\192\236[o)\191_\206i/+\138\157\161\168j\221\178\178\197Yi\26]\141\173\250\152\145\182\29\128\158\1282\170U\16\199\169\147\248d\162A\20P\192\177e\176\34\207\200S\233\153\207\1441`\204\165\210\24\148\3\8~\26\235\165<\12\160R\243Uh4m\230\184_\140_\3?\230\18\191`\200I\139\173\151\150Q\207e\245e\13H\255\2501|,@\180Z\239\200\1479\195\21060d\172\1441r\222{\238\228\181\151\253T\193@\133\129\227\226\159M\234/\26GAm\245~\164\153:\133\143m\252\2181z[\5'\20\2535=f\185\135\5\190\194\10\7\185\192\211\130\150W\162\23J\92\193\167\219\207VVD\139\228\161\173\204e\153>\251\25r\170\220\180~\230b\214\229\222\10\1\184\186!\195\179\31\154\136\25:\236\164\195\14\218l'e\145\139<\199\128c\14\169\170\217\232'\130\199\177\240\172\253\27;\169ojV\237I\174/\178\197Z\34|\212\211\227j\0206\22\160l\19mn\34b\166\188\231\29n\161\199\183\128mt\232\163\2328\11\255\201\16Q\204Gvr\202)o`\200q\186\156\4\238\164\203.\150\217/\236\190\172\166\254[\25\140\219\234S%\14\162\215\216\190\155\4\242E\142\184\169\171u\24\0171\203\2\1432\207w\129\219\201\167\31\223b\153\3\0129ai\27f\165\236\185\239l\253\146\209\13\30*F\211\1735\25B\204)\21p\0u\130E\145\142d\1503\200\166\142\224*\217q\213b\181<rL\11\205\12=v\177\137?D\2435`\193\2}\186\192\18\9Os\145\255G\198\242\4\227\157T\6\132\201F\202\195\20&\7\138\144\209k\235\253\213\203\1551\23\128\163\192n\20\247\16\243\27\198\92D\163\203-^\236-m\153y\230\188\230J\221w\237\204\250\251\237<]sd\218\137\248\149\208)(\186\220\202<\223\7\30\2\246\147\177\143\21\222f\204\185@'H\5\246\147[J\216\152\130d\0031\17\179\19\140?\155H,\1696Cf\181(\220\161\139\2348\134\245\214\158\249t\210c\2158r\227o\177\141\13<\202\12\223\5\190$?{\137\92\254*\1\14\178\1943\92\226y\134| \173\177\213\254\151\9\2D\2454Q\5\254\130\9\144\142|G\160\26z\255\197\166l\137ckc\24\3\31\200\239}NR\221\21\9<\154\172l}j2\249}S>W\160 \165\30\128Z\3\212\223\16\194\223\148\234\219\165^n\164\0173\204\243 p?p\138E\254\7Wx\153\148eR\150\3=\22\29\216G\197\223\140\27\228\211UL\196|\160\157\132\213K6\141\172*\219\168+\163w\199.+G\144\149\152\244\180<\8G\127\187\246/\234\254\136Y6\2428=\254#\176\3x\1311\2073\224H\217\10\27s\158!\199I\184b\173Uh3f\13\153\129]7\234\134\186\145\192\186\219N=\20mUP\219\175\18\245\204\169\191\16\145\177\132\198\0[is##\206\136\3\1684\1R\249\221\140\22\25#\148\12\1\249S\128\238\190\243\179\217\236:e\5.\194_\25\160m\148\246s\193\140\236\209\227V\230x\144\22\127B\206\134|\154%\222\18\153\1794\224hu\249\185_N\20CU\21\142\228\180\24cb6\5\0<\2110:\233\26\174\177Z\19\197\240EVk\211$(\11\197\173/Hh1\204:\24l\185\150-?m\201`E\206\166\136\217L\143\199\164\6|\142\203\252\136>\135\200\232[\27\127\92F\192\208\6\201\23=\171\137a\186\198\173\29\148\222\141`*\200D+\16z\21L\187m\231\22{3\254\0294]y\244\228y\190\4\0075=\34\230\196\29\141K\198\159f 3\0]y\30\1461D\201\247\139\251\144\213X\129v\16R\215\129\29\169\3\239\223N\243\139{\17;\25_\196<\243<\204,\223\7\190( \233^i\137^\182Z\162\166!\250kq\34\2468u\199\153\174\172\156\1418\128\22\27\189T\207X\134\157y\153\128\189\208\4\162~\130.\185\217#q\2#G\156\193]\16\179\10\144x5u\230zJ\243MC\0158\148\26\230\209\161\205V\224\22`\153\17/\138\238\221\216\185\143\198\234\147\187\27\219\223\28M\245\162\170Is\185\245\162\14\16\142\220v\156r\246\9\14\159A\151\229L\1674\250\136\25\34f\208\244d\15\222&\191\183B\198\16M\23E\132!#\34\21\18\208P\30\3q\128\3\235\243j*P\5\20\129\148\245z\171~\200'\145\137\214'\30\177\24\1436\168[\136\155\198l\164\195\14\22x\24\1977\129\27\129\195\24^\2302/\10(:\174\173\173\191\166\170,\173\242\251\28\149\206\181x.\166,-\12\160\199\29(\218\1409_\214O\238\12\181+\162h\130YBj\13d\140\27\184\218\174P\131\10\252\189\176\193\155u\216]h\26\214\2095V\156\170\161\193\149\151.\234\255\92\218\2502CNY\227\174\227\146\21W\17dR\171\132\171\218\138n\141\175k}y\31-\174\247\161\149WWg\222\204\189-\179U\245\165m\186o\206\247\239\6\28@\151\14;\129;)z\2211_$f\23p\137\148K$,I\239{(\239{HF\159\180\204\8\6\242\189\1615\34\236fGyVP<R+\154^\235\146@y\6\25\149)\191-q\214\230\6f\184\151\25\238&\226\14r\250\2436\224$\25?\226\10/\210\231()\139\130\145dV\154\175,\254Nd\221\235\216\186\207\246=\158%\162[\226J1\27\232r+\154-1\179\252'`\3\176\151>/\146\209\15,vFx\166\218\141\254\246x\166\155\162\13\157\197\1767Ls\215!\171a\12jM\207t\171\171$_\216\134\168\0035\155\237\0f\153\225.`#\240*#\1\248LYj\141\188\218\215x\140;\21\208\218W5\186q]\142;\246\14\221T\22\194n<f^\226d\31\198\217\164\145\21\233:(:\18\149ze\244\215\244\232\240E\137z\0\155\200IA\0#\34\22\137\184\8\156\3\1421\228\0)\151\201\232Y%\193\192\217o\245\0004B9S\1319xZ\157\24|\173\156@\8\211qg\30\34f\153e7\155x\10x\2\184A\192\220\11\192\11,\243\12\139\188N\202\21\139\0e\151\203\218\226\131\224em\149\147\141\152-\31\249\253\158\165\203Nb\238\5>\15\236\4\2181\249\212\21\192\159\203\236\245\11\1408[F\148\144\193\249\204\178*\202\167\226\0\134\229\162\164\12\172\175\141\172H\149:eF\189\182\204,Q\135\204J\225\178\134\236\193|\234D\158&\20]\213P\245z/\1842\252\150\164\204-f\185\7\205\227\192\34#~m9\128$\224LM\192\177D\13\244R\191\190o\34\165\248\172C\227\208\142\235\226\155i\13{\168\162\127\219IG#fP\180h\177\213\234l\24o\228\181\13l\145\199\157\192W\233p\0\248\13\3\142a\232ye\193\208q\4UVP}-\239\28h\25\147J\172\255x-\156\128\242f\30\92\2403\162\199<\15\177\129\127\15|\21X\6^ a\31}\0143\2288c\206\202\235v\247\181r(\193F\254K\225\188\11\224\184S\222[\205\12\17sD\204\138\164\218\215\229\127n\180^o\22[m<\13\220\7\220N\155\19\226q\207\1\23\197C\0217'\6f%k\216$\139t\130D\250\147\153\147\1\12,/=\180&\185\18G\175\205\173+\235\221\132\234\231\253Zn\1812\226z\26\190\14\244}\235\236+\183'\92\31\138Qr\188U\155\27Y\224Ir\25\172_p\153\23HY\182\162\191mt82[6\134\160-\18QE3\213\13\25Ad\181\171\226\134r\1938\152C\229\208\19\7\3p\223[\219\3\254\10\153\239Y:<\10\220\234\181'\235\192c\254\208\18\189v\208\229%\18\246\145p\25M\23\195\140c\248\149\209\247\229L\192\1\138>\138\190\180\21\1498\1<'`\174\137\212\153\251h\149\162\166\27\248\3\224\235\192Q\198\252\3\139\188\194\152\243d\12<\7jj\210i\21\146\227\2275.\198\146\167\254E\244\159\165\203\19\192\183\3\247R\199\210O\222h9\130\25\169G\238\146\175\13\203\225\131\234\141v\188\5z\128\152G\136y\7\195\235\0128\30\240\206\21PS\159\224r\13\1918\2109\171E\187\144\234Kf\213G\215K\253\165i\152\195>\195\190\217\17\168\26\7<v\198b#fX\224+\178QNp\133g\24q\186\188/8\239\157\1283\169k\235U\173\183\144\3p\209\255\234\185E\155\173(Z\162\194\211/\235p;\1313\181\215\147\191\166\138\228\210\177\228\190\242r\160\203\173\192\163\146\129F\158\225/\145\203~\207\8\225i\214;\245w\3\240$1w\17s\0\195Q\198\156#\165o\129\208\21X\168Y!e\133\212\226\217c\2535\188\6\245\135\231\1704\149Q\177s\186QE\127\142\128\19,\242\26C>p\214\160\202D\138\24\31\5\1784\237u\16\218V\150\213+S\254\28_\217\1|\197\11\244\10\24\0gb\224\199\192\31\144\203.i\207x\148\24;\1296\157\127\147\182\0\143\161\248<=^\34\225\13\18.Y\227\155\195\171p\0~\212\31[\191\239\3\138c\15\249\206\130=\233k[&\212[f\245\133\137\28\246\219j\179\253E\127X[\12\176\22[$2n\4~\198\10\7\157\210\201\222$\246\134\8\165\218U\196m7\204\19\184\153I13\0161K\143\175\201\230i\3+\192e\224\188d\133\231\232s\144\132\203r\143\211\134\250?v\168\204m\182\161y\16xP\12\219\159>}\27\216K\202y\217\216s\192f\224n\9J\218\26q\222\5\236Bq\1376G\129#d\162\22\156\178D*\206P\149-\176\152\180\236nT\235\153Y\16\243\135s\2*\208>\13\181s\243gC\194\144\163tX\2v\208b3#>p\246e1\212\163\29g\92\253M\237\28\139\30;\132\177\28c\177\219\171m\20\187\197\137\250\247x?p!f\2001\34\254\137\152\195r\147\183\10\249 \186J}:?M\219\8<E\204nb\2462\2300)\203\232Z\4Oj8\128_[VF?\244\0E\187\148p\203\9U\3-3o\137?\1703Xm\1323\10\212\221\161\209\221\208\252w\2132\210t\5\248\187\0078\2072\251H\185l!\239\174\145\185\232oG\188\127Oj\192<\26\1682\250\2508\128\242\156}\254\151\219l#\226[\34\193]\92\155\0058*\174\148\30o\147\2403\217\196\147\169\1681\243D\236\6\190,\192\151\31\145\206\0/1f?\25\3\235\181\157\7\222'\226]bvK\214\176\213\250}%{n#\240\0\154\203\1809+JB\167Ix\159!\199-\195\209\222\132\157\157\9\140\165eXT\217\217D\138\179\2358u\224l\131\234\145;\2E\194E:,\3\219\164\195\163\1886\173\189?\226\18\15R\222\201\200\186t\230E\240\232X{\160+\153\228\156\236#\172\180\255\4\240\27aZ\18\11\181p\1331\191B\179\151\152\13Dl\5n\2\182\147\2030\23\155%\150M\183,\209`I\188\248m\178(6\197\2446`'-\14\211\2265\198\28\2458\1\137\215\9\200\188\145O\219\1T\128b\22\4\21\147\134Q\209\204Q\200qg\20>Ly\160\188\246\139\154\200\233v\5<\194\19Yv\25\160\153\161\205\13t\216I\143;\136xD\238\253\243\2449h\1\172v\228\143\203\185\129P\235'O\1g\164\229\180\157\22\15K$\24{\198\191,\143\161\172\231F\201\8o\0108J\187\7\29\1\247\17\211C\241S\198\92\180\12+*{\2209\213|\155PZwy\134\171\129>\240;R^.%\191\92\26y\254^\13C\18\246\208\230}4\143Ay\28\184\159\177n\144\199\1572\238v\129\152\159\177\204+\214\186\132\231\28\138\217\130\1387@\160&'\16\4\194\20nU*\28\231\25P\204\6f\185W\238\241\17\18.\148\178^\149C\183\219\135\237\2189\9.k\176K\204<\138v\137\5U\193`V\192\213\237\222k\127\151\132+\197\25\1381\9\151\1727\176\204\152\243(\142\150\168b\181\209\170MW\9/\170\242\141)n\23\16\241&\235v\198\146U\220J\139\253\192\155d,\162KGR\252\173\138\216\146\210'e\209\194\12\198%\168\168\233\151u\168\251}\155\15\158\214\142\129\202\1C\2514\152&\18\18\19t\15\154\134,\226\224\24g~_6\210f\155\252\199\21\11\232QB\218\156\165\203\231\152\227~4\15\8\225\167\24\242y\131\21\158fX\166\136\197\204\183\242\210A\27\248\153)\129\159\252\185C\155\237D\252\169\213go\186R`$\233~\228Eg&L\3\222A\196\159\17\241[\249\249M\214c\131d\147sV\218\157Y\31\31\2^`\192!\185?\149\218\15^\153S8\186\1+D\156\165\195\155\228R\225\183K\249\25\2\13\149d.\127L\1513\0129Qc6\166^\230b\202GA)6\1z3\129\206I(Z\219\231\27\244X\224\171\192\159\2}R~\206\128c\178\1508L>\1513P\128\167U\0271f3\0177I\144\221!v\182(x^\193\24\188\203\202\216\138{~\1\195\187rF\226\24\1958\22\2\144\14\212,Q\227(\161k\0\17\25+\192\25Z\28@\179\155|z\201N\211:R\243\221\141f\137|z\173]r\152\149\164]\144\161\233\211\226\172\164*'\25s\166DI\11\246WZ\130Q6\241#Tb\212\143\137r\203\132Ic\206\166\145\221U\31\225\140k\228\157\30w\10\144w\159\252\141K\210\235\29Z\209o\179\24\230\141\18\153\143\1/1\226\16+\188C\159\195\146\14\27'\242W\6\209\181\250\234\179e\219'o\177uh\177\2172\254\236*\186\25=\171l\210b\0'\1971\216\209\127\1558\170\226>\221im\182\238\4\204H\151\27\17^f\204\235\34\2495\1465\245AFc\209[\171nB\198\128\132\203D\28\160\1976!\210\236\18G\176 \224\161\178\254\2396\34\30$\226\138\167\127\161j\206=C\139\3\26[\163\182\153\1511\132\135{\170T\191\237\156u\0161\199<\15\209\225\175\128\155\129\159\178\200^\12\169\204B\216\152\144}&b\183\196ub6\209\226nI\233o\242\218yXeUh\15k!@\253\134!',[\26+s\202<\17@\164c/\197\213\129y\230\240\204z~\148\21164_\150\26\178\227\181\30>\204U\16$^e\200^R\150\28\226G\133\15T\192\160\251\241\200\249:\14k\205L\24p\170\167\188a\228\222\159\223\158a\150/\176\129\167\164\214\221.\198sY\162j\199\138\182\197\198[\4\0140\2285V8\192\136\211\242>\135A~}\133\250v\172~\239li\248\5\143\190\2056\224qA\217\179\143\160\13p\25x\150!o\136\250L5H\212\227\11\192_ZkK\141+\16\254\127c\224-\12/\149\0271\239.\1728]\134\252\255\165Nj\28\162\19W\6\210!b\142\152\0054\155\196A\221'\209\177x-\2310\252\3#\206\146\177B\194\21\18.\147\178H\194\146\220\243\21\171}8rJ\203\250l\133\14\24~\203;\222,\207\1427\242\13b\254R\34\246[\172\240w\2449\236H\164\215\177\156\142tan \226>i\127\222<\225>\135p\173\194\222.\2\2073\224UR\174X\247z\28\147p\209\217\216\212\0-\29\232qk\207\243\217\30\171#\233\2509:\28\20\208\230\142\15\185\249\10\143\219\18#\250\14\29z\140\249\23\175\215[0\15}\163\31\213N\141\209N\231 \173\2058\172\14\18N\30\233\140Y`\129G\152\225\7R\239^\0~\197\136\215\24rR\234\181\13\194oO\228\191%\1408\203\128\247I\184 N\202L`\151\197V\228\175\140=\127\204\208f\187Ph\239\144\205\182\193\219$G%\237N-'4#\206\169\200\202\0\22\201x\149e\14`\24Z\209X\149\10>3<l\1L\170\1 N\196\1.\9\167d?c\14\149\142<\199\159\150J\28\202\205\0\18\239\222\183\172\146\167\227d?\154\158`FC4\139hN\17s\9\248sy_\249\148\161\226\1\34^\144J\153\154\2o\234etU\199\170\202\2\92]\131\216\209lp\163\127^B/\240(1\127#\17\250-F\252\132\17\167\5\168\211\22\216\215r\234|M\135\14\187\129oXe\181\241J3e9\214V\131\195\221G\198\11\12x_Z\161\203\226p\251y\9\144\143\144\170\0\152\161\3\253m\31\248\136k^\171\242\206\3R^'\230(m\238\19@b\147\252\173\177\128?\137\215\146\233J\10\215\242\156\129\6\30\167\1972\9\251\197\201$\222yp#/\226\143<j\232h\21*rV\01901^{\166\158\254\231\247\170\19766\243m\34\190/\14k\15}~\2062oH\2492\10\28\236\224\11\166\168Z\230\225f\29\177\149R\186\181~\139\205\2106|P\162\159\10\144>\222\7\158\177\14\212\2441\147\172tJU\134\149x\4\159\252\181\140H\152a\159\212\224\197\26\21\160\240\21\203\129\159\1Nb\28#\31\202\6\180\141\223v\0#\203\1T#\174X\135\136\20\251,\239\241wE\11q\134\136\17\17\0090C\194qb\14\201T]\145\189|\149\152\14\1778\229\184\188\199U\249\155\209\34\165\141*3\204\177\133y\225e\1296*\223&f#\179\220K\139\27\24s\6CJ\155\167\196\248\1433\230\167\244y\207\26\211\141\2\19\130\145d3_\6\190\22\200\160\11\241\147sR\158\157\148,rFJ\202-bGW\1287\233\179\191\196\212\138{\157\223\255\1\134QL\202R@\139\92\175\130b\135P\207vp\2043\163\207\152s\196\252\142\152\5\171\174\26K=^E\213\220+n\150\27\182S\234:m1\16\159 \166\5\28\19V\220\208\27V\162|\147\21\25d\0248<2i<%\214\159\132\172\143]\218\194\141y\203l\11\223\3\254\141\188\198\159q\153\127b\133\247\228\245e\181N\135\173\207\167j\147\130~+\200ezU-\190\185\178\238\239\240u\224[\158\211T^\228\127\154\145l\202\176\172vR+\161\220n\13%9H\17\177\194+\204\240(\24091\252gI9N\196\141\226\136n\20\135\191D\194\169r\152\167\138B\203\146z\231\31\167\130\239\184F\231\182<3\137\148\5\195\180r\4C\162r\141G2\149:\34f\175\128\132\179\22(\2530\176\139\14/\147\240\1347\175\208&\149\251\156\150L\214\145\231\4\181\135\210\183\136\152c\134\187\153\227\155\210A\217L\139s\210]\185M~\239M\134\156\146\182l\228dt\21\168\219\163\197MR>\222\27h\149^\1\222\3\222#\227\148\232\3\248e\138\150\223\26\148\0145\92j\13r\12\224]3_\219tn\205\171j\178\206u\161\135z\25P'\161\196\1\6\147\159u\180,\207\218#\226a\2241\234rV\23\5T[\178\192\171\182,\240E\224\5\250\28v2\129\240\233\177\153w\134\92\230\181#\141\131FW\189\223\252\245\182\217\206F\190K\165e\255c.\242\127\172\169\189\144f\189i\148\203\174gW6\151\190\206\243\214t\233\178\11\248wr\0152\15g\185\2\28 \229E\225\152\143\172\22jHW\223w\4\137s\192f\181is`k+\127\1\252u\201l\203\215\228\22\11 ,\152\164\191e\200\175\24qN6_\238\4\242)\191e\7\0\204\215*\241\1927\21\28\172\169\178N\27\8\157\21\206\193<\17styHh\176\243\129.\196\219d\252\146\17\167\1332\0282\146\145\7J\186t\235\152\141l\226\155h\190g\1819\199^\22\187\140\225\239\233s\168<\244T9\228\158\0301;\164\164\186K\162\185\253Z\13\176\15\216\195\152\179\164\12\130\221\174\162}^\241h\198\30\19w\197\153\2071$q\153\158\22-\166\166\227\168\194\2\18v'\160Pk\25x\34\4m\135\133\230c\11\225#\162;r\211_$.\251\153\198\138l\155\229\17\186n\2v\210\227yF\236+7TU\26$\222\25r&HG\174\151\8\8\161e#m\182\211\229\22\20\15JD\209\192O\184\196\207\203\174\10\165 \183\9\136\170Tc\185\161\225\157\138\180\226gV=\203\1\20=\246G,\244^\203\230{\0318\12\28a\200)\137\178\3gS\215K\34\155P\21\26\240\169z\242\249:\15\185\200/\216\196f\201>v\200\3II\207H'h\3\240u:\92f\196\211\242Z\250e\196w\241\156\250\176\24\214\145\24U\6\230\234Nh\198D\181\211\129\243G\159=\2448/\233\244n\171\197\169\128{\5]\248\185\204\20tH\229^\167\22 \232\150$\21h\23\179\129M<)\217\223\1888\220W\196\25\22\6=\3\236#\225\18\17\243N\230\12\154\152\157\2105\187\213\194`l\158\1962\240k\198\188.\153\173\139o\213q\173\1806.^\159\143(;-\177\144\30l\249\229\130\12\129w \165}\196T\168-\150\191\160\188\142\26zhh\203\235.\232 \168V\241\197\139Tw\0\252\146\152XP]\213 ?\174\202\249\238\252Z\0\190C\155Md\236\179P\2451\186\92HcQX\19O{\222\212\210\246\136Y\230y@@\205\29\226\128\138z\236\151,\242,)K\210\0131\229\251*\188\184)\239\170iH\241cO9\167U\195U*\129\135\142D\225\251eS\27\11t{\142\1487\173\25\250\129\149v\247\157M\157yJB\182\148\155\9\170\11i!\229\140\208t\164M\249w\204\241:\29\30\145\178\2374\9{\25r\146\14;\173s\254\190F\139\2231\228\164\183\9\235\14\153\154\16M\177'Si\225&\24\199\17\228\14>r\156Ve\20+\188K\204i\218|^:#[\173\148\249\30\34F(~-R\234U\167\1650\26\223\1\228 \226<\11<\5|Oj\238S\21059\34\237\236\227\196\188\139\162G\198ea\230\181\0295d\205.\25\9\158\243\34~\145\161\28\19\244\254`9\213\232\150J\163\154\195\171g\2\227\134c\212\19L>\13\1529PW\211\252z\232\227\194+\231N$\23h,\156AU\175\185\154g\149\128\129\246\234\127\31\224\2017}N\12\250G:\188#\232\246\13R[\246\188\1\145\196J\187\138z\239q4\247\1609/\229\194\18p\138\148S\130\130\166(\180\180\143\10\214\2279\134\28\23\250m\142D\231L\186'\196S\23\173\188%\2248\176\159>{\5\144\234Y\252r[IY\149\250\6a\222x\236\128IU\230\212\9dS\29\25\161\253\162dF\218\2188\7Hx\189LaS\150HXt\144_w\243\184\12\202\186\10\148?\223\175e\157[d\140\209\140\0240d\196\7\196\188L\139\205e\186\169\136\24p\1409\22\233\240\159\129\155\232\242y\150\216g\181\249R\239\132\219:\229:,T\171K'\145\146\160-\131\143\28M\192\2529\18G\150\241*].Hw`\171\0210\238G\179\1496\199\129\179\192\25\134\28\147\153\252n\0137\138Y`\150?\2\158\148=w\22x\1501\199\137\232\1493\29\133\92Y.\2429\235\177Jo\151a\175\158\23\241S\224\247\178\150\239\148\227\193Uy\210\183\216\176v\25\151y'#\219\129m\92\150\4\30\0117\166Y\127O\5\2321\1706\251l\202\23\159\150^Y\149\14!\14r\227\253\154\215\143~\21~P \188+\1409G\196^b\22\196\0\182\1381f\146\246\142\165\6{\200K\243\182Z\164\164\188>\139\248\128\136\247e\192\229F\169[7\150Q\180\195)\224 pD\188\251\215\5\236B\186\23{\129we\2m\17\195\136\136\217\192{\204\129+ce\29nK\175.\21\229k\184\229\247`NZ\136\155\229\245\238\14\240\233\151\129=$\92!\163/\134\191\232!\191}\7\15\169\15c\153\128\16\172\189\226E\198\146\136\192F\133\23\164\244\165\189\213.[a\160Y\226M:<\7\252\21p\31-\182\144p\193r,Z\130\136.%\192\148L\7\186T\92\155\184U\141\145+\178R2C[N\203X\250\17Ed\140\201\24p\132.\255\23\248\11\139u\169\164\199~s\137[tx\15x\137\1\135\165#\144\201t\221\205h\190j\149~\231\196\248OZ\204\217\200j\23*\235T\159\182\148\4;\196yw\1886\237\17\224U\18\14\147p\185\140\248\238\250\245k\165IH_c\242X}\225\28'\30\14jV\253\154q0\130\204JwSY\196\177g\232z\130Vz\28,\3rL\161+Y\193\128\132EF\156\14\234\231i\222'\230\188\164ys\13\229BK\12\254\150\134a\166\216\250\254P\22\185\229\177\170\20\25+\1306wk\154\238\138\184T\174\213\214\232\172K$\177\179\30\219\248+\254w\135]\18\233\11\230\221\1565\164e\191\1581\240\28\3\25\188\202\201-\190\3\240G\178C|\8\127&\222\0043>EZ:z#\25_\209\167\207\179\192!\153\220\143\140\1\139\252\154y\30\2ng\142\251\25\242>\25c/\11\202\202\34\195\148\243\10\137\165PMm\168K9\0342\25Ym*\180n\0081\9}\246\211\163-\224\237L`\143t\132x\179\139.\251\132;\209\19\199\187\203\250\157\162\236\186\149\22\219-:u\34\175\1910\248\158\172\223Fy\238\6f+^'\229\185\146\25\153\137\225\215\219\164\131\1989\152\186t_\2140n_\150\192\202\188m>\217\163\143V\19\201\8\19\139:\150\130lW\244\204:\158\129\248\236\171\10d\204\13\231Q\137\150\221\192Hs\182\202tc\2301\169\178@yt\6\248\29\25\7%\11HjRh\21(\149\5\216|\1773\213e\227%\17=b\190$\29\144\217\134\215^\188\182\19\192\175\25\240\22\9W,\227_*\251\236\21\195\205\7\254|5&\159af&\28\92Z?\207\206\30}\181\165\205\34\22\184\129\127\139\226?\0\239\177\200\127a\137}\0308\235\1799\147\224\180\167\11\166\186\251\205\189\151\29k8\170`J\206;\237\211\25\238\147{\188]\12U\7\248'\133\145G\1q\215&\18[\226\168\0025\19\221\138\191\255*\9\207\150\217[\221\240W<Pr\228\136\1940Q\182\2074|/\3\184V\14`\146#\2407\207\234\167\152\132\235\225\182\7*\182&R0\139\1809?\247`\131\148\1\187$\205k\5^\251\5I\1637xm\172\213\14N=\6\188A*\3-\213\20\163_\159\213\29\0r8f5\187]\156\211\240ea\19\170\192f\177[|\175\144\176W\232\195}1\248E\169\253\151\156\254\186\235\144\194'\234\154\198y\8\21\0203\245;9z\130\252\245,_`#\127+\25\205\223s\134\31\9\9\205\4\164\228\199\181\174\141+\132b<\236\192\13$.\136j\143G\207:3\19\133\34o\174Q\176U2\173-\146\253m\9h\21\152@)l&\4\19\19t\162\2135\2\2460\226y\209\206\0248\198_oI\14\27\8mf\226\1>\174\131\207\252\227\193\175\229Uyf\19\16\200l\2\27\141\183\1289\168\24\151-\12?\226\215\15W\240\29@\155\148%\198\156s\162R\204\188\16-\238\144va$\189\235\163d\28'\163/\181\252\173R\243o\145\236A[\227\208\179^t\188\5\216I\196~\34\246\144p^R_\0238\242Y\148\160\232\176]\230%\182[\211\145s\226\132\252(\180\34\28\135\243\192i\12\135Jzg\190q\150\156\168o\183\219\220\136\145xQ\223\92\1974dU\2PBs\153C\13\206\241\142\92\182-w\4\149d\155\34\165\207a\22x\1\205\189\192#\204\241\22\203\236\151\181\206y\31\153\0\138yF\149\15\230\232\1788\176\5;\210\154Q\22\19\158yl\27YrqY\9\14\250\200x$\200z>\150{\164\164\26\183\216$\29\150/Y\237\230\166Y\10\245!t32\1\143\207K\215\224 \3\201 \221Z\127\217\2r\155@\191Itv\26\6\221j\235z\1733\128\1719dRM\16RT\142\178N\211\17J\161\239\185B\9\157r\138J\2138\8\170\4\215\144\14F\129\246+K\146\1698n\187\210\212+\156\207Na\186\221\0280\210s\192k\18\157\187\146i\180\128\203\24\25\242A\192$\205\221\162\182\179y\149\20q$\160\227\1\18.\201fY)'!mf]\177q\252\168a\156(\154}\204\19r\212\132R.\242f\22Z\206\2334\11|\153\13\252\173\204\242\31\18\160u`\233K^d\145\159p\133\23\11\174z\131\180|\18h\01961([^7\197U%\246[\171\2468w5[\209\245\24y\182\230\127\241\220\18\231='\181\127Ay/\186O\203\192Y2\206\146p\137\132E\139\169\23\34!\245\29\208\182\174\165\153N\136\248W}\168\206\245r\0\31\245\4\213\200\19\170\12)\239\196\141\202)\245r!\1824\13TM\22\203\175\237l\213U;\195\200\231\177\31\182\228\178\252\2120\241\178+#\92\249\15$\138o\179\6\164\154R|$R<\199\136\3e?\186\34u\20\27d%`\244}/]\28\7\250\250\230\19(\247\148\199\214\139\29'\220b3\155\248\22=\158\148\247?'\239\191o\137y\236\225\34\255\149%\222,\15\150\169\191\23\159]\1535\240S\180\151%v\0023+\157\160lZ56\172\189\242\213\23P\213\150\211pO\222\169\183\222\0189=\203~_}\11\221\183\9R~\217f\207ed\215J\234n\1738\128\213\143R\174\139.\234\137\167\2344\149\12\225\3/\8\214\186\238\223m{\152D\151\14\247\0\223\244Zr\170\161fT\13\145\1900\252\129\213I\233\3G1\236\17\129U\159\210\233k#\132\181\241\195T\228\236:\28\132\25y\17\184:\0110f\129\0147\211\2296:\220\12\0249\29\24fxR\218\184\207p\142\0311\224\136%+\239\147X\146\134\153\13\2\173\230\216\147\234j{\18Z\157`\153\25n]7\207\205\216\142\194\148\2.\166\198\208\179En\178\137g\27\1726\193\250\177\1417fm]>h\161\28\1632\181E\240K\134j\227e\214\92\129KA\142,\213\219&\13\127\26\14\181\172\218\147\134!}^\163\195\7\162\221\255\128\23\197\213\4\230\34V\26\185\8\188*\228\143\145\240\183\151\25s\177<\255\207\221\28\253\160\14\190\177\162d\214h$\230\19\92\183\204:h\163\238\230\148\28\237]\1481\3~/\153A\161\8\28\145\178\196<[\128'\217J\143+\2523\139\188**U\1491\154\160\2276\129\255\136\211*\204\200D\25\170\2241\180\4cj5\24\127\211Y\10MS\178\254~\202&8\128qM\239\210f\234\185\179\24\245\161\181k\229\185\215X\6\208\156\17\212g\17\212\4G\160\1734\174Y\223@y\234\176!\209\206z\6\208u\168\1859V0O\151/\10\229u\214\138\226CIso\144\244\214w\8o\3/2\228\1325\172dG\186\1453\188\225\30\178\226\242\231]\145\212\186\222\226\2459+A5\140\150\1995\192\182\174\158\171\209\204\176\137o\208\229\0072E\247{V\248\159\156\231\231$\92\242D^\234\173\204\171?\162[7`K\173\218\129\157\205c\241*p\246b\232 \213,\192\206K\2G\233\133\1663\179\218)\221\215\248\138Y\219\151\241\184\224\212\162\181)1\226T\234.\23\144\178\157B\157\155\160\2\253\253\186\234\175v\250\244\133\244r\191\164+\231H\242\175\136xE$\158*y\245|~\127\1\205\13V{i\0\188\195\144\183\201\202\195>l!\147\161\197C\0316h\27\216\200~\19\29\244z\26?\30\34\143\195\2283B\220\209dd\164R\142\165@\92v\17\12)\23y\142\25N\178\129?\1\158`\134o\179\200\239D\184\230\163\188\158\20SN\212\217d\181\172d\172\134OC\210\19J\128\208\136|s\11\208\1572M\2\167*\249F\159\6\15\230\253\4\174\181\238\0\152\208\210p[\141\202\234\13\231\180\210D\22\190^6\184\199x\133)\206vm\1519\184B[\12\223?\230\186M\202\178\1339\196\229\220\195\152\243\24\14\163\216#\237\205q)\249U\1]\163\198s\237\234\233}}\234-L\148\201>\181ur\157@E\133.\210p%\173\222\226a\196\240\12c\174\2402\25}6q\27p+\29n\150S\145?\170\17dV\27\211\212X\171\245S\145tC\192\208\92\253\25\1444\16rR\2390\21{&\34\189\214 \223\191&\0070\217!\212i\201\202\195\14\148\2473\174$tH\214\202g)f\214(\172\174\241\246\219^\183!\170\201\131\215\233\153I\224\224\19;\186\143\26\4:\154\248\223k\229\172D\223\9\24\143\158\155\202=u\157\129)\163\175\161\207Q6\241:p\135\133\200g\1\221\198\143\194Q\209\229\192P\181\31\210\9\1\1639cT\19[\220\190\3\8\209sM`\2\245\186\173\225zv\0\171\149\11!\18\146\186\170A'e9\14_\0084\231\186\143J\0\169NM\142k\169\164\189yB\245\160[\243\143\27j\250\164aT7[\163\167%\219\233\175\178\1928\227\28\205]\221\219LJ\184H\14\208\184\192Y~J\196,}\14z\218|~\255\251\195\151\5\254\30\169\131\205\133\163\160\1\131j\230\181\212{\240WK\207\189\238k\184\214A\192k\13&\174\206\222RAL@O\152\221o9l\195\144\232I\5\16\209p\188\246\216\3\129BB\29Y\3\127\127\173\25\254j\224`\24(\196\1j\171\159u\211\228\180\241T\169k\183?\154(\235\225\189\163V\17\1875\141l\188\208\252\197u_\195\152\207\198\213$\197\21\250\201z\138\23\154IW\162 _\213\180\177U\215\250 \146j8b\219\149o\10\31\251\1576\204\232\175\7\195o\202\6Tm\220H9\197\92\228p\253M\9\160e\171\204.\92\235\236\209\172j\232fb6`\26\156\1\159\210i\214\181\235\255\3\129\221)\27cu^\12\0\0\0\0IEND\174B`\130",["lightning_3"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\1\0\0\0\0@\8\6\0\0\0\245]\169\190\0\0#\182IDATx\218\237\157\217\147\29\199\149\222\127Y\203]\186\209\141\149\4wp_$\0137QC\173#\1373#{\20a{d;\28\1587\251\201\203\171\223\253\127\248\217\142\24O\200\150-[tP\20Ek\23=\220\9\130\4\1\18$\1\16\0\137\189\183\187Ue\250\161NUefe\221n\130\0\9\144\149\0177\238E\163\251.u\243|\231\156\239|\231\1642o\26\190@K\1\17\10\229=\142\0\133\34\146\159\213\247\229\227z\25\12\26C\14\228\152\234\150\1\26\131\0014\240\133\186\176\221\1866W\242\5\250\172\165\145\2077x\223\240\149\252\174m\252\197\207\140e\236%\184\168\206\240\187\213\1\192\213\233\249k\227\175\141;\177\30\199\2428\14\24\191B\17\147\176\157\132\29\2048\203\148Sb\236e\132\160-\211\239\128\160[\29\0\92\133a\127i\232\177\24zR\253\187\254y\228\1Aa\2041\11\236\228\9\22\248&k\252\1463<IN^E\0196\200\152\206\248\187\213\1\192\213\22\246\199\18\218\151F\159\202\227\196\1\2\219\240U\21\250C\196\144\5\238\2\190\1936>\226<\191B\179\142\177\140\191[\221\234\0\2243\245\244\161\144\223\245\252\133\177\167D\164\22\8\164\214\255E\242\12=\18\150\208dD\244X\230k\192#@F\206z\245:\133\199\239\140\191[\29\0|\2309\190\235\181\149E\244\213\198_\27~J\204\34C\238&a\1371\199\209\172\163HIXf\145/\177\192\227\192X\158\235[@\12<\197y\158E\179q\137^_\181\220S\17\141\225\251nu\171\3\1289F\175\170`\221\245\252\145\229\221\19\20=\34z(\18\250\220\200\30\254%p?\19~\202:\7X\224^\6<\6<\8\220b\189\20694\127\199i\254\7\19>\144\178\31\146\239\155 \239\224\254\188~\143>H5\255\222x\207m: \232V\7\0[\169\231\215u{e\25\127l\133\250)\17}\20\0091\219\128[\129\135\232\179\141>'\128\7\128=\192{\192S\192\14\224:\224\143\156\225gL8\129!\195\160i\214\251Ue\222\198\242\238.@\217\145I(\1300U\137Q\201\243w@\208\173\14\0\130\198S{x\188{\183\188g\231\254=\20=\20\177\24\241\134\24\213]r;\11\252\146\17\207\178\206\235D\244\137\217\198\132\15\152p\210\18\1i\143\237\175\223Wa\188\198\9\241\221\146b\228\1\152\242\140_\163\208\22\200h\235\245l\237A\183\186\245\133\0\0\0210\158(P\206K\2%\1898\144\2\164@L\202.\224zy\238S\192s\140y\153\17\135\152r\26\205\8\205\12S\2212\10\245\159m\252\170\34\14\203\176_U\225;\141t\164\9Pm*C\237(\12\17\229!\2/\157\218\176[_\0\0P\13\175\239\215\241#+\180w\25\2536\16H\5\0\34\250\220*y~\6\252\31\206\243\0112V\209L\196\8\221\144\220T^\25\203\171\151\188\131q\34\2e\193C\19\176|\205\129\1734\172\165\197%\232\1487\1360d\150\210`\179\148\160\3\136n]\147\0\160\26!\178k\204\169\24~\175\10\235#y\92\3Aid\2023\184\164\170\12\244\185\1X\6\2060\22609\27\149\12\1844x\156P\220\246\234\1651\155\185\229H?b\241\181\0078\0P{}\205\20\195\20\195\12\205\20\205T\128JI$\160\130\0`Z\8\197\142?\232\214U\14\0\170\165~o\203vc\171\140\215\19\195\239\11\169\215\183@ \241d\190\197\243\197lc\129{\137Y\1960C\241u\185\6g\200YC\145V\158\182\169\238+=8b\248\225\252\222%\254|\5bbE)6\8\148\0P\26\255\12\195\20\205\152\156q\245{\5(DVZ\224F$\245;2AR\209\5\130\14\12.\239\2225_T\0P\1590\220\156_\190+C\230\176\225\15\172[O@ \181\12\213\141$\150x\148\136\191\1\150\196\155\14\229\254 \1541\17=4\160\200\196\232\242\202\243G\34\8VU\20\208\222H\228\167.\225JD\1\2.ph\1\128\137\220F(6\228\190\4\129\216J\11\180T\10\154\161\127m\240\218\34\14k\195\239\8\197O&2\219<\2372[x\158\16X\127\170\169[r\25\5,\151\34d\153\199\234\2519~\155\225\219\183\130\220\235q=\3\246\0019\25\23\201X\1970#\226Q`\151E\216\157\4~\207\136\23\228}\164D\149Q\232\138p3\196\194\9\24\11\172j.\34\34\153\211D\20\6\128\146\171\136\217FDJ\206\6\154q\149\247k&\228\172\163\232\145;\169\205D\34\129,\24\1\212\6^\27\190_U(\254m,B\177\139\10>\174\192l\171\198_\92a\213\2\2\155i?\1748\24$[\190\0\225z6\173ul7\0315-\245r5\199\240S\167lW\24\191m\236Cb\134\213\227\242\247\23\184\31\248\11!\247\12\9c\18V(\202}7\201\251\200\129w\129S\228\156 g$\239!\173\160\1614tCR\177\242\190\241\151FY\2\143\205;\184\196e$@\145: 0\224\203\192c\192\0008\13\28Es\140)\167\200\184`}\238\148\92n\1381\17S43I\25LPH\228\242\23\246\220\130\178\154\160\173\8\162\211\26\204wL\4\202\182\202az\252\235g\28%\8\158\253\1689\218\15\2559\174\232w\162d \136\10zz\223\224C\185n\27\2\26/\228lS\203mn\248\165\199\239{\134_\222jQO\159\175\1\127\6,X\175\217\6T3\249\191\243\192~r\2463\230=r\214\172\210_f\137~\176\154\138bGR\236\242\13Q@\130\0289\229\202\136\148\132G\128\239\130\128N\1896$2y\142\13^%gMn\235U\148PT)f-\17\0\213\207\235rb\201+\20eL]\1493mP\208\222\140\3\211\25~\235\204\8\229\13\137\1933~\237\237{\213\226\248B\128m<\226\153-\216\210'\2\1288\128P\180x\177(\0\4\254Ep\167\226\216C3\92C\178\203z\165\225\247\172\92\1906|\215\211\23\143c\6\2\20Ca\243\31\7\30\178\242\222\168a\20\243\163\151\11\192A\224 \27\188\206\140\243\141/\179\238&,\189x$\239yH\1942\9\187\128\221\242\251g\201Y\21&\223X\169@\143\136\135\129\175K%A\183\228\151#\224\1272\2265r6\200YG\179A\206\168\170\14\216eIU\209\127\198\243\252\153\163ep\193\173\188\255\162\3A\184\220\236F{~\2336\10\10\184p\174\191\11\0\174\13\169\6\23c\170*P\173\3q\159K{\17\223'\6\4e\14\154^\192\227\251\232\23\7\0317?\136\14\136Y\180\7\10~y\2046\254\190\23\226\215F_\131@_\26y\150\232q\11\240%\224>!\246l\227\31\1o\3;\129\27\197\216\182\178f\192KLy\134\9\0318\225\159\205\228G,\208\231n\10)\241\245\20\242\225e\203\163O\128\139r\179\27\135\150\129}\22s\172Z<I\4\156 \231\199\2048\139f$\17\192\4\195\1962\92\227\245\23`m\164\2042\252\169T\22\166\206c\211\136vrO\233\248y&\10U\203\176\24\183y\140\198c\187\186T\27\177\191\231\155io\20P\129\218\222?\247\190\135\204\2r;\165kK\179\183\10\6\170\6\128Cf\219\28\181]\29\194\170\138\232j\19\177\216\225K\238\205\204k\150\172\236<\218%\247J\131_\176\238\7UJ\144\178\139\132;\197\240o\151\252\217\246\240J\228\188O3\230 1\3Rn\18\16H(\186\251\198b\160\187\128;\228\150z\6y\18x\150\17\251\209\204\156\13\144\178\131\152\239\0\15\7x\20m\145\140l\194\22\151\175\245\174\188\159\235-\146\178\252\255g\153\241\188x\242Q\21\254\235\170\20h\188\141d\167aYe\228ueaR\129H\253\239\18\16J0\200\189M\247y\4\130P\136\31\238\26u\203\203\169\229\4\149C\186\214\196l\238}\02386\229*@K\145Y\153\158\205\26\160\172\29\5j\30\1368L\128H\244\185\135 \8(\243\182\217\211JZ\185\242\218\180!\185\245\135e\214aL\214@\179:\164\193b\199Ke\222@\194\250!\17\11\196r+\192\160\8\177S\174#\230^\224\203\192\205\214k\219\225\190\1\222\198\240\12#\222\147M=\17\17\141\159\162\128\34!e\7\11\220\7|C@\197N\0192\224\21\224Mr\206\161\217 e\183\144\140wn\209\224M\192\211+\235o_\6\14\200\191\251B\10\222e\253\2059\224Ir\206`\200\171\10\128k\164\134\152ER\246\0\134)\167%\253(\211\4\27\0\198\206-\23P)*\16~T\144;\222\204\4\9)s\13\15\138\177EZ\1377+\162tJ=Kc\210\179\202\183\145E\254\213)\151m\172.q\236\234Y\234\190\17]\2414.`\219\160\156\5l)\20\17\152\214iT-\149\8e\2225\251\2\225I\228)\214\18\167vm\3@\137d\2250\198\191\217\249tli\243]\227\143X\168\154p\6U\152\127\191\228\215~\152\92\134\237G\128\3L9\200\140\179\149\144\166\190\144\153\151\130\184R\225\148\157,\242#!\230\140w\161r\225\8NK\168\191'\240;#\9\247/HT\176]\194\253~\224\235\200\133||\5\205!\9@\19y\206=\192?\20\141B\249\252'\128\223\163\249\200\234\15\200E\146\180\13\197>\185F7\202\223|\8\28\198p\152)\31\146\179am\166R`\180a\165\21#y<\150\200`j\149\26\243\6\0164\189\140\153S\211\190\22\188\190M>\247\173\219\208\225\162j\0H=\192\215\129\208=\0926V\149NEY\21\4\237\168?\1818.SEg3\7\8\236\239\164~\29?\205nKw\28@P\230\168\249\147@\254\147X\185n\210\18\10\197\1R\205\246\254\246\155\158y$S\25\1\164VyoH\204\162\128\193\18\3\238\2\254\4\184\7\216\214\226m\215\128w\196\240\143\144q1\224\229&\1587\195\169<\212\161^\196\144\187\25\240\239\172r!\30\208\248\155[U\134\12'0\172\162\25U\19\133\34\150\4\8\0208Q\200\148\156\179\228\172\0046GD\1967\129\175zi\205E\224yiZJ$\245\185Y\162\133]-_\250\26E[\243\219h\1423\19\197ci\232\133\247\223\176H\198\145\144\140vj\208\1406\154,wH\128\244\169\213\178/\209\248m>\199\1758\217\149\166\1949\169Jq\234\207\139\180S\223Y\229\232l\0\240\203\198\133\254c\17\136e\172\92i\204\211F\170V\236\223Pd\230\2435\161H\141\205J\248\202\1564\127\21426+\1774\247\169\211E\167\170RXq\161\10\196\218\168B|\191\153\197E\175\26\21\235P\171\188\200=\250\220 \249\245\131@/\144\223#a\241\27\192[L8A\206\154\0\206\184\218\2005\0L\173\188\214Gdw<X\204\34;\249K\224\159\137\247f\19U\215Q\224W\2048\229\228~5Jg\129<\218N\9\34\143\12-\0006e7\138\127\228\1Q\217\3\176\34\215\165o\241\15~D\20JK.\10\175\241\30\154#L8J\198\154\24\253zu\211Ud`\167\4m \2084\244p=\252\179\212\23\1689\198o;\160~\131{\170\211\208a\5\18\3n%\226\14+\178+\247\230\0\248\1361/K\5\9\143\239\170mj\200\151\129?\149\239\241\13f\188F\198EI!\166\150\19\155XNl\26\224\7\218\128\128\22\0\136\154\0p\218\252\181S\223v\135d\218\179\243b\25\151\181\157\148\189\34\180\185EX\246u1\134w\152\241\145\132\156>\179\172\3\130\154\164\34\0\139\139{\7\240\231\194\172\251\249\189\150P\248M4\135\153Y\237\186\197E\218\168<Z\169\161\175\149u\185\5\0\202c\244]\178'e7\219x\144\148}\20\131@\254T*\12\198c\238\15\163\249\5\25\231,\222\195\206\217B\200\172\27\134\225\138\132\234\2058\2246\224\7\192m\1\3o#\28\203f\1618\192?\2169\224:\240<\19~M\198\5rF\149\214\160\140\8j\16-\155\1462\143\208u\165\198~9\203f\183\253\255\255\236\24~\191+\212\247\248\11\196,\138\241/J*:\144}\177G\180\27\143y\206\193_o\144\243\11&\28\247\210\233\152\136>)_\5\190g97\128\227\192\139d\188-:\148\137\197\219L\131\252\140\174\246u\136\180\213^\246\175\2CrE\9\152\178\203\10k\148\23\22\151\6\162H\216N\204\195\20\19sv\7\4,w\2_'\229\4)\199\196K\175\162\197\203d\172\136x\165\14\171\237*@\202\253\192\247\229\226\218\27\190T\237\29 \231]2.8\23\1666\248Q\21\194j+\151u\195\127\227\200s\253\252\207\208C3e\1989b\134\196lc\7\167\128\127!\159\215>\4\164\135\34\170\192\174\206\219fs\12F\183\176\195\1975\1757\228\2\27\28\166\199E\18\158\160\24F\170Z\200\172R\195pX@8\1462\227\237\146\26\168\0`,\2\223\163\207\16\197/P\92\172\174C);\206\5\144\148\128hA\164\214@\218\0043\151\1522\228(\11\248k)r|\133\244\5mb\27\229\17p\137\92k\187\220\92\26\252\162\0\1926\1\132>1\203\244x@\28\193\205\222uT\129\170\206\151\136\185\142\5\158a\194a\1\249\152\152%b\190\13<Z\165\14\245s\220\2\220D\194\251$\188\11\156$\231\180\164\180#\139\187q\203\182\218\139\4\220\8\2058\242e\21hp\3\148Y7\255\161\250a\161K\239W\243\238J\244J\184UX\242}\129\205\164\156\208\186YS\159J\217\237\0294/H\215\157\219\226\27s\27\240W\18F\217\225\254\25\224\15\130\140\171N\147Lm\236\163\170<f\231\253\245\197\202<FVyU\8[\210\219k\232\17z\92\199v~\8\252\131\0\242\255\1405\158\150\215\154T\30\211}\237\188E\28eG#\182G*\189\209\0341\3b\1823\168&\18/W\28B\161-\152HX\127\144\153D\34\165\183K\216\142\226\22\217\1807\8h\135R\170\231\153\241\0123\206I\255\193\134x\161\13\235Z\206\188\207c\2\236\179\2466bQ\1902\158\234\240\242\31\159\166\130F\31.g\219\223\241P@\2226\250m\18\5\12H\216A\143\187\196`\239\241f<\170\150r\174\29\181N$M]\147\235~\131e?m\127S\174\169\128\250\9\224U&\188oE\211\182\174#\243RN\27\160\141\211\169\234\170\27U]\6\28\153\255(\181\242\251%\239^\144\205\181&\247\3\17\218,\204\9Ei\1\6\223k\29\1~\131abu\236\245\164\172v\147w!\142\0\191f\202\137\202\184m5\156\205\92\215\30\127\226\133I.*\218\225p\179\212\233\170\17k\15\209'a'\203|\141\132\199\228}\222.\249\247\147\92\228'\150\225\143\156\186\186\159\0104\243f\187Y\200\141\0\202\144\180|\15)\187\133\241WU\179P\233\5j\1316^\239F$\227\205\151\137\217#z\135\135\229\187\180A\224MI\9\142\144\177Z\25\198\132S\1409*\252N\230\17\185\4<\127\222(g\149\21\24\155\188\10\165D\159\252\220\7\213\210\157\153x\181\253~%0\243\141\191x\188\196\128{$\212\191\219\210\135\216\251\254\132\168FW\171)ME\218\250\136\21)Fs\164\242J\156\226\138T}\230q7\235\226\4\247\163\25\201\245WD\164\24r\137\1723\139\128\215\155\12\163\245\34\0c\254N\216\246\2517is\212\30\251~Rnk\194\3\236\19!K\178\201\7?$lv&?\187Od\188\246z\21\205\239\152q^\12\191\204O\215-\230\186f\250\219\242#\1309+\13ys\147\248\172y\137\146\1\142Y a\137\1\251\24\242o\196\152\222b\198OXc\191xP?\2\201\188\174=\159\12+\191\140\18\128\250-Lt\223\170\188\196\1291b\198\19\5E\129iI\197\231\234q\143D3\219=\16(K\169\167\133w\216\5|\4\252\154\21\158c\198\153@y\11+\228\180\203\191S+M+\203Y3\143\197\254$\209\128\10\200\211c\15\212}\13\139_qZ\240\0`Q\188\254w-\130\206\223\247\171\192\203h\246\147q\222\225\184\10\14\235a\224\9\185\182!\2\185\180\175\243\192\11B\204\222(6\176g\14\191c\128\215%\21^\2\246\202\247c\128\131d\188X\157U\17\214\7D\178\175R\159\31P\198\152\153\24m\27\147l\163H\14\188\10\188&\228\215\180\250\128E\200\186W>\208\162\220\150\133HK\189M\255\158l\180\30p\175\212\188\203\205\251\6\25OY\0130k\214m\195\138\0\198\213FsK\142\185gt\186\165\17\137\192\156>7\29p\13r \233\208Nv\243#\224G\226I\1431\227\191p\142g\4\141\167\21\131\238\19\144\166\21\0\252~\8w\206A\9Fu\211\145j4\145\184\207\25Y\13K=\167\166]t!\222\13\252\208\210U\2329Q]\6\188\196\136\1592\225X\139\216D{D\232\180!6r\245\0053\15L\244\199\168\22\2163\30\226\150IK\238\224\21?\181s\9\191m\2\238\203\164\252\5\240\181\1925\185\0\188%\229\230\19\242\25|\2\174\200\245\135\220I\196\159K\148\152z\14\209\8O\243\130U\205)\5`{,%\232\14K\225j\188\158\131\144\147~\27\248=\25g\172\210cOJ\141;\228y\175\151r\186M\196\163\1401\198\251\176\19!j|O\254!\240\7\166\188)\155[\7\154\19\168*\7\245\6\190SPq0\231\3\24\171\214\253c\198\28C\179A\198\138\24\254\170\213\0137r\234\251:\232U\242\1502\20s\136\1628@\12\134\166\14\245\233\177\151]<!\229\194\221\192\127\229\20\255\137\25g,>`j\17g\225k\213d\168\155\17H=\197\216\30s\214\230\253\219\0\192VZ\14\165\202p;\138\239K\152\27\205!\183\202\199/3\226\199\2048\23T\152\25i\179\174g\25\140\26B\163Pi\214\173\208\2329\253\240\237\164^\179\139\212\158\254\156\6\192|\2320\2531CR\190i\137\192JG\184\10\236\23\195\255\208\19\150M\131\250\146\194\2v\211\231Fb\182\11\177}\135\0\233o\209\28\16b0\149\223O\196\171+\137\166\149\252\251^\17w\249\220\131i\9\241O\139sVV\132\176]\156\148\218l\30@$\2\147W%\191\233\11Z,\201\227sd\28bf)\209\92\150\27\7\1375)\17\19\20#\34^#%\145\242^\220R\6*7\224\11\140y_\136\168\0212V\197\248\203h`\20\8\249\2439B\1496!\138\17\25\166{\160g\221\31\175\209\213\227\154\201\142\228\179\143y\159\21^d\153\239\1)S\222\177\164\183S\207\211\229\129\190};\132.g\16\22\172\185\1784\20\138\20\221\152q\24\1814`\185S\136}0\137\24\160Y fL\196\144\13\14\146p\138>\247\200F\187#\16\186\218\4\239#\12Y%\225\143R\14^\146\253\209\3\2063\227\140\148\0207\136\152\0171D\179AD\143\188\26j\146T\0\235G\0025\183\160[e\173\205r^\234\1f\191\146\239\214\160\2216HfX5\156\21\220\206\183\27\141X\240\12S\142{\194\178Q@$\165\29bY\179\193\148\147(R\182\179 \209\128\1.\200\144\151\8\195H@\249\1\225eRy\205c\192\135\24~\135\226\164\164\199\203s&\18\149\239\249:\225\210\8v\232\182\180\240'\192\175\129\11L9@\198\249\198\168\162\166\182\223\239\30\171\235\217\245\151\226^p\195\223\211\163'\23\185m\8\201\171Ly\174\242\250\197\253\170\149\255\219\30d\182\137Bm+\196\146\9\0\129it5R\13i(\194\220\136\92\230\15,\10\186\30e\1577\1899\2\254\251\203\3\10-{\148\132\174R\172\2\0082\153\254;k\180\1626O \14\213\214#\143\245.C\223\177\3\2\15413\206\18\179\159\30{\165\26\243\229\0\235]\174\239\144\242\21\249\14\135V)xF\202ER\217\192\154#\1409F.FY\26aYb,F\156M\2\2346\127XI{\186d\15\131\173\13\218\159\16\213wn\202\17\253\20@\17\243\168\236\203\216\138\132\207\1?g\194\209J\228\230\206c\24[\242\242\220\147\151'\214\22531\25\199I\152H\4\252}R\238\147\148\226\188\132\229\15Y\169\192\14\241\252\167Q\188\130\225\8\138\29\146\150\24\139<<\34\247w{es\31\188\253\217\29\19\235\253\154\2\0.\242\159\173\188!\241\0@[a\218\172\170G\186\242^c\5\179\177\167\167\30\136\231\25\160\249%\3\142\11[\26[o:\19\5\213\27\34U\245\243\2545\139\245\159\4\6u\232O\1686\243\129\192\245\212Z\230\2i\25\199YD\0061SN\178\200I`\137\152mr-\92\213\156\171\163\15\191?c\133\181\198\26GV\2Ax\204\152j\140\143r#\128\200\242FE4Vl\220\1\177<\142\24W\181n\205\132\140\139(\142\144\240\18\3\190Bq\22\226\173\129M\181+p\237R\171G\226A\34VX\2247\140\249{\34V\171(\160t\14\154^%\2142\1\173\187\171\0270^\3Y\236\17z\3K\193\231WO\220i\209\145\213\212S(?\31\176\206|,\141\127\5xJ\140\127Df\13d\169\2311L\172\1+\186\5\0\138\215\217\224\16\203\252?\145v\239\144\155\191\142Y\19\171\150\132G\219\133\226\140\16\236~\185}U\170\16\199d\174\196\222\22\142kC\192\236C!\236\207Y\146t\141\193(s\218\252\147\150\1\31\166\193\238\250\147r\92\182\209\245:\254\20\159\154\201\182\155!\180t\184M\28)\175;\1g#\192\172\231s\152\245\2035\146\188-\207,\194\241\132\157\236\229oHy\1565~\194Y\158\148M\210v\141\244%\140B\143\2\165\174\208\20Z\211r\16I\28\152\183\2086S\177>1I\17\211c/}\30\150\244\224\182\128\244U\205\233z,{\31\254;c\25\184Z~\175M\165\161\175\157\152y\189\240:\208A\218\19\145\206\130W\206+\213{\165\188|\145\132\237$\236\150:\252.\241\182\145x\228\219\229s\217\198\2553y\207#+\5\181e\210\1816\130\198<\6\255z\151\3knf\200\29\244\171\182\244\189\194\29e\192~F\188@\206\136>7\147\242\144\148 w{\21\129\153\245\29\24\224\215h\222 bYR\136\219\5\200V%\157/R\137\140\243\149X\173\169\2104e/\0\129pAo\210\225\151{\13\15\254\128\143\1907\206\203\30\219\29[=\236\153\200ym\129\207\134\163\234+\181\208\237\198\127\229\218E\221\195<\18'\31\31p\7}n`\196\187r`\232\204\170\205\135\187\232>\222\153\8\180\206\160\11\15\131\8\157G\208\214\244\210\252~\234n\183^\245w\9;\24p\155L1z\204#s?\20\163\185\222\227\15J\131z\147\156\167\170\238\195\26\212\215\173\239v\28 \2152\7@\235\21{\181\252\5\167\140W\202x\135\220\133\226n1\250\189\242\222\250\155\148\1837(&0\29\144\189\183\234\1\128/\143\206\26\228ks\244\187\223A[\190\239E\18\201\2353\206\203\188\137HDqC\22\184\159>\223\149\210\2509\224\0\154\139D<.\145D\4\188F\206/\171\200=\18\34Q\11w\166\171\1611\225\241o\18=&\2048\239m\182&\195l\156'\200\130\204\182\189\225\234\1763\1816WZ\157\202\235N\231\201-\169\163\173\244\155x\140\241\172u*\202\229_u\224\223\156\165o$D\141\24q\136\17\135\172k\163\157\28\246\210\162\147\146M\159g\248\243\14\2\169[L\155\188BNT]\203\226zGL\156\158w\151=O\133'8C\194;,rHt\236\229,\132S\24\158C\177]@\224AI\3\202\247|;17\3\31\200\166\141\132\3\232\0195\0`\226\137\168BCO\34\139\208\27z\34\158\5\18\1823\224qa\243\151Z\234\234\190l\184T\237\253\92\134\191\212\158?\11rP\205\238R\127^\164\157\10\232\202!\198\192\136\220\153\8\0205\14\176\201Ye\1989R\222$agUU\130\136\1\167\25pS5\15\163x?\153|\223\231\28\30%,\31n\164\164\137\180\1642'\5\208\129!\147y \172u\2033\197\230J\209L\26ME\205a\10\153\1951\212)\193\180E\130\250i4\148\212 `\207})\211\29\19\24\135fGL\225\178\223\165p\19\225\227>\230\29\1\230\130\135q\14\24\205\201\4\12f\168\202\235\166r&\130{\210\146\182\134bd\24V\248#\139\92$\230_K.\187]^\239\2\138\21y\173\239[\4\226\16\248\0301\31\18\147\145r\138\156C\210\200\213\1834\19\19\175\3\206\221\180\245\231\139\27\237\227\165\241\167\236\162\199\19\34YW\1U]\168\165{&b\167\223\176\193+V\234\185:w\24k3=A\246CT\29 S\220fr\8m\226\13\136\13q:\238T\162B2\127\178\250\188\138\30SN2\224\132\0\192\16MF.}\28\181\20\219\30&2\9\140}s\162\210\164R\16\133s:\2SJC\141 \165\215)?H&\31\188\216d\5 \184\167\245\216\155\2118\3\21f\141)\182\159\190\2417g\236+\135ts9\147f'\156n\209\31|\178\247qi\196\166;2LU\30\34\183\128\192\6\234^\5\8%AX\228\2199\17}\198\188\207\34\239\11\0\236D\177@\2069\217\164'(\198\177]gy\237R\132R\154\240C\196\188L\198[d\156G\209\179\192\1919\162\172\1426k\1469\174x\139\34\228\239q\3\9?\0\190\18\16\241\148\179\25\207H\173|E\12\127\6\1723\229$S>\178\218\162k\209Y3\239\1596*O\238U\183K\186\133\29\216b\165\208\153\17~\179\142}\214\132\146\230\180\136)\17\253j\226U\145\138\221H\159}\172\241\2\154\181j\255\213\234\203i`\220[cZQ\130f\220\10\0\254p\135\230 \8\227mQe\133\157q\5\4nh\20\5G\0347\231\8f\129\144\255\211\158I\231J^\237\168%\12\0\243\196G\159\197r\251\244\149u\200\169B[\27t&\27.\1930u:#\235\2300{\164\219~\145\143o\7nCs\18\208(\166D\28\1444!\10L\11R\194t\223D\194\195$\28\2\1422\227C\233|\27\0199\13/6\0\16\232\153\24\146\178\155\132\127,%1\27\160\199\20\131Z\142\160\185 \205dcO2^{\202\130\147X\23\195w\21\167\181\231\159\181Dw\165\214\222.\233\214@`\2\227\196m;\8\9\210\180\213\149[~\23\154)+\252_\150\185S\244\1\127\1976\150\152r\128\17\239\138\22%\179\148\152\2540\145F\4\224N\5n\247:f\147\137/!\133\157\141h\246}\180\197T\195\92\129\206\177\203\217jJ@3q5\31\174\225\31p1\159\232\180\9\195z\34sQf\27p;\139\252[\169Y\31'\231\191\145\177\34Q\195\0021_\23\128\24n\210\23Rv\190\157\145\158\248\247\152\241\158\200\204so\34\174?F\174',\255_J-\221\159\158\244,3\14{\1314\166\222\144\212\169\1979\141\189\14\211\241\199\228\1606\235Jl;aH\5\143\145wgr\216\202\208!K<\2046\254\149t*\34\215\238i.\242[&\156\176*+c\135Sq\1\192\20\0`\159\11\176\245\243\206\204\199\26\196\208<@\211/e\153\134\172\245\2344\166y'#]+\167\240\170-\156\204\20[\146\218\19070cH\204\18\187\248\167\20s\18\166\192\223\178\193\129J\178\92\200\165o\1444\161$}\151\197K\223Hx\138Q\249\179\227\192+d\28&g\197\10\255U\163,\155\240\184\212\241mP9%\10\190\163V\24\28\154w\232\207\222\155\4&\240\180\25\142\222\18\208\182\157\181\225\14\233TA\231\233\146\137=\171\178\214\147Cn\239c;\143K\218s\159\188\175\223\177\194\147\172s@\142\195\155\6\134\139:\2065\217\228\195\92\202Fn\10k\92V\154\214Z\246\213\239EMKw\215\1814\25\183M\1\169-\142 \177\132OM\130j\192n\17\9\21\147\1475\235d\172VlwNL\1989\207`S\18^&\230n\169\22\220\2108X\163\248\247\173\192\173$|@\194A\224(9\23$\156\142\173R\243\3^\23\169\18\133\221\207\153\240\158\165\224+\181$\161y\13S\143-\159\182\12\225\212\31\163\156k\156\170\131\217\180\146\227\218DM&\230\2\0y%IW\214a/k\188\204\6o\209\227:\22x\128!?\0\190\1972\9S>b\202\233*\210\153#\158K\174\224\230\181\15/\152w\176\232gz:\234\167L\206]\157`V\147\183n\138\167eD\169!\22\18w\130b;K|[\140o\13x\154u\14\160YG{i\133\223\153\167\217@\241\17\9o\146p\15\197@\211\155\132K\2409\131\155\229\182F\204q\224}!\241\22D\156t\143\167\224\155\0\2070\230\136\211B\222>#r\230\9\2202\207P|\14J_B9\151@%G\205=5\216u\150\245\235\234\234\128\215\92x\146\172Rp\22\196\236\7\236\224\223\3\15\178\192\189\242\157L<.%\243\9\252\228S'\163>Gg\171\127\142V\25\18*\235\219P\14![n\160\194\11\223$\198\247[.\240\191\172R2\1\221\190\127,z\143\156\17S>\34\230%\18v\17s\163\168\13\247\137x\199V\28n\163\152Uq\159\213B;\244\216\254B\0257\2305\233\34]m\180\144\187\222?k\17\201l~\18\207\229\183\1\229\28[\2316\168\217\4n\1\0\17Z*8yu>\129f\194:\1753\228)\250<B\206\134\252\157\221\140\22\156\230\148t^\180[\141\20Ly=\9\182\24\172\216\92g\229\247\215*\246\222U\143\154\198i8\205\206\189^5+2\226\4\138\215I\217I\204=B\234\221\18\224\10\182{\134_\182\236\254\145\9\127\144\14\2105\175\131t\221j\224\153\5\134\182\134\15\218\18422\243\173\242k*pl\187\177\34\129\18\0\234\210\226\140\25g\248\0251\191\146\179 \214\2]\187\141N\217\164\219\247\221\10\182\142\218GU\155\170:c$\156>ID\6\236%f d\157\9\213\153\189\218\182{\248\134\219\1577\145.\193\211\164\28$\225A\10\141\251u\1\194\181,\243\189\134\225Ei!_\151.\210\144\247\159x\10\190\182\25\4\250*\225\160l\193\153\171A\169K\184\185\215\30\174\152p\212\27D\155\7\6\211:\159\171\3\128n\133\182\159\169\136A\2290\223\6\195\1481\199X`\5\184\147>\1830\225\148\151C\135;E\181\151\10\184=\252u_B\217\166\156\178\159\132\187$\5\184\149\162\15aDq\24\204\139\140y\167:\232\164 \34\215\188\241q\27^\222\31\238%i\150\182\175\150\168\212\6\227\178[4r:u]A\17\155\28\206\219\248l\29\0tkk\34(\251\12\187\17\239\176\192\27\192\183X\224Q\2149\192\140\243\158\20\213\29\150A\227t\229\1583\172C5:H\251\34\135=N\204\11\244\216K\196\0189\23\153r\146\156u!\194\198\149\92\2155\252QC\193\231\14$\189\172\199l\127*jT*\142\198U\163\154\214\22qw\192J\224\243u\0\208-\230\10\192\220T\192H\12p\146\25\191\151\214\213\135\233\243\172\140\10\211\129\163\201\253C2c'\26\176\129@y\3<J-B\206*SN9\158\186d\193k\1\143}\214\2258x\168\201\181{\210\177\159\18\216\18oZT\169l%\165\233\0\160[\155\17S\182\7\209\178\173&\172\242\10\187x\29x\132%\190\202\6\239\144s1 \239\246GUG\222\248\184\16\16\244\172\206\196\196\235 5\214@\206\169s\30\132;\34~\218\0\161+\223E\250i\165\4MA\145\9\170R7Mk:\0\232\214<&\192T!\167\1553k2.P\168\238\134(\238#aY\0\192\21\190\184G\194\249\186\131\216\155#Y\206@L\189\211\169\18\167\187\209\1410\166^\3\2044x,\221\181\231\245\217\210q\243M]\129\2508\169M\7\0\221\218J\19\148v\188\186\34\161\199^\153\11\160\129\147h\233YW\213M9\207bOj.#\1##\207\0106{\138\177\132C\205a\1686\168\228\206\168:\247<\136\172\245l\198\207o\148\230\158\208\2531V\7\0\221\154_\9p\195\127]IT\23\185\159\162\25\232\4\235\188@\206\1700\213\202\170\2097\163\129\250\249r\139\192\138\229\156\197\204S\17\198\206x\182\230\168:\0298\27/k\156\199\248\197\208\154\92\210g\236\0\160[\155\135\155\1989\240S\139 h\157\1485@W\185z\217\254Z\203\129#kN\4\158F\2228\210\215\162e6\175\180\2408\1953T\176\133\1889\168F_\193Y\145\159\203\213\1@\1836kz2\206\20\168b\136\235\152\21\158g\192\211\192\15\25\242\215\164\236!c\133\9\199\165,8i\155E\2390\213\166:#\177L\19\202iK\185#\139\13\143\1713-5}\221\25~\7\0\221\186<\137@y6B\25n'\0242&\156\224,?e7{\128\239\144\240\0\9S\6\188O\159\255\2059\158f\194\7\150\174]\205\237\1724\22\201W\252~n\213\185\219\26\200LcrUg\248\29\0t\2352W\1j/[\146n\17\154)#\14q\129\191e\7g(\154x\34\224F\6\252sv\146q\154\159\160\25m1G\181\219\148\195\167K\187\7\162p\149\170\247:\0\232\214\231\138T\210\2\3\229x\171\153\180\9\23p\176\202\203\1408R\157\132\179\200\151X\228\27\141\30\130\173\19Vm\236v\232\175:\163\239\0\160[\92I\225IA\206i\25$ZPr0\171f&\231\228h6\170\240}\204qVyI\154rV\2b\162\143k\188\157\145w\0\208\173\207\152\0124\150\4uV\25e\209\154\154XC/\13\154)\27\92pD8f\206\129\159\221\234\0\160[\215\4\23\224\30bj\139\132\202\201\1834t\3y`\148|\231\213;\0\232\2145\169\5P\214\220:\127j\13\222)JM\239\223\133\244W\225\250\255\185\191.#\10\177V\203\0\0\0\0IEND\174B`\130",["TracerStars"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\20eIDATx\218\229\157?h$\217s\199?'\247\15^\195\29t\7\7\234\224\224&\176a60\204\4?\208\4\134\155\131_0\27\24\164L\250\225\224\228\232f\179\213E\167\5\195\201\217*1+G7\27y7\242*0\156\194Y\248\129\165\192\160\2014\129\15\250\224\12-\184\31\244\128\23\250\5:\206A\191~\253\250\127\207\168%\27\220\130\187\213\168\167\171^\189z\245\234U}\171\250\163\223X\235\0185\127\147\13\223\19\2449\161\7D,X\226\179dauD^\182\250\190\207!=\198\140\16\8\2\2\216\218\136\188\147!-[\146\143\175[\2069A\16\176d\181\30\3\9\27\14\19D\237dTII\34\137\144\220\178\226\167\152mk\237\199\244\216e\132d\190\214\184\243S\181 \136\255\177\181\1\3.\14\30\238\134\228c9\92\224\199\204|\244\219\186: \16L8\215\163\145k\170\174\2000\179\1\0031\11\171\214\218\223\176r\1826\152?\169\201\183g\218\169z\218\214F*\148ju[6\14\171\22\174\181\161\22\175s\245\1532\198\225\180Lr\22\15\127-\153!8S\228sC\248\232\183\135%.\244\226\245\203e\248X\12TN\225\214\3\139_6i\208CK \149D\133\250v\205\128Xw\189t\203\128X\127\217v\201\128\200\177\208j\175\176:'/r\18\16\245,l\209\181\4\134\188\196E\232\31\140\127\167\159u.\129t\171\1428`\201\5 \137J\244_\170\187e\247S \16\216\0\156\16\224+\241G%\147 \31j/\176\181xg\28rK\164\152\176\213\167QQ7\172\206u\1926XX\169i\144\1349\242p\185\222|;nZ\1\130\129\254t\198T\237\252R\141y\194\14Oxjj\134\213!y\27aLB\172\11\167H\34<\198\12\148lfz_\236\136\129\252B3\21\206e\138\164g|\0181\203\174\12\1713\242\241\248\157\156!\242r\247\159vi\9Ef\2499\184\5\242\249+\224*\191\12\183:Z\253\14\2\7\7\151\131\154\187O\138\150\192\234D\248\14\2\23\193\148'5\223\184a\165\237c\135\150\208F \24\241\188\241\176\246Z\155\34\217\149\14\196\27\203\148}m~\170\175\235\135\217\13\247\184\225\16\155\2000\179\229\2150c';c\224\29cf\4\216-d\240U\153\223\240\23\255\176)i\139;\0~e\193\5\127\194\2263~W\251\141O\249/~\230\3\191\34\129\187\248\251\245.\153\168q\181\179&\200\193E\224\241U\237:\128=BV\132\172\146\243a\145\1Q\195\136\2049\21Y\22l\28<\28\142k\151\226\179,\3V\133u\171fI*[.\13\191&\249\183 \172\29\127\196\19\246\152U\155\226\188c\153%\237\2AA\14\201o!.! \136\12\133\140x\205\231<a\27\27\176\129)\239L6\173\138]=\190\217d\192\225\7\158\170\175\202R\1757\4lV\134\7\4g\220r\1959\18\2323\224\9=\2220\1703D\130C<f\134$l\160\207K\34\227|/J\228 \144\132\8\150\154\192\15,u8\34\34P\174\234\0/}\146Ub\219.\184\230+\2069\215,\236\178\167Fk\151\0305R}\16\132\138\156\141\207[\164\250==\164D\138\141ZS\252\3O9\224\128kf\216\2363$\194f\169&GV0\145(\167\15\216\132\28)\2422\227\140\230\190k\149n.oyJ\132\205P\145\142\167\193\199V\218/\11\254\190)\131\216\229\250{B$+\162\18\134e\245n(\212\13\129\246eR\151\218\199!B\16\233E'K\205\148\15\28\227\171\173W\150JL\255\158\154b\1X\8>\225c\92~15\21\128?\3\255\201GH~U\159\220isl\154f\248\4\135\127\226\142\255\230\3\31\184C\26w\129L\140p\2172L\181\254\182`BBzxHC\15\1688\134\222\240\204P:Y\127B\182J\2076\34C:\157\201)\151\156k+X\165\138r\157\3z\186\23\8e\207\183qq\180\185\140\183\14\244\1292^\136\207\184\209\235[v\19\160\16\160<;\135\19\188\140/\15!\146\0pq\148A~\198e\133z\137\245\194\154V\206\139\31\179\131\7\0048\134Au\149\161\237\1\1\215\252\212],\213\202\249\237\30#|z\165\14\230-\167z+\141Z\7\235Y/D\227\179D0g\9Hz:\200\28\242\30\159\149\182l\178\11\226y\6$\240\1429}\2\229\235\135\244\24+\187~\173\200\175\148q\233\132|\234\148\154Kg\137$b\197\138\21oHr<\177\240\179\228ew\12\164\145\252x\221\175\8\9Yq\203\12\27\1840\230\190C\242Y;\128\142j\217\25\247\228\29\130/\21s\171f\219v\31\9$\15\222Q#]!Y1S\234\23vO\190\220\31\144\28\178P\246/\2\206Xdv\181\14\201\23\167\0v\153\208\231\150\11.\12\231Q\150\187\19]N\129\212\230\230\22\8\9\8u\130)I8vN>{0I\213\238{\190Q\190\92\2548\194c0\0#.\31\131x\25\3e)\135\7#^<\27\138\1422\133\0273Pv\14\228q\25x\244\203\218 \23$\31\198\14\180\15S\136\199\157\130\242\181!\31S\2\9\249q\247\227_'J&\216\167\223\25344M\129\2081\131]\28$s^\19t\185+\180\149\192%o\128\171\204\14\249(\20309\132-\241\233)\16\130\252\223Z\5\158\2\31u\186\14\218XB\145\137\28tl\140\218\153b\241p[T\219\189@t\138\171\185\199f$\186f\195\234\8)!6e\162\206!\145\181 \5\129\171\253F\185\1854\182*\192j\230\255\171\130\185\207\141;)\1375\173\201\128\153\1\165\244\209\34s\215\152\29\0142\204\154\224\4\177.\3\233\131\29\14q2\172\20SU\30\1758\1\14yE\207\184c\178\2546\181E1\253>fX2\0263C\34y\193\30\146#\190!\208\159{L3:\0346\153\2\27\135>\251\184*\31(\10\250a\243\157\146\208\92\5e\227\191\29\240=\30\2398\204iQ\3#Vf\1406\130\17\146\190\145\164\17zCJ\166\196e\206S\224B}\30\135\162\223\176\228[\142\240u,\185\0203R'\1\155mv\217'\2\158+\231CT\1284~`\27W\161el\197\21853\130\18\204\140\168SKK\147?\224+<\164:\146\14\25#\153s\198\178t\129E\10\162\225\234c\188\0\230*\208[\134\25i\176\132\1467\0923d\135>\18\129\207%W\220\148\196A\211x\178\201\1300,\162\25W\221\225\194Hi\201:S,\241Yq\201.{\248\28W\198\193\204\12\233\140)+\21O6I\219@D\159\9C\22\202\133\171\149\128\25|\190\224\0_\135\171\164\129\128)\155\2013\142T\158$\155\206\220e\132`E\200+\1748Kp\212\205q\194\8I\200\185\145j\200\143>\207\194Kf\6,\199eW\195UB\2`\201e]b\219*Q\147\0115\247&\0\135\154d\228\161\10eO4\233\132\153#\198\156\214\0075\173\146\252\223\235\92$P\20\2yy\169L3\201J\12\196\196\219\204Zh\144@\194BP\178pD\14'U\167\154h\196L\154\180\171<IX\165\153\175*\168\138Xc\171\157\171\176nT\239\31X\148'\230\139`\21[\165\232\219\194\250\223\232\8[m|\205\170\240\239DA\2441N\200A\24'\196\186\241K5\254\134\232\162\213\2\168\147\162\3\28\246\212\25\153Fh\1359\250\181\157Rs\252\182\206%\29\180$\30\143_\26\250/7\241\138Ef\230\167\173\137\1636\165\150.j\253\20\196\163\127\190\22q2{\194\198\168\218X\249\1829a\190\1\249i\206\155\20\2351 \244c\230\27\141=N\255\165vC\172\1274\19\218\205\156\176\219\0\204\169\186\142\240\9X\17\177\170[\136U\12\196L\184\234\191_0\166\223\2+\149\189\14T\162+\172[\142\245\12\164b\140aJ\187\185\253\174\254\186\225\133\1[\170\144A9\148+E\6H\238\248\149;5\134\5\127\226\10\193g\173\24\248\148\15\252\168\190O\0225\208\196@\202B\194F\204\196GH\238\248\137\143[\1780d\206\159\213\232\179p\135\22Q\178\180.l\133T9\179\248\191Q\198S\174\191^6\221P\135\166\187S\92\223\233\217\251\149;\165\3\227\18\235\255\158;\238\16\25L\157M\159\127\227N\13\232n\1470\0299\232NX\138\24\187\230\138\200p\227{\244\241\232\2250\2269'\155\237\134yk\158\194w\242\21S!o\213bK\238\190\229J\185\181\14\195\2056\163*\20\161$\1941`>\0\199\10\158\23\21\16$\18\159e7\12$\15\141\193LK\131\129\153RSY\136#F\25\127P\222\159\1\169`L\210\0\168_k\239/\158\160\149A\186ETuk\163\202\169\8_\17\00995\200K\14\2161Fnz\196\242\254\12H\163Zp\161\183\156\20\160)\129\129\242\24e\166\34Qv\27'\140\16\132D\216\204\212)R\2\219\12\25\2240\198\230\134\247\2504\216q\157Qb\11l\224\1343}\162\132\30;\244\1\193\14\14?\181Mk\172\31\170Mv\202W\156rk,<\161\236\225\130\147\140\6t\30\170M\188\188\23\25!'Fj\2015\235T\163n\1449\21\149>\158\0F\248\134\240\229C1PL`\148\199\153\229\195\228\142E\195\223\214\202\170l.\129\142\10\132\173NJ\27\239\17\174\1836\170\171\169\203\34\201\135\206\152$v`\196\165\242\142\162\251$n\1826\172\169\178\217\199S\0019\215(p\188W\184\190=#6\130'\140pp\216U\229\13\238f,lmX\212\181\131`\7\151\9\30}\4\251\153\24\146x\136\180]:\247\3\6\244\212\140\187\186\174\224\5\129\198\146\175\161\13\235*\161\171`\1751\144\223&Bp\131M\159\207\9\141\144\175h\203\194\186:\16\242\146?\178\199\28\151\21\199\156bsN\132Ti\30\251\2252\167B\163\143\227\185~\199\27\22\12\152\232\172\138d\201\130k\22\235L\130\181\2306\156\1386\192\199\163\15\184\202\18\184\244\17\132\218]\235\128\129\34\130\92\26\129\168\5p\141\2056S\4>\255\172\212\176\147)\16\141^\145k\248G{\236s\196\34\147c\184\199\20\136\6\140xzF\140T\6a\206d3\242u\133Nu\205\27dF+\34B.5\254\146\251lF\217\252`\28\132\255\130\139\2\217\162T\222\230R\28\247P\194\212\220\130\224[l\174re\154e\136\129\203M\225-V\165\181\143\215\251Snp\140\227x\186\16eEo\9\185\30\18o\171D\2\7l\171\224\252+\224\137*\231\181+\155\28U\19\16\205H<\171\228\11\30s\149?s\141F6\171\218\186\146\244\251\178\212{.+\143+\196\136,\245\179\228c\254\154\223\2331\255-\127\131\205\29+>\232\184Q\181\237H\158bN\171\197\239\249\5K\21\3e\190\191UQiu\157\139\253\30\242\170!n,\10\129\222\244\199\229\235\170\168q\213nx\150\251}\198\151z96\21\2\231\127l\246\23316\10\133E\2212\140T\31\9t.0\224\136\192(Y\147\13\29\8\178\201\188]\246q\9y\201\130Y&\149Q\1545K\190>\214)h\155\165\138\2456[:\193\136}^d\166c\206%#\246\217\211O\1695D\177\29\155\0027\156\179R\145\2066U%\177x\151\2361\212\1651\182\250\203\130>\135,\184(\218\13\171d\252\17>#e\138\15x\3\141\133=\194P\224\144\30sN2\225\220\9\19\220\130^UJ\0\206\148)\150\132\140\153\182,\236\137e\224\227\18q\2045o\1\24\176\139\173\140\181(\230\145\173\202PT\10D8jQ_\144(\159\139\207\16\27\24\226q\201Dk\210y\19\130\162,{,s5t\178\214\2\216J\11R\235\177g\232\130\223n7\148Fh\186=\152\217\92\245AE\246D\180\221\142\171\224y\178\193\2\218\186\17F\217u\129\192fU|\178\213\1@1\29\189\131`Zz\207J'\130e\183\253\7\178\227\2478\203U*&\215s\195\219\200\236\28[\0296\3\218\173I\208\184\156\20\240\138\0291\144l/\1758\172E\139\184\188*\211\145n$0\228\223\25V I\210M\206\229_\186/\241\16\170k\165\135G\159\30=z\170\212\191\138\141\167FA|g\12d\129\14\2\215\232\185\146=+\10\2\158\153\12X\1576\128\139\215\184\163\170W\19\215&\208\185\199l!|': \141\20g\92*\25\215e^\168\232Y\128\207\138[B\163Z5\179\177wQ\230#\10\25w\23\193;\34lNX\232\236y\148I\222t8\5\249^\20\182\154k\143\27\5g1\183s\217U7\158:&@p\201\30\255\136\212\24MY\30K\1816/\218\174\169\191\143\3\24#\22\218\157\171\220Q\173\154v\166\242\30,H\222\27\221\23j\182s\179\248]l\146p\168\133\191\203\230g\165\12\1966\189\175\18q\155\179P\150Qi\204\156\166\129\137=\198m\1927\13M\129\201\168]+8_\210}e@\196U\166\187\204}\154\2\175\25)\181\233\2270*\244W\227\225\11\30\5\219\140\217\165\167F\190d\206\251nK\186\154$\224\2093\16\1\30O*\92\171\7\147@l\197\7\156\16p\148)\242\127$\9\160\186\12\132,Y5v\216\162\251b\183$\7~\197u\14~\240(\12\164\231\161\185jf-\31w\21ti\138\239U\254\207c\151=\151\213\158?\34\241\255\19\149\215[\252\127g\192\218\8/ \31K\7DEo\186\14\25\177Z\22\187\138F?\184\189\175$\219I\192\236S\215\163\175\130\172\178\196P\201\251\180\15\183Zt\159\181\0250R\29Fm`\27\143K\131x\179\28DA\2-{\213\10]\0\215Wi\11\9\140\233\25'\222f\22R3\239\228\218\10\214\214\23\152\192\230\30\174J\208\10$}\1885:S\155S9\225\150\203,\211M\203\208a\194\24\135\136\239\184\226\2\176\233!\232\25\5\92\249\172r\213:\18\12\9\204^\197M\208\238\9\135\12\128@\137\205\5|\253*\132[\174y\143\1599\253\148\227\170\226\167\245\24\177\143d\166\170\207\148\211^\142+\142\179;?\243\158\5\1\159\2421 \249\15\150|\198'|\224\14\139\143\177\248\133[F\252\172\228x\167\243EV\225i\127\224\136?\0\130/\249Kn\249\185\190K\1670\252D\129\224%.\199*{\232\240-p\198O@\196\144\175\248cY\224\1614\27;SM\3I\219\8X\173\142\24\190\17\3\142\240qUg2\155osg(\179\230N\22\20\245\154\219\188\191e\213\180=\144\153\170\1694\128\189\160\167\136\244q\9\25\196/\133\201\21\197MX\26\145\243XI/\138\13\20\170\176\229\150\158\209O\152\18\224\243#R\161\204\3n\145X\8\142\249\132[$?*\12z\2\225\23\252\158\191\227\175\248\192/:Gx\199\29\183\1724\206\188\149!\146x<g\4\156\25\174\250\10\137\139`\132\135O\196\1289\159\179P\209A\9x\236\224a\179\163\26\168\215\236\167m\246\130C\163\181i\218\24\214\225XU\155\198\15\156q\165\1951\0\135,\181\209a\211\206\237\241\204\2052\240v['\246z\170'gR\153\1565G\239\218\229\27\170\151!\21u\245q\237\2136\175\176\129PW_\187\4\156\171\26\1875 ~V\163\19\146\175\157\138\19\19\187J\18.\1\30+\34N\212Z\160\6y\211\26\194Q\197@\218\24\248\169q\146v\17\92(\220\189\189\174\215dU\2XD\161\1483\198Q\197uwd\154'\218\10\212c\150<\203\166\247wT\161h\132\22uQ\3\18\9\20\19\249;\188\203D\150L\168\139\168\147\132U[[j\23\180\194\193V\189\167\201\161\14l\133\184X\149\140\187\166\2\223*\169\148\27gjH\150\4\153\12b\175\162\246lb\192}\132>\240\139\138\238\1985\237\1]\254u\163\242\182\1443\163\174\204,\238\168-\244\200\30N\147\13\248\7\188\210Rf\26\234\14$>\11\174\141\240FdD\203KY(2\16\167]\222m\244\214.\147\25\31\159\133F\152UF\157\170\24p\249\254\158,`4\31]r\205\1387eUw[\165o_\147H\158u\214{\201c\204\145\241n\139\218\8\1370\210.\219\217\6\223\247\146\1933\150\229\136\219\173\138\211[\220\16\243\176\19\242s\14\240\171B\127[\165\29\203#\149j\185?\11!\211\250\14\4[9/x\168\165\144d\250\166\247 \127\2053\245>\151\202\200\227V\206\6|m4\240\144\170e\234\241\134\228_\234\14\4\178:\246\154\15\215?\193V\239\34\136\180\1\0096PF\159)\11\3\234\221\170\23\141`\130\224\11\163\217I\178$\151\10\220\22\208\246\181\10'\170\221\172D\22\222eR\218\139\166\207\136\9\219\4L\153\176\228J\145\140\171\11#\21\188\0153m\148\171\212\238Te\139\19\232\211\215|c\248\6\162,o(\2321\160\167f\234\0096\18\159P5xI\220\142X\34v\131\9>\2055L\143wO\187\202'\176\148\198_p\137\203w\0129gVP\154\137\6\162\172\26\12\180\204m>0A\176\203y\155.\28\146s\134\156\2335\144\194-FD\220*\160\159\175\26gS\1\212H\153\1520\166GD\192!\135\220p^\134\166\1782\226[h\139%\0137l\164Z\135\0115\199!>n%N\34\34){Y \2333@\16\176\224\166\188Z\217\202\248\174\129q\8IW\199\231\185#\136[[I\224r\171\164\224\227s\193>S^\1764\242\231\162\2482\29\243\237\1552\211\218&.\234\136\211X.\18\193\19<\220\26U\244\12YDD\92\17h\242\13\134H\150\182\191\241t\253\128\163W\3\192M\133u\235\231\154!\221\168\10\228\138\0\142U\226F\155\167 \216\205x\199\241\2317\188\6\4\211\18#\179]\136\136\158\150$qE1B\34+\142d\163\1564n8\213\19tR\210\151\196+\156\138\130\146>/Z\23\172\202\166\144Y\129&\142\197\177r\171\34%\161\25\151\185\205\202\173\133z\155\1\156V1\162]\13\239\189\225\212h\28\158\128\189]\22\28rR2\238\34\6W\24\241B\193E\204FS|`\160\230\2524\211\181<\210\147\34q\144\28qhLE?\247\34^\153\11W\218\236\168f)\178\170\25N\226\23M\20q\223xY0\153\245\156(\211\153\154\138Hg\222e\169n\197\7\191!As\1686\174\163\158\170(y\241\132\131\1\219\1458\92\177\199+<`Pa\249\147s\167\1996!n\252,\171\182?\233Q\14WZ\246\130\8\243,x\192s\158\226V\194\192m\6\12\24\3\146\9\151,\170t@\150\190\149\144\146\213l\194\151\4\146\23,\152V\196M\199\2363T\205\194@\224\177b\209Tg$j\163=e!\13\232\169\150\7\178\244\229K\3\246\233\177\228*~\233r]\210\170]\199\202\170\204\179\204)\160\25{\248\158\165j\146R\187\12\229\198\149\183\178aJ\151\169\195fu\250n\211v\1771\201U\23\168\218t\254wK\222\2Q\22+K-\201\92'\189:x\189\224\132)\30\231m\27\30\228_Z}\223\220\177\203\16\161jP\219\231R\5\227d\247\176\238}\240>f\202\172U\153\155\169-\3\150q\218k\235\158\170'\161\21y\1451\198\14\14\159\223G\2\162\162\216\171\205\0048\140\25\19\226\209g\129\252\31^\243\172\209\233w\170\0\0\0\0\0IEND\174B`\130",["TracerEqualizer"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\12+IDATx\218\221]+t\29G\18\189\1533\160\134\205\176\8\6\2382/\147\224\194,\20[\179U\152\196\34&\193@\135Ylm\20\195\133\161\9\147Q\142\217\10>\168e\239\177)\246\22\204tO\255?3\221\227s\210\231\196\142\245lM\171\187\171\186\170\238\1895\223\156\225\24\4\128@ t\243\255\171\159u\242\211\233\19\6\192\243\175#X\249\187\203\215\196\231\214h\225\30\226\241\189|\1609\189\229k4\255\202\243\164\212\199\143\0N8\202?'O\0\0:\220\226\22\219\1993\238p\4\207\1474F\227\217\128i\13J<~\196\21.\1415\140L@\140\30\165\198`mc\210\4N\24\11<\188\3pXw\6\128;\188\219<\1\194G\188\24\214\161\140o\206~\27\24\208c@o\156\237\156\193`\156p\4\227\136\147\219\16\219\132o\2\255\17J\248\151\144^\194\185\9M\210\34\210\202\197O\24\177\21\2487.6\159\130\27|vy\128\148\21\248\17\23\5,\225\209\240\153\25\142h\152\205h\219\232S\183\128\172]?\20qC\7\249\221Y>\131\237\9\232\215\203t\5}\194w\184\244\237^\226x\197\253\252\221T\251\144gB\248\1\146?7\205\203>m\1\201\139w\173\31`0\198\217\11\140\202W\231UPW\160Wn\255i\26[\30n\31;F/#\132\147X\129\214{\251\211&\31`F\10\189tES\132 \29\147\186\2en\255\180\8\225\173X\129F\11?\246\25#\174p%V\182\201s\156\197\6\217\142\136\139\220\254\169\17\194\255l?0\22\185\253S#\132\255\234~\128\0y\247\15\138?(;\132W8\130\241*\188A\163\197\239\167\249c\246\5P\133\30\127\148\206H\217\2\158\3g\200\223Qa\13\198\249\241\214e$\1883\131\240}5\131|\198\189\204\163\216\127\29\223V\180\2557\230\2306V*U\215\31\12\254\128D\28\188S5\127\208\185\34\140\182R6\16\202\16\180MP\243\2\2\161\1990g\4Tt3\132\9\158\230\12\129\2531!c\215\209x\178\162\218\23\17\185\207\192\244\229\159pU\233\209\175\184F\167F\132\250u<\133a\151\184\170d\7#.\240c|\11\134\170\215\240\16\159\192\161H2\18\206\17\130~\224\5O\248W\21[ |\198\7\127}`\138\9DU\160\188-\240|\217\159\212\203X\223\2\170\184\248\156\227\7\186\10?\191]W\244\248\1\194\219\170\225\2493\238t#ov\139\6\150\154a\167\174AS\1736\152\24\0174Uj\131\225\136`\244\159\1\6W\205\14\8\31\241\197\23\15\144\146\162\147VRP\243dJ49\245?\177\255\147/\24e\128\238\12H\160\160\4\2305\149V\172X\162\222\209\152\2\207\147`5 i\29\238\130\141\226d\151\153+-\9\200\146o\178\177:\2063\1922-\209k\164\140\1\0\225}F\205\240\6G\137\149\216\254\144\195\181b\178\254\212c\192\3\1741&\187\234\3\174u\159\239s\201m\196o\211\28\191pf\205\176W6\147\243bB\223d\242j\134\135P\129:\175Z>\157\141\17O\0255\195W\252\144:S7^\224\130\240\134\217K\244^\139\16\6x\148(\1\151X\1\17\195\0301\224\20pI\250\227\199\180\13H\223\2\150\190,\228\15x\198H\198\244\18G\155\232Z\150\194\197_\236\184N\25O\248d\22cs3\163\152=<\6\255\214mn\146\215 7\174\235K\0005\185\19\160d\12A\133\231\168\140\25\170`\245\148\182\135\238\132{\188(Wn\1946\164\251\1\17-\2510\4\150\247\253)\6\217\231X\1Y\197\252pL@\138\225\30uld\221\10\144\130\162vJ\200\18\15F\18\139\158m\18\2240\224}v\205\224\21\2550\226\139\149V@\192\138\154\193\136\11<\248A\251\244\9L\209`~\205\160K\17344\201Y}\183\162\22@r\19W\157\129\229\31\31\178k\6\132\207\248\4(\229\239l+ \141G\208eU\14\151\170`\212\18\154\168\9\14V\158\144~\14\18\0\1446\178\252\221*\252\148\20\202\206I:\167\20430y\191\203\224\237\1592\158\240\148\127\6D\1588\224?\248nsJ\2507?\131$n\134%\234\5}(\185k<\149\226r\12\130\209Ht\200\191\5d$\227]\244\246O\25\247x\145@\21+\9\176\167>\176$\227z\181`-\141G\173\8\140\6\245\207A\225P\25\132%\25\4\29\198\25\194gIb0\204p\201\127\250\249\1936op={`q\200\34N\128\139A\177\238\222\199\1708\193\3\217\212\195\10\2048\129\92\19\232*b\5\2228A'0\212\197\10\2128\193\184\11H~T\11+\240\198\9\130?@3\127\160+\142\24F\208\195\214*\212c\151s\160\241\7D\224\177\1497\149\19'\136\2310\2068\211\185?_\158\2558\2399\2548\255\243\220\159\233,\173\224{\236=\254>\173t\243UXD\176=\225i\231\9\144Ib\249\1327\5\130\175\244q\154\189\129\244\3=.p\1B_};\166:\218\171\240\4\141A\177\169\193 \178]\145\2Z4\218\227\2479\144ZP\166\231\5\15\213\163\1\193\34\24]\215\241\155\234\209\128\131E\208\236\194\28\8D\4\205n\204\1\15\139\160U\2\232\151\234\209\128\136\8\158\236\188@\196\3uoD\16178\201l\17\166\31\24+\174\128\19Ml\172\191\130]x\181\30\220\176C\25E\1\130\136\226\151Pv\92FQ\128\160\218 @\231C!EAF\197\1611\2\132\195\14>\128]\156Rq8\158\10(\10b\136\226\168\30w\181>@\10\30\160oD^\174\204\14\246\128\168\149\176N\234\181\11\20\228\149\247u\154\1980E\212`N\129\149I8\174\227\133\216kK\155\186\144N\198\203\31>i\22\207\22\187\194\201\31`\7\143@\20\26\175\147)>\19\127x\244\130\247Y\252\129\165r\242\156\236\231:\220\226wY%\14\146\186\218(\239\139\230o\250-\214\178\133x+^\192\153|\227\133-T\12=\207c\0249\216B(\0\92\246\22pG^\242\142\197\22\218\138\158CJs&N\137Y\251U\185\3\172\193\150(\201\31\0\142s\1\215E_`\205\207!5\197\201\229\15\8\179tU\144o\164p\131\203\195\247\172y\201[g\212\240\168x\190\228\216\170\1Vr\2\1872\216B\147\28L\199Q\0045\175H\142\171\219\172\178\179\184\166]:\196IW\168J\26\169\12\127@\215\34\1869\4\186\174p\12\196\4+V\192$0\1849\4dYL\34\149\167\205\228Q\233\184\10\28\29\8\132d\10\146\248\195[\207\192\244\243\254\154\153/\220\224s\202\0264\137\144\203Cv\190\240\152\130\157\199&\176|\131\252|\161_o\134\228\176\255C\17\181q\2\163\146\172\223\215)\144U\1811)\177\160\229\27t?`\199\255k\20\200>\181\177\139m\236X\1R:\141`\165\2\217T\27C\235R\162q\139Z\15g\160W\210\147\92\5\178Km\172c\200\28\210\23\148\224\12 \157K\208\1963\248\130\227\214^G\23|\223\239W\29\176'\192\224\1385\130\209\198%\220z\195Zu\162{;T3\9\12u\240C\21/4\242\133\198I\2387\148\177\5\202\243\172}\223\136\21\140\133u\232\228\195\10\92g@\92\28\215\197\229>\207\184\207\185\142o+i\142\19h<\152\147/\212\215\28\187\196n\181z\17\8\205\177\21#\181\142\232\183\134\246\152\240\17\7\208\172\236\14\244!Y\238\194\190`\23\0026\136\255\158>$K\216Q\135G\208\205\146JG\31\18A\222U\185S%\241CR\2282\163tG\1800(\196\3\127\173\140\21,9\195o\226\20\168,\154\135\234X\129#\226h\162Y\127\229\168\160\9i\130\177\27n8\153Jm\172\192\169B\210qC\170\16496\27\129(\184ak\169\1\143\210gS\181\199\143\174\188@\237CB\213X\4\163Y\198w\245!y\168\216\127\224\173){\180\227\1297U\251\15\220~\253\254\3\28k\132\242\213\250\15\240|]|\169\218\127\224)\214\135D\23\244`\227\189h6\16e;/h=h\17\225\164\212\4\177\129\216\172\226\7\14\28\193\13\219\177\162\188\166\34\145\144N\147b\191\246\156\148\252h\10Q\182r\203od\15&\184p\132\198\139\11\132\144\129\188\187\159\181*QB\129\130\149\201l\143\17\34\10\228\166\168\218x\133\2\185-\1686^\165@\246\225\5v\149\156\178tF\170\2460\1684j\147\213\198\233F\185@\189'\133\153\148-t2\133\204\235\156\208T\21\10\148:\218(Z(:u\189\207\198\11^\129\18\234\251\181\254\224Q\0186\130Sh\146\200\151\92\15/h\214\222\227\165:\16\180\21\186\15\168|!l\197\13I\147\253\13\193\204y\133\2306O\248<hD'\242>\254h\193\248E\26 \0Gt\18\1 \175\205\232\13\16\185,\129\161\3\227\219h\255\1.\223\127\128\21&dz\255\129\194\252\1N\180\239\10\253\7\244.\190\135,ua\0173\132\210\165'\165\255\128i\1\27\204\208\212 \134b\3[]\152\196!h\147\144\243N\235T\20\239?`\150\228h\221ul\226\136\225LIG\11\217\135\19\230\246\31\216\134#F4\199)\218\243\173\218\227\160\2308\213\19nA\15\250\152O\12\241\7\22\214\208P@s\236Q\160\155[PV{\172{\5\167_\8\241\7\182h\143\221\154\227HvL\197\181\199\139\230\152R\248\3pVH\214i\143m\205\177\231\141&m\181\183\151 \248F\147 |\127[\181;\161\177\162\141u\0\251\202\221\9\13\230\186\221$\147\255\220\253\138\15&\189M\197\13{%\250\239\171\148\235\245\138\129\0037\236\148\184\191\150\236\215\160\248\181\154\132\161\166\210\138\2281<b\176\223_@\160\138\252!;Nxg\246\174'\244\248mG\217\235_g\18\180f\134=\2405\223_\176'n8\186/\163\31\240\203N\216\241\253\226\236\246\212\27:\223_\208Z\180\141\161\146\2487\249\253\5u\219\231\143f\213\1765\16#\172\168\8\230\170\13G\191\226\178\12B\16g\14x\129\2032\8\193&>amo\144\16\15|\168\200\34x\197]\138\212\235g\208\204\34*\31\15DA\171\250\23910\156\92\227%vS\197\135S\136Y\253\174j\15\2\241\6\3OT\220U\238H\164\246\30 \247\25\24\246\237FdN`\220\161\7\193A?\228&x]\183\7\193\194 p\246-W\223jH\149\222c\194\230\251\11Z'b,\184DT8\22XJ\22\1G4Vk\1342\186\202\1836\131\130\138\189\2150\26\11\248\169\221ub\130G\151\139o2\244\132\229b\1\142M\224\176G\231\1?\183\188N\23\2\15\146\232\170\19\234(!6\189\2230\138$\182\1\136\142e\145~-\143H\133.<P^\235\133\232\0\200F\233[\173?\208D\186\13\160\132S%c\219\219\141^\2416\220@\186\137H2\182\177\11\23\6\225j\26\207P\144A\200\249\28\146\18\241\193a=v\188\157]\232d\16\166cFj\237\28\26\187\206\174\161\219X\192h\180\4\240L\34\165a\178\217\6\196l\130\224{s\137\179\239H\30\149K\133\23\200\219\147\132\20\206\228ISX\34\142\157\182\9\188\1U)\234\239I\226\234=\194[\129Kv6\189\238\28<\129IG\244\187\227\231\221,|\230d\142\192\144\255\248\184\240\217\1651w\233\144T\29\17\229\188)\175M`\14\184\26\1\220\225'\165\170\196 |PtD\161\14\22Y|B\243'\234\0125\146n\134\139\197\143\145w\27)\227\255\149\25{\251\162\0009\158\0\0\0\0IEND\174B`\130",["lightning_2"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\1\0\0\0\0@\8\6\0\0\0\245]\169\190\0\0#PIDATx\218\237\157\219\179$\213\149\222\127{g\214\229\92\251J\3\221H\8\196E\128\144\16\214\140\4cI#\4\1785\30{<a9b\20v\132/\225\255\195\255\134\31\28~\152\151\177\28\142\24\28\154\152\152\177\4\154A\18\23!\25\169\161i\26\154\230\214M\211\247>\247\170\202\204\189\253\144+3\247\222\185\179\206\1\154\190@eDu\159S\167N\157\172\204\189\190\245\173\181\190\181\182\178G-\179\227\134;\212\212\175U\231\207\221\195\202\191\214\249\222\214\207_\187\207\165\229\252\19\20\26E\138\34q\190\215\206y[,\5\150\28K\1\20\242\189\1\2045\254,7\196\145\206.\193\13a\228\225s\202yFE~\166:~\214\24\127e@\1706\164\234u\215\210p\148\156\179\22cO\0-\198\159\136\241W\0a\177\228\242;\0260X\249\236\10%_\207\0`\6\0007\148\177\199\0136n\200\161\161+\199\24\220\159+\143\17\184\134okco<\166\189fl@{\159\161\241\250)\154\158\243\189\162\199\1\134\220\198\152S\140x\15\195X~\223D\174\145\253\0128\6\159\213\205\0\224\134\186\153\161\145\170\214\34\238\242\242\2023\26U\27\145\10\254o\27\131\193\202\163\252\186\164\207\229\163\242\174\230*\1\129\10\206\1854tH\196\240\171G*\175\154g\15\223f\158\0310\230\23\156\225\127\145qN~\199xL\224\211c\252]k\163\11\4v|\207f\0p\237\14\237\24\174\27\251V\134\236{\246\198\219\135\158R;\191\175\163\255\183\23H\5\0\185\19C\231B\169+ pC\133+\29\22(\231\26\16\208\254T\30\165\225k\2505\0h\6,\2415\230\249\215\192\237\192\175\228\247S9O\181\3/yc:\8\127=\196\195\186v(\183-+\152\1\192\181Mt\133\134\1558F\235zE\21\241\250:\136\139\181\147(K\130\247\13C\1282Yf\200\196\240'X2\249>\19 \208Xr\9\21\174TX\208\197x\170\207\146\212\198_\25\190f\128\162G\202\18\203|\147\5~\8\220\7\252\146U^\1960\150\223\203\197\243kg\241\127Z\152a\215\247\161\241\27'\167\163wr\191f\0p\237\140\191Y\244\212\11?q\158\211\1\149\247\191V-cw\223+\137\128\137r2\231\149\199\2070L\176L(\24\161\152`\24\215`P\158o\209J\28\198=\139\221&y\217\14s\220\207\130x\255\146\246\247\5\0\250\2\0)\243\220\203\2\255\14x\16\248%+<\201\152S(\18\172s\189\236\13\237\253c\134\174=\134D\11\0\92\227\2155\187S\24\135\13\216\25\0\92?7V\215\139\189zh\135\242v\3A\200\20\18\231}\146\14\0p\127\159z\161\148\180\127\130\17\1317\140P\2441l\161H1\140\132\1\232\154\13\208*\173\217\128Ut\231\245\219\11\187\137\247+\230\162\29\234_\26}\31\205\176\6\128\1\183\1w\1\155\140\2489\155\28\147w\235\161\200\5\8\180\243\254F\188\224\141R\14\156\198\12u\132\209\169\160\154c\234{[\253D\201O\166\132\0023\0\184Z\198\31\26o\19\227\246jO\215\196\187>\16\196\140?f\236\21\133\198{M\219S \241\127\9\0#\01061lQ\208C\177U\191O\197\6\154:{;1h\235%f\167\148\245\194k\224\135+\2023\254\202\235\15\228\235>\144\200\223\207\128y\185N\169\188\166\192\146\213\159\215\214\201@-F\161>j\134\252\26\229\131b\225\92\172\12\170\188\28\141ur7\13S33\6p}\220X\215x\221\133\222G1 a\136f(\11z\224,\240\212\3\128\184\135O\130p\192O\168i\6$,\144\176\27\216\11d\228\188K\198Y1\25294C\0106\208\244)\232Q\212\140$\149\16!\19\214P8\229\194r\129\169\150\182 \230\253\227\0\166\34\217~]\131\225\144\148]\244\185\133!\159#\229^`\0\204\209\231\22\18\230\234pF\145\9\11(P\22296f\194\212\240\229z2\254\240\190\166\1423\208u)\180\252\20F\140\222\162H$l3\242\158V\192YM\3\193\25\0\92\13\227\15\23\186\22z[\26\255<\1549\0181\196\242\249\134\25\1487_\7 P\153W\234\1\139fH\194\2\154]\192n`\31p\147\24\254\18\208\147\187~\137\148\227\192\171\1408A\206e1\254\138\129\2441lb\232K\1360\9\212v&`\20\211\1@yb\158pa\167\129\241\247\209\204\177\192\3\204\241\24p7p30t\140\248f\18\150\156Rf\225\133(\198\187\7>s\241\193\192^\135\14\34\1886\238C;\149\19M\202.z\236'e7\0\27\188\194\22\2398\159\215\204\202\128\215\234\198\250F\235f\182\7b\168C4\243\226\157\231\229\23594\243\164\236B\209\195J\34N\211\147:w\185`\251\220\132\226\14`\217)\27\206\137\209/\3\11\181\177\251GE\9\247\0\127\0<\196\144\19X~\206\22o\10\224\244\5\0\250\20l\161k\0\200\156\146\161\169\147M\1741\217\150Q\237dq\247<`T\244\152\231K\204\241\31\128{\156\243v\19\140\251IY\150\235S\233\26\172\23K\151\249\139Br\24\198K\142]\31@\160\167\132\134\169\195\138\92\6\208\151Dg\193\128C\236\227O\208|M\238\247y,\255\1311\167(\200#\249\167Y\14\224\26(\218B\202?\20\227\175\12~Q\0`\145\132y\18\230\153\231\171\192?\149{\243\30\2406\134\11Xr4\243(\238\2\30\18\239>\2370\17\241\136\14~\214\3\238E\177\135!\255\1551\239\213^\2160D\179\133a$\9\195\204\209\10\152\0\4\0260h\179\128\6\4}e_/X\236}\18\230Y\224>R\254T\140\127\0118\12\156\4\22)\203\127\11\192IaOK\206g\210^N\193\144z\249\11+\225A\147(\179\14p\92\237D\161\154\18\26\1665\11\171\128_\211\163\207\173,\2410)\139d\92b\158\251\129\239\3k\192\0172\142\147s\177%\19\1833\6pm\18~\205Mmhm\229\225+\163OY\20\227_D3d\200\23\128?\19/\14\2409\224\235h\222\7.\10\21>\20(\190\232P\137i\231u\155\178P&\18\14,\4\239q\0\205#\164\172I%\160\2\1289I\4\250\0\224\134\2U^\160i\192qcn7\182Mk\15W\1\0hY\240}z\236e\129?\6\254\24\216%\239\245<9\191\173K\92\9o\163H\2018G\194|\11`\10\199x\148\156\183u\206\219\144\3y\237E\20334;\172\153\219O\176\20\28gB\138\148\148]\204\243%v\241}\224Q`\142\30#\185\135g\216\226/Y\225\151d\92\164`M\238G<$\155\1\192Umfq=\255\156x\248\133\218\224S\150HXrX\192\2\138G\197\248\221\236m\31\248\130<\92\163\213\180k\238\153x\205U\224\18pY\128c\5\203\150\156\225.J\21\221]\146\31\168\222\243\1z\188E\198q4\3\10\134X\135\254\251\12\160\168\189\170\155\28\180^O\129\197U.\182\233\127B\143}\164\236\1972a\200\31\0\127*\159k\29x\9\195Q\185\134\137\240\150\145\252}HX\172=\189\155C(\24`\24\9p\185\231?A\137\208\169L\150\249b'?\140\128\237\165\182;\1\5\245\161=\127\163\127\2323\224 {x\140\148'\128\3\192\9\224\131\218A\140y\142K<\205\132\179\2t\153\19\150\133\226\173Y\8p\149\168\191\155\148\235\215\148\1914\242%R\150\229\255\198\248\21}R\238\4\238\173=\167\31\187\217\200\223\185\12\188\6\92\16\163\203\129u\12\171\20l\136\177\20\142\151\172\12e\29\197\7$\28\3\190',\195\8\208<B\143M\10\206\163\232\139\177\148F\164%\195l%\235\220\6\0\183\21\1831\168vi\171d\1\11\220G\194\19\192Aa({\228\179]\2\158\198p\6\205PB\157\161\2288\134R\9\216\192\242\6\25\231\28V1\160`\19\205P\0`$\231>\22\181`\197d\198RV\172\18\155J\206{\7\1329(\127\198\153\216v-\218aE\164W\179 \215\248\231\248\34\251\248s\224\159I\34\243o\185\196\207\152p\22M\31\139%\227\0029+^\142#\212kl\3j\202\30\181z\135\180g\214Z\185=\173\211\158\152\165\140\245\23\132\234/\145\178K\0`Y\190.\31\229\226\255\6p\155\3\0\6\24\203\194w\143\17\2402\240{2\206\137\167+\188Z\189me\128CP\26\0\9=\238\0\254\149\24\127\2459.\202\251\191\137a\132&\21\195[\4\230\129s\140y\27\203DVE\238x\213Jh4\233\244\128%\165}\20xL*\19\225\177\6\188%?\171\254fO\30\238\251\157\5~\143\225\24\25\23\196\211\143)j\227\223\238\225V7\242\160\1621\29\0|/kv\220\196\163\156\220P\152\15\169\140\191\204\3\221\195\30~\8<\1\156%\231I\199\211\231^(\230+:\243 L3\219\205FP\2465\155N\29\26a[ `g\128\208\153\245\175J}\3'\163\191T\27|\143\221\164\236f\129\135\128\175K\172;\239\149\232\26\0008\6\188\34q\255\173\226\249\206\1\175\136\1V\134\159I|\155\181\6c4\247\200\7\166&\0259G\143\199\229\92\220\208\2\224\140\128\205\162\196\155Cy~\2\28\198\242[r.IB\173G\143\155%LI\129\183\25s\130\156\139\242sM\194\18Cn\23\160{0\168J\176\195\1&6\146\2398\13\28\166\2245r.\201u\152x\198^\176\133a\211\17<m9aB\230U6\2269\149\176\210a:J\161\219) \187\250\30z\181\242q\145\7\217\205\191\7\30\1\222c\204\143\185\204/\200Y\13\26\1832\239\127\2275t\25G\179Ap~\214\7\128cvn*\226\197D\20\159|\9e\218\34\184\158\218<\195:wH\251\23IX\174\13?a\153%\190\2\252(\226\253\92\3\220\4\254\6\195\153Z\220a)\132\218o9\6?\137\160\127\17\168\246|\0\168DGU\217\177\207\205$|\31x 0J5\229\252*\15|X^w\151Py\23\196N\11\136\157\4\246Kxs\155\1956l``*r\159\217\1;\173^w\10x\137\156c\20\172\213\18\231F\2338\18\227\223p\190\31\213\215\174\2097\132\10F<\0255\142\228\182\187\138\16o\222\137\151D{\181\240\171\207\173\28\224?\1\255\0188\202&\255\147U^\172\147{m\176\207\130{^t\148h\167$\1\149\220\16\21\92\240\246\196\24C\216q\2283\4\251\17\194\0065u\218\205\206\22\192N\191\191\154\165\156\190cdn\226oY\188\237R\196\208\148\211|\243\0029\239\2131\171\31\207Nj\29\127\147\157\207\166\0\128r\26m\250\24\6\146\148l\178\251=\254\154>\175\3\127\24T\25b\189\232\213\243\7\128\199\167\148\30\15\202\195\4-\2011\195WN\149b\151s\0292y\140$\28\218p\254\246\254\224<\15\1\7I\2492)g\228\189\198\2428\195\6/3\225\140\156\139o\132\13s\178\129~\193o\166\177\142\228\182\201w\20\173\18\168\138\206k\208\145\92H\21\2\148\178\230%\30\2\190\13\1722\226IVx\190\206\229\248\221\154\153\23\246\249`\228\159\191\203\224#6\158\214\229\148\182\241\217(\234\169V\92a\162\0000\29\24\166w\137u3\1\187m\142\194n\11@\246c\148y\186(]\234\197\215\154\185 \243_\138}\250\220$I7w\225\27Y\252#\249\255(\25\175\214\222\190\157\208\154Hv\187Y\12%Kp\23\132\137\228\0R'<i\222+\17 \201\185L\159\227\164|\21\248\170T\8\180\24\208\166d\230\231\28\195s+\21\254\28\131\182\240\200F@\174R4\22\192\9,O\147s\145\0307I\24\145\9E7\142\152\167\202#,\1w\10k\1855\248[n\197\132\250o,\240\20\134\255\19-\2136!\128\1414,\169\160\141\218\180b\240\198\248lt\180\153?\155A\5\138\200\158H\189\2461\199#\192-\192\223\177\206\203\146K1^\172\31\26?\30k\209\173u<m>\164*\1`\169\245b\27L\142i\16/o\149}\26@\192c\5*\146%m\163\145\138N\183i\202G\31%'a\167\176\16\27a91\175\212=\174+\212\183\251\158\2235\254\5\207\251\151\207\29\160T\235)g\209>\11\188\133e\147\1305rV\1578uS@`\92\211\213F\1497\241b\191p fuO\26o\148b\232\161\197\243\235:\254\157\200\247e\205_s\150\30\191\163\199!\161\244[X6\5,\230\128/S\10\145\230\131\235\243\1pT\140\247^Il\246<#,\195\134\231$\209\248Ey\23716y]\242\9\6\197\137\128Q\249\255CB\193:\138\179\164\28Es\23\240\149)\250\8\4l\190\205\2o\176\198K(4E\13\220\253\0`\8\6\144\186\186\251\208\24s\167\18bZ\12\34l\199n\196P~\0114XR\246\212\206\193\240\166d\247q\1867cI\189\246\200\183X\2101\254\26a\0\165\2364\250C\231\3\23Sb\142\194\11\15\252\176\193zua\21\149\137\134}\225\177QVL\201A\224\1\144\138j\190\137\182\176\170\29\179\20Z\237\172.\149\171<\171_\242[\240j\252\1549\169\191\247\156\155\183\2\162\224*c\213\13\10\214\197\251o\8\8l9\177\234$\146\237\205\3\144\14cRW\149\216\171i\127R\179\135\137\24~\211\143P\176\206\152\247\156\210a\201pr4p\134\1\199$\1489 e\187\163\228\188I\198\5\241\208\207\210c\175,\232e1\248\211\140x\143\17\239\200\223{\6\176\20l9\221{\186s@J[J\220\163`\179\6\130\148\7\5\152n\234`\142C4\143\146r\130\156\21Yi)\186^\211.}O\234\249\9\2059\208\154\158d\234\225)!\0hO\255\144\176\132f\128aSXt\226%\4\193\200\250\152s\134\157\198\195\225\242\188t\199p0\2211\30Nw\135\0\229\141\0342<\178D\26\19\201:\182E!\161\28\180-\19U\129\208\34lpi\183=v\213\194\219I\200vF6\158\168t=\190\234h\14\217\9K\169\208\187\233ao\168\191\235\245\221:\127\159\219\196S\185\140\227\12\5\151$C\189N\206\26\5k\2\2\155u\178*\20\2280E\132\211\6>\151\242\230\34)\174\254\175\128`\140\150$Y\211\139\31\211\162\151\159;\231\18\154\215\1335lIb\178\02562\225\1723H\132\26d\154r[A\238x]_9\168;\250)\18gn\128\2239h\24\145q\158>\175\144p\167\168\29\149\228Z\238\23\166a\129\251Y\224\187\192e\12+l\240*\5\171\222\181\171\0 e\153\30\2511\140\201\185\236\148=\141\147\144\203\34a\151\159w\153\231\139,\240\184\128\229\17\214y\137\156Ui\250J\229^Z\137\255\15\214au\172k\210/\17O\235\184tAS\0053!Z\0\176/2j\200\214^\165\1\0007\227\156E\164\161&\160I]rQ\213\146p\186\143\6\4T$y\228\27l\200<b \212NT\134\229\28\255\247T$\155\219^\136\161\180uP\215\253\27\0X\170%\190e\236\255=\241\134\238M<F\206\10\5\155\228\172\138\241\175\145\179\30\208\255\137\92\2550\206/\2\150e\166\1321Z\128\184\1887\218auZ\0\192\23\1634:\244\202\240|\128\246\25\146\207B\10\1439\186\235 \222O\16\139\159c\211pB\0\0248\13V\165\135U\156\18)p\217<3\160\0\30\150\247\31\0\127\34\240\178\197\18?e\157\167)\216$a\129\1\7\157\207\255\8p\135(+\143\3\199\24\241\0309\1511^l\1589\177\184\34aY@?e\200\231\208<!!\17\192\215Y\228[\18\10-\11\27\156\200g\173\216\210\17F\156D\211\147\251dk\190jH\164\153\169\171\217*\28\161\158\4\172\154 \252\164\1\128x\34/\140y\170\172t\22A@\215\27\21\17\177B,a\17\246\130\247<\16h'a\218\13\28\241\166\20w\234m(\243\180S\154YL\132\1\232(\13\141\181\247\186\12 e\17\205\128\30{P|WbT\215+\31f\194\17\0106\196\248W\201Y%g\205\161\255a#NX\234\233b/1\0p\199\127\27\12\1330\130L\148~c\239\30\132\160\172\157\214c\130\2488~\31\252,\185\15\6\190c\216\158y\169\0x\195\225!\253`\166B\165\165\31ay\1\197=\162gp+\18\11\192?g\145E\224\188\1482\239\22\163L\4,\144\92\198A\224Q\134| \2\169#\140yW\194\151\198\1-p?\154\239\136z1\17\131\30\138JsE\222\235.y\196\142\215\200\248\9\25\231%$P2q!\17\160n\156h|~\128\238\24\12\211\132\3\214\0230);\178\255\21\139\165\207\205hn\19DZqb\209-\167\246\156;qh\28\0\154\239\187j\149n\146$unV\223k\130\240C\1\34\198\28\2@\1889\165\253{6\202V\252R\138\141^\228\238v\214\129\19\0024\173\189C\190\128\226q\185\225n\29\253\0049\127\205\132\211\228\172\9\11X\149\16`=\160\254Y\132e\217\136\199\223I\181Ew\136Q\210\128\234\167S\199\13951\236\244\170Q\252:\155\0223\156>L\132`\183\160$h*\26xCD\170{\225>\191\192c\226\249\19\231Zm7b\219L)Oo\2o\138(\235\13\0106\152\231.\224\207\157*IulI\226\243\188$P\239\1445\176!a\210\186\128\195Er~W\3\139\137\138\149l\224\152\146\200\206Ia\200\150\212\215\210O\12\215e\192\5R>/5\221}\181\218+aD\194\186h\206\143\147q\148\156\149HB0LDU@\145E\234\212n\169\165\185\137\205\13\0278,@\183t\212m\3\182\193l\251p\161\153\206\240\192Ob\22\1-\181\145\249}]\131\26\220A\22C\241F\139\204\241\144\208\254\189\129\241\159\166\224'\140y_\226\254\149\218\2517\198\191\229IU\219C8>\172\16\203\214I\172\242\243\248\163\164\170\153z\237y\131\254\208\209\248\92\186\184h\204\15\193\186\216\129\233H\214ve\180\221a\168eU\163\10W\1705\148\200=h\192\160\207\6O\177\192\136\178\205\250\214\136\194OE*AzJ\169x^\212\140\0150\224U\9\17\190!\198\159\3\239\10H\20\34P\154\7\190\227(>\149\211\145\153\0G\2009J\193\168nr*\234\220\210\196\0093\8\132]I\196\216\1950\173\17\168\165,\163\232\147s\137\130u@)k\237\147\192w\157\248\180K\140\243\22\240\0272N\8#(\34\165\145\208\227\231N\252\218\5\0\13\141\11\133\17Moz\238t\130\185\201\192\34\160\251\0049\8\19\169F\132\30)V\206q{\217\221zm\0180\148\1805\176\161\199^\250|\19\248\150\168\222\92\193\207\7X\158d\147\215%\227_\209\254*\254\223\8\140?\235\28\190q\229'\207\234\232$\226\174\239\195\242R<\28\233\202\215\152V\133h\250g\154&\165m\143X\243\217\192\176\238\200\28p+C\238\19\157\195\157N)3&R:#\6|\176C\169h\131\150\235\10D\14cy\190N\228\149^\255\155\29\128R\29\27\192\223\144sRl\166\209}\248\206\211\175R\208\154\169\152\214\247\170\2369\185\201\153\10\181_B\144\190\1683\127\197\132S\202Z\187&\241Q\151\252\210]\192\185\160\221\27\192\25rV\1960\141\24K9\191\221bj\15\215$\16]\189\181\246\0\1604\156=\2449(u\242\189r\178\203R\26\153\200\0139\133\229\12\5kr1\154\13#\170L\176\169\27QLGu\194:\226\146\34\146\175\136\1@\234\0@\234Q`\133F3\164\199^R\238\150\197u\135S\251\174\4/\175P\240SF\188+\198\191V\199\252\141\241o:7>N\251\175\254\236\249\152\162\173k\203\177\184>\195vTl\182\0315\174\34@\224Wb\194\169\202n8\16\130A\227\9w3\228v\210Z4\2449Ys\169\220\179#\228\252T4\29?\146\181\216%Y&`\16\207\137\4\26\209:\252\1453UYO\1453\159\4\254\175T%\242\160Q)L\160+\9\217\191 \239q\9#r\225\132]N\158a\255\148\142\223u\224ee\173\181\206\201\25\224}\135\162\204;\218\237\240\3\172J6\243\172\156De\180\187\228\231o`\248G\198\156\174\167\2086rK\237y\213\1\135P<\1|\190c\148U\216-\182*_\207\201\249U\217\212c\192\239\2008\239I;+\163m\199\161\185#\181,\130D%-m\130\139\182\154yI\240\29\148\5\244\249H\252W\157\2393\140\24859\23)\216\18\170\191\230\196\252\149\241\143\34C8\237'\188\209\133\218fC\209\174\13)\148S\151\182;\232$\181\157;\17o\175\222T\29y\129p\15Aw\154\206 x\12=\166Y\221\203\132yR\2462\2286\20{\129\02169N\193:\154!\11|\141rH\201A\7\204\17\137r/\2\12U\194/s\12\208\173\252\92\150\255\135\142\227\173>\227k\210_\177\129\173\133_#\199\9k\145\19\221-\225L\181\222\198b\19#\177\193\197H.C\7\207\2332\9X\2@\245!~I\193K\34n\25\10\8|^j\169\187\183i\22\137\29g\129\167\152p\162\165\149\174\16\188\20I\252\11\17\201\132\222CGb\181\237\254\238*\240\170(\211\22\132\2\237u\178\177\174Qe\192Ir~\239\212\131m\160\178J\232s@\22\199P\0nQh\213M\0294\178\186)\175b\2495[\28\175\19;\165\193W5\255\141@\242;\246\202JmI\239\213\222v\92u$\229\20\31\167W#\222Ko?2kiO\24N[\155\139ho\226\178\155l\214\173m\215\220\177\220e%g?C\190(\189\18\247\201\235O\201\26{P\156PW\248\92\25\219DT\159'\229\249\161\132\6\183\5\0002\146\144\160\26\238rF\30\23\229\185\7\228<z\219\252\205\208Vry\2239\231|\173\178\214n\200\11\159e\204\1792!%\241\228\139e\169\240+\242a\231#\232B\135\193V\211]\158\199\242\166\228\14\140\183\255\187\230\27\148\3*\187N\186pJ2\236`\14\158\238`,\211\142W1\252\3\150\177\183@\203\165\245\160$x\22\167\132Ha\179\140\2~\198\22O\2131})\236\217\8\212~\155N\198w\226l\203u-\140\255\147h\216\226c4\138}\152\189\5c#\199{\173\9;n\197\169b\12]\226\179j\141\186\27\150\12\185\157\1\255Y\24\223{\24\158Ds\1714\240\28\152\146O\200\129g0\28\241\214\137\230&\224\7\206\20(:\214\172\17\197e&\189\2]\235;|\238\130te\158\145\161\161\151Q,\2\255D\180\9*%\231\191\161HD\1629\9f\204\151\23\167\212^\191/\25\207/\9+\184\201\9\15pz\197+\193EEy\22\129\199Q|\133\132\211\148=\237\235\242\179\253\0183\187\6t\9x[\168\210e\241\164\203\148}\241\183\8\19I\4\24&\130\152Z<}\26xpC\247\174\170\238\235\238GsQ\180\236\238|\184\251)\251\178u\132\138\199\26`\170\247\187@\206a\10\214\133\198m\6\0\224\26\255\200k\242\184\190\140\127\154\209~\152m\170\175t\11\183ur,J\174\186m)O\149\132y\186\174H\249z\19\227\141U\215\209\225.\166.\243\150\10\199\1\23\4\0&\20l\145q\132>\231Q|Y\180\30\213 \147\2026.\2\207\145\241Jp\254\9\5\239\208\227\31)\135{\14\1668\23\29\12\129u\19\144\23\197\30\22d\253O\132\157\188\134\225\4\5\171\226\92\138:\20W\188\206\144/\0017\167\172\240l\176MSXsm\134\22\148\18\198\215E&y@\232\203>A\184\203\18\251\24\209d\223\23\236\217~\192A\201\204\153w\231\26\206\6\240\20\5\167\34\237\173\150\132\185\186L\226\150\239\202\144\229\160\147\221\213\145>\130q\16F\244\131\133\249U\185\152U~\225\14'{\27\11?\140\188\182\26\216\249e\1\170\12\248\7\198\188+\9\189\173Z\214\219\148\248Fu\157\191QU\22\142\178\239F\24\182b?\161\215~\148\243p\183\4\199\19<\217Z\249\152\3\0194=Q\212\165A\201\172-\247\174\214~\9\206}\25dz\169\254\27U\147\214\152\147\192\251\158\22D\177\0(r\206\146q.\232\21\160\254\219\134\255\199\128M\161\246\213\4\164y\1\132^\135\195\170\18\242\191\150pW\201\239\14\129\203d\156\150\4|\17i\230+m\170<g\149\146s\185\163\1331\236Yn\0309k\140\249\0-C\27\195D\140\230\28\9\23\157X%\252\0\177\231\0^$\231m\217\185v\18\180?\22r\174&8\199*+\127\142\132\227\244\184\155r\164\244\188$\224.\0088m\201\223\169& \29\146\243\171\12|I\168\220E\1\135[\2\253\245H\1342^\18\160[\195pAT[}z\220*\249\129\12\203\249z.\159;\162\202\214\25\254R\31a\156,\239\181\27Q\253i8\154uT\138f\181d\156\170}\0\10\138z\255\192,\186\229Z\1879\173Qz6NH\9\224#\6j\132\29\151\181\253\178\182n;\132e&\0248\162\157&\171\23\208\252\222\27\25\175Y\18\205\194!\249\127W\224\245\127I\198k\206\144\16W/PD\27\151\34\29\163)y\141htl\227\212\0116\175\236u\204uO\29q\198\0229O3\224\148\176\129[\197\192TGR\167,\147\229\252\134\156\181\218P\252\15\2296k\196\21z\5\235d\156E\241\27\209R\187e\19948\215\179h\246HHS\221\152\221N\1783L\224<E\206kA}\182\144\197\133P\185}\192.\20\143\144\240\186\8\167&^\223\190\219D\197'R\222\251\172\3\1\142\92\214:\27d\21\210E\23\1473\183;\232J\150\217\147\189\9\141\212\245\1493\148$\171\2439\229kc\250\148\162\197b}\0H\1301\224a\243\213Q4\3\153&u\179\132\2219\1347\24\243\190\183\211\179/\184\171\214\155\2235\218\6\0\155\146qy\234\182\205n\211\139?\195,\141\0\128?\215\188\2247$\188J\143\253h\14I\238\224\214`.}\6\188I\1983\245\144K\127\92\147/\132@\16\190\189\185\164\171\127V\209\157s\221\152N1F\243\188\131\174\1779\251Z\206\239\231d\28v\250\241\199\193\5/X\2299\150\153\7\254\13p/Cng\139\19\206\141(\166x\247X\162m\6\10\31\159\13T\251\227*\167\142\222\236x\220\181sq\227\157\27\199S\194\200\192\153\141x\158\140\139\228\172\214=\253\190\194\212t\12\13\241C\128\248~\0\254\230\176\19\206\1ox[\188\251\205H1\0\136\205\138\8\187G\197k\182'\242t\129@\218\249\240\203/\141\182\191\244\202\23Q\156\144\142\185E)1\170:\142*\165\137[\129\241\199\202ba\207\246\180\230\135\246\207\253\141:\134\20l1\228g\34\131\222\21,\164\92\244\219\191b\204\203\173\201<\190\130\176\156\22\179\206\179,\2420p7\9\127\196\30\10\214y\153-\222\142\212\220\181PR\151\165L\29\2248;>\22\16\168\0\8\154M3\149\243\189\146m\197\148L\191\162\222d\220J\254f\5\205\0048\192\28w\176\193\150\204 \204\2\131\239\26\217e#\186\146\144Y\167\193\230\176\225\128R_}\219\30\11\23o\196k\183-\163\236\235v\169c\234\141\191\135\187\27\231\251F\149t\236\245\230\2079or\5\190 \1619\201\137\19/\251\155:4\141\16\177\137+IG+d\216\34\153\6[q7\211q\7\28\146i=x\227\1833\2060\225\92d6\159[\178\179N\17t\158\253\252PX\192Pr\16?\225\28\127%\226\164\1377\221\199m\175voR[17;\174\172\232\137)\194'\237\209s\191\217k\200\2\15\176\151\31\137\16g\0298\202\152\231Y\225\133z\10r\152\192\142\179\191\184\1649l\230ilFy\10\215\134it\27}\247\166-\181\4;\149\210\159OAmG/\188\127\210\211v|\237\5@\224\211\154\176\135\220x\173\198n\162l\18\217\155\158m\6 \232\2320\9\213\234#o\212a9\151\130\6$\31e\195\193\156\237\222\6\164\92\186\197e\254\158]\172\162xX\146\140_c\1923R\1421\226Y\250\245U\174\186\244\145\27\168d\163\10\21\209\215\207\142+\197\10\2209\6\190\190AE:\19\173\211\133\191\193\17\10\254;\251x\23\205w\129\135%\139\255<9k\142\2345\143\24\160\141n!G\203\134\252\22\2238\3\8\231n\228S\134\196\152\200~\17\2\0\200\30i]\241hC\139\186\0\161]5\240\195\130\158\167\165ob/w\208b\238\128\192d\202f\148v\202x\174X\195J|\154L3\245f\224|\157z\163\160|`\1548\1604n\245\13\184\195M6y\131\17\239\178\196q\0228\4\220\1952\127\193\128_\176\198\139R=q\23V)\135\178r\173\171qP\229u\223n\208\199\236\184\178\250\134j\220\150\241\162\245\170\211\165\218||\147\215\2018\199\28/0\207]L8\207\132\15d\228\151\137t\200\154\206\28S\232\188\226\221\1511\0\176\209\233\196!\224\196{/hB\128\163V\237p\8\166j5d\196J'\221\189\2431:c;f\14fS\226'\166L\142Q\173\228N;\151\17v\143\245\156\0092\1373\17\169:\175\1373;\207W\235\181\233\92\149\200I\24p\27\251\249\11J\29\249^\224\0289?\230\2\127+\155<\228^\169\179a;\217\20\239afv{\213\246zH\130\158\149\180V\5\186=\246J$\185U\183j;\238\142O=r\165\199q\199\170\34\137J:6(1\219tYvM\236\174\149st\170\189l\16;U\20\21/q\162\234\18\139m]\188x\2055Fg\170\17d\1963\150\157\244M9\137\158\246T\225\2160\137\170\26\16\134&\218\155b[\158W\184\25Cl\19\137&k\92\138N\250\1409\205y~\204<\191e\158\239\3O\144\242\24\3^\198\240f-\144\178\146tj\190\174\166\192\132\141\166\230:\219\20\229\211\204\12T\29\152YG\201\216\132p\137\2203dj\178m\181\161G\18n\173\169Gm;\210^\194\146\150\241\2119\218n\187\249\150\241\1\185*\253\144\26n\213\138\153\92\212\156\22&\236\12\205\226\23/>\234J\5{\160\171\0\28\1487E5\140\1854)\214\217\179\222\167Z\182\197N\252R\138\241z\23\148\1475\214\152\154@\142x\135\9\1671\140Y\228.\224>v\243g,\241.9+\172\242\34\19N\215\231g\228\253\180\231\235\155J\182\157\149\8\175\210a\188\236L\147\2365\245\92\197P\21\218\30vb\167\14<\217\222\177\18\2173#6|eZ\183\229vk\197\166W\160\169#L\0266\165\150nT\11\223\213tL\146\217.\9\166<L\13/\148j1\24]\239UW\200>\241\241\25wD\135\135\196{\243u\189X\180p\6?\193\7\27\188\198\34\207\0\255\22\248\129@\208E\150Q\92\228\239(0\18>X\1\143J\193f\234\157\152\236u\183-\218g%GP\0252\158\236\184=\11\193N\141\189\183\219\222\204v\132\223v\138>\228\163wUr%\183\7\183\1u\10\193\160\141j\219\237\185\190\243\236\183\157\218\128b[\229\31\227$z*e\152\10\194\146\208\19\216)7U9jA\235\145z\227\140\31\207\184\192%\254\158]l\162\185\153\178\171\242\30\6|\139e.2\226$\19\209oW*\243*\156P\245\187\169O\168\177fv\236\92Uhj&k#\219\232}\220\145mq\199\186\221\14Y\31k-({\212~\210m\164]u\215\237'\201|R\131/\148\215N\218\181\19\209v\27\163\18\217\242Y\7Z\8\191\226P\142\11\159c/O\144\242_(\21\145\239\3oc8B\198Yr\214\24\241\22\235\28&\227\178\151\24\188\254:\5?K\218\129\216P\146\216\182t7T\2176\229\234P\168\24\170q\1497\243\180\17\150b\157\146d\17\29\247\2125\197\198-\147\198\232\153q\152@C\237\11\12\27\172\240\28\251\216M\217n|;\240\0294\127\200\128\203\12Xa\142\167\216\226\173Z\166m\163r\225\25\11\184\218\138B\188\233Gj\202Z\191a\238Mz\29\183\144^\157\250\175\157\218\223\190\147\141F\173\1470\242\249L3h\173\217\137Ha\25\241\14g\248+\18\150\217\203\247\208\252G\202\14\196\163\24\142\178\193QL0\156df\240\215\155\136\200^\135k\251\186\7\128\235\185\159\221~\204\172\177\155[h\22\140\145\194\158v\202HU\1873\156c\149Evs\31`\184\204_\178\206a\153 \180\254\17v8\158\29\159\29Gve\226\155O0\7\240Y\141\23ut\227\6\229\181T\167u\2331a\1299\238\196\146\179\201\27\20\172\5\13\30]\251\207\205\142\2171c\0\215\161g0\129\156\212\214\225A\201\17\154\137\196\10\141aB\198o\157\223\205[\251\20\216Y/\192\236\152\1\192\141\6\2\170\22\21+g\187\245\182\154L9\253\7\166\181\197\26;\222Agv\204\142\25\0\92\1515\228PS\16v-\218`K\246\176\193c\214\0178;f\0p\195f\141u=\10\221:\3+m-(Q^V9l\238\136\235\17f\199\236\152\1\0007\142\174<\28Oe;\246A\232\222Sof\252\179c\6\0\159\138\241T\26(\130\230\30\213\1705\207\134\129\204\142\25\0|J\19\132n\183\226Nz#f\199\236\152\1\192\167\178\203\236S\163(\155\0293\0\152\29\159aE\217\236\1841\15=\187\4\179cv\204\0`v\204\142\2171\3\128\2171;f\199g\233\248\255\251R\247\176=\232&W\0\0\0\0IEND\174B`\130",["TracerGalaxy"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\3\0\0\0004\152\1284\0\0\1 PLTE\166o\218d\160\239\166^\214\170d\214\149+\208\208J\203\165h\216\203T\207f$\205\208X\207\163\139\226\217U\206\232\217\243\165-\205\136\134\228\2248\200\144)\208\209\153\227\221\165\230m\34\206M\34\197k\163\2401\26\192(\24\184\157\146\230\2248\200\1820\200\223\202\240\2248\200\137\161\236\212\140\224\2248\2006\29\192x\144\232\143\193\246\182\212\248x\192\248x@\208W\168\247\2024\200\1742\204\1790\201\2014\200\1810\200\2024\200\1741\203\147w\224\207D\201\174c\215\2036\200\139\130\226\142(\208\148v\224\149u\224\2066\200\209C\200r!\207\206C\202\170d\215\147w\224\1820\200\1993\200\140(\208\196R\208\247\246\248\1983\200\196R\207\171d\215\205B\202\142\130\224\1730\203\149u\224\141\129\224p\148\234\134\131\227\137\130\227O\178\248\171d\215g\162\240\168g\215\207C\201n \207\173d\215u\147\233\162p\216J\180\248\224A\200\173c\215\2248\200J \196\141(\208\1992\200\208C\201\2248\200\198R\208\173B\209\178\202\221d\0\0\0`tRNS\226(W\161Y \29c`\239\234\163\225\30\34\225\164\239\163\150 R&\26\160\144\242\180Kaq&E\136S\144DD\0pn\145\142\178\249Nl\180\251\213\144*N\176\176\211)q\180\144\209MH\249\251*\178+\143\212,+\177KLq*KJ\212\246\17\146n\179\17\213nqM\17\17M\180\141k\225\227\150\151\0\0\16\1IDATx\218\181\220\11W\211\202\218\0\224\154\148\134\182\1l\180\10F\234\214}N)\133R\185\181\20,\196R\20E\5\145\13*\208\254\255\127q\222\203L23\153\180\184\191\245\205Z\186\92n\222\199wn\201d2\217\185:\150GP>}\250|vvp\224\238\239\239\187\131\193\160\221\238v\175\23\184\220w\154\205\230\10\150~\139K~n{{\2517\134\2302\129\238\4 \159\151\241\26p\150\153\193\189\9\204Y\129*\2\187\8\184*p}].\0159^\2s\22\224\19\2[\12\236\171\0\198\151\135C\142W\128\223V`\235`\247*\1\186\20\143@y\216S\128\15\4\212\167\1\148\2\198\7Q\168\3J\13R\192\174\14\208\191\239GQ0R\128\15J\0134\224\135\1\180\187\156\127\24E2\131T\13T\224G\10hs\253\203A\217\0\182\211\1927\19 \1\226\131(@\163\167\244\226\135\15I\13\24x\148\5\180\17(\167\129\185?\0\184h\227\136\128\250\195\0!,\169\128Sx\0 [Q\8*\224\132\17t\195\20`?\0014\161\223r\28\167\22@\252\4@N\6[\10=\136\199\26\232\192?\4|\139\129\184\17\186\24?\160~d\160\215\243<Go\2\29\168nm\157\170@\23\136AY\1\1880\10\157\194\220\195\128b\183\203\194\128\170\208\164\4\162(\154\4\252\216R\186\161(\133\182\4\226\12\182\183\191k\192?i`?W,\22/b\225~\169\201)8_\29\7\19\176\2\159\20\224\28\128\163\139\11A\148\229Eq\12\157\208\194\1698\0138\7\224\232H\10\237\182\0\26\13qA\253>\17\216\189:\7 \199\0\11\247|a'\0\166\178\210\4\10\240\141\129S\5\136\5\0058\132\248=\19\248\34[\241u\12\188\141\129\11\13\200O\6\170\18x\203\0\21\232\206\235\251N\231A\192\15\5P\5\29\216\203\0\190I\192\205)@1\170\168\192\161\29\248B@\149\128S\6\222Z\129|6P\141\129\211\92.\247V\173\0034\130\10\236\217\1297\254\155\229\229\229E\4\22\133`\2\141\137\0\2043\1,F\149\127\13\252X\132:,\250\165R)\167\212\225\226A\0V\161J\192\233b\169T\209R\16\192j\163q\152\13T\169\21_3P\225JX\129=+\240\5{\1\6\194kj\132\146\239\151P(\254\9\240M\0T|\159r(r\129V\164\201\176\138Mp8;%\3*QT\169TD\184_I\3O\159\166\1\30\203\139\139a\232\195\130\2\10f\129@\228\23i(\18\144\159\6\188&A\198\19\128\191?\28\248!\218\0\171 \235P\148\211\145\128\217\12\224\139\6\1324\150r\197\138o\1f\237\192\23\158\142\208\143[X\13\140\207\21!\147\226\219\7\2b:\194H\2!\0081\30S(\226p\146\192j\30\202\236\236S{\27T\151\171\213*\3\167\139\139.\132c\5xD\27\0\1504\224G\127/\235\0T@L\9\30\138\12\248\225\134o\3\222\240t$\1.J\148\1\197\167\0\255\191\142\14\212\25\240\163P\2[x]\164\18\3\11\157NGVa\246\169\21\160\12\170:\240\214\0\30S\188\29\248\15\12>\4~0\176\155\0 \164\129g\207L\160\250\230o\184\164-\211:\7\214\236\4\2489+\240\235\151\9\224\21\165Z]~\243F\1\174\176\21S\25<\158\205\2\190T\171\127G\208\145\0\156\197\192\2194\144\159\0\192\170>\212\128\183\6\176\166\1\207S@5\12\151a>-\131p@\221`\1\92\159\128_:P\23@\149\22\9gg\244\236\181k\0\155\12,2\240\204\10\224e\145\30\254\0248\183\0\212\138Y\0\199#p\198\25\156\155\192\218\227\199O\158\144\128\192s[\6\2\216\178\1k\10\240\151\1\252\163\0\159\4p\149\6\30g\1\245?\1\158d\0_d\27\224C\188\0\206%p\1\192f\2\204\2\240\2529\11\10PU\129\131)\0\9\10 \235 \1283\27\208\153\0`\10\143\34\159{A\2\180\92\20\192\5\0\155\2x\146\5\248\225\255\17x\244M\5\14&\1J+\10\160.\23\155\2\216@`_\8\18x\1836\13\192G\248\24pc\0n-i\224/\19x\148\0\159% \5\4\214\1xg\233\134\24\168K\2253\1\27\0188O\3Ol@=\13\224\134P&\0167\130\29\216\128\34\1Z\250\11\224\133\10<\179\1\143\8\248\204\128\171\1\235\255\10\216\151@\209\4\2285\197\14\236\164\0\172\195;l\132\24\248\139/k&\240\168*\1\165\17\4\160\244\227/N\225\217\255\7\240\153\0\189\0141\176\166\2\191\12\160\158\13\196\3!\190,\18\240\212\6\204O\7\92\223a\1np)`~~^\1\174\228\140\20#\137\175\171\143\131Y\9\192:C\7\230S@.\233\199Mqk\160[\252\172\21\152\159\247C\19\200\233\192\234\4\160\14@\228\207\203nt\92\20r|\131\226+\130\0\242\138`\2\178\10\152\192b\4\130X)\1p\189)\214\24\2\152\157\14\4\2\160g\151\163\235\235\182X\164\8`v\10\0\23\132\24\224e\127\187\13\0.\180\164\144\9P\27\30\160\128\209\240\16\8\207\14~\165Xn\195C\7.\217\165\0\203v\13\1527\128]\1\192\19L\5\127\149\219C|rk(\192\247\201\0\175\22K\17>\131!0\24\242\227\171\20\178\129\13\13(\225\227\19<\138\249\176?=l(\194\3\1\16J\248\0\229\195\238\242\176\215\171\141c!\11\2161\0\217\15\184C\222\171E\129\16\242\255\14\240Bo,jq\184m\7vl\0\214a\128\219\203P\26\162\29\14qw9\0198\176\1\188\173\136\241\2228\19\216\201\6\218KK+B\240\189\150\29\248\248\209\10\148\240\9n\208.3\128B\139\182\213L\224\227G;\0C\1\0\24H\229\159B\144\187\244\26P(\164\129\147\147\18\21\31\231\194`T\246\188\158\182\197=\0058\149\241\21|\28\135\173\209\145GB_\188h0\129\143& \227K8\21*\184\205\239\145\208\199\130\241\26PH\1\167\240/c\137D\193?\0065\207\235sy\255\222\10|T\128\147\18\0192>\12B\136\247^J\224\246v\26\16\183\1U!\224\26x/_>\8\1606\140{!\194x\6\238@x\201\128vg\18\241\25\128_Z\188r/\17\240\238\238\238@x\249\222\0\10\211\129\203\203\27\135\1 ^A1\0c\28\152\128\139\0\9H\204\204\204\128`\2\5\0138\197qT\145#I\0007\14'1C%\5\20\12\0\175\200\34\5\0\92\4X\152\177\0\199\6p \0\145C\9n\19\4\220\192\6\189\5(\20\142Y\136\129-\4J\145_J\0\151\129\175_\157B!\11\216\145\192\22\3\152|\169\4\127\128\185\9\247*\135\129\175\252\195\5\0218>\166\191tT\224\148\134\16\2''\8\28\184\142#\1\252\233\250\4\224\140\0\145?\196\2310\30\1\199\177\2\5\2\142\11\142\0\206\206d\6\28\207\9\28\0288\92\30\2,F\139\167b6\193\239\176\225\189\139\155d\203\142\179A/\155\10&@\241\199\248\223d\6\161\4N\0088\197x\216j\218\216\128\31\248X\16m(\1\145\192\241W\9`\27l\209P\2449\1\2\224\237+<\140 \128\165PO\1_\211\128\31%\9\128\176\156\0\133\135\1'J\2P\206\178\128c\19\224~<\225\18\199g\1q\2i\160d\2\27\15\5\182\166\0\28/\1\25\207\192\6\221\222\237M\176\241\0`C\5NT@\137\215\128\164\6$L\00062\128$>\6\248\130b\0\27\27\1472`\224F\8\242\198\162\0\0072~'\30\1351\128\4\199\11\128\239\238\10\128SQ\5\10&P\16\9\176pp\192\187a\185\19\190\20\240\92\150\241&\0\2156\188\146\136x\20\220\24\160\178+\4\173\6:\0\4]i\8\184\132\171\167\182BR\128\29\163\9\18`\6\222(;\28\127I\130\178DS\0\26\168V\192\243\132pyI\194\149\171'@\128\179\92\227\203Q\161`\3H\184\228\2\15l.\174\2064\0\222\187G\203\34\222\10\0\225r\252\254>\2\149\168\20\199\211M\193q\150\141\4\18\224\238\142\4\188\127a<\0089\6\92*\224\17\16_P-\0\9#~b\166w\215TD\184\10\208\229\219\6\192\187\245\17\20)\156\19p%\128\253K\188\185\203{\138\14\192B\1\227\1\232!0\16\2\189<\134\208 Z\132\248)\192\171\151\30\1\195\225\8\14\14\196\15\254\231\216\152a\20\164\128B=\5\188|\233\0170\28\12\136 \128\26\243J&\144\9\220\190\127\143\192\207\159\4H\193\221?\231\182\160N\185\156\0\220\2\208\239{\222\207\159?=\4\240\204\130\172\134\136\188\20\241\217\0u\34\8K\4\180e\18\174\26\207\1281\142\20\0:\17\128\165r\34\12\220\184\92^\138\149z\0060sW\139\160\13W\0XZ\26\210\233\17&F\28?\26\149\241X\18\15w\1778\210\128\187\187 \170\1\176\210\212\133Q\92\240TO\20\198@\221\0\250\208\4=z\150!A\28aa\192\243X\0 \200\6\250w\28/\1322\11C\138\247\136(\151k5\207\14\204a/\246Wdi\2q\127\207\192\144\158Ty\142x\162\220\165\129\15\31Z\26\208\4\224^\3\208\240\188d\153\157\6Z\173\21U\184gA\137\151%\19\128gQ\5\232\160p?\252C\160\161\0$,\149\179\129\216P\1A\16\128\4t\199O\217t\6\144d\161\3\13\1\176\128\128Y`\214R\180\31\8\1\129\185\185\150*H\160\147\1\192\245kf&\168i@>/\129\134\2@\127\218\129Wz\21~oo\195~F#\22\20\128Ob\165\129WZ#\2px\152\0\141\166\20$\160\150~\159\4\173\27M`\181\153\148\21\139\192O\172)\192*\172d\1\1836`<\150\192\2344\224}\10\128V\172E7\227\127\15\128\16D\222\248\230F\23\212\0256\1\224\20\28g<\14\2\217\0100\145\12 \0172\128<\0\178\21\26p-BA\3\154Y\192\247\239{T\7'\17\198=\223O\3M[?2\176\199\0\10D\140\189H\7\154&pk\0{\135\16\239\251h\212P\25\215\188^\26hN\6\240\186\141\203(\216p\4\1\230\254\4\224}\10\152\205Ch\132\139\184\16\135\195x\12\215\144\4\208\198E\10\168#\176Gm@\133\27\18zt5\22\180\177\157\1\204\198B2'`@i\241|\232\152\129[\21\144\2\29\177pZ\10\0\165\17\255\243\195\17\29\184\205\2\246f\15i89y\29\224B\241\145\223\235\153\173\168\0(\28R\22\22`\21G\183\31\246Vl@]\2R\160\17746\0\154\31\10p\171\2J\10\135tu\162\193\4A\240JC\169\133l\196L`O\0\173\198\216\9kc\23\129\184`\10\205L@O\1615\30\195\254Q\205U\227\215\214p\5\135\251\177\12\188W\1\163\14\249\150c\1\240f\15m\0\27\194\2\184\213\128\239J\29\16\128*8\0060\8\224\232w\15w\148\31\0\208\144\214\0\183\141\147M\0}\11\240]\7\184\23 \240\157\6\12\9h\165\128\186\9D>\141\3\4\222\169U@ \174\195$\192\199\183\16:\224\210\154\169\2090\26\193\0\182\147*\196\192\187\184\25\134\238*\1}+\240=\1\176\27\26\2HR\224Q\201@\223\4\234\26\208j\141\25\16)P\17\2.\0\212\161\148\1\220\212x2\174\233\194T`\27\239r\8\4\145\147\1\128\176\2\207\0223\178\14v\0&\19Of\21\136SX\185\243\253;\19\160\233\128'\137\241.\215\138/'k\182\20VV`\201;\9\160%\155\184\8\24)\8@\233\6\21\160\248\237\185|+\184I\1/^\168\205\136\192\7|\191\145\13\172\186\163X\160x\20\226f\164\215#\244\130C\5\182c\0\26\209\29\149\221\4x\193@\146\2\11\26@\203\4*\216\4c\183\12o\92\2154\224\197\159\0\174\27\4m\23\127\28b6\143\142\214\255\0\248@5p\131\16>\31\128\159_\235t\186\190\127\177\174\215!\27\160\165\251\24j\16\250e\252\0\1W\172]8Do\164\208\186\187kY\1\140\135\185\236\192c\166_.\139\175Y\186\23\23\235\6\208\11k-\238G\229\29\11\2\240\151x9\244\202\229\8\191\30\225\15j6\215\215\21`\141\0X\139\216\0\248\187B-\8\213\23KAy\147\0\163\17\224\12\191\5\152\195\4\188Z\16\248\226\176l\0\241E\142\23\130\210\138-\19\152\195xj\2\143\30\181E\21\186\18XW\235\208\200\6\224r\214\27\137F\164\22\136\129\245\184\14\19\0L\1731\30\194\179\182_\198O(\224\24\146\5X\157\0024`#%\8\139\28\158\196\175\175\235\211\193\4\234\2\192\167\158a;\8D|\26X\155\10\172\0P\14\210\9\172\191\211\26!\3\232\211\178\174\13\159\161p\252\5\142C\19X\205\2x'\1\129v\145\226a\24\23\19as2\0\1879\8\224v\20L\34\25_\137*V\160\145\5\220\193~\5l\195\196@\209/\154\192Z6\208\199\237\24\184\141\11\160{Q\241\143..\30\4\220\222\242\150\24\196\195Bb 2\128\10\28)\141\152\13\240\142\128\5\184P;!\27\144{\10f\21\244N\156\12\132\17\236\8\204 \1606\226\186^\240T\149\181\23ff\224q\197'\160\223S\187\209\140\215\1299\5\128O\157B\0\224}2|u4\196\167\2554\176I'\4\19`N\5f<\172\193\12nl\226H\20\128\145\0\206\14;\16\183\34\237\140\254\180\3\155\248YP'\185?\230U@\10\240V\28\2475\151,\0\196\251~\183\29'\144\215\1a\224\214(\2\247v \26\180\227\181Z&\208\235!p\223\225\153\160\180 T\128\239v\9\240\219\14\12\17\184\199\8u\26lv\225@R\187\195\1430t\144\133\190N\211\142\15@_\0160D`\1\128JE\10\152\15\220\176\241P\149L \191m\2\199\133\25\2185\131%1\2\11\215x[N\128N[\137\183\3\199_i\223\13\1282\1\215EY\7\140\167\173%%\1\19\224wU\2h\223/\8@& \246\182\148\4\14u@\188\172\1947\251\1805M_\233\22\139\26\128\207\191\28o\1\230\231C\31_V\129\128\147\177M\223\249\22\165\16\199\0159\158>H1\1?\154w\240]\219\136\128.gP,.\200\4(>\168e\3\243\243\5\1\140\232+[\4\240\20\209\130\10Da\92\3\11\192o\170\92\6\186\216\138\18\16\241\205\158\215\155\4\236H` >\244\149u\144\1288\14%\129\223)`\199\193We\174\1\224\193\194NS\5Z\24o\0056\240]\153\242\1772\29\234\139\1\17O_\141S\13\20\128\143g\198\192@\5\138xp\159v\15z\2420\149\13\192\3\162\0\208\171\190\129\168\3\220\23\17\128\147\137\24\143\155\203\2260U\220\134\6\128\231\26/\227:@\2\18\128g\206\209\8\142\18e\2\226\140\235\25\1\2511@U\240\163\2352\2\184#\208\235\201/\231\15\183S\192'\4\14\4 \26\129?\169\250C`\223\0\138\240\225v\7\0\143\170\160\0\191S\192\153\9\240|\186\198/\186\240\92\0314b\234\227\255\156r^\155\1\203\183\255\0118\12hs\127\165\149\13L\248\223\23,$\155\220)\224\127\223\215\228C\147m\210c\0\0\0\0IEND\174B`\130",["TracerChain"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\5!IDATx\218\237\154-l\28G\20\199\127\185^\164\25\169\150vY\12\10\12\29\24\169 \129\6\5-s\130\234\178\1489\204\134\6\149\154\178\28\168te5k\194\26\230B\195\132%,&\149\12\175lWJ\164\29`)\5\251q\187\179_\179\215\147,U\2559\201\246y?\222\127\223\188y;\243\230w\2313\193\205\20\159\152]\150D8Lu\204\17\241\132\132\148\4\135\195\133\222t6\193|\222l\205\236\248\217[\0200~cS\251\4K\152\5;?\255i+\3]gY\12\182\18j\182%\192xOg{\5\1481b\194%\204\2\205\131!&\198\16\19\17u\220\222\177\143\193\18\21\231\4v\196\157\207\161Oo1DX\30rLL\210:\211\177K\198+^\147\145\226\200\170\209\2246\23P7\31ax\196\0091@\167\128\8\11d\188\226%\1424L\194\144\0\223\252\25\7\213\177~\1\0\215<#\193\213r\130\155.\160i>\230wvkG\147F\26\2\135)|S\182\167\92\133H\152\141\134`n\254\143\134\2492\184\92-\235\249\225v^\4e\255\176\29\20\208\28\247K\239\233\192\18A\17\235Q!\148\150\132\184\214-f\170\7\202Q\29q\204^\199q\139\225\138\21)\239\161%0o\203*/\244\14\201\249h\222\223\227q\199\25\31X\144V\253j0<\173\133h\217\2468\226\28\135\153\26\132\235\156\22\177\228~\235\248)\215\197H_\11\182D\188\240\34\0052\158\176j\4\227\132 \204\159\2237\159p\196\21\9+\210\198'!\229\25\239Z\2478,b\164'\14\186<\144\247W\212\243\252G\213;\191\237\1C\204\210\243B\198w\181Y\130\11\243@9pl\203\252\243\226f\9\9iu\211<\245\230\223O[>x\2089FF\187\192b\216\247\254\183\226=Y\213\163\235<\224*\143$8.\189\171\30n\146\7\202K\155\237\165g\18\239w\238\155s\239\170\0075\159\154q\1\1666\14\252\152\206\159?\171\210\175\171\254\162\150p\215g\228\237^m\1462\209\3\251^89/\253\214\223\5u!W^g\14L\232\166\204\9\155\134\187SK\254\236i\231;er\12\216\137\19V7 lb\16\14M\164\178Q\9\217\127\0230fb\139m\182\209U\238\182\5 \1\18 \1\18 \1\183-\192\220\158\0003y\150\176\145\128M\223vf\250Df6i\234aF\205\219\169\2213\155\240\222\143\27\181\175!C\247:\238\148u{vX\192\149\247=\170U\14\154\18LcQ{\223[Mf\253\29;\235\157Z:\28\215\222\177\131\162\20iZ\213\195u9#/]4\215S\27w\193\27\239\251a\163Ti:\139\180\134\19\239\170\183\181\9\189\11\23\144ux\192\242}Q\132,K\145\245O\140\193v,\232\223\12=\227\1887\248\242\170\198\165W\247x\204[\92\181\2440\141\165l.\235\231V\7\92\247\135`\183\7\234\203\172E\235\232\11\246\139rmLL\140%\174\190G,[Y\224\188\1752\144\183/~\234\246\203\13\6\184\203\156\175Z%\170o\152\2437w\217a\142\225K\12\134\29v\248\154_[\230W,\248\196Gn\184\225\166KD_\141\136\202\1651\23\157\17\242\154\191j\21\146G\28\182\214\210\0g\92\146\22\197\11\194\5\148#=\194\18\241-gd\157\0096+\170\195}\201\247\130\197Pyfx\20\148+}\199%\23\216\206\21\159\29\204\253\171\162\1487\184\1354\0274_V\128\22\188\235\145\208\223\18~l\148\178&\215\138]\149\195\29)\167\92Nz\203]\243\3IQ\178\223J\185\222\16q\192Y\160\249?\249-t\199 |\195\34\223/9\233(\200\226\21q\127a\21\190g\18\182eC\149jc\12\199\189\34>\176\224\159mn\217\248\18\242\189\3C\196s\162F\252gX\142\139\146m\189\1428:\187\154\7\20#Lkb\226\188\193\181~\133g\211\204\135\8\168\191\154r\143d\173\217\144)\140%\222\184\15\152[\206\9-\202\152\198Te\188D\229\182=-w\132\213\17'\237\157o\1780\201\130n\239\254\135K3\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\196\15 ~@\252\128\248\1\241\3\218\182\147\0\9\144\0\9@\252\128\248\1\241\3\226\7\196\15 ~\0\241\3\226\7\16?\128\248\1\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\241\3\218\182\147\0\9\144\0\9@\252\128\248\1\241\3\226\7\196\15\136\31\16? ~\0\241\3\136\31\16? ~@\252\128\248\1\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\241\3\226\7\196\15\136\31\16?\160m;\9\144\0\9\144\0\196\15\136\31\16? ~@\252\128\248\1\241\3\226\7\16?\128\248\1\241\3\226\7\196\15l\175\140\245/\18t\164\213\0ts\145\0\0\0\0IEND\174B`\130",["arrow"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0(\0\0\0(\8\6\0\0\0\140\254\184m\0\0\5/IDATx\156\237\152Ml\19G\20\199\223z\237l\156\205\218N\236\196NP\213\180H\180U\15m)j\161ME\200\133V\149@\244Th\154r\235\189B\148\11\10\9\28 \162\167^\145\130\2\226\208\10\132\233\1\149(\229@8q)T\192\145J\224\136@\192\31I\214\235\143\157\127\245\150\217hI\29\127\4\3\151<\233i\180\235\157\231\223\188\247f\230\205\16\173\203\186\188^Q\234\253\16\128R\229{8\198\20\197i_)\160\7l\165z\225\158\211f\130*u\192\249\228w\220\170\21 AD\194\163\238sS@\149:\224\92\245\179\230r9\191\162(>EQ\148\246\246v/\156\189B\155\2Z\13\208\231\241Z@j\139\251\206\178,-\151\203)\221\221\221e\9T\146\202\207\229f\129\214\2T=`\173\150e\5\167\166\166b\134ah\3\3\0039\34*.--\181\21\139\197rGG\135\197\207\30ua\155\234Q\23N\1\160\2\208\0\24\11\11\11\221\0\222H&\147[u]\127@D\185@ p\227\192\129\3?\1\248\2\192'\166inK\167\211\155\1\188\11\160\15@/\128\24\1280\0\29@+\128\0\0?\15^\166PMa/\173&\203\19\195\231\2439^4MS7\12\163\243\252\249\243\198\246\237\219\183\156<y\242\23\1950~\29\25\25\217\25\12\6C\145H$\152\207\231\163\217l6JD!\34j'\34\157\136\130D\164\201H\248ed\212F@+y\144G\219\6 \154\207\231\217#\239_\190|\249\235x<\158+\22\139\2@\249\202\149+b\199\142\29\206\210\18\14\135o\141\141\141\141\2\248\10@\191i\154\159g2\153\143\235\240h\227\160\178C@\26\234\202\231\243\27\1|8==\253M\34\145X\156\155\155\3\0\134d\177\25t``\192\5\253\231\232\209\163cU@{x\208\0B\210\1-\141\134\221\5\228\142\237\0\186\179\217\236&\0[\174^\189\250mOO\207\226\252\252\188\3X*\149`\2196*\129F\34\145\255\129\202\28}\7\192\155\0\226\0:\228\127h\13Az\0\0136dY\22\27\253tff\230\187D\34\177\228\2\10\241\204\137\229ryUP\246\232\177c\1998\244_\2\248,\155\205n{\250\244\233\7\0006\202\176w\174\132l\0200aY\22\135g\235\245\235\215\191\175\4\232J\13\208[G\142\28\25\0010\8`s:\157\254\232\209\163G\155d\200;d:\181\200\156T\26\5|\15\192\182k\215\174\13W\3\172\7\2120\140\191\15\29:\2443\167\12\128\183\1\188\197i$s\178\181./V\1\252\161\30\192z@UU\189\177\127\255\254\31\1l\146\161\142\0\8\202\201\249j\0W\3\157\153\153\17\187w\239fH\140\142\142\238d\15\166R\169\152\156\213\207\1\214N\200&\136\162(<\232\229\199\190\190>\17\143\199\157w\165R\137\23\237U\183>^\213_\154\8!\28\8Ue\6\194\157;wp\226\196\9\223\228\228$\191\248wppp\226\224\193\131\247x\191\215u=\255\194\128\28\146\181\128\221\189{\23\199\143\31\247\1579s\134w\168\251{\246\236\249\237\194\133\11I\34\226}\157\197\14\135\195\182\167\158l\24\208\233d\219\246\154\193\136\232\193\190}\251.\158={\246O\34\154\229\207ggg\181H$\178\208\214\214\198\149\143\23\16\141\0\186\29xF\1365\128\165\134\134\134.MNNN\17\209\28\255\254\248\241c\132B\161\165\222\222^\147\136\2202\205\174T\142\213\2\132\167e\3eog!\158\241V\2S\20\197\5\155\150`4??_\138\197b\139]]]\156o\5\169EO\221\248\156\247j\1\186\31\10\203\178\132\166iv\161P(\177\167\24\140\195\173\174H~\215c\195\195\195\151N\159>\189\12\246\228\201\147b4\26]\140\197b\150\7\204[}/\159iV\22\179\254Zp\172\154\166\177\145\162m\219\5^\200t]w&\204\237\219\1831>>\190\156cCCC\127x=\198`\134a,E\163Q\215c\222J\187\92O\165]\203\131Nh\133\16l\172\144\201d,\246\218\205\1557\233\212\169S\190\137\137\9\206\189\251{\247\238\189x\238\220\185\1918\138\220\241\225\195\135\197\206\206\206\213\192\220#\128\168\231\8P\11\2089\173\9!\216\184\162i\154\153N\167E\127\127?\135\249\222\174]\187~O&\147\12\150f[\156c\161P\200L$\18\181\192\28\219\245\156M\170\29\154\156\178\92\14\130\203\245\214l6\171\143\143\143oTU\181\245\240\225\195s\129@ CDmrVZ\154\166\21\154\5\182\150cg\139lI\190\11\166R)\255\134\13\27\1889Uj\22X\163\7w\199\147\153L\198\175\170\170\2234M\149\247R)\149\14\237/\12\214\232\213\199J\173v\245!\154\1V\23\160\7\210{G\227\246\225\214\187\176\138W~yT\1\178R?\184\237\203\184~[\151u\161\215,\255\0016k{\155\230\1817G\0\0\0\0IEND\174B`\130",["TracerHearts"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\11gIDATx\218\237\157?l\220\200\21\198\127\218\240\128aGvR\23\149rgwV\169R\238\164T\231\235\214\157\220Y\157\29 @\236N\238\172\206\235\234|U\172\206*u\157\220\201\157\182\92\23\7X\29\9$\0\167pp)8\203\157!g\134C\138+'9\142!c\181\154\229\2518\156\191\239{\239\219\141\223\249\190e\194\8`\0040\2\24\1\140\0\254\232\0\34\199\251\162\246\187\92\23\128\141\223\219L\175\25\134\9@x@\200\245\128\136\26\230E\13\136\172\129\16\195B\208[@T?\2\136\181Z\5 \145\21\28\185\142\22\208\205\199F;\200\234\174\229\208\247\223\28\5K\243{$|R\239=$\231b]\2210\170\25\23\196\220\231\13)\0\143\129\247\0d<\229s\163E\194\199\143\19\252\170\15\8\245/\229\3\219\20@\204W`K\189^pH\1344\250B\184q'\136\200q'e\23\220\130\234u\226\188\168\232\208\2\245q\213\0\16;\159s\14\196\150\1915\7o;\8\233\6P x\201\204\242\209\151j8\218\205\11\163\229\154\1650@h\16\34\11\1989\211\6\132)s\207\221\151\157\215\221\14\165\201X\205'\206N\136\234\132\130\132m\3\194\148\0059Ru\194\213E\132f\190\252\236C`\193\141\246\217M\182\129O\234\179E\189\27G\214\198\146,\180V\152\178P\31n\222\127\249S\154\127\201\158\250\203%\167\234\213\17\187\234\213\5/l\143\1609\21\235\247\243\15\224/.\236Z\253\20\193[\238i\2242^\1\207\213|R\150k\158T\173(\221-\176zF_y\7|\133\202\188\189\196\8\14\184GQu\193\130\148m 5\222\187\199\1g\245\145\212\92\142\155\203\145\185\20\201Z\237\132\152\164v\255\203O\213\199\1965O\200)\200]-\224Zv\218\215\193-K\187\216k\9\179/E\150\1c\155\237\219\150\225\175\198\211v\215j\92#\178\142Y\187)\223J\248\169\241\8\236\181\130v\197\182\238\230\238\130\229\251gd\173\2303\206\15472q^\214\252\231+\5\146\130\23\214\169Z\239\146/T\205\193\206\5R\27\29\146/\204\156+\1\196\204\248\162\213\246l\203\187\20s*J\217\225\196Q\243\1529\1536\13U\15b\227\150^2\29BB\204\166u%\157rCAn\219\208\12s4+/\155Sp\195\212i\222\218\155&\1836\189\252\201\144\228d\220p\200U\245\247+\14\185!\171\214\210\250lz\235G`[\196\0041?\147\2\25?U\139Xa\223On\12\226)\21\218\174h\9\226#\240H3\142};\27\13\212\7\154S\247\169\218G\174VR\219nz\160\0220W\210\242gK\155\251\157\230\135\4\224\218\31\183\172\164\27\131z\203\133\199\185!C\29\20C@\232\176\146n\172\129/\232\228\222\217\24\9\139\17\192\8`\0040\2\24\1\140\0F\0#\128\17\192\8\128\255R\234\182\237\168!oU3\248\92 ,\175\164\229\226\194\250\25\25\2\34\10d\130\132\147\1jc\142\172LQ{\11\136\198\145\219w\222u\241F\178\223\233X\212\188\30q\163a\139\218y_g\140l5= \220\241\3\186\195\165~\217\21\3\180\172\29\27\212\149\157!\147a}\192\230rJ\184\207\01410\231\162r\186\136\6wR\146\190;@\193\156\207\228\20\170^\225\226\92\235\143\160I\219l\242\172\230\9\255\202)\159+\199\211\1387\186\207Q\1417\184\23057N\202\199\203\152\164\138\11y^\145Nf\185\226U\245\140\203\230\127\206\3k\205K^)7e\128\159\176\238\251}kaBV\229\177\214\2\239\241\209\20O\236~b\219T\188\234z)o\188\230\225\13\9\155l\146\240\198[o\1397\164Z\159r\174\5\230\240;P\28\186\187\164\236\147\170\255\241\242\9\219\28\24\166\133o1*\145\198\236{\152\224eyDB\194\163\150Z1\176\175\174*\252\171\161\168\238\127\179\165\249W\23\143\131\234m\177\169]=`9\158\6\174\166;\236\4\214\156\134.FeS\133^v/x\225\223!F6#\16\238nC\34\190\247\142H\134\3\144\148\142\246aKn\0071\1772|E\02174\92\185PW\246\2X\145J\231\131\0038\183s\176\19'gz5\168\249+\23\7;qR\177\191\12\10\224\23\27m[\7 \13Bv\206\229`\230/\153\1876f\19+\15X\162}\29\192\136\135\148\140\215\234\138\22\222h\226 W\202\231u<\8\128\227\218>\160\181\19.\219 \227\134S/)\223V\10\224Tm\202\10;o6qP\242R}\232\220K\202\183\175\1493\206\213\2058\226\240&\173t\2449\179^\173P\1282\159\251\130 \34\7\11*\212%r5\133L{\222}I[\23\181\19U\235\209\204\220\156'\196\158\208\4<!\11\1332\239\10\131l9\27\154\16\146*\2083d\224=\173\2\150\188\230}}\0\141\249./\2464pz\190\0107\239\247\15\172vpi\21\164q\2288\168\232\179\222i\21\172\145\185H\251.\14\10=\2060E\176\239\237\1443\206\213\160\203|\164}8sZ\135 H=\16\202~/\195\205\195\159\254\230\7\240\141H\253\1927\254M\1967~\227_<\160\224\7c\212\255P\153\207\249g\168\249\16'\213r^X^(!\179\204\12\177f\190\0087\31J^\155\193\171\9\130\148mcf8fa\152\15\14\130\15e\207\155\16\244\201\169\156tz\152\15\223\150Km\133(\200\201\201\152\243\17\128\143\204\201\200\251\152\239\22?`\182B9C\92\2\187\10Z\15\243\221\194x\204P\199\130XE\11-C~{\152\239\26GT\143\182,8\0035\223\209\199|\159\16\142\186SR\132\184#\135\141!\1779e{\231\224\244\13b\17Ce!M\6;\235\202\1612\173\24)\155\17\192\8`\0040\2\24\1\140\0\24\227\7\184\203\216\226\187\138\172v\2YGly\167\212\241h-\198Ex\218k4\248\3\176e\159\22\238\1350\212#0\19\199\169\165\142/\131\25,~\131\161[`E\251\235\169\142\177b\206\215\214\7L\175\226\223\21\153{\193\12\152*n\241#\127\181=\134\201\224\227\127\159G\138\158\218c\151]\246\212o\143\216\183\209\215\238 \150.\167\34\221\143\246\179\22oa\166}^\243S3u8\234\145\196.\188\7\177-g\218\231\150-k?\26*\137\189\250\236\5\135\184\152\195 \1\4w\236T=8KX\143\168\2398\212F\0\218Hxg\131\28yS~\235\30\128\216\29\142S\165\206g\204,\158\212\152\25\1536%I\151\2\131\30\188dsA\152\129I\205$a\9\188GrT\3p\202\7[\190\229\10\128\208\0028\18vx\12\192L\11U*\239\234=\243Z\20\153\180d\174\127\224\186\202>\0078R\188a\225^\13\5(\247c\194Tk\194S\174\128\7\218\29\205\152\25\30A\217p\225\165\142\148\191\204\230G\155\212\132\31\4\187L\171'Up\196\22[\28i\239L\217U\243\189}\177\149\202i\153qHA\193a\245\187\180M\199Qc\4\28h\2277\6~4Ft\12\28piM\240\19\141\132\241W\180\166\252E\150X\15\17943\170\239\7\248\213K\143\226Y-\244/(\2251o\165\166n\130\19\31e{\202\223$l\190\10\174Qg\159e\155\134M\147\190o\143\1578\247\238s\1653u\188\133\182[\238Y2\142\157Tm\1\28+V\185-\11\217\255\142\179\5\202\208\133\153\17\176\169\207\2313w(\130'}>\224`\178\242\131\11\149\166o\159\207\207|T<\183\242\1486\179\200O\140\241\144q\236\206 \31J\145i\21\206\185\148\246H+\243+\9\143,\156\19\235+\9\149zR\184\0075\239\138)\165\130\144\242\0014%\162\0006\2486\167\227\213L\150\169}A\206\12X\180\167p\15+\140\166\239\140\18 w\138\161\172\1@\207\20\238!\1\244J\225\30\22@\143\20\238\161\1\220\153B\223\200\25\141\0F\0#\128\17\192\8`\0040\2\24\1\140\0F\0#\128\255\25\242Zt:\27u\168\29\154\252\222?\251\158\190\177\229\194qa{&u\183\218\157\142\231\225\135\244\246\2502\92:^4\146\218\129Z\174\136t\208\214u\145Y/\8[\234\183\233\162\17\181n\181t\233\218\0\152\180\245\210\1607\3?r\198N\163%*\215esE\195[\188\18[o\214\23\26\201\231\213\172n\134n/\243\233\31\178\13\192g.\249D\25\202\172\131\136+\255\34<dWQ\26\11>U\185\250\194\224\14\130\4\147Kw\2373\139\12\240\153\242\24\155\217\247\130\148\3\14,\18\193\175+\149NK\202\139\205W\188\204 8Q\247m+G|\209H8A\204\159\13\162\206,\11\229\228o\178m\22\229\246\210\252\182U\240\20\131\138\188\208\0\2365\168J\26\137\207\11\3\130\3@\169;P:h\241f\146\197\234\174P\173U\180&\197\29jz\165\21\128\137U\232\243-\4$\180\159\144\146\144\144r\18\144(\15o\141\145\34\92\196\165\224 8\165k\153\254\31VR%\2`huL,\147\201\143\193k\233\30\9I\135\252\243\31k_\205`M\255\223\233\148\224\152\6\183V\249\224v\218\210\255c\14:\237'\194\211\255\203\210\152'\162Z\226?\29/\184\11\29\1\151\1439\183\179\231\220\153\8\128\248^{B\233gN\191\3\144I-\231\28\21\162\177\1742\175v\8\142GP(q\243u\1493\191n\185D\178\184E\1665\173+\200\194\167?\176\2200\157\173\241\254=\217\247\178R\0308[\235\3\144\230WiL\26\234QR\233M\15_N\141\205\136\180\247\129\18\225\5\215\131\155\191\230BS!h\253\26\145Tc\206\25D\4\225\137\177\29q\180\0U\232\233P\226\7\212D\16\10\255L\184J\246\206\172*\244}\203T\19A\240\136\231\215\197\15\134\130P\138\231\7JB\181k\241\2473\239\20A\1528\164\220\138\129 L\141C\137\133\252\1598\191\14`\8\8\173\230\221*\28\210\128\240\184\135\34I\198c\223\145\172M\14h\213\25s2r\158\178\232d~\193S\245I\233\15\251\241K@\232A=\9\207\28\218kX4\24^k\34\8\222\192\15\191\143\168\155\248\1}D\16\218% 0N\204\155\173\11\213\145\154t\2e\0\194% \150\16\18\239\185y\170\154>X\133 D\2\162\2387pC\168\155\151C\168\247\215\0297\137\19\194\180\234\247\29\242\240'\29\149\7\150\195r:\140\249n\10\12\190V\176\153\31\92\129\193l\133\27M\131\226\164\250\182\150\162k\172\225\164\243\151\7\173 \252\170T\171.\249\181\175\249\174qDM\5\207\11`\207\255e1\12\172\192`J@|\128Jq\168W\160gt\171\19n\193\185E\2\130\187\148\128H\13\0\127\28\9\136\1\131\253\250G\211\137Q\2b\4\240\127\2\224?\128\24\9\173\158\220\202\149\0\0\0\0IEND\174B`\130",["TracerFrost"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\21IIDATx\218\237\157=l\227\216v\199\127\227\168\184\4R\144\197\3\204n\217\4\144\129\20Rgm\245\180\157\220\217\11\4\176\6\8\1762\16 \154\206\222\202Z \192h\170\216\221(\213h\171\149\139\135\216\157\213\173\182\147;\169\179\138\20z\29]\4 ;\222b\128I\193\163+\146\162d\201#\205C\18k`\143\172\15\222s\207=\247\220\243\249\231\155/l\252P\128B\161p(Rb\204\132\0\141F\3z\179\139\237\2417~\188\18\240J\192+\1\175\4\188\18P\200\209\243y\15\253m8\160V\28@j\247\28PK\137\208\242\142\222%\1*\241\147$C\239v\17\0109\231<X\137W=\158\8\208(\249Y\223fX\139\236\189\133\149\246\24p\137-\255\254\157.\135\9\9Pk\12\157\148\151geg/3{\139:\30\138:.\14U4\30e\172\196e\213\218<\152\127C\173+\3\22\138!\154\26\17\3\20\167\132\180\240\229\2\207/A\252\254\156P-\191\215\92\130\152\11eJxh\20\10M\145*\142\204A\1739\239\217\236\21vB\180\213*\2\226\143\196\140\238sM\29W.\241\142\14\19\28\225\206s\154\34i\174z\140\228\138\17168\127\247o\241B(\10X\252=\255\194g4\138\1M\254\129\191\240\0258\197\230\31q\153\0\159\249,KW\160\128\197\159py\226\191y\195g\10|\150+\149\249'&\2523\127\194\225\191@\222\139\191\245y\2496<\166\2015\231\12\8\137p(\163\0\23\143!\21\30\185]c\219\197[x\138M\27\139\10\29\217\210si\200HE\146\128S\92\142qq\241\177\176\241\233\2\30M\238\240\184Yc\248\248\255\18\208\165\139O#\163\210\230D\232<\2~e\31\240\185\147\149\244)2f\194\7J\156\16\174$\192\226;\198\242\215\19\191\241\150\30U,n\229\155\22\17\10\189\184\147\222|\153Qn\227\160pe\240s:@\147.Oh\34B\180x?I\145\139=\163\34\0307\216\2449a@\0\20i\19\162P\0923LxL\145<KxP{Faj\34 \160H\147\143\242\177\144\14Mjhy7\255q\131\166M\25\139)E,,\158\248\128\135\226\1401\22\138K\138\216|\148\157\148\218\15{\153SO\0190`b\2165d\194\200\208\189L\165<\0U~\34\194\150\1417\21\9\138\213\155\139\143\194\227\19\131\172F\216K\13\31\161)\211\198\231\6\13\140\241iRY9\127\168\160\168S\167L\135\162Y\30\155\177\232\0\155\0\135.\30.\221\229\154P\11\163GLQ\12\8\240\233\18rO\143(1\255E.\12\233\0030\2\142\168e\14w\1971G\220\2\129\8x\174\30\152o\145\7\26<\153\247\175\137R\236\207_\4\143s\166\140\169c\211\161FK\244\129\162J\29\128\22c\34N\216g\154\254\234\155/\171\13\18\157\248\153[F\217\248\128N\233\130\22\251\12\1680\161\2\244\232S\164\142O\139Pv\20syz\243e}\147L/\13P\232\148\5\0005N\0\159.S#\192\135\248<,\0062\10k\219\191\171\14\213}9)\226GU\228@\167\216=H\237\34\157\191\11\150\15\190\218\14\8\169rI\17h\208\165\206\13S\238\153\210}\222\30(|\133\253o\153m8\164C\137\22\16\209b\138\226\1486\224\211\161G\159\10%<\174e\183\172$\224%\143\18\167\132x\192\189\28Y\26\11\13\244\25\240\145:C>\136\26\222\137k\230\226\1608\225\150\155\204biB\250\248\148\248\14\139\6\205]p\224\4\31\184\0\92B\179\230\243\249N\185\161D\7\232\210\217.\7b\245|K\135)\26\133o\196\245\19\22\158l\184\16\143\1\247@\149\253]y\199m\34|:DD\148\248\132\143\207%\223\17\0171\193C3\161I\192\249\162\152\23\182B\128N\168\161K~\228\20\155\255\2247\222\0180\165\11L\249+')\173\186#\0024?\160\168\162\137\184`\31_$\162\1597\248\246\8H\171\233..\1434\184\206\136c\238q\182\189\8IDD\132\166\194\144\136w\132x\242J\250\31\203\173b\190rGh\20\17\183\244\169\1\29c\1\146\209\13;Y\130\244@\229\133\131|\169\154\223\30\1\201UV\153\21\215\235\31F\219\218\11\207\206|7\28X\28Lo\26\166\219\230\240\250%q\194\237\243\2245T\251J\192+\1\175\4\252\255#@\253\173\8\216<\156\189U\2\172\151\146P\216\1\219\245&\233\157\237\17\160\2145AvA\128\133\197\159\177\232\155\144\196\218\233\157\194\139$Z\165\226\3`\3'x\20im6\252*!L&\92T&\19D*\15\208\195E\225\129\132!\173MD\177\176r\142\234\25>\204\2229\151\216\199\20\11\143\135M2\140o\190\172\18\171d\26/\202\184`\0226\10\151\18!m\34,\2\134\28\1\21\252\148\31\244\130%P&\130\174\176pP\216\28\224\200\2439\155+B\212#\22\224pD@\27m\164C}\157\34RX\184\252\142\141M\155{l!\200\146\1j\180\169\1\202\4`{\188\227a;\154p&t=\92nq\136\0\7\7\155\223\248I\222\29\224K \22\9\199\14\151,\225\0119\16g\17\193\225\138\3\192\198\198\161L\217,\195\5P\7< \144\21\255\179\16\165\150\228R\215\216\5\201\175\222\224s\129\151z=JD\146{\212\241(\1C@s\201\1\129\4\163T&\247\158\171!\159?\140\198\140d\15\196K\128\145\1\128\1\1\13<@sH\151\3z\28e\34\202*\149S\220H\19\214D\179\197\27\177m\254J^\166\203\5\22p\2\18\144\156k\202ha\238\11:\178\144\235\92)a\245\132!\154\9>.?aq)\145\208Y^XI\194\162\2\248\92H\206e\246\137\134\201\143h!&\167\8`5\7&\92\224`c\163\249@\27\139F\174\164\192\136N*\167\22\167A\247\233H\230\241\221\178sroe||\22d\138g\2142\2500}6\20%\24\143\201,)\20M\34npphQ\166$i\193\1334x\225\25?Wq\201\17\1\10$\1\9Uz&Q?S\212\147\148\180[\28c\209\197&N\253\222\242\132\194c\188y\140(\249q\155@\244c\151\134\153\137\3\4\153\4\174\162A\192\8\7h\2024\202D|/[X\175\203\1\5\252\194\7\163\251\227\159\174\200~\2528\148\249'O\207S\160\131\131\226\24\23dcZ\184B\234\154\28P)\30Df\247\199\210}E\151\169\216\1\227\140\173p\0044q\18\175\249\140\24\227\175\175\9\213\2\25*\145\188l\208%\162\193\149H@`\136+R\19\189\233\152\248\161\5t\25/\206>\223\30P\169\146\150l\34\207\146\172\168\197%\14\17!.\17\29B\170\148Rs\134\129\236\141\26U\224\1453BI\131'\164 K@v\248\223\185I\20.\204\172\127\27\11\155\6\238\194\242@\192\16\205\0090\162k\146\158\31\233\211\201\171>N\19\144\28\222AQ\225\10\8h%r\169\202\188[\23f\207\136\152\210gb.}N\25\24\2085\137\255\220\226\231<\2f\3\196\191\27T\129\17\215f3\214\168d\152\13W\11\21\6\176O\27\7\184`\152xo\5\1\201\225\155\212xg4W\1312p\143K1\197le\254\138\215{>\199\200d\148N\249A4i^\232:\135\128x}?q\0\220\243\135\232\245rj\190\143<0Eq\204\129!c\196\141! \202\228\157\151\14\159%`6\127\27\135C.\18\219h\182\206\15\244\241\141\136^b\209!\226\130\8\203\28HZN\1905\134_\166\136\170TE\192,\25\248\9\15x\1511\181-9\172\218\180\136(\211L%\230\244\138\0\246J\2\92cx\0\140\196\230ms\159\177\245\171r\10h\224\130+\34\202\162%\213\243\3\175\34\192'\194b@\196\17>7@D\27$/\26IZVQ\134\196\249\22\207\190B)Q\174\228p\207\207\171\157\245\189\92+\224\140*\0294\208! \160\140C\151\144\128(!\225\17778\203\22!\137Y\11\135t\34oC\223P\3\19\20\251\1560\149s\238\148\136^\162\20kn\142\164++\6T\137\176\164\8& D\203\30Y\139\3\243b\157\128\1441#\218\4\4\156b\165\12\174X!\1995\18\243\242\151\217\251\22p@\205\148\243\169\213\14Ja\133\17\242V\190\244\129'SI6\187X\27\215\16\144\182v\187\156bQAq\195\1E\20\29\1692\201\149\133\194\130\0092\187T\242\0\238\164\170\14\207\197)\133\178\169\23\152\219\210\19>\208\6\202Fy\13L\149\217\26\174\153N\1764$4K\18\167 \21\13\238\169pKO\132\2412\245\29D/\204\204\215\128:G\244W\137\226\222R{8\157\237\140/~O\157G\26\226\1?\209\197I\28\2013\13\24\251\6\177\195\222xY\132D/\24dJ\202\214\34\198\216\146\154|\196\199\167N_\230\27[\5\161,a|FT\217\231l\221]\176\200\137l\224\173\199\31\9\0290Fs\13\92\25\158\141\24\17\16\18\2\3\206\228\147\243J\180\0238\167y\199Hl\166`\130\18.\135\0343\191rFH@\0008\1324\9\248>QC\184A\140(\207L\137\205\236\185\181\251\200\175Dx\132\12\197\210\139\140\150p\205)\161\19\165p\250e\129\202\185\179j\211\2\238\169\224\16q\128\34\0)\215\154\215K\170D\205@\178\20\238\171\146\215\177X\1344x\194\230\8\184\161F\219\132h\230\167~\214\5\127\2304\220\2190':&\18Ka\2005\200&\212\11:de\209\194\230\28\152%\228#\169\27\131)!!'()\205\137R3\221 \133]\216`\2543\198^3!\18oH}m\246\184\176\241\2400\165#\165\239q\152\250\171\146\215\133\23\148i\232D\233>\219n\243y^\14\212\250\214\206\1829\144N\197\168D\188\240\27\166\237\244\1545\150;\204\154\189\160\179\2465u\251J\192+\1\175\4\188\18\240J\192\183-\231\219\208H+\236lj*\227g\234oA\128Z\248+\183\193mW\4\168D\214h\254[\175.l)l}\246\243\242\14\155\26~\162\173C?\31\162\225+\202X\34\1471\155\185\179\31qq\169H\163\224\146\206\229\237m\195\184\174\192\225P*+\154\92`SOt\179\146\215\181Z\216\234\0024)1\193\197\230\15J\212\185\227\20+\17\248\205\225\194\222V\133\176D\25\27\23\11\197/\28S\7\174%^\232\229\199\10\247\182*\132}\142phJ@\255\134\0227(\154\1844hr\176KU\28\175\238\132Kl\34\154(\20\251\248\128\162H\137\159\168Q\203\227\192v\139\217B\174\1\133\199\21\23(\226\1903\151\144k\142M\184S\239^\15\248t\232\18\2252\230\2\143&>ow\221\224\0\240\29-:\2484QL\217\231\134\0\152p\150)\131\250*\2\150;\164\31\185cJ\155\17]4U\0064L\23s\244\181\167\161Z\163\229\203\227\156\14\182d\24m\160\1951=Fh:\132\249D\20^4\92\222\251}\246yb\140\135\6\246%r8\230\1321=j\203\34\230\133\181.\174\214\240\152}:h\20\29,\254\149#\2\238\0\151\14\2231\224vY\188\176\176\162\140/\159\4\189\162\239\18)\233\10\232\162x\207\207D\132\216\12xZ&\5\133%\195\171\220\225+\137j\177e\129\11E\11\143O\28\209\0\238\208\248<$\194\152k,\193\34\1\22p\204\132\30e\19\3&\183\249/\190B\15\159+\137\150k\6K\130\222KqH\20U\170t\168$r\29\138C.\153\210\164\199T\206\180\197N\171\217\243&.}\19\190\214\171\226*\249g\193\148:\31\1[\180\250{\20\191b\177\143M\184$@\153\12\212\246\233\226\19\153d\246\138\128m!\183\140\177\198\144\0107(\190C\1\19*\4\196\2130\234\217>\171,\252\199J0\153\189%e\170C\1664\1690\193\194\226\129c\218\12\169p\143\243\12\17:\5r0\159\185~\2063J\214\205\220\209\231\29\208\230A\136\26\224\224\225\241#Qn\153\239b\16/9\180\222\4\12\199\2\26\212\164|\235P4X\153G>\172\25\158\253\138`\1812\219\232\14\133\162HK\18oU)\201\210(\254\147\31W\232\132\23vZ\165+\1350\229|\183tQ\20%m\9\138\247|@\241\145\210.\0\145fy\225}~\145\225\250\1844q\25\0112M\145\3j\156\227\224R\229d\187\238\185\194\226\18h36\1379\133\207\1\14\21:ti\201\144w\4hc\227l\209=\223\167B\1491\10\143^\162\153\213\226V\202\1784m\166\244\185\227\167\149\192\24/\12P\220\2\142\228:o\169\211\160A\7\232qb\148\233\5%\154&\163\190e\2\190g\192#\13\6L\185\145\1\235\244\0250\164md\252g\218)\92\142\173\17\160\137\152r\6\92\242\179y\205\165\15t\17796\159Z\163\153us\25\136\183\217\13\01082\1492\231<\2020\239\232R&\192\161/Ur[\221\134\139\142\179E\141\26\174T\211\1963\1839K\1813\171m/\1296)X\139{\169\161\249\179\129\241x\199\3\191Q\227x\155Y\147\189\156\243<B\227Sa\200!-n8$\34\162\200\148>\142\129\248\216Q\156p^\140v\206=\22S\134\20\209h\254*XU\158\216:;  ]C\28\242D\196)\154_\4\153(D\211\226N\186\234\163\237\16\144_S\26\151+\1408\161\200]\202\224L?\182\128U\187\188\136%\160\206\136\209\210\21W\187\9\213&\1638\131\21'\188\218m\2388\171\21\244\174\134\207\175\166{\22\192f{\195//fS+\231\207\238\195\245;C\229|\205\152\188\18\240J\192+\1\175\4\188\18\240J\192\255\1\2\230v\179\149i\17\254\230\28\200\2268\175\15*\252\21)\155\228\252U\170\197\241\133VT\225\133s\143{\239\171\180\128\128\183 \200|;\6DR)Lf'\5\6\1606\233\185\255:\14\196\243/\1549\199\9\170(\211\248\178\3\14$\231\127O\7e*\3\28\186\220\191\140\7\133\23U\10(&\148\185\146&\23\151\247\204\26_7\134\151\127\243e\147\188a\178\25\2382\213\1297\226\3\1a\194K^s)\242\8P+\151 \6\132p\176\169\152\14\146\17]BBC\194\6p\171{+n\19\144\5\254\152\189R\18\0290\149n\212\136;Y\253b\174:R\11\26c\141\180\221r>\28\210%\144f\246I\202\165\255\13\135\6\131\140\247\1722E>\25\231\183\144\219\242\154N\198\235\212\6\156\18\224\2401\213\18\8p\133C\192T:\203\242\192\246sA\179\11\185\27m\214\222\23525\216\1\152\252\232\17\2478\180M\27\172\6\206q\8\12\182w\18*F\225\9Re|%\157\142?d\241\138U\2i\228\158G\222\161\1\135c\19\176\140\223\189\197!\192\231@\154\27\28\2\222&\186n\21M\238\164Y\254#\7\28\153\232r\148\6I\217c\177\231\244=%\28\20\17\30\14\14\138s\26\28\166\216y\198\8G\202R,\28#\21\1524g\131s\28\28\28<\34l\28\154)e\181$mgq\200\17\29\154\216L\176\4\250c\0T\205\153\23\255\187\150\0\22@ \240\15$r\1750\144\1550XL\177\249D\29\151\247\171P\187g\128\207\16Q\229#.P\196\198f\10\6}\4\211S\2101$\180RlU\210\14\234c\227R\4<:\2\166r$\208\236K\239_\0-\145d\11\23\168\10\248G\128\151\184\143\195l\184;\153\127\18X}v\243\128\0\7K\26#-Y\170\17\213,\4@!'o|\193>-i\224)\227\208C1\166\138\189\160\201T\174\174\140\205\179\161@\208[\166\149\182\157\135\127\159\31\170\181\18\207=Z\148\136D\10\156\133~\211\2173\203\12oS\5\92\26\180R\141\226V^\22\185\176\16\170\182L\187\255l\155!\185\178C\134\132\178\150\139@ Z\16Z\20\138Ci\8\140\164)\220\195\225\128+\224\136\167\213%\28\17>\1>}\166\178\230s\148\129\3\188\0046w\246\156\176\13.G\213T\141Y<r'\18\226Q\195\197\207\198\157\179\138\200\22k\207\145\231q\254\248\200@\28Li\25\20\22%=\218\129 Rk\193pw\12(\194=c\25>4m\192\25\12\134Bn\1324\134\187\15\209\1489\164\152\232A\247\2321\160g\210\220\201[\144D\130\219\19\201.\130*.\15\140\18\240\7Q\214V(,9\173mN)\27\132\5\159>#\234TDGT\233H\201\222\236\211\154\10U\25\220bH\14325\92\233\189\1572\226\1540/\217\183\136?0;\142~\199%b\204\144\135\196\17\221\198\149\182\198\128.\22M \144\202\201x\230>\173\132\180\31R\161\132\133\207\15\249\247\0\200\199\160\176\1778\22\1561R'\155\162\200\185\25,Ja\19XD\92\11\10E\18\133AS\5\238\12l\254\10\12\138\172\231\151E$\177\164<\243\132j\142\1692\160O\128\150\170\177\228\158\159\131\234\172\141Y\173E\29%[\187\180\177u\6\1408Iap\4R\186GN\205H\0268zk\206\169\218N\8\191\176\194\251\201[\130\217\253\9*\11\190B\147@\10:Yh\131\211\203!\0006\17B%7\133h,`\175(#\150S\218\169>\244\141\1320\233|\164\183\161J\220\171\194\145m\24\241+E1<&\148DGX\192\128\158\25\162d\182\225Q>\20J!\23\145\205\194fH\25\143\138\0^\245\25Iep<H\143I\130\205\1}\2388\199\21Eu\200\13Z\176\136\16E\164\204mu\158\197!\153\159\6JT\177\149\2\189\25\209\145-Y\21\14\12D\201z\9\29\17\127~\204\144\169\129\137\9\179&i^\21\141elc\27\11\159>\1909\140,\163\231t*s6c\238\1323\142\229\240\142\176\8\25$\0040\144\22\217T\175A!\167\146\240\247\212q\28c\238X\130\1960\204\173\28\152\207Jq\199\128\142|\195\165\197\173\28\225\135\212p\249!\139JUX\216N.\142\24\220\1\211\132Y\1\143r\174EKJ\216\34\227\186<r`\148\245\137\248\13\136+\175WYD\10E\196\9EN9\192\145\175Y\140\1282\15\169\3\149\133\146F-\193\10x\224\128\27\2\1\141\155a\217\181\25\19ek\140\247r\139\179\131\4\222P@\155;|\144[M\233gn7\18H\17\167GH\219\228\159\227-\153\2271\22r\239\199\224%l\228.\154\136\10\152\225\243\28y\189P]Z\226\22\139\1\202h\205#\170\220\25\143r\201Y\2242\192\147KD\192-\129\172\22541\188J\0A\1963\155\219GZ\202\129\28\193b\24\2>\190\200R)\171\11\246\22\128p\238\197\220h2\5&\132\132\184 \0028\199[Q4\13\0X;e\172\199h\20\241\34\132L\196H\185\197\34\226,\187\128\139U4\191\16\208\229Ln\128\16\18J\195\255\192l4%.G9QIq\149\1940\211\226M\198\128\24\17EB~\229$\225A\1740\203\225\7a\169\197\163D|\174\153\242\144r\92>\225\152\2375\5<>\2416a\132<\208\21\131\28\166\28\136pN\22\133x1>\144<\136\221\4\190\4\9`\180{\28\2\1749\228\8\184\231!\17\160H\206q\0229\242\13T\150\206br,3J\151\221$\196b_\130\19-\0289\11\134\12\8\185\20\18\158R\214\143\202\169<f\149&\212&\146\1477|\236z\196\225\8;\243\137\11\174p\240\204-\148\242{\237V\222DC/\196\178\178\195+s\207+\219\196\136\193c@\132\230-\251<<{\7\7\253|%\21\185\245\192s\6\142e\149=\217\7\158\20\250\205p\26\151\7*\245z\205n\203\170\134t\194\222\211\130\214\134\185k\199\7\131\199\179Q\181\225\222\218\168\3\233\130\237\24\2421\144\211\34\162\204\229\194gv\6\128\16\161)\10\232\29\192\144\11\9\211\190 m\179\25\6\197\22099\162(\133\254\177\3\211d\178\26\246g\155\249\2\13\132r\231\203\153\9\146\237#\216\25\14\201\156\0073\164\170X\191\5/\155\255\250\9\139e\16\138.%\198\248)xD\189\203\164\149N\245\209\146\178\1\190q\231uD^\127\201\142\177h\178\165~*\151\156\255]\217\243\255\1/\152\255\142-A\220\4\0\0\0\0IEND\174B`\130",["TracerPlasma"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\29\132IDATx\218\157\1571\136\28I\151\231\127S\219\11\145\176F&\236A\23\156\1614\179\141\131\234\131\131.oj\188\146'}\214\167\207\26\201Z\141\167>\206P\15,l\143\215\1303\212k\141>kz\172\149\188.\227\150\1691\22\170\173\237\1305:\1415\178\141\131,\184\15*\225\0062\14\250\1843\242edDfdU\214\148\144\212juUD\188x\241\226\189\247\255\191\151_\253?\204KY\127\214\127\191c\202+4\160\8P(\34BB\2B\34\18\206HI\184#G\163)\209\20|K\19359\5\154-\26\204o\207k\212\249\1426\127k\224\3/9\231\1665-P(\1581!C\1471!4\239?fLF\225\249\196\189\19p\135n\190\186\228\21\175\184E\161d\232\0\1369E\147\162H\209\156\18\154\239C\214\187\172=\18\208\214W\246[\0207\252\1291\183\196\34\131\152\4\197\189L\232\30E\34?\27\147\146\25I\237}\141v\204\212\254:@\177\229%\0053^\0163!fM\129\34\2`M\204\4\1368%\245\140\211;\161#\175\176\252?^\169\225\138\132)\167\220\147\201w\2J\182\164\156\162\129\0073\1\133\150O\210\195%\208\214\6,\253\175\254\28\147\144\240\192\26\152Z\239\201x a\194\157\165'\3d0\218\185A\170\245\181\34b\34\202\167\129\21\10\133\146\137\166h\10B\231\164\4\242w\239\20F{tD\201\254\215\235OD\249\178\150\172N\209hB\20\9\177\252,\2307\253S8\218\171\166\202\172\161\26\254\132\149\236\1786\231E\179\2\166\20dL)\216\1785\171\175'\170D\187\244\240\9(\179\254\234\207Xv?\149\15\9\156\15\11\129/(B\18\182\20\228\168\214\193VF\193\245\190-P\158\245\31\147p\130&%\19\211Z\2\165\24`\205\140%\176%Es\194k\209\14em\31\29{\186S\7\236\183\6\132\156\144pLJ*B\175\167P}5\227\142-%\154\148\148c\182\156\240\145P\222\223\157\194\206\9\168\2066T\187\159\144\145\145[;_O$\1V\230;\25\25\9\9\215\192\143$\222)\168}\18p\215\127LLLAJ\10\148f\229\0%p\198\194\154RJJAL\140\226\156\130%c\2354\181\1640\234\209zZ\234\23\19\147\145\177\149U\219S\152\178\144\235xKIIIF&\239Q\192K\230\188\247\237\255>\9\212rh\134\183O\1273\133\156\20M)\202XoB5\133\8\133b\193\130[\142eI;\149P9\215O\179\254\144\204h\191\237^(\34\25\222\213\138\140\140Pd\160P<r\201g\153\1303\137Q\239\2547\235\127FLFNn\25\159j\247\199<7Ji+\166&''#\230\153\200@\241\200\23\222\29b\138\235\245\143\25\163\216\200\250\237W\196\156[\2279\232\142\0126\242\238zQ+f\196\187'\160Z\250\175\24s\204\152\141\179\254\2505\167\228\209\242\249\26\205\168e\176al\137\189\246,\7*!\4\226\225\141\201\201;\235\159\146\176\16[\216l\10\150q\202\201\0253\230X>q\194Z\212x\175%\172\175\145z\248\173\227dV\134i\206\146\141\199\147h\236c\193V\166P\173\250-\159v\235\128r\20\16\227\130o\217\176mY\177\25\25w(J\235\253e\203\161\171\222\23\18\162P\92q\222\185\196w^F\1\138\144\136\136\130m\203>\204\136Y\154m\234J\161\222\150-\5\17\17!\151\156\2438\212!\9\140$\34B\182l)\156\187=f\198J\196\175\140q\241M\166\242\12B\34.\250\220\190Q\207\6\4@DH`\142Y`~f\138\230W\179\29\161y\151kf\27\203\16\16Z\147+\135\222\134\213\199\134\162\128\202L!\230\140\149\245\19\205\240\237\215\140\175)\216\202\20{\188\227\163\222\13\168\197\171\197\151Qh\2`J\198\218\154d\228\157\192{V,Q\156\160\157m\218s\10\220\27[9\158Q\245\235\152\137\25\30\2\34B\34GC\18~!\224\7\238\172\245\170C\2\147\230\34\170\253\190R\236\216\0253\238\216\136K\234S\189wl\248\1967f\200\234<\4\135\132f\181\205r\239\197j\133\207\129\25\15^\239a\204%\240\19325\250\247\197\134\16\178\228\146?z4\3\2J\207i\142\129\220\28\180\129\3\239\202\15\228`\226\187\210\18\245\21+6\150QB\34\226lG\128\27\180\172\229\160\9\188\2289k+DW(\230\188eL(\183?(^H06d\205zh~\192}K\165BJ\220.(\136\216\2o\1\205\207\214\13\184\219\181\215\173[b\192)\168\245^S\16\17R\144\178\6\177h\215\1317\184\202$\21^\9H\1446\242\136J[\182\1884g\248k \240\248E\180|d\251\206\172$PRH\178j`\142\168y\213\183\217\31\129;\235`\234\29\187\170,\191\167{\155\14\208\129\210r,\234\219\236\231\223s\192\156\219\180r\215bf\195t\160\182^s2\10\34\142\229\242-\7%\159\154\92\2021\17\133H@\3?\18\176e1\204+\14\185`!~]dt\34\244\158\22\188V?$\18\127\178\232?\174G\157k8\16\149\155rI`\92\203J\249\182D\230fl\31Ae\190\19\200E^\187\179\27\19I\191a\236\174\191O\2S^\154\195\182!\231X\188\251\13c'g\224;x\245\213S\249\1959\27\241\1685\1545\159\219\146\240O\224[>\25\159\166$Gs\140\0022b\162\142\231SZ\129\1542\142L\204\177\200O\155\208\173\180\34+\221\127\10bN\196\200\150(4\143d\196\140%\222y\230x\11e\203\151\192\220\142cb2\30\201\204\192\165O\19|\167\160:z\5\154+\34V,\201\24\19\147S\240\192\9i\143B\217\233\185*\159`\7\180\157\181\247o\193\134\5s4\154\200$\159\171`\27\30\9E\15\92?/p\156Z;\160\183\197\175[\225m\175%\252@\204\25\154\215\220si\34\254\152c eB`)\155}\241\214\206\252\224\225}\201\234\234\135\223\136O\251\193J9\132$(\214\196b\13\234Ih\203k\174\188\132D\242\9\155\214\253\162\187\22\213\151\174\175\166\240\29\240^\18/[\201\252T\219p\199\212\8[\183r\138\1cbbR\201\167\149V\180\168}\6\253\175\254\190\254\234\137#\224\136'\142x\2\190\34\229\127\240\247<\241?\129'\158\128\1361[6$\252o~\3\142P\132\252\133\223\172wO8\165`\205=\27J4\191\153\236\137\247>\241\225\5\218HAs\206\130K\198h\182\164<\0080\177\180dP\221\28\181sZ\229\146cRG\252\186\223_l$P\203\224\201\145\2\192\130\191\240\223(\200y\34\224\20\205\6\197\127\224/\192\19\17\127A\243\215\192\19\127\195)\167\172\2497\254\25M\201ohJ\158x\146\161\159\134yD\218\177\247\154\16\248\30\197\140\132Tr\193k^X\206I\0295\213\185\228\149\152\29\189[\252}\30\145\157\239\217RRPP\162YqCJ,\16\213\130\153\21\148*\11\198J\197\9\211\173d\245\193\176\157\173\13\5\165\224\128?\24\136*\21\183\92\153\172\137\226\1585\185q\210\202\221\30q\255\22t\146\234 I\154\144-)\17S\180\24\159\250\167&\130$\228{\92\182\129\128E\0037)G&\10\205\1345\138\132;2^R\146\11\140w/I(m\214\175\29WU\31\6\217h\143q\170\163\133\1405\25\19\20\183\20@\200\132L\132\175{\189\159\1311#\221\177\144\205\170r\193K5\185Q\190\1968lz\0\0086\16\180\234\130\153\24542Q\198\1561\138{6\146\182\251\216I\197\168\30\159q\240\4\250<\225\13kb\198\132(\147G\212\188\161\228\138\215\157tO\207\231\141\6\13\172\188o\214\228\1729e\205\157\3a\1949\215\156s\211qS8\0043j\7Z\129\149C\175\255g\204\132{&@i\192\235\250\255\174y\197k~qrHj\24f\228\139\240l\240\169\246\127\142\153\144Q\1441!\227\140\177\249\153\250\245\137ox\203g\199\131\26\136\25\185j\19\180r\232\202\195\31X2\247x\135p\201\27ny\219\135\159\14\197\142'\220\242\153c\179\194\177\225\15\132\192=\138\24\205\204\217\168:\225W\242\146\136\207~\133\30\13\92\255G\34\34>\202\191\198\14\127@\161Y\19\179\21@\162\217\132f3\174Xr\219\194\147\7\31\195*1QR\18\16\161\8\153p*V?\144\225rRNYq\214\2022\218\250\144s\217\149\238h\16p\175Y\17\16H\138\182\225\15`\193\247k\30HH\196W\10\172)\212\147X0o\157\149\189\224u\147\186\253\193\92\1895\127\160\185\176\234WJ\132f\194\218\1287\245\21\20\0%\27\34\9\236\244p%lv-\167\180\200+\27\207m\177\225\30\197\137\128\181m\1564\16oiPp\218\15\225$\156\8\128\171[\195k\144\255I\156)4\231\2555?w\1475G\131-!D\198\231\171\243\0006PW}/5\252\129\218\133\209\226\220|\228\179\24g\231\138;\218\201\154\176Y\16\202\240\7r\249w\195\31h2K9)cN\4'h\166p\203\7>\251h]G{o\191z\31+\254\192\157\4\238.\27\194N\211\165$\196$\20<\200\20\230\204x\222\231#\28\237\8\177\27\248\30\139?PX\195\183\3\143\250\154\14H\4\180S\252\196\31\248\210\209\150^\192\194\253\170\214c\151?`\187]\138\152\151\173tU%\252\152\152k\20o\188\30\133\222\141\0234\201\198\154\160V\7\220\165\252\170?\226\180C\127\171\246\188\202'\92\181P\152\157>\161j\1936\13{\200\229\15\184\4\134\21%\183\30\195]\1674\2\31^\188\15\188\1989\195.\127\160vO\207\185\146\201\164\20\214\6\188\3\9K\27\254@\147\190\244(\250\16834\173\251\223\229\15\212\18X\178m%\234_p\140\230\131IG\181\249\3\202\177\172;%\224\186\31.\127\160\150\192\138s\203O\158\3_\12\148\173$\207\172\13\127\192\181'\206\149\220\165p\92\240\209a\144\218\252\129nJ\255\5@\235\152U\167\255\5\167\4\146/\182\241\232\22\157\169\141\158_\240\154\25?\25ul\248\3\180\210,\239\24\11n\21061c\182\6I\170\242\165\202Qj\1999=\234\177\127\181;\229\227\15\204\152p\205\15(\34k\240\210\228\202\198\220\163Y\177\34\225\1481c2\139\220hG\153\30Kx\9\196\92\202L+\254@\206\198\240\135~\228\130\5\203\222\147]\146\16\242h.\232-cB\162\142\239\208\147\170U\4\92sa\4e#\0301\239\208\188\241\179\0\28(\1759\176\13\127\160\17{\204\143\188\242\221\5\13<\141u\1W\136G\204\152%\31\172S\208g\217\198$,\205\167i\195\31P\6\6\249\12L\201\249RmC\31f\164\4\243\170\238\252;V{C\238@\220w\205\218\176\170p\248\3JX\168[c\194\247\176\233l\254@s\248\222sk\133 \238$\198\156r/\248@e\172]\254\128b\197\150H\228\17674{k\248\3\165\165dS\232 \203M\248\162\185\179\18\25\8\251 \176\18\219\207\185d\214\144BG\189\206\232\165\197(o\160\137\10\182<\239\160\132\149zMY\201\249w!\0297(\253b\211\127\250&\240Q\208\240\192\172\191V\191\27\166r+\1866\173dJfh\141\205\173\217\230\15\184\18\237\153\192\219\14<\187?\2315e\194\157I\208\234\158LK\135@?\242\12\0161\241\242\195\187\16\180\182\142\240\140\165uVtg\26\218\202\30\238\9Lt\11\198\14z\215\129El\219\242\171\229\172\248\248\3\218\243\1873\129\202\197^2\221\153\227T\29\237\159\176\144\11\171\244@\250v\226\182\220O\229\210\252#/,\254\128\242^\166\238\250\23=\164~\155?P\250r\199\254\92q\201\27\174,\254@\208\19+U??!e\233U\2136\127@wUt\212#(\205w\204\13\127\192\205\20a\5\223\149\253[\244\16\181\92\254\128\246\241-F^]\215r\226\183\156\200m\214\144\180\3k\26\149w\176@\131\1\184\237\225\155\219\180\240\230^\157\9h\199\225\170-\249-[\131\1587\176l#\149\185\8\255\154+\198\22\221G9\183i\209\2075\241\161f\165\5W\20\20(\142\1850\131\1352\133\0\197\220\4\170[\16>\189\13_7\252\1\237\215\0\191\18\2180E\205\31\184!0\147P\146+\186$\225N\222\245\131I\206\218L\188\200\1\240\189R8\242`E\245\129\9\208\226\15\143\25S\240\129\128\132c4sa\148,\188~D\147Gm\134\31\136\25\185g\161\10/j\254@\181\170\140\13/\129\25!K\10 \225-\243\14~\174\28\254\192\14\182Q_\161Ss\22r\225\15\196&Pkv\24\1581\22\31\161\205 h\248\3\7\214\154\181\245 \179\248\3J\178\163\1\240\133_{,\159\203\31\2009\184\210J\183dP\165%bY{\1925\15\172\228\167\30\185\21\162W\208\195\31\224P6]W\6\185\197\31\168\217\214k\235g\255\2045\1608\247\240\7\1824\229R\221\10\134\222\187\192'\131\204\200`*\25\21163\236\154\128\151\156\16\180\242\9m~\209\1l\186\198\0304\252\129g`\130\147\174n/\200H\152J>\1\139\236\249\222\127\157\31\237\192\12m{\144\17\17\146\176!\225\222\187~eb\227\152\144\148X\234N\0\254\142\231\0\252\215.\130x\180\7+kH\173\15R\228\169\188\193Y\147\182KH\216\144\178B\243\1545K\180\28\211\169\232\144\30^mg\223\11\8\127 \239DC8\0v\130\146j,\205\7\150\188\231L\168\174\159|\216\217\209^\188\176\150\129F\243\200\140\19\10\231\12\4V\19424\181h\185\153\246\247\132\252\2009\200\1899\248\24\250\232}\207(x \225\153\1995S\22\127 5\177QU\244\243\13\243nq\199!\200\1696\230\183\134l\143\29\235\31H`\222\240\7\138\22y\225\130\144\247>s<,]_M#\34\0347\144m;\146\142,\254\128\166\20'\172\249\245\1291\223\30\138\158\187em\161\16\188RRN\132}\221\248\204\19A\18\178N\201O-\133/\188\234\240\17\7\224\5n\144\161\165\198V\145P\144\203$4\137\240\7R\241\164l\12\161>z\153x\8\7O\1604$\255\192\152\1695\138\9%\218\224h\25k\225\157\151-;YO\34\246U\235\140\14\144\128v\24\132\1492V\155p*\133\144\182\232]\254HI\201\11\190to\199\209AC\219\164\214B\240\210\234\247\189\8\223G\12\171\243o5n\168wGF\253\27\177u\24%P\176\150\9\172\141y\214\22\127\198>\198\31\133\157\214\241\142F\7\136\191 o\133\0319k\2S?e[\198\192\201\28\228\252Y\18\30\250\240S\160\141\161\201)\164l\171IJM(\153\8\144\233\227\202(nX\9%\214\203(;\218;\188\189\235\25s\142\205\7T\186?&gB\201\214\128\184\202\248@\159H\13\160\227\215\140=\151Q\219\222gR\222_\13\127*~BF\196)\154\181\129\235\21\240O\252,\25\209\157t\174C\142!d\164\226\25\214\196\173\202\232\220\155\146\239\10\198\186e\204\31ZY6\237\159\200\232\0\246\140\2RN\137@\248\3\181\209\221H\255\129\152\23\204(xiJ\191\247\2455\216\171\3m\212+\229\129\9HF\180a\156\165\178%+Rc1\247q\146\6\145X\186\181GwL,\28\188\18\236\204\226\15\140[\212\151^\253\223-\1\213*\127WV\246\184\176\170p\20%\218T\157G\210\6 o\201@\29V\228\210%\2204+\170|\190\234Z\158Z\8y\181\13\247\166C\129\13\251\170\195\34#\213B\208m\172\167\230\15\20\204\128\165\24\169\1347^y\10\213\20\216\135\153\250\182\160[\246\239\235>\145\178f\206\177\229\158\151\230<4\252\129\212\226\14\168a\209\177\234\132\216\129SS\248\218\240\7J\150R-\162\204\14W\191S\233?\144\24\175\177\143\137F\151\214{\212\3\223\6\252-\255\157\13\127K\204\1545\240\196o|\197\127\225\223\8\136(\248\205\186\227~# \1\254\15\255\139\255\11<\0099\184\34\245>\237\7\175\219\195'\252\8\92\27\254@}\244V\2\188(\235\138-)%\150ND\19\130V\221\129:\12\188\30\179\164\224\194\196\251\141\199\175\209,8\235\228\194\17U\172\242\9\199\173\4\231@\6E\253\134\247lxi\197\251+2\199\209\200X07\190@i\221t\25c\166V\130J9\10\169w+\161\146\246>\159Y\176\240\212\01141\15\172\157HQ[Ss[ \168\161\157X\170\31Z\146\243\153K6\30\254@\219\237LMm\185\155Y\177\251\15\4\22\203\176\23\190\183i\6\231\188\227\11\143\166^\194\237?\208\198Br\158\139\199cK\162\233?\16\11n\218S\0264\242\162\1593VV5i\195\31\208\14$\165\229Co\153w\234\138\155\254\3o\185rd0\176\13\1366\23Q\195\31\232\242\228\149\241\132\231-\12\1\211\127`\197\7\231>\233\225\19jG\187\215Lh:L5\253\7\234\179n\147\182\3`A\210\226\213\34S\168\249\3\193a\204\234O\188\21}\176\249\3\190tsm\138\151\29\174\160\182\250\15\132\1732\152\189\19\200\132%\163\172\254\3zg\1\235\154\140Yk\149M\255\129\168\179\9{\10\28`\1959\151\22\226\161\187\136_\235\181\244\14836\252\129^.\209h\135\227x\225 \30\187\178\8U\212Pu\217\176\21\173p\248\3^nu_\201'\14\127`Wuqi>\240W\147\144s\211\157\129\153\130G\11F{<\226\138?\240u\183V\212\227d*V\156Ye\31\129\200 tZ+\169\225]\185\154\254\3\11\22\156y\147L\218\170\207\174Tq\234\136\186\225\15(?\197\127\180#lr\245\245\142\11\34~\233\18s[\167ab\210\250\244\208\3\247J\192-^\183u\127\2037\172y\237\235)#\3\164l85\13\3l\254\128\242k\193\232\192\4\141\6>\241\3\8N\216\160\199\181\9\127\216q\5\7\135s\203\251_\231\22820\92\144H\2B\241(\248R\151\155\170\14\171\176\208=\252\1w\139\22`$1\149\27`#\20\247Z\141\203\29]\159Z.\153\219\24oW\177\146\157\174\1703\127+\243\239c\167\2\0294\175\193\16\0\7\149z5d\139\254>#\218b\160\165\92\160\169z\19l\173\210\224*kr&\197\1\28f\7\92\254\128\218\169\160_\228\239\15bAkCT\241\7\234\226\128\3\179\229[\135?\208W\145\166:\27\150\17\16\24\23EQ:\197\1\7\244\166\171\208\243\19\185\205\180U\226\218%\129\23\0295\251\21\248\1505\17)+\22\210\92c\144\4J+3X\223f\236*\213\233\221\196\159\2296m\145\151\134#&\21\127 \146\226\247\190\1582mr\134\146\168\1\195\31\152u\25T\195\12\1456\252\129\208\19\225\181\169\253\165\201\31\22\134\18U\249\147\11\222\245\245\227\25\2371\187\13\127\192\165\251\7=e\16\213\176[\153H\211\254\224\130W\15694\145\189\18(y\203\152\210\240\7\198\214e\210 e\2370\165\138$6R\139t,\209aI\213\243u:\148\192PUD\204\184\244\240\7\154\149\186\197\239\129\25>&\3B\167\255\128F\243\137o\187z0\234\181\131\141\161\173\249\3cO\15&\221\10S\20\207\0043\175\249\3M\155\176*\1274\248\20\252\137%\23\20\18\235\22N\164\139\213\254\160\236Tb<\16\16\10\127 7\224])Gr\15\137\197\214\212\11\20\1\154\173\21\239\167\244\2450E2\9\21\171\184\206'h\171Fs\206\162\219\201\229hG\142\188I\203gB\201\200M\1394\127\27U\132\137x,\249\132\141\133=\207\137\249\211P\200\198.\218\174*\175k\254@\226hA\208\233\203\20\11\164\23J=F\253\25/\152\241'_`s\228Y\189\246\164VS\195\31\200\1331b\151\250\212\147\153r'\226\183\11\192K\174X\242\198j\130\161\247\183\130\233B/5\127\160\142\147\186d\248g(R\142\133?P\245\179,\248\154)o\172vq\3\211\245\237)h6\164\132LI(\200\156k\184\150\198\148\133\0012RJ41\175y\197\207\158\225u\127+\24\255\20\2342\174\136)\5\202L\161\201\252T\245\167u\5\250\150\152\25\223\243\202j\128\226\13\240\154Li\247\158\171\219 \192W\28\1\1\191\17\1608\229?\241\239<\17\240\215(\20O\130 \253\202\127\228\148\1405'|\197\191\240\207\230\34\214\29R\239\224\219\208\13\193\10\1h1]\23k\1634c!\152IL\202\13K\3a\151\157\27\195\171\3j\239$*4,\231\142\19Bb+\5Y\157~\205\4\197\138;\25x\235\233?\178\247:V{e\0009\159-\254@\149E\9P\134?\176\149v\9\131\134\1833\228\1419\209;e\160\200\4\182\171z\18\207\8\184a\204\153\244\31\208\166\200\167\183\251J\159\4\222\243\211N\175\175\161\172\231\210\127 \4\10n\13\127 C[\230g\192\240\246\4b\206y\222\170\154\239\30\205\250vH\132?\16\179\149>\4\1691\189\219\225\195\219\19\168L\236}\0071l\167n>\130\244\26\184G1&h\181\209\246uo\24\8Z}\195\212\161(\181U\2435W\148\1881\31X\8\191\182\225\15\216\167~\135\226\249M\1776\245T\202CS\189a\205\181\229\27#W\143b\202\202j\152{XM\130\153\128\238\163\27\2\145\224\224\129cz\21\9%0!g\1306\1414\15~\237\195\142?\179\150\150\143n\162!\226\140%S2\0022&\148\164\22J6\160g\253\144\9\188e\206\159\216z\207\196\156\165\240\7N\12d\1876Y%\229\196I\250\247pJ\21\159\137xi\186\243\185}\5fhb\20c\158SJ\255\129\166e|\151\127\127\192\4\148\25~\201U'\230\9\196\241\156\177%\150\21G\134O3\145\216a/T\231\219\2\151\174qIn\245\219\12Z=$\206X1\229\158\156[f\130$d\132\156r\10\210\179\29'\152\31\136\158kS/77%\11\1295|\181\178\169\233?\160)\172Z\203\181T\145\189j!\206\234\208'8@D\196\166\19\130\213\141a'\194\31h\218&i\135;\188e\2202\194\234\144'8\212\220\209\164\229r7\207/81\134W\183p\211+`+M\193\148\167k\201\224S\176\229g^;\133\208\246\227\0190\13\228q\168j\160\1856\252\1\134n\131\223\14\220\16\242\1457N\23\150\208\226\15h\19\19\132N\127\178\162\195\31\216\187\13G=\237\176\174\217\240\11/\173\225+\241c\250\15h/nRy\206U\255\129\199\14}A\237\138\140\218\188\169\5K~d\201\175\34\196\138\148\144\153\2317\244\149\127\165D\156\145P\8\210\166v_N\163\29\31\5\223\241+\255d\20976lz\234\232\26D\209\229\15\168]\173\128\134\177\233\222\160\248\196\0131\5\161\21\223\187\245\134[G\6!\145C\224\12\134q\201\180\167d\165:JW\2\224\171\29n\134\182N\145\13\222\219\252B5\252\249\5n'\162\154?\16\8-W\247\228\149j\215\221\229\15\168]m5G\3\30\161R\243\7\180\244\22x\215!}\187>\179\238\240\7\92\142\229 \192\194n\158^\243\7\234\12\215\15\192\177\212\221\235\142\2426\18195\127\192}\30\194\0&\149\11\177\215\252\129\220\234^\12\0257\2\216\248$\224>\191@\237j\0041\218\179\1M\255\1\228Q98\5\188\154\2100\198]%n\158_0\238\200@\237fR\217\27\224\246\31\168o:7\217\248gJ\18\254\161\21E\234\223\199\31P\173& 5\127\160\14\201\198\142\12J\211\10&\229{\224=skr6\127@\29\198\31P\157\231\23T+\171\186\148\246w\169\190\2243\9?\153\226\255\134?\208\238d\170\252T.\213j\211\208\238\184\92\25\217\198W\10L\10\187\209\1285/\129\247\196\206\243\11T\207s\158zI,\129<\131e*\136\7\166\208%\177*++2g]\226XZ\157\252\190'eFl\241\7z8\20\163\158\22P\255\192\13\17\247\166\151\1306\158\1596\4\151\234\28\4\189\153\149\165T\226\215\252\129`\8\153M9\150\187\233?P\187][\2389\181\158M\210\190\239\92r\127\233\240\7\188\138\216fR\213>\253\7\222Z\252\1\187\255\204\157\200@y\131x\31\246\168\8x\235P\24\188\141PTk\159\240\228\7\170\163\184bjU\217\180\167\160\189\201\157\27\174\186\245%\187\30\162\209\252\169)\185\148\21475F\156\249\192\23o#\237\134?p\193G\167\25\132w\2A\175\255\186ul}En>\244u--\242\130\174\4\154aC>\243\163\135+p\225\216\250\208@\179\3\158^ge\220'\221\250\236Q\135\1965\150\1671\248\250\15\212\18xEI$\204\154`\231\240m\254\192\1\220\242\178E\200\183\175\221-\1290\236\217Q\248\218\246\152\166,\187\221\9F\173^\164\175\201\201\165\203F\195\31([\167\252;V\92\179hmC\176\179\255\128\230\5\255\216\245)\143:\1577\159K\234U;\252\1\221\217*%\189\188\233<L\16+0k\250\15\92\241\166\221}a\23\141\167N\184\150=\2\213B`\27w\218Iu9\218%\5s\190k=zIw\137L\237\14\235\218\233\166c\135\161ME\209\202\200@Y\142LmO\171\219\244\132-7\214\178v\6&\218\9:l\254\128\143\190V]\209\167\166Yb[\17\171\30\215+\243\252\2O\31\183Q'\17m+\155\203\31p\21\205\230\213\206Z4x%\237\165\142Q\166\255\128\182\214?\160o9\173\254\3\161\167\229c}Cf$\1569S\8\185Dq\227<\191\192]\191\30\246\152Q\237\240\7\250_\11\230\230\233]\127d\6\92\26>j.\1\173w\253}\240}\2117$w\248\3\170\5m`\250\186\2231\7.Q,\184'  t\158_\224\221\255a%\1596\127\192\235\217\19\1628&\224k>X]\237\237\231\23\216\140\220\129\200i`\206B\5\92'l$&\160Ea\214<\2319\151\140\249\163\213m@1&&\229\145\172\219\254e_h\0229\14\166\238\240\7\26\199\173\186^o\185B\177e\205\215N\3\128\194\225\227\247\180\9\234N\224\23\30\228\220k\243\248@7\216F\24\183\245Ce6\198Q\25\139\151\16\154\128>wZ\1363D\9S\161`\216\2453\153\213o\240\132W(\174\189\34]15\235\183\251\15\28\244\168\2177\226n\149\150\232j\254\192\148\132\140\133\147=\158Z\129\202#\14406\252\1\221y\128\194\239(\247+\229V\140I\165\183\128\219\193u%\29j\170\215=\167\134?\144\13i\31?\26\192\10\155\243\142\156+R6\166\138\138\30\222\232#J\248\3\15F\252!\255j7\131;\4\186\213\204\249\200g~\16\224\250A\128\137~\28\160\234O\208\244\164\173X\4\1\241\208>\165\246\199&\252\196\27\190X\247^\205\31\216\138\243\17tXE\9'\242\216\197\198\242\221q\234y<\227\222<\2259\9\255\185\149^\173\153$[\214^\23\236\25\9\15D<\147\13\168\15\224\182_\15\250z\213^\161ymj\205\27\168\178JBVp\149\11fi\225\15\164\230\169/\131\158_p\212\131\151\141ye\245\228\197)uV\194$\209\157\206\132\138\21\25\138\19\34\171&C\239\154\134\15\180\138yeA1\165\245\224\204R\250\241\214\252\1\156\214`'R\10V\16\18\182\238}}H\201g\213U\210\181\5\129u7\164\194\31\24K\209\163\150\198\136\247\226\154\213\141\2\202!\192\165/[\158\147[\238\182\219\26\182\148'{\175\201\1643\15V\255\129\166T\92y\31\227>\208\18f|\145<\168-\186\178\149\13\174\251\15h0\143\225.;\153\211\242\247=v\252\178\213c\220\151\158NM3\140\138?P8\164\214=\229\206\187:2i\129*\170\158\1\221\238|\141V?Z\253\7\138\22\236\179\221\253H\189\221\21\22u\231\144?\147;\137\136\160\147\227\201\228\249\5\219\22\238\152\155C\184\247\245\255\1\2284h\155f\19\23\206\0\0\0\0IEND\174B`\130",["TracerSkulls"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\8/IDATx\218\237\156=l\27G\26\134\31mH`\22\176\128%pEX\28`\149r'uJq\133J\166\8\160tvw\234\226tV\145\194\197\21vgu\150\171c:\167\179\138\3\162\34\1\152\206\2RH\157T\164`:\186\219\5b`\167P\224+8;;\179\255k\14i\4\153\21\4q\151C\206;\223|\243\253\205\232\221\250\192\167\189\6\189Z\139\194\189\92\29@\176B\247UOz_[\31\250u/J\227\151\155\1\144w/\140\238\29@\24\244\156\2\129\224\152\17o\184E\34V\215\130>\18\16\8\224\191\140\145\8N\184E\26r\216\128\18\2L\24\179 F\242\181\155e\216\23\128\212\18\137?\13\128\25\151\140\25\179`\234\6@?\29X\254~A\196\204\152\127\1859;\176\134e\248\1511Du\134W\214\182\146\238\1TK\160\25\162t\13\160\29ZQ\2\210\165;\238\227+\178\206[\204\181+\0hS-JS\208\8a\224l\252\153\12\198L\16\92r\213m\10\220\232@\230\170\4\19\142\213\168/y\129lwW\129\211)\8yD\130D\178\224\128}\5\1701r\10\156\206\255\129\238*Dr\176\14g\212\205W\2460E\3\167]_\147h\157\23\2046/\129\148gH\34\34\4S\230]\148\208\229*XjB\200\30\130KR\213\245F\0\216\206Z\24\206\1865^p\235\11r\131,\187:\236\173\15.\237\0\5\0\27\179\132+\228\142\237\0\214\144\144v\7 \10\175\164{\16\131\142Q\160\232\227\227\221\0\16\21\145p\14\194\25\132\186)\176MK\174\217\169\171|\160\155/\200,\219\17c \230\23.\92\235@\181\4\242\0#d\194C\18\245<\226\154S%\5\185\137\18M\200\14\15Y\232\251\5{\28\17\186\92\134Ak:.\141\14C\18\14\180t\214\14@\0\247Kb\30\185\234\186\155\4\28\219\189~\0$0/\141wa\248\249\181K \229\135\194}\196\185[\185\4\13\130_\142\244\185V8\193\152\31\184&\221\13232-\129\224!\187\192\239\0920wk\5\154\1\228\203-4&\193\177)\174w\199\162\228\146\164U\154\145\235\143\7DC@\0347\19\144\212eurS\17Q\21\136\141\134d\27\184\2<\128\191;\128\129\131\252g\1655\242\241\165Z\177zu\164\255\166U\249oU\167\189\242\167\238\185a9O\10\173H\129\154\164\92\1860\197\166K\10[|DZrXrug$t\2159\140rU8\239:\131\209\1D\179;\182\147\179,<\217cO\21!C+J\184\226\154k\164\17\178t\136\30\2343\163\188\248<\210]O\1520n\209\153\5\23\92h\24\177\21\194\202n\0\204h(D\16\17\2429Ox\208cy\223p\202;R\18K\34\21\16\202\0L\209\143\212\239\11v>\194`\2059Q2\136\235\167\162\8 \239~\164\198\254\13_\174`i\127\228\149\146C\92\13\193\6P\236~\196\203\2149\167U'\190%\174\135\16T\170\224\178\251\29\222\172\220=\140y\195\14\145\250\214Foh\206|\196\142\171\205Y`j@(\148|\130RED8\239\222\132PJ\236s\29\200\222\28\0171\226\205\26\92\255\215\196$jE\232\2286(\213D\4!/\215\18{\188T\223^\169\3\194\144\193\145\3\213\171V\199#c\18DQ\2\153\187\25q\188\182\248\235\152\145Q\246\171X\5\2\193\227\181\134\128\143\139j\24X\155n\130\144\195\181\0028T\189\212J\224h\237a\240Q\149\4\132\14\178\14\215\14\224P\173\3\213gP\216z\220Y;\128\29c\192\165\188\224~\195\7cU%l\191\218Z\2227\143\0\13,\29\24\215\4\23\223+O\6\130\195\134bm\20293\221r\196\191+\131\1521\183u\153\209^E\243g\250\200VJ\8\1563\2271\251\21-\1758#1Z&<g\151\167\165v{\230\158j`\24a*Fv\2045\00911\11\18\22\196\196$\156\234\211\1f\247\167\21-\175+\204\154\213Ssr\250T\5\150\137\250\234\236\149\228\204\168\161/\195\142\179\154\150\178B\6\29\179\227\27\230$\202\131\197H\29\213,\159=-@M\140\184g\2497V\207\230\220t\1\144BA\176Yp\157j\7*u\128\185|\149\235}\249]i|\250\1620Y\228\213\214\192\202n\18\171\225\173\138\232e\1616\154\170\204\231\214j\153=\205\179\163\252s\183\214\247&\2451\225u\175l_\246nW\209K`4\147\218\1364\159\14\20249\210wQ\197\10\0185\165\206\216.\246\7\22\202\148\183F\211/\172\179AB\255d\190,\183\5\251\134?\181C\14\161\14\0\230\215[+\149W\0\164\150\193+\204\253\34\161B\20Q\232^ \216\181\198\181[xW\232\248z\153S\230\215+;M3\167`\169F7V\8\21\169\244,\255\137\212\179'\22\128'*\156\141\172\182\203gf\136w\163W\134\186>\251Of\146\7\8\182\24\240\27_\233\230\15HX\176\165\222\21\8\238\177\2056\130\151l[\0\134\28\242\19C\134\133\182\17\135<2\218}\199;\222s\135\228\142;\27\192\29\3`\136\228\159\134S\222g\196-C\182\25\18\18\178\205=\254\193\11\237\235R\222+\245\0119\228W`\168Z\142\8\185\199\177u\250v\198\255x\207\31H\222\195\18@1/Xf\5?\22|\220\140\11%\180]&\150\135;#\182l\226\13\23j\213\11&:\248\200\174/\173\204\160!1\217\231\133\242hm\158\255\20x\216\161r\144\18r\194USb\146[\174\132+\166\1576hO\145H\190\239\2082d\202\149:g&\171\236@\14b\137\2405S\211bW^ouij\2142z\152\242\218\248\246Fo(UA\225\188U\10\23\26\226\172u\244\231H\18s\249\21\151!\192\157^\11\240'\240;s\254\213\144\239&\2201d\8\12\152W\198HYL\2453\177\234\254\174\185@\145\251\177\148\132\152K\30\21\2\143\92\253bcCS\16\215\1565_p\204%\177U\170\146]\138T\249\146\140*#\192\148\164P\168\140*&,\229\132w\133\165'\219\202\245\249\1\21IBX\138\18\178y\13;\29\242\147\149\17EKHf\150[\211\21w\201\164\14Tj\170\165\205\155\215\171o\210\203\182\239\9z\30\211\92\229\152\167\236\183e#\17\164\165H\232\138K0j\8g\192\129V\210\215$D\150\247\147\171\158\160(Z\195\164r=\152\239&\149\150P\186\219\180J;\22398\220^\165<\146>[Ui\27\136\160\131\234\196\13\160d#\132\164\253\184K\208*p\201\185%\220\174\0\150^\1785w\8Z'@2\231-!\169\2\17[3\157\234\187\212(N\164\164\132\196Lu\182\180\194A\166\20\201\9sm|m\211\156\232\187\208\26gH\202\183\229\240\163\175\29\144jT#\0301\225\136\7j\209\165\186\10\146\168\177\199H\198*/\134w\204\152\26{F\31\181kV\2207\171\222-l2\228\157\206V\183\31j\1817-\187\219\138\142g\171\251\237\156\246wC\14NV\11>\238?L\165\203\147\213\194\201?<8\255O+'\238\219\31\227\241\0<\0\15\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15\248=#\15\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15\248c<\30\128\7\240\201\1\252\31D\27\162\23)G\132\127\0\0\0\0IEND\174B`\130",["TracerArrows"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\6eIDATx\218\237\154=h#G\24\134\31+k\24\193\29H\144\194.r\156\154\128S\4\228\226\192)S^\25ww\233\156\206\2159E W\28\196\165S\4\236RE\138\164\8\220\21\9\231\210\165T\4\228\210E\138-\174\144!\133U\8v\138\13N\177\163\209\204\236\236zWNp\243\1731Z{g\231}w~\190ov\244l\220\210\226P\128B\161\128.\10\197\17\187\188D\3\154\12\1416\231\141\143d-\249\174\249\220a\0318d\228IjTs\11\201\154\242=\186lq\6\192K4\239\200\28\209\22\22\146V\242x\242#{\245\0008\231\134^{\11\201Z\242}\148#\15\25\7\92\193:\22:\173\228\251\230\233\21\167^\137.pb\140\245\236\8)\238\186\183\1e?\151#\160\199)\253H\201\145\177P\180\19\205,t\26v\1292\207\223\167\199qT\190\176P\148ha\161\211x\236/\229\143\24\212\148?5mT\148o`\161\211Z~\183\246\142>\167\206(PA7\1824\224\207\252>\138\175\216%\243\202\156pR\178pl\198B\2233\209\218\128+_T\248\156}3\226\139\169\7\239\209h\142\205_\203c\192Q\201B\165\141\143\2224\145W<\2309\7^\137M\166\252a\162\255\7\158y\215\182\25p\201\0069\155\228\0\228$\230\172\145\129P\190\207\128\239\200\216t\202L\249\149\140\5\26\152q\237\141\141\140'\192\21\155\228\252c\254Wa!f\160,\223\227\12<\249\25?\177`AN\142\6\254\6>\181\0227\129\207X\144\178\9\245\22\202\6\150=\246\136.\138G\244\233ya\23\224\1347\166\241srr@\243\129m\158x\165vY\144\146\147\212Y\8\13\172\230\238c\27\245\127.\201\1916\242\154\156\143\153\00399Wl\179\237u\1963\254D\215[\232\212D\190X\212\7\28y\216c`\147\142f\196\172\34C\168\170\12\209\169\9<\241\168\127\232\200\15\1533g\8\246\127\199\220D3D\17\158\239\136\3a\224\137E\253C+\14Cs\215\156=\199\194\235\136\5\229\196\198\160\13:\145\230/\198\190\10\162~\6\28;\171\190\161\201\249+\11X\11\229\12\2093mZ\138\141\157R\223c\186\224\251 \234w\25\145Z\249\29+\191l\133\161\185\162\209\28F2\196\178m\131\236\208\9\242~\225\178\203\139R\212\0311\182\131m\7\229\200/\143z\11'6E\171\170.X=\127,\234Om\245O#\242\202\12\202\149\133r\134\248!\150\154\226\211\240E\208\248S\206m\213[\244\29ym\215}\133\133\29[.e\20\140\251]\211\186\181\6\34E\1522\178c|\139\129\247\244\202;\215(c\0014\227R\4\141\172\14\238^\146\205\28y\197\128\185\243\244\1381c\231M\168\176\240\212\14\2131\239\131\142h\180\30\200*\194n\17xV\242=\174\208h.\232y\22\250lY\11\239\152\198\3P\181\1\237\201\127\235\133]_>\181\211r\18X\24\24\11\26\205\25\211\232\163U\24\200<\11\175*\229\21)\151\246\234\140\137\243\26\162\152\219\12\161\209\252\200\204\138\151^]\235Z\224\192y\215\29\6\242\218\200gd\220\160II\189VXf\136\194\194+n\188I}\199\24\208F\254\218\233\251\240\221\247\220\136\23\2153\224\178d\193\205\16_\155\12\161\235\186@\155g\210\2449&%3n\135N\216]\202c\197\177-1!\13:b\207<sF\198\1909\215\190\137\213\130$\1\18\18\18rr~\179\139\135\207I<y\248\221T\132]\17\229@B\206\181\233\251\196\212\184\224\19Rs\231\130\191\1521\183\1398\179,\217\184\141\133\226U\212\222u\194n\241yn\247B\220\249\143\2217y^\186cl\199Bf\207\236\189\157\232\0\92n6\148\147NL\30\167\218\162\196\178#\138\207/Je\157\191\235\34\225N\16\245{\92\148\228\181Sa\241\140pn\165]\11\241HSc`\232E}M\143\9\243\146<^\147VYP|\217\238\213\172\203N)\234OHm\215\232\232\148r{\250<H\213\202\204\136\134\6\6\165\168\159Zy\29\149\15[!\150!\246\154g\195\157\160\241S.k\229c\1730\143d\136;[@\1492B\17\245'\141\228\253\238\201H\189\12\129\29\19\21k\194p\211i\21\247&N\34\161v\31\212\31\148Y\144!\162[\21u\251\3\203\176\155\5}\92w\132\22.\3\11\186\249>\225:\242\171\232\167\237D\156\0\219\213\22:\149\189\8\2406\216\128n\182\253\170\189\1\153q\17Y\1947X\15(\206\29\217v{\224\225]o=\11\250\238P\92D\179\217\154\242\190\133\226\231\151\170\249\211\137\222\216g\204\204\222\220^\222OP\218\180\130\138Y\216\184-\199\1\197\144\203H\127\182?\2529?\224\134\235\176\190\152\129\186u\242z\22jj\236\220)u\31\249\0065n\220\214\185\190\159x\163\0267ny\216\163\131\24\16\3\15|$\255Y\136Ys\202\1747\13\149w\166\239c\34\185g\132\247C\140jo\161}\11\168\224\151\181W\13k\25P\206\171h\215[A\148^;\255\143.(\243\3\135\12\249\198\172\31\179\246_\222\223\151\31\216\229%p\196\217C\241\3'@\198>\243\135\228\7\186\194\15\8? \252\0\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8?\128|y-\6\16~@\248\1\225\7\132\31\16~@\248\1\225\7\132\31@\248\1\225\7\132\31\16~@\248\1\225\7\132\31\16~@\248\1\225\7\132\31@\248\1\225\7\132\31\16~@\248\1\225\7\132\31\16~@\248\1\225\7\132\31@\190\188\22\3\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15 \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\200\151\215b\0\225\7x\0~\224\222&\2141\224GxU\187T\23~\224\206\227_I\157\252C\141\28!a\0\0\0\0IEND\174B`\130",["TracerDNA"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\6\194IDATx\218\237\154+\151\163J\16\128\191\221\131h\28\184\224\6\201:\226&?~e\226\0067H\198\129\11\142v{\5E\211\188\18\200\2049\215\20\231\172\216{\151TQU]\175\254~\253c\231c\0\131\193\16c\136\137\184\240NFAEEECG\139\165\195b\177\128\221\243\179\193a\241!\6\227\196\223\184bI\1\1680\251\132\30W`.>\229\194;\0097\174TX \197\136\10\195c\247\169\243\251\176\248\200\137\191\242W\196\151\148\196ddD\179\183~\192\2\243\175\207\184\144\147p\229F%\223\10\21\144\201\27\141g\129\167V\8\14\138\207\185p\193\240\151\194\19\15P\2\169D\195\1\21~\253{E\252\149b\227\141\4\248\228\139JN\3\207\206\195#\5\182\197o\249\214\18S\30S!x\34\158\133\248\242\201\9\175\156#\170=\142\8\158:`*\254\131\27\5\20895\172\247\175\7'\244*t{b!x |p\128!\227LN\196\149\27\5\221\170a\173\188\213\127\247\252D\244\191f\247*0M\187\153\156\251\130\130\130\187\136\238V\222\235\8E\5C\234\14\168\153Xj\135\2\211\224K9\147\147r\227*\226\173\216`\250\163f\18\7\6\200D\213\218\169\176b\131\224\161\248\136\132\156\1563WJJj'\222>\250*\207\10\253\191\172\229wWT\8\30\6_L\206\153\140OJ>\168\176X\238\224\20`\22\3\254SK\213@\222\178\18\0053\21\130\141\224C\130/#\163\165p\226\187\137\248\165\11F\1\13!\134\144\196\149g\158\7\225<\24822\12\31\148\148\158\241\237\170\223\151O\141!$\227D\231\142\228\194\13\235.\0081$dd\252\17\2393\17\187\167\234w\162BD\138\149Ve\229\237`\229\251C\207\252\159\148b|6\34~+\135\132r\2\34\12\9-\150\214\203\23v\203\5F\212H%\155\245\205\214^\209\2034fi\8\1379\209q\247\220\240\192\5}\244\247\10\148|If\235\227\23\186]*\132\158\18\150;5)-\9\173K_\206\6\193J\0\26\222HIi\169D\188\175\194\145\30rH\1991-\17\17\201\242\252\204c \4\18\18\18N\1484r\146\191\255\220Iii1\243\20\190v\12O$\156\176\212\188\241\246#\226-1\21\17\17\145+b\226\132\181S\16s\34\161>\222b?\177ALCL\179~\10\198\163\147\144\16\19SRQ\204r\255\206a\195\139\149!\173G\164$D\24\34\186\237 \4#\134\186s\167]d\191n\231\215\246ey\170\146\197b\1360\146!6\130p8\134--w\172\27\183\246\127\253\152p\167\127\239\176\132\132s\213\230y &\194`\188\186o\189\14\136\151T\232\243\135\165#\150c\222=\174\134\161\24\204\238\174\254\235q\2247b\198\169\212KpQ\245{\229EC81\187\221\232\0\158Y\192\174\148n?A\1535\11\212\20X**\233\127\252\230\243\168\5|7\196\210W_1\174,-\92`g\1bgqo\14\159}\227e\151\229\127\183K\23\248\2256f\134WD/kB\136\153d\148\133\5\172\215>[OG\243\141\2367v\23F\138\243b\160\9VB\199b\165\159\179\27\167z\191\2\161;WFb\191\149\6uf\129\161S\11\233\232\232\136\229\213\193|\221K\10\132\147\157RD=\25h\236\154\5:\233\223\140\235\142\248\166\255\141\236\148\250\250\210z\141\217FG\212\138\10\145\155r\127\226\137\165\190\2123+\204\20\232}}\231\196\1573\247oZ`\218\15$\2124\146\226\217\202\3}\28\180KC}\251\13704\2124\243\186\18\172\20\143>R?\8\169\168\188\163\179\167'0\139\241.\34\230\157\132\134\154\154\218\237\22\236\186\11\134\132\28\209\146\16\17\209L*\2\187\251\130q\200KI\137\184Q\241\229\142\249\147\253@?P\212$\180\210J\219Ib\182;\218\242qm\245F*\235\220\251r\175\176\22\3C+=\14\20\227w\239\233\12\1404]\189\239\199\1\167r\245\209>:\134HB\242\231\186\202\251?\219\149\209\204\234H?a\141\243\229\188\191\2208\134\195\4\196d\174[\170\176\174\184\15346\227|Y\202\249\127\186!\153\186\161\239\225R:\167\130?\219\218\141>\216\200h\246F\198\31,\165|\255}m\145\31<\248\154q\203\145be\194\183\147fkk.6n\183\20Q8\243\175\186/Xm&\173\248\243.\245 \155\4\206\214\206\207x\217?\229,\222\255\144\213\214Fk\27l\244\179\131?k\249\201T\214\242\251\214\154\253r#\231\131\130\130\154v\251\30%\216l\169\0073\215nc\128\23\140K\27\24\175\252\230\92\200\169\220n\233\1935N\240\176\132\244?\220\184\140f\189\139\25\191G\8'.\200\201\201\169\185q\221\14\190\231A\232\2397\135\205F\234Bs\222\172\141\29\127\206;g\217\172\149\147\180c\143-\171\167+\230\134\208e\245\236a$d\156\177\92\185z\163\237K\235\250\185\10\189\247\255py\208'Xb\178\13\241\246\149+\1555\21\178\135\213`)\254\201\29\226\175\127G\134\139\144\19\25\169t\10\211\178\155\144s9*~\207\173\217<\22\250`\204\220B\186\255\147\240\206\133\154\226\152\248}\23\151~n\132V\210Q\230m\193\7\241\195E\230\129\11\220`\247\172?\14\217-%V\246\200\21\144rq\231\190:z\127\28\28X7\248u\176r7C\134\11\239\148\220\184N\238\19v.5\246*\176T\167\17G\164\228\34\190=.\254U\5\198\187\129\148\139\196}\235\13\158\252\244\237\249Z\217\25.\240\251\1763\175\206\17\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\192\255\206\15\252\7\16\2549ss\25v>\0\0\0\0IEND\174B`\130"} do
		local path = `Stratos/{name}.png`
		writefile(path, bytes)
		Icons[name] = getcustomasset(path)
	end
end

local Interface = __DIST.load('c')

-- the version is typed in when a Beta or Release is built (Pipeline/Build.luau), other builds carry none
local Version = _P.vers
if Version == nil or Version == "" or Version == "v0.0.0" then
	Version = "local build"
end

-- Configs used to be kept in the menu library's folder, Blossom. They are copied over once, the first time there is no
-- Stratos/Configs yet, and the originals are left where they are.
if Support.Files and not isfolder("Stratos/Configs") then
	makefolder("Stratos/Configs")

	pcall(function()
		if not isfolder("Blossom") then
			return
		end

		for _, Path in listfiles("Blossom") do
			local Name = string.match(Path, "([^/\\]+)$")
			local Config = Name and string.match(Name, "^(.+)%.json$")
			local Target

			if Name == "autoload.txt" or Name == "layout.json" or Name == "favourites.json" then
				Target = `Stratos/{Name}`
			elseif Config and Config ~= "plugins" then
				Target = `Stratos/Configs/{Name}`
			end

			if Target and not isfile(Target) then
				writefile(Target, readfile(`Blossom/{Name}`))
			end
		end
	end)
end

local Window = Interface.new({
	Title = "Stratos",
	Folder = "Stratos",
	ConfigFolder = "Stratos/Configs",
	Script = "Stratos",
	Build = `{_P.cfg} {Version}`,
	Version = `{Version} ({_P.cfg}), built {_P.genDate}`,
	Theme = "Rust Belt",
	Logo = "target",
	TintLogo = true,
	Supports = Support, -- what an element's Needs is checked against
})

local Cleanups = {}

local Destroy = Window.Destroy
function Window:Destroy()
	-- each cleanup on a thread of its own: some call into the game, which can leave a thread with the game's lower
	-- permissions, and the interface cannot be destroyed from one of those
	for _, Cleanup in Cleanups do
		task.spawn(function()
			local Ok, Error = pcall(Cleanup)
			if not Ok then
				warn("[Stratos] unload:", Error)
			end
		end)
	end
	table.clear(Cleanups)
	Destroy(self)
end

local Base = {
	Flags = Window.Flags,
	Interface = Interface,
	Window = Window,
	Icons = Icons,

	OnCleanup = function(Callback)
		table.insert(Cleanups, Callback)
	end,
}

-- Notifications are drawn from a thread of our own. A thread that has run some of the game's code can come back with
-- the game's lower permissions, and those cannot make the notification's interface objects.
do
	local Pending = {}
	local Woken = false
	local Notifier = coroutine.create(function()
		while true do
			Woken = false
			local Entry = table.remove(Pending, 1)

			if Entry then
				pcall(Window.Notify, Window, Entry)
			else
				coroutine.yield()
			end
		end
	end)

	-- Text, or the full options table Window:Notify takes
	function Base.Notify(Text, Icon)
		table.insert(Pending, if type(Text) == "table" then Text else { Text = Text, Icon = Icon or "check" })

		-- woken once until it runs: waking a thread that is already queued is an error, and it empties the queue
		if not Woken and coroutine.status(Notifier) == "suspended" then
			Woken = true
			task.defer(Notifier)
		end
	end
end

-- Unloading is asked for from threads that may have run the game's code (see above), so it runs on one made here
do
	local Unloader = coroutine.create(function()
		Window:Destroy()
	end)
	local Asked = false

	-- deferred, so the thread that asked is not running any more when the cleanups stop it
	function Base.Unload()
		if not Asked then
			Asked = true
			task.defer(Unloader)
		end
	end
end

function Base.AddSettings()
	Window:Category("Miscellaneous")
	local Tab = Window:Tab({ Name = "Settings", Icon = "gear" })
	Window:BuildSettings(Tab)

	local Section = Tab:Section({ Name = "Script", Icon = "gear", Side = 1 })
	Section:Button({ Name = "Unload", Confirm = true, Callback = Base.Unload })
end

return Base
end function __DIST.e()
local Base = __DIST.load('d')

return function()
	local Tab = Base.Window:Tab({
		Name = "Aim",
		Icon = "target",
	})

	local Section = Tab:Section({ Name = "Aimbot", Icon = "target", Side = 1 })

	Section:Toggle({ Name = "Enabled", Default = false, KeybindName = "Aimbot", Tooltip = "Hold right mouse to aim.", Flag = "Aim/Enabled" })
	Section:Toggle({ Name = "Head", Default = true, Tooltip = "Off: aims at the torso.", Flag = "Aim/Head" })
	Section:Toggle({ Name = "Visible Only", Default = true, Flag = "Aim/Visible" })
	Section:Toggle({ Name = "Squad Check", Default = true, Flag = "Aim/Squad" })
	Section:Toggle({ Name = "Prediction", Default = true, Tooltip = "Leads moving targets and allows for bullet drop with the held gun.", Flag = "Aim/Prediction" })
	Section:Toggle({ Name = "Show FOV", Default = true, Needs = "Draws", Flag = "Aim/ShowFOV" })
	Section:Slider({ Name = "FOV", Min = 20, Max = 600, Default = 120, Suffix = "px", Flag = "Aim/FOV" })
	Section:Slider({ Name = "Smoothing", Min = 1, Max = 30, Default = 12, Tooltip = "Higher snaps faster.", Flag = "Aim/Speed" })
	Section:Slider({ Name = "Max Distance", Min = 50, Max = 2000, Default = 600, Suffix = "st", Flag = "Aim/Distance" })
end
end function __DIST.f()
local Base = __DIST.load('d')

-- Read by Features/Visuals/Players.luau. The Style section is also used by the zombie, loot and vehicle ESP (Core/Esp).
-- No armor bar: the client is never sent other players' armor.
return function(self)
	local Tab = Base.Window:Tab({
		Name = "Players",
		Icon = "user",
	})

	--@ esp
	do
		local Section = Tab:Section({ Name = "ESP", Icon = "user", Side = 1 })

		local Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			KeybindName = "Player ESP",
			Tooltip = "Draws information over other players.",
			Needs = "Draws", Flag = "Visuals/Players/Enabled",
		})

		local Boxes = Section:Toggle({
			Name = "Boxes",
			Default = false,
			Color = Color3.fromRGB(255, 255, 255),
			Tooltip = "A box fitted to the body from every angle.",
			Needs = "Draws", Flag = "Visuals/Players/Boxes",
		})
		Boxes:Settings():Segmented({
			Name = "Box Style",
			Options = { "Full", "Corners" },
			Default = "Full",
			Tooltip = "The whole box or its corners.",
			Flag = "Visuals/Players/BoxStyle",
		})
		Boxes:Settings():Toggle({ Name = "Fill", Default = true, Tooltip = "A see-through wash of the box color inside it, deeper towards the feet.", Flag = "Visuals/Players/BoxFill" })

		local Names = Section:Toggle({
			Name = "Names",
			Default = false,
			Color = Color3.fromRGB(255, 255, 255),
			Tooltip = "The player's name above the box.",
			Needs = "Draws", Flag = "Visuals/Players/Names",
		})
		Names:Settings():Segmented({
			Name = "Name Source",
			Options = { "Username", "Display Name" },
			Default = "Username",
			Tooltip = "Which name is shown.",
			Flag = "Visuals/Players/NameSource",
		})

		Section:Toggle({
			Name = "Skeleton",
			Default = false,
			Color = Color3.fromRGB(255, 255, 255),
			Tooltip = "Lines through the joints, following every animation.",
			Needs = "Draws", Flag = "Visuals/Players/Skeleton",
		})
		Section:Toggle({
			Name = "Visible Color",
			Default = false,
			Color = Color3.fromRGB(90, 220, 120),
			Tooltip = "Boxes and skeletons of enemies you have line of sight to use this color.",
			Needs = "Draws", Flag = "Visuals/Players/Visible",
		})
		Section:Chips({
			Name = "Info Lines",
			Options = { "Distance", "Held Item", "Attachments", "Health Bar" },
			Default = {},
			Multi = true,
			Needs = "Draws", Flag = "Visuals/Players/Info",
			Tooltip = "Attachments names the sight, barrel and underbarrel parts on their gun. Health Bar is exact for your squad. Others are estimated from the damage you dealt, as the server sends only squad health.",
		})

		Section:Divider({ Text = "Markers" })
		Section:Toggle({
			Name = "Head Dot",
			Default = false,
			Color = Color3.fromRGB(255, 255, 255),
			Tooltip = "A circle on each head.",
			Needs = "Draws", Flag = "Visuals/Players/HeadDot",
		})
		Section:Toggle({
			Name = "View Direction",
			Default = false,
			Color = Color3.fromRGB(255, 255, 255),
			Tooltip = "A line where each player is looking.",
			Needs = "Draws", Flag = "Visuals/Players/Look",
		})
		Section:Toggle({
			Name = "Off-screen Arrows",
			Default = false,
			Color = Color3.fromRGB(255, 255, 255),
			Tooltip = "Arrows around the screen centre pointing at players you can't see.",
			Needs = "Draws", Flag = "Visuals/Players/Arrows",
		})
		Section:Toggle({
			Name = "Flags",
			Default = false,
			Tooltip = "Words beside the box: reloading, aiming, crouching, running, swimming, climbing, sitting, flashlight, binoculars and inventory (they have it open, looting or not).",
			Needs = "Draws", Flag = "Visuals/Players/Flags",
		})
		Section:Toggle({
			Name = "Aim Warning",
			Default = false,
			Color = Color3.fromRGB(255, 40, 40),
			Tooltip = "Marks an enemy who is zoomed in and looking at you, on their box, skeleton and arrow.",
			Needs = "Draws", Flag = "Visuals/Players/AimWarning",
		})
		Section:Toggle({
			Name = "Snaplines",
			Default = false,
			Color = Color3.fromRGB(255, 255, 255),
			Tooltip = "A line from the bottom of the screen to each player on it.",
			Needs = "Draws", Flag = "Visuals/Players/Snaplines",
		})

		Section:Toggle({ Name = "Mark Killer", Default = false, Color = Color3.fromRGB(255, 80, 80), Tooltip = "Puts YOUR KILLER over whoever killed you last, when they are on your screen.", Needs = { "Upvalues", "Drawing" }, Flag = "Visuals/Players/Killer" })

		Section:Toggle({ Name = "Players On Map", Default = false, Tooltip = "Every player your game has loaded gets a marker with their name on the map. The markers are the game's own.", Flag = "Visuals/Players/Map" })
	end

	--@ chams
	do
		local Section = Tab:Section({ Name = "Chams", Icon = "smile", Side = 1 })

		local Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			KeybindName = "Player Chams",
			Color = Color3.fromRGB(255, 80, 80),
			Tooltip = "Colors every limb, with no limit on how many players.",
			Flag = "Visuals/Chams/Enabled",
		})
		Section:Toggle({
			Name = "Through Walls",
			Default = true,
			Tooltip = "Drawn on top of everything.",
			Flag = "Visuals/Chams/Walls",
		})
		Section:Slider({
			Name = "Fill",
			Min = 0,
			Max = 1,
			Default = 0.5,
			Decimals = 2,
			Tooltip = "How solid the color is.",
			Flag = "Visuals/Chams/Fill",
		})
		Section:Toggle({
			Name = "Visible Color",
			Default = false,
			Color = Color3.fromRGB(90, 220, 120),
			Tooltip = "Players you have line of sight to use this color.",
			Flag = "Visuals/Chams/Visible",
		})
		Section:Segmented({
			Name = "Effect",
			Options = { "None", "Pulse", "Rainbow" },
			Default = "None",
			Tooltip = "Pulse breathes the fill, Rainbow cycles the colors.",
			Flag = "Visuals/Chams/Effect",
		})
	end

	--@ the look of every ESP
	do
		local Section = Tab:Section({ Name = "Style", Icon = "file", Side = 1 })

		local Screen = Section:Toggle({
			Name = "ScreenGui ESP",
			Default = false,
			Warning = "ScreenGui ESP can cost a lot more FPS.",
			Tooltip = "Draws every ESP (players, zombies, loot, vehicles) with Roblox interface objects: the CS:GO look with glows, gradients and animations. It is much heavier than the normal ESP, most of all with many players or zombies.",
			Needs = "Draws", Flag = "Visuals/Players/ScreenGui",
		})
		Screen:Settings():Toggle({ Name = "Animations", Default = true, Tooltip = "The light round each box, the draining health bar, the damage numbers, the flash on a hit and the fade in.", Flag = "Visuals/Players/GuiAnimations" })

		Section:Segmented({
			Name = "Font",
			Options = { "UI", "System", "Plex", "Mono" },
			Default = "Plex",
			Tooltip = "The font of every ESP label.",
			Flag = "Visuals/Players/Font",
		})

		Section:Segmented({
			Name = "Font Size",
			Options = { "Small", "Medium", "Large" },
			Default = "Medium",
			Tooltip = "Size of every ESP label.",
			Flag = "Visuals/Players/TextSize",
		})
		Section:Toggle({ Name = "Outline", Default = true, Tooltip = "A dark edge so text, skeletons and head circles read on any background.", Flag = "Visuals/Players/TextOutline" })
		Section:Toggle({ Name = "Glow", Default = true, Tooltip = "A soft halo round boxes, off screen arrows and loot marks. Off costs a little less.", Flag = "Visuals/Players/Glow" })
		Section:Toggle({ Name = "Distance Fade", Default = true, Tooltip = "Things far away are drawn fainter.", Flag = "Visuals/Players/Fade" })
	end

	--@ preview and editor
	do
		local Section = Tab:Section({ Name = "Preview", Icon = "user", Side = 2 })

		local function Part(Name)
			return Base.Flags["Visuals/Players/" .. Name]
		end

		local Preview = Section:EspPreview({
			Flag = "Visuals/Players/Layout",
			Parts = {
				Enabled = Part("Enabled"), Box = Part("Boxes"), BoxStyle = Part("BoxStyle"), BoxFill = Part("BoxFill"),
				Name = Part("Names"), Info = Part("Info"), Skeleton = Part("Skeleton"), HeadDot = Part("HeadDot"),
				Look = Part("Look"), Snapline = Part("Snaplines"), Arrow = Part("Arrows"), Flags = Part("Flags"),
				Warning = Part("AimWarning"), Visible = Part("Visible"), SquadColor = Part("SquadColor"),
				Font = Part("Font"), TextSize = Part("TextSize"), Outline = Part("TextOutline"), Glow = Part("Glow"),
			},
		})

		Section:Chips({
			Name = "Preview As",
			Options = { "Enemy", "Visible", "Aiming", "Squad" },
			Default = "Enemy",
			Multi = false,
			NoSave = true,
			Callback = function(Value)
				Preview:SetAs(Value)
			end,
		})

		-- quick switches for the same settings as the Player ESP section, in the order they are listed here
		local Names = { "Box", "Name", "Skeleton", "Health", "Distance", "Item", "Attachments", "Head Dot", "View", "Snapline", "Arrow", "Flags" }
		local Toggles = { Box = "Boxes", Name = "Names", Skeleton = "Skeleton", ["Head Dot"] = "HeadDot", View = "Look", Snapline = "Snaplines", Arrow = "Arrows", Flags = "Flags" }
		local Lines = { Health = "Health Bar", Distance = "Distance", Item = "Held Item", Attachments = "Attachments" }

		local Elements = Section:Chips({
			Name = "Elements",
			Options = Names,
			Default = {},
			Multi = true,
			NoSave = true,
			Callback = function(Value)
				local Info = {}
				for _, Name in Names do
					if Toggles[Name] then
						Part(Toggles[Name]):Set(Value[Name] == true)
					elseif Value[Name] then
						table.insert(Info, Lines[Name])
					end
				end
				Part("Info"):Set(Info)
			end,
		})

		Preview.OnDraw = function()
			local Info = Part("Info").Value or {}
			local On, Same = {}, true

			for _, Name in Names do
				local Value = if Toggles[Name] then Part(Toggles[Name]).Value == true else Info[Lines[Name] ] == true
				if Value then
					table.insert(On, Name)
				end
				Same = Same and (Elements.Value[Name] == true) == Value
			end

			if not Same then
				Elements:Set(On, true)
			end
		end

		Section:Button({
			Name = "Reset Layout",
			Callback = function()
				Preview:Set(nil)
			end,
		})
	end

	--@ filters
	do
		local Section = Tab:Section({ Name = "Filters", Icon = "search", Side = 2 })

		Section:Chips({
			Name = "Show",
			Options = { "Squad Members", "Enemies", "Dead Players" },
			Default = { "Enemies" },
			Multi = true,
			Flag = "Visuals/Players/Show",
			Tooltip = "Dead Players marks every corpse.",
		})
		Section:Slider({
			Name = "Max Distance",
			Min = 100,
			Max = 10000,
			Default = 1000,
			Suffix = "st",
			Tooltip = "Players further away are not drawn.",
			Flag = "Visuals/Players/MaxDistance",
		})
		Section:Colorpicker({
			Name = "Squad Color",
			Default = Color3.fromRGB(96, 200, 120),
			Tooltip = "Replaces every color for squad members.",
			Flag = "Visuals/Players/SquadColor",
		})
	end
end
end function __DIST.g()
local Targeting = {}

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer

--@ private




local function PassesAll(Filters: {Filter__DARKLUA_TYPE_a}, Player: Player?, Character: Model, Part: BasePart): boolean
	for _, Filter in Filters do
		if not Filter(Player, Character, Part) then
			return false
		end
	end
	return true
end

-- one set of parameters for every line of sight check: making one per candidate per frame is what costs, and the
-- filter only has to be set again when the character changes
local SightParams = RaycastParams.new()
SightParams.FilterType = Enum.RaycastFilterType.Exclude
local SightIgnoring = nil
local SightVehicle = nil

--@ public
-- What the menu's player list has marked, by UserId: { Whitelist = true } people are never picked as a target, and
-- { Target = true } people are picked over everyone else who passes the same checks. The list's own table.
Targeting.Marks = {} :: { [number]: { [string]: boolean } }

local function MarksOf(Player: Player?, Character: Model?)
	-- nobody marked is the usual case, and then there is no need to ask whose character each zombie is, every pass
	if next(Targeting.Marks) == nil then
		return nil
	end

	Player = Player or Character and Players:GetPlayerFromCharacter(Character)
	return Player and Targeting.Marks[Player.UserId]
end

function Targeting.IsSpared(Player: Player?, Character: Model?): boolean
	local Marked = MarksOf(Player, Character)
	return Marked ~= nil and Marked.Whitelist == true
end

function Targeting.IsPreferred(Player: Player?, Character: Model?): boolean
	local Marked = MarksOf(Player, Character)
	return Marked ~= nil and Marked.Target == true and Marked.Whitelist ~= true
end

function Targeting.Allowed(Player: Player?, Character: Model): boolean
	return not Targeting.IsSpared(Player, Character)
end

-- Targeting.Vehicle is what you are sitting in, set by the game's route: it is never in the way of your own sight
function Targeting.IsVisible(Player: Player?, Character: Model, Part: BasePart): boolean
	local Origin = workspace.CurrentCamera.CFrame.Position

	local Mine = LocalPlayer.Character
	if Mine ~= SightIgnoring or Targeting.Vehicle ~= SightVehicle then
		SightIgnoring, SightVehicle = Mine, Targeting.Vehicle
		SightParams.FilterDescendantsInstances = { Mine, Targeting.Vehicle }
	end

	local Result = workspace:Raycast(Origin, Part.Position - Origin, SightParams)
	return Result == nil or Result.Instance:IsDescendantOf(Character)
end

-- Best target. Every other player is a candidate, and so is each model in Extra. A candidate is judged by its
-- aim part: the part must be on screen, within Radius studs, inside the FOV circle (when FOV is set) and
-- accepted by every filter. With ClosestPart the aim part is the part closest to the mouse that passes, so a
-- target is only dropped when none of its parts qualify.
-- Mode decides the winner among the candidates, the lowest score wins:
--   "Mouse"  closest to the mouse
--   "Player" closest to the local player
--   "Both"   MouseDistance / MouseScale + PlayerDistance / PlayerScale, where MouseScale is the FOV
--            (or half the screen when FOV is nil) and PlayerScale is Radius (or DefaultRange studs)
-- Returns the character model, the aim part and the score.











local DefaultRange = 500
local DefaultParts = { "HumanoidRootPart" }

function Targeting.GetClosest(Options: Options__DARKLUA_TYPE_b): (Model?, BasePart?, number?)
	local Radius, Filters, FOV = Options.Radius, Options.Filters, Options.FOV
	local Names = Options.Parts or DefaultParts

	local Camera = workspace.CurrentCamera
	-- the mouse and targets are both in viewport space, the same space the FOV circle is drawn in
	local MousePosition = UserInputService:GetMouseLocation()
	local BestCharacter: Model? = nil
	local BestPart: BasePart? = nil
	local BestScore = math.huge
	local BestRank = 0 -- 1 for a marked target, which beats anyone unmarked whatever the scores

	local MouseScale = FOV or Camera.ViewportSize.Magnitude / 2
	local PlayerScale = Radius or DefaultRange

	local LocalCharacter = LocalPlayer.Character
	local LocalRoot = LocalCharacter and LocalCharacter:FindFirstChild("HumanoidRootPart")
	if not LocalRoot then return nil, nil, nil end

	-- read once for the pass: every part is measured before any filter runs, nothing here can move us in between
	local From = LocalRoot.Position

	-- where one part is relative to the mouse and to us, nil when it is off screen, too far or outside the FOV
	local function Evaluate(Part: BasePart)
		local Position = Part.Position
		local WorldDistance = (Position - From).Magnitude
		if Radius and WorldDistance > Radius then return nil end

		local ScreenPosition, OnScreen = Camera:WorldToViewportPoint(Position)
		if not OnScreen then return nil end

		local MouseDistance = (MousePosition - Vector2.new(ScreenPosition.X, ScreenPosition.Y)).Magnitude
		if FOV and MouseDistance >= FOV then return nil end

		return { Part = Part, Mouse = MouseDistance, World = WorldDistance }
	end

	-- the usable aim parts of a character, closest to the mouse first
	-- without ClosestPart only the first part that exists is judged
	-- nil when no part is usable: most of a crowd is out of range or outside the circle, and costs no table then
	local function Measure(Character: Model)
		local Found = nil

		for _, Name in Names do
			local Part = Character:FindFirstChild(Name)
			if Part and Part:IsA("BasePart") then
				local Entry = Evaluate(Part)
				if Entry then
					if Found then
						table.insert(Found, Entry)
					else
						Found = { Entry }
					end
				end

				if not Options.ClosestPart then break end
			end
		end

		if Found and #Found > 1 then
			table.sort(Found, function(A, B) return A.Mouse < B.Mouse end)
		end
		return Found
	end

	-- who there is to choose from, with what each of their parts would score
	local Candidates = {}

	local function Consider(Player: Player?, Character: Model?)
		if not Character then return end

		local Entries = Measure(Character)
		if not Entries then return end

		local Least = math.huge
		for _, Entry in Entries do
			if Options.Score then
				Entry.Score = Options.Score(Player, Character, Entry.Mouse, Entry.World)
			elseif Options.Mode == "Mouse" then
				Entry.Score = Entry.Mouse
			elseif Options.Mode == "Player" then
				Entry.Score = Entry.World
			else
				Entry.Score = Entry.Mouse / MouseScale + Entry.World / PlayerScale
			end
			Least = math.min(Least, Entry.Score)
		end

		table.insert(Candidates, {
			Player = Player,
			Character = Character,
			Entries = Entries,
			Least = Least,
			Rank = if Targeting.IsPreferred(Player, Character) then 1 else 0,
		})
	end

	for _, Player in Players:GetPlayers() do
		if Player ~= LocalPlayer then
			Consider(Player, Player.Character)
		end
	end

	if Options.Extra then
		for _, Character in Options.Extra do
			Consider(nil, Character)
		end
	end

	-- best first: the filters cast rays (and search, for Manipulation), so they are only run until nobody left could win
	table.sort(Candidates, function(A, B)
		if A.Rank ~= B.Rank then return A.Rank > B.Rank end
		return A.Least < B.Least
	end)

	for _, Candidate in Candidates do
		if Candidate.Rank < BestRank or (Candidate.Rank == BestRank and Candidate.Least >= BestScore) then
			break
		end

		local Player, Character = Candidate.Player, Candidate.Character

		for _, Entry in Candidate.Entries do
			if not Filters or PassesAll(Filters, Player, Character, Entry.Part) then
				if Candidate.Rank > BestRank or Entry.Score < BestScore then
					BestCharacter, BestPart, BestScore, BestRank = Character, Entry.Part, Entry.Score, Candidate.Rank
				end

				-- parts are sorted by mouse distance, the first one that passes is the closest
				break
			end
		end
	end

	return BestCharacter, BestPart, if BestCharacter then BestScore else nil
end

-- keeps only the checks whose name is switched on, e.g. Enabled = { ["Team Check"] = true }
function Targeting.BuildFilters(Checks: { [string]: Filter__DARKLUA_TYPE_a }, Enabled: { [string]: boolean }): { Filter__DARKLUA_TYPE_a }
	-- the whitelist applies whatever checks are on
	local Filters = { Targeting.Allowed }
	for Name, Check in Checks do
		if Enabled[Name] then
			table.insert(Filters, Check)
		end
	end
	return Filters
end

return Targeting
end function __DIST.h()--@ works out how fast things are moving by watching where they are every frame
--@ replicated characters are moved by setting their position, so their physics velocity can't be trusted

local Motion = {}

local Samples = setmetatable({}, { __mode = "k" })

local TeleportSpeed = 150 -- studs per second, anything faster is a teleport and not movement
local Window = 0.16 -- seconds of positions the speed is worked out from
local MaxSamples = 24
local MaxAge = 0.25 -- seconds without an update before a sample is dropped

-- call once per frame for each thing that should be tracked. Longer is a window to use in place of the usual one: a
-- shot that flies for seconds magnifies every bit of jitter in the speed, so far things are measured over more of it
--
-- The positions of the last Window seconds are kept and the speed is the slope of a straight line fitted through them
-- (least squares, against the time each was seen). A body that is only moved when the network delivers an update sits
-- still for some frames and then jumps, so the speed between two frames swings between zero and double the real one;
-- the fit over several updates does not, and it has no lag to add on top of the window itself.
function Motion.Record(Key: Instance, Position: Vector3, Longer: number?)
	local Span = Longer or Window
	local Most = if Longer then math.ceil(Longer * 240) else MaxSamples

	local Now = os.clock()
	local Track = Samples[Key]

	if not Track then
		Samples[Key] = { Points = { { Time = Now, Position = Position } }, Velocity = Vector3.zero, Time = Now }
		return
	end

	local Points = Track.Points
	local Last = Points[#Points]
	local Delta = Now - Last.Time

	if Delta <= 0 then
		return
	end

	-- a jump no body could run: what was measured before it says nothing about after it
	if (Position - Last.Position).Magnitude / Delta > TeleportSpeed then
		Track.Points = { { Time = Now, Position = Position } }
		Track.Velocity = Vector3.zero
		Track.Time = Now
		return
	end

	-- the point that dropped out last time is filled again: a new table for every body every frame is what costs here
	local Point = Track.Spare
	if Point then
		Track.Spare = nil
		Point.Time, Point.Position = Now, Position
	else
		Point = { Time = Now, Position = Position }
	end

	table.insert(Points, Point)

	while #Points > Most or (#Points > 2 and Now - Points[1].Time > Span) do
		Track.Spare = table.remove(Points, 1)
	end

	-- the line is fitted when the speed is asked for: every body is recorded every frame, but only targets are read
	Track.Velocity = nil
	Track.Time = Now
end

local function Fit(Points): Vector3
	local Count = #Points
	local MeanTime, MeanPosition = 0, Vector3.zero

	for _, Point in Points do
		MeanTime += Point.Time
		MeanPosition += Point.Position
	end

	MeanTime /= Count
	MeanPosition /= Count

	local Spread, Cross = 0, Vector3.zero

	for _, Point in Points do
		local Offset = Point.Time - MeanTime
		Spread += Offset * Offset
		Cross += (Point.Position - MeanPosition) * Offset
	end

	return if Spread > 1e-6 then Cross / Spread else Vector3.zero
end

-- velocity in studs per second, zero when it is not being tracked
function Motion.GetVelocity(Key: Instance): Vector3
	local Track = Samples[Key]
	if not Track or os.clock() - Track.Time > MaxAge then
		return Vector3.zero
	end

	if not Track.Velocity then
		Track.Velocity = Fit(Track.Points)
	end

	return Track.Velocity
end

return Motion
end function __DIST.i()--@ bullet flight maths, game agnostic

local Ballistics = {}

local Iterations = 16
local Epsilon = 1e-4

-- Aim direction that makes a bullet meet a moving target.
--
-- A bullet fired along Direction flies as  Origin + Direction * Speed * T + Gravity * T^2
-- (this is how the AR2 client steps its bullets, Gravity is the already scaled acceleration vector).
-- Lead(T) is how far the target has moved from Target after T seconds, for a target at constant speed that is
-- Velocity * T, but it can be any curve (a jump, a stop).
-- Setting both equal gives  Direction * Speed * T = (Target - Origin) + Lead(T) - Gravity * T^2,
-- which is solved for the flight time T by repeating  T = length(right hand side) / Speed  until it settles.
--
-- Returns the unit direction, the flight time and the point the bullet is aimed at,
-- or nil when there is nothing sensible to aim at.
function Ballistics.Solve(
	Origin: Vector3,
	Target: Vector3,
	Lead: ((number) -> Vector3)?,
	Speed: number,
	Gravity: Vector3,
	MaxTime: number?
): (Vector3?, number?, Vector3?)
	if Speed <= 0 then
		return nil, nil, nil
	end

	local Limit = MaxTime or 15 -- a shot across the map takes several seconds
	local Offset = Target - Origin
	local Time = Offset.Magnitude / Speed

	for _ = 1, Iterations do
		local Aim = Offset + (if Lead then Lead(Time) else Vector3.zero) - Gravity * Time ^ 2
		local Next = math.min(Aim.Magnitude / Speed, Limit)
		local Settled = math.abs(Next - Time) < Epsilon
		Time = Next

		if Settled then
			break
		end
	end

	local Aim = Offset + (if Lead then Lead(Time) else Vector3.zero) - Gravity * Time ^ 2
	if Aim.Magnitude < 1e-3 then
		return nil, nil, nil
	end

	return Aim.Unit, Time, Origin + Aim
end

-- where a bullet is after Time seconds, the same formula the Solve above inverts
function Ballistics.Position(Origin: Vector3, Direction: Vector3, Speed: number, Gravity: Vector3, Time: number): Vector3
	return Origin + Direction * Speed * Time + Gravity * Time ^ 2
end

return Ballistics
end function __DIST.j()
local Base = __DIST.load('d')
local Targeting = __DIST.load('g')
local Motion = __DIST.load('h')
local Ballistics = __DIST.load('i')

local States = Base.Flags
-- the Test build runs in any game. Outside AR2 every game module is a stand-in whose functions return nothing, so
-- what does not depend on the game can be tried and the rest reports its own failure
local Found = game:GetService("ReplicatedFirst"):FindFirstChild("Framework")
local Missing = _P.cfg == "Test" and not Found

local Framework
if Missing then
	local Nothing = function() end
	local StandIn = setmetatable({}, {
		__index = function()
			return Nothing
		end,
	})
	Framework = {
		require = function()
			return StandIn
		end,
	}
else
	Framework = require(game:GetService("ReplicatedFirst").Framework)
end

local Bins = { "Abstracts", "Classes", "Configs", "Entities", "Interface", "Libraries" }

local function NewBin(Bin)
	return setmetatable({}, {
		__index = function(self, Name)
			local Value = Framework.require(Bin, Name)
			rawset(self, Name, Value)
			return Value
		end,
	})
end

-- SpectateTarget: the player the Spectate list picked. SpectatePosition: where the map should be loaded while
-- spectating. RealView: the game camera's own values while the spectate view is drawn over it. All set by the spectate feature
local Game = { Framework = Framework, Missing = Missing, SpectateTarget = nil, SpectatePosition = nil, RealView = nil }

for _, Bin in Bins do
	Game[Bin] = NewBin(Bin)
end

-- how fast your bullets leave a gun, as the game works it out. Everything that works out where your shot goes uses this
function Game.MuzzleSpeed(Gun): number
	return (Gun.FireConfig.MuzzleVelocity or 0) * Game.Configs.Globals.MuzzleVelocityMod
end

-- what to call a player on screen. Features/Misc/Privacy.luau swaps this while other names are hidden.
function Game.ShownName(Player, Display: boolean?): string
	return if Display then Player.DisplayName else Player.Name
end

-- the gun a shot would come from: the one in your hands, or with free hands the one Shoot From Inventory would fire
function Game.ActiveGun(Character)
	local Item = Character and Character.EquippedItem
	if Item and Item.Type == "Firearm" then
		return Item
	end

	if Character and (not Item or Item.Type == "Melee") and Game.Holster then
		return Game.Holster.Gun(Character)
	end

	return nil
end

Game.Checks = {
	["Visible Only"] = function(Player, Character, Part)
		return Targeting.IsVisible(Player, Character, Part)
	end,

	-- there are no teams in AR2, so this skips the people in your squad
	["Team Check"] = function(Player, Character)
		return not Game.Interface.PlayerList:IsSquadCharacter(Character)
	end,
}

--// What can be told about someone else
-- The game's animator of a character holds what their client sent about them: the item in their hands, whether they
-- are zoomed in and where they look. Animators.find only returns one that already exists, so far off it may be unknown.
local function Shown(Model)
	local Ok, Animator = pcall(Game.Classes.Animators.find, Model)
	return if Ok and Animator then Animator.States else nil
end

function Game.HoldsGun(Model): boolean
	local Known = Shown(Model)
	local Equipped = Known and Known.EquippedItem
	local Name = type(Equipped) == "table" and Equipped.ItemName or nil

	-- the item's model is put in the character's Equipped folder under the item's name
	if not Name or Name == "" then
		local Folder = Model:FindFirstChild("Equipped")
		local Item = Folder and Folder:FindFirstChildWhichIsA("Model")
		Name = Item and Item.Name
	end

	local Data = Name and Game.Configs.ItemData[Name]
	return type(Data) == "table" and Data.Type == "Firearm"
end

-- zoomed in, with the line of their view passing close to you (the same measure as the ESP's Aim Warning)
function Game.AimsAtMe(Model): boolean
	local Known = Shown(Model)
	local Look = Known and Known.Zooming == true and Known.LookDirection
	if typeof(Look) ~= "Vector3" or Look.Magnitude < 0.01 then
		return false
	end

	local Mine = game:GetService("Players").LocalPlayer.Character
	local Root = Mine and Mine:FindFirstChild("HumanoidRootPart")
	local Head = Model:FindFirstChild("Head")
	if not Root or not Head then
		return false
	end

	Look = Look.Unit
	local Offset = Root.Position - Head.Position
	local Along = Offset:Dot(Look)

	return Along > 0 and (Offset - Look * Along).Magnitude <= math.max(4, Along * 0.07)
end

-- these two are about players: zombies are let through, Include Zombies is what decides about them
Game.Checks["Armed Only"] = function(Player, Character)
	return Player == nil or Game.HoldsGun(Character)
end

Game.Checks["Aiming At Me"] = function(Player, Character)
	return Player == nil or Game.AimsAtMe(Character)
end

-- The priorities that go by who the target is (the ragebot and the Targets tab offer them). Lowest wins, distance
-- settles a tie. nil for the priorities that only go by distance or the crosshair.
function Game.PriorityScore(Priority)
	if Priority == "Threat" then
		-- whoever is aiming at you, then whoever holds a gun, then the rest
		return function(Player, Character, _, Away)
			local Rank = if not Player then 2
				elseif Game.AimsAtMe(Character) then 0
				elseif Game.HoldsGun(Character) then 1
				else 2
			return Rank * 100000 + Away
		end
	elseif Priority == "Retaliate" then
		-- whoever shot at you last (Features/Combat/Threats.luau), then the nearest
		return function(Player, _, _, Away)
			local At = Player and Game.ShotAtBy and Game.ShotAtBy(Player)
			return if At then os.clock() - At else 100 + Away
		end
	elseif Priority == "Most Hurt" then
		-- by the damage you have done them (HitNotify): the server does not send other players' health
		return function(Player, _, _, Away)
			local Health = if Player and Game.EstimateHealth then Game.EstimateHealth(Player) else 1
			return Health * 100000 + Away
		end
	end

	return nil
end

-- How far the target will have moved after T seconds, for Ballistics.Solve: the one lead silent aim, the ragebot and
-- camera aim all use. Running is a straight line at the measured speed. Up and down is not: a jumping target is pulled
-- back by gravity and stops when it lands, and one standing on the ground is not moving up or down at all (stairs and
-- slopes only make the measured speed jitter), so extending the measured vertical speed in a straight line is what
-- overshoots people who run and jump. Own is your character's model, left out of the ground check. The result is scaled
-- by Prediction Strength.
function Game.GetLead(Target, Own)
	local Strength = (if States["Combat/Silent/Strength"] then States["Combat/Silent/Strength"].Value else 100) / 100
	local Velocity = Motion.GetVelocity(Target)
	local Root = Target:FindFirstChild("HumanoidRootPart")
	local Flat = Vector3.new(Velocity.X, 0, Velocity.Z)

	if not Root then
		return function(Time)
			return Velocity * Time * Strength
		end
	end

	local Params = RaycastParams.new()
	Params.FilterType = Enum.RaycastFilterType.Exclude
	Params.FilterDescendantsInstances = {
		Target,
		Own,
		workspace:FindFirstChild("Effects"),
		workspace:FindFirstChild("Characters"),
		workspace:FindFirstChild("Zombies"),
	}

	local Ground = workspace:Raycast(Root.Position, Vector3.new(0, -300, 0), Params)
	local Height = if Ground then Root.Position.Y - Ground.Position.Y else math.huge

	-- a standing root part is about 3 studs above the floor. Finding nothing at all below is the map not being loaded
	-- out there (a far target), not a long drop: someone really falling is seen moving fast
	if (Height < 4.5 and Velocity.Y < 20) or (not Ground and math.abs(Velocity.Y) < 20) then
		return function(Time)
			return Flat * Time * Strength
		end
	end

	-- on a ladder, in a seat or swimming they are off the ground without falling, and keep the speed they have
	local Known = Shown(Target)
	local Way = Known and Known.MoveState
	if Way == "Climbing" or Way == "Sitting" or Way == "Swimming" or Way == "SprintSwimming" then
		return function(Time)
			return Velocity * Time * Strength
		end
	end

	local Pull = workspace.Gravity
	local Floor = if Ground then -(Height - 3) else -math.huge

	return function(Time)
		local Rise = Velocity.Y * Time - 0.5 * Pull * Time ^ 2
		return (Flat * Time + Vector3.new(0, math.max(Rise, Floor), 0)) * Strength
	end
end

-- Hit sounds: name = asset id. The names are listed in the menu in this order.
local HitSoundIds = {
	["Among-Us"] = 7227567562,
	["ar2 body"] = 2062015952,
	["ar2 head"] = 2062016772,
	["ar2 limb"] = 6659353525,
	["bag"] = 364942410,
	["bambi"] = 8437203821,
	["bamboo"] = 3769434519,
	["bameware"] = 7898991882,
	["bb hit"] = 4645745735,
	["bb kill"] = 2636743632,
	["bell"] = 6534947240,
	["bitchbot"] = 5709456554,
	["bitchbot body"] = 3744371342,
	["Blackout"] = 3748776946,
	["body"] = 3213738472,
	["bonk"] = 3765689841,
	["bop"] = 8829676038,
	["bruh"] = 4275842574,
	["Bubble"] = 85730811347567,
	["button"] = 12221967,
	["carrier kill"] = 7139067012,
	["Chomp"] = 81906463817396,
	["click"] = 8053704437,
	["clink"] = 711751971,
	["clutch kill"] = 7379106527,
	["cod"] = 160432334,
	["crit"] = 296102734,
	["CSGO Headshot"] = 18315629371,
	["Die"] = 98450680047632,
	["Ding"] = 2868331684,
	["double kill"] = 6818527307,
	["doublekill 1"] = 1950547222,
	["doublekill 2"] = 130819307,
	["elevator"] = 8322227967,
	["emptygun"] = 203691822,
	["Exp"] = 80611228518495,
	["explosion"] = 2101148,
	["fart"] = 131314452,
	["fart2"] = 6367774932,
	["fatality"] = 7347423703,
	["fatality mkx"] = 6721975770,
	["fatality original"] = 158012252,
	["fortniteguns"] = 3008769599,
	["Gamesense"] = 4817809188,
	["Gnome"] = 115441166024380,
	["grenade hit"] = 5684745272,
	["HEADSHOT"] = 18362692980,
	["headshot"] = 8418469749,
	["Hitmarker"] = 705502934,
	["hitmarker 2"] = 8543972310,
	["hl crowbar"] = 546410481,
	["hl door"] = 4996094887,
	["hl elevator"] = 237877850,
	["hl med kit"] = 4720445506,
	["hl revolver"] = 1678424590,
	["Mega kill!"] = 92723765069002,
	["Minecraft"] = 6361963422,
	["MW2019 Killsound"] = 7644722553,
	["Neverlose"] = 8726881116,
	["nn dog"] = 5902468562,
	["OOF"] = 79348298352567,
	["Osu!"] = 7151989073,
	["Plush toy"] = 136601315351295,
	["Quake"] = 1455817260,
	["Rust"] = 1255040462,
	["Sans"] = 132322331764933,
	["Snap"] = 93172144688075,
	["TF2"] = 8255306220,
	["Windows XP"] = 9066167010,
}

local HitSoundNames = {}
for Name in HitSoundIds do
	table.insert(HitSoundNames, Name)
end
table.sort(HitSoundNames, function(A, B)
	return A:lower() < B:lower()
end)

Game.HitSounds = { Ids = HitSoundIds, Names = HitSoundNames }

-- extra (non-player) targets, switched on with the "Include Zombies" chip
local function GetZombies()
	local Folder = workspace:FindFirstChild("Zombies")
	return Folder and Folder:GetChildren() or {}
end

-- the body parts each "Hit Part" option can aim at (R15 rig, zombies included)
local Body = {
	"Head", "UpperTorso", "LowerTorso",
	"LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand",
	"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
}

local HitParts = {
	Head = { Parts = { "Head", "HumanoidRootPart" } },
	Torso = { Parts = { "UpperTorso", "HumanoidRootPart" } },
	Closest = { Parts = Body, ClosestPart = true },
	Legs = {
		Parts = { "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg", "LeftFoot", "RightFoot" },
		ClosestPart = true,
	},
}
Game.HitParts = HitParts

--// Manipulation
-- A shot that cannot get through from where it would start is aimed at another point of the target that it can get to,
-- or started from somewhere else around your head: beside, above, below, ahead or behind. The bullet's path is traced
-- with its drop, the way the game flies it. A new start must be reachable in a straight line from your head, so a shot
-- never starts inside or behind whatever you are next to. The server is told that origin; how far from you it accepts
-- one is its own rule.
-- Walls is how many solid parts the shot may go through (Wallbang); the second result is how many it did. Terrain is
-- never gone through.
-- Two sets of parameters, made once: a search casts thousands of rays, and handing over a filter costs too. The first
-- ray of each check always skips the same folders, so its filter is only set again when one of them changes. The second
-- set is for the rays that carry on past something.
local FirstParams, PastParams = nil, nil
local Skipped = {} -- the folders FirstParams was last given

-- the folders every check skips. Looked up once for a whole path, not once for every straight piece of it
local function LookUp()
	local Characters = workspace:FindFirstChild("Characters")
	local Zombies = workspace:FindFirstChild("Zombies")
	local Effects = workspace:FindFirstChild("Effects")

	if not FirstParams then
		FirstParams, PastParams = RaycastParams.new(), RaycastParams.new()
		FirstParams.FilterType = Enum.RaycastFilterType.Exclude
		PastParams.FilterType = Enum.RaycastFilterType.Exclude
	end
	if Characters ~= Skipped.Characters or Zombies ~= Skipped.Zombies or Effects ~= Skipped.Effects then
		Skipped.Characters, Skipped.Zombies, Skipped.Effects = Characters, Zombies, Effects
		FirstParams.FilterDescendantsInstances = { Characters, Zombies, Effects }
	end
end

-- LookedUp: LookUp has just been run, for this path
local function Clear(From: Vector3, To: Vector3, Walls: number?, LookedUp: boolean?): (boolean, number)
	local Left = Walls or 0
	local Used = 0

	if not LookedUp then
		LookUp()
	end
	local Characters, Zombies, Effects = Skipped.Characters, Skipped.Zombies, Skipped.Effects

	local Params = FirstParams
	local Ignore = nil

	-- glass, leaves and the other things bullets go through do not count
	for _ = 1, 32 + Left do
		local Hit = workspace:Raycast(From, To - From, Params)

		if not Hit then
			return true, Used
		end
		-- a wall Wallbang has tagged for a shot still flying passes the game's test but is a wall all the same
		local Walled = Game.Walled and Game.Walled[Hit.Instance]
		if Walled or (not Game.Libraries.Raycasting.bulletCastLightFilter(Hit.Instance, true) and not Game.IsWindow(Hit.Instance)) then
			if Used >= Left or Hit.Instance == workspace.Terrain then
				return false, Used
			end
			Used += 1
		end

		Ignore = Ignore or { Characters, Zombies, Effects }
		table.insert(Ignore, Hit.Instance)
		PastParams.FilterDescendantsInstances = Ignore
		Params = PastParams
	end

	return false, Used
end

-- a window stops nothing: your bullet breaks it and carries on (Libraries/Bullets.lua bulletRaycast)
function Game.IsWindow(Part): boolean
	local Entities = Game.Libraries.Entities
	local Entity = Entities and Entities:Search(Part)
	return Entity ~= nil and Entity.Type == "Window"
end

-- whether a bullet fired from Origin gets to Goal (moved on by Lead during the flight), following its curve
local function Arrives(Origin: Vector3, Goal: Vector3, Lead: ((number) -> Vector3)?, Speed: number, Walls: number?): boolean
	local Gravity = Vector3.new(0, Game.Configs.Globals.ProjectileGravity, 0)
	local Direction, Time = Ballistics.Solve(Origin, Goal, Lead, Speed, Gravity)
	if not Direction then
		return false
	end

	-- a few straight pieces follow the curve closely
	local Steps = math.clamp(math.ceil((Goal - Origin).Magnitude / 60), 1, 6)
	local Left = Walls or 0
	LookUp()

	-- the far end first, where cover usually is, then yours: a blocked path is turned down in a ray or two. The answer is
	-- the same in any order
	for Index = 1, Steps do
		local Step = if Index == 1 then Steps elseif Index == 2 then 1 else Index - 1
		local From = if Step == 1 then Origin else Ballistics.Position(Origin, Direction, Speed, Gravity, Time * (Step - 1) / Steps)
		local To = Ballistics.Position(Origin, Direction, Speed, Gravity, Time * Step / Steps)
		local Open, Used = Clear(From, To, Left, true)
		if not Open then
			return false
		end
		Left -= Used
	end

	return true
end

Game.Arrives = Arrives

-- each place a shot may start from, as how far to the right of the line to the target, how far up and how far towards it
local Places = {
	{ 1, 0, 0 }, { -1, 0, 0 }, { 0, 1, 0 },
	{ 0.7, 0.7, 0 }, { -0.7, 0.7, 0 },
	{ 0.7, 0, 0.7 }, { -0.7, 0, 0.7 }, { 0, 0.7, 0.7 },
	{ 0.7, -0.7, 0 }, { -0.7, -0.7, 0 }, { 0, -1, 0 },
	{ 0.7, 0, -0.7 }, { -0.7, 0, -0.7 },
}

local MostParts = 3 -- of one target: every one is a path traced from every place

-- the points of a part a shot can be aimed at besides its middle: near its top, sides and bottom, well inside it
local function Edges(Part: BasePart, From: Vector3): { Vector3 }
	-- a head the hitbox expander made bigger counts only as far as the real one goes
	local Size = Game.HitboxRealSizes and Game.HitboxRealSizes[Part] or Part.Size
	local Middle = Part.Position
	local Flat = (Middle - From) * Vector3.new(1, 0, 1)
	local Right = if Flat.Magnitude > 1e-3 then Flat.Unit:Cross(Vector3.new(0, 1, 0)) else Vector3.new(1, 0, 0)
	local Up = Vector3.new(0, Size.Y * 0.38, 0)
	local Side = Right * (math.min(Size.X, Size.Z) * 0.38)

	return { Middle + Up, Middle + Side, Middle - Side, Middle - Up }
end

Game.Edges = Edges

-- Part, and after it the other parts of Character named in Names, for a shot to fall back on
function Game.PartsOf(Character: Model, Part: BasePart, Names: { string }?): { BasePart }
	local Parts = { Part }

	for _, Name in Names or {} do
		if #Parts >= MostParts then
			break
		end

		local Other = Character:FindFirstChild(Name)
		if Other and Other ~= Part and Other:IsA("BasePart") then
			table.insert(Parts, Other)
		end
	end

	return Parts
end

-- Where a shot at Parts (the wanted one first) should start from, the point it should be aimed at and the part that point
-- is on, then the walls that search was allowed; nil when nothing gets there. Origin is where the shot would start, Head is where your head is, Speed is the
-- gun's muzzle velocity in studs a second and Walls how many solid parts the shot may go through.
function Game.Manipulate(
	Origin: Vector3,
	Head: Vector3,
	Parts: { BasePart },
	Lead: ((number) -> Vector3)?,
	Speed: number,
	Walls: number?,
	Quick: boolean? -- for choosing a target: the middles only from shifted places, which costs a fraction of the rays
): (Vector3?, Vector3?, BasePart?, number?)
	local Wanted = Parts[1]
	local Around = Edges(Wanted, Head)

	-- from where you are every point is worth a try, as nothing has to move: the wanted part's, then the other parts
	local Direct = { { Wanted.Position, Wanted } }
	for _, Point in Around do
		table.insert(Direct, { Point, Wanted })
	end
	for Index = 2, #Parts do
		table.insert(Direct, { Parts[Index].Position, Parts[Index] })
	end

	local Flat = (Wanted.Position - Head) * Vector3.new(1, 0, 1)
	local Forward = if Flat.Magnitude > 1e-3 then Flat.Unit else Vector3.new(0, 0, -1)
	local Right = Forward:Cross(Vector3.new(0, 1, 0))
	local Most = States["Combat/Guns/ManipulationRange"].Value

	local function Search(Through: number, Edged: boolean): (Vector3?, Vector3?, BasePart?)
		for _, Aim in Direct do
			if Arrives(Origin, Aim[1], Lead, Speed, Through) then
				return Origin, Aim[1], Aim[2]
			end
			-- the head itself next: with the muzzle poked into cover, the head may still see past it
			if Arrives(Head, Aim[1], Lead, Speed, Through) then
				return Head, Aim[1], Aim[2]
			end
		end

		-- then from places around your head, nearest first: the closer to you, the likelier the server takes it
		local Open = {} -- the places you reach in a straight line
		local Shut = {} -- ways with something in them: further along is behind it too
		local Distance = 0

		repeat
			Distance = math.min(Distance + 1, Most)

			for Index, Place in Places do
				if Shut[Index] then
					continue
				end

				local Way = Right * Place[1] + Vector3.new(0, Place[2], 0) + Forward * Place[3]
				local From = Head + Way * Distance
				if not Clear(Head, From) then
					Shut[Index] = true
					continue
				end

				for _, Part in Parts do
					local Goal = Part.Position
					if Arrives(From, Goal, Lead, Speed, Through) then
						-- a little further out when that works too, so spread does not clip the corner
						local Further = Head + Way * math.min(Distance + 0.5, Most)
						if Clear(Head, Further) and Arrives(Further, Goal, Lead, Speed, Through) then
							From = Further
						end
						return From, Goal, Part
					end
				end

				table.insert(Open, From)
			end
		until Distance >= Most

		-- last, a shifted start at the edge of the wanted part
		for _, From in if Edged then Open else {} do
			for _, Goal in Around do
				if Arrives(From, Goal, Lead, Speed, Through) then
					return From, Goal, Wanted
				end
			end
		end

		return nil, nil, nil
	end

	local From, Goal, Part = Search(0, not Quick)
	local Through = 0

	-- with Wallbang, a start that leaves few enough walls in the way is a chance too
	if not From and Walls and Walls > 0 then
		From, Goal, Part = Search(Walls, false)
		Through = Walls
	end

	return From, Goal, Part, Through
end

-- Manipulate for a shot being fired. A search is thousands of rays when the cover is good and an automatic gun asks many
-- times a second, so the way last found to a part is tried first: seeing that it still holds is a handful of rays.
local Ways, WayCount = {}, 0 -- wanted part = { At, Through, Shift (from your head, nil: where the shot starts), On, Offset }
local WayFor = 1 -- seconds before the ways nearer to you are looked at again

function Game.ManipulateShot(
	Origin: Vector3,
	Head: Vector3,
	Parts: { BasePart },
	Lead: ((number) -> Vector3)?,
	Speed: number,
	Walls: number?
): (Vector3?, Vector3?, BasePart?)
	local Wanted = Parts[1]
	local Now = os.clock()
	local Way = Ways[Wanted]

	if Way and Now - Way.At < WayFor and table.find(Parts, Way.On) then
		-- one through walls gives way to a plain shot as soon as there is one
		if Way.Through > 0 and Arrives(Origin, Wanted.Position, Lead, Speed, 0) then
			return Origin, Wanted.Position, Wanted
		end

		local From = if Way.Shift then Head + Way.Shift else Origin
		local Goal = Way.On.Position + Way.Offset

		if (not Way.Shift or Clear(Head, From)) and Arrives(From, Goal, Lead, Speed, math.min(Way.Through, Walls or 0)) then
			return From, Goal, Way.On
		end
	end

	local From, Goal, On, Through = Game.Manipulate(Origin, Head, Parts, Lead, Speed, Walls)

	if not From then
		Ways[Wanted] = nil
		return nil, nil, nil
	end

	if WayCount > 50 then
		table.clear(Ways)
		WayCount = 0
	end
	if not Ways[Wanted] then
		WayCount += 1
	end
	Ways[Wanted] = {
		At = Now,
		Through = Through,
		Shift = if From ~= Origin then From - Head else nil,
		On = On,
		Offset = Goal - On.Position,
	}

	return From, Goal, On
end

-- Which of Parts a manipulated shot could reach when they cannot be hit as things are, for choosing a target. A search is
-- many rays and some callers ask every frame, so each answer is kept a moment and only a few searches are made at once.
local Reached, ReachedCount = {}, 0
local ReachFor = 0.25
local Window, Spent, MostSearches = -math.huge, 0, 2 -- searches in each tenth of a second

function Game.Reachable(Parts: { BasePart }, Walls: number?): BasePart?
	if not States["Combat/Guns/Manipulation"].Value then
		return nil
	end

	local Now = os.clock()
	local Key = Parts[1]
	local Kept = Reached[Key]
	if Kept and Now - Kept.At < ReachFor then
		return Kept.Part
	end

	local Current = Game.Classes.Players.get()
	local Character = Current and Current.Character
	local Item = Game.ActiveGun(Character)
	local Head = Character and Character.Instance and Character.Instance:FindFirstChild("Head")

	if not Head or not Item or not Item.FireConfig then
		return nil
	end

	if Now - Window >= 0.1 then
		Window, Spent = Now, 0
	end
	if Spent >= MostSearches then
		-- its turn comes a moment later: the last answer stands until then
		return if Kept and Now - Kept.At < 1 then Kept.Part else nil
	end
	Spent += 1

	local _, _, Part = Game.Manipulate(Head.Position, Head.Position, Parts, nil, Game.MuzzleSpeed(Item), Walls, true)

	if ReachedCount > 100 then
		table.clear(Reached)
		ReachedCount = 0
	end
	if not Reached[Key] then
		ReachedCount += 1
	end
	Reached[Key] = { At = Now, Part = Part }

	return Part
end

-- The target silent aim would pick right now and the part of it to aim at, shared by the hook and the target line.
-- Looking is a pass over every player with the selection checks (a ray each, for Visible Only), so the answer is kept
-- for a few frames for the things that ask every frame. A shot asks with Fresh and always gets a new one.
local Kept, KeptAt = nil, -math.huge
local KeepFor = 0.04
local MixedHead = true -- Hit Part "Mixed": what the last shot rolled

-- Visible Only for silent aim: whether a shot from your head gets there, the way the bullet flies, through the walls
-- Wallbang goes through. A camera in third person sees over things a shot cannot. Without a gun in hand, the camera.
local function Reaches(Player, Character, Aim)
	local Current = Game.Classes.Players.get()
	local Mine = Current and Current.Character
	local Head = Mine and Mine.Instance and Mine.Instance:FindFirstChild("Head")
	local Item = Game.ActiveGun(Mine)

	if not Head or not Item or not Item.FireConfig then
		return Targeting.IsVisible(Player, Character, Aim)
	end

	local Walls = if States["Combat/Guns/Wallbang"].Value then States["Combat/Guns/Wallbang/Max"].Value else 0
	return Arrives(Head.Position, Aim.Position, nil, Game.MuzzleSpeed(Item), Walls)
end

function Game.GetTarget(Fresh)
	local Now = os.clock()
	if not Fresh and Kept and Now - KeptAt < KeepFor then
		return Kept[1], Kept[2]
	end

	local Field = States["Combat/Silent/FOV/Enabled"].Value and States["Combat/Silent/FOV/Radius"].Value or nil
	local Enabled = States["Combat/Selection/Checks"].Value
	local Cheap = table.clone(Enabled)
	Cheap["Visible Only"] = nil
	local Filters = Targeting.BuildFilters(Game.Checks, Cheap)
	if Enabled["Visible Only"] then
		-- last, as it casts rays
		table.insert(Filters, Reaches)
	end
	local Extra = Enabled["Include Zombies"] and GetZombies() or nil

	-- Priority picks how the winner is chosen: Near Crosshair = closest to the mouse, Nearest = closest to you,
	-- Hit Chance (and anything unknown) = a mix of both
	local Priority = States["Combat/Selection/Target"].Value
	local Mode = if Priority == "Near Crosshair" then "Mouse" elseif Priority == "Nearest" then "Player" else "Both"

	local Wanted = States["Combat/Silent/Part"].Value
	if Wanted == "Mixed" then
		-- each shot rolls; what only looks (the target line) follows the last roll
		if Fresh then
			MixedHead = math.random() * 100 < States["Combat/Silent/HeadChance"].Value
		end
		Wanted = if MixedHead then "Head" else "Torso"
	end
	local HitPart = HitParts[Wanted] or HitParts.Head
	Game.AimNames = HitPart.Parts

	local Options = {
		Radius = States["Combat/Selection/Distance"].Value,
		Filters = Filters,
		FOV = Field,
		Extra = Extra,
		Mode = Mode,
		Score = Game.PriorityScore(Priority),
		Parts = HitPart.Parts,
		ClosestPart = HitPart.ClosestPart,
	}
	local Target, Part = nil, nil

	-- Stick To Target: the last one is kept for as long as it passes, before anyone else is looked at
	local Last = Kept and Kept[1]
	if States["Combat/Silent/Sticky"].Value and Last and Last.Parent then
		local Only = table.clone(Options)
		Only.Filters = table.clone(Filters)
		table.insert(Only.Filters, 1, function(_, Character)
			return Character == Last
		end)
		Target, Part = Targeting.GetClosest(Only)
	end

	if not Target then
		Target, Part = Targeting.GetClosest(Options)
	end

	-- With Manipulation on, someone you cannot see may still be shot from another place. When nobody passes as things
	-- are, they are looked at too, all the parts this Hit Part option can use
	if not Target and Enabled["Visible Only"] and States["Combat/Guns/Manipulation"].Value
		and States["Combat/Silent/Enabled"].Value
	then
		local Loose = table.clone(Enabled)
		Loose["Visible Only"] = nil

		Options.Filters = Targeting.BuildFilters(Game.Checks, Loose)
		Options.ClosestPart = false
		table.insert(Options.Filters, function(_, Character, Aim)
			local Walls = if States["Combat/Guns/Wallbang"].Value then States["Combat/Guns/Wallbang/Max"].Value else 0
			return Game.Reachable(Game.PartsOf(Character, Aim, HitPart.Parts), Walls) ~= nil
		end)

		Target, Part = Targeting.GetClosest(Options)
	end

	Kept, KeptAt = { Target, Part }, Now
	return Target, Part
end

return (Game :: any) :: Game
end function __DIST.k()
local Base = __DIST.load('d')
local Game = __DIST.load('j')
local States = Base.Flags

-- What kind of zombie a model is, from its config (picked by the model's name): the tags the game's pointer label shows
-- (config.RareTag and the rest) and the boss rank its journal works out from config.ThreatLevel
-- (Interface/MainMenuClasses/TabClasses/Journal/Records.lua threatName). Read by the zombie ESP, the map and the radar.
local Tags = { "Rare", "Special", "Legacy", "Event" }
local Ranks = { { 9, "Big Boss" }, { 6, "Boss" }, { 4, "Mini-Boss" } }

local ZombieKinds = {}

-- what Show Only offers
ZombieKinds.Options = { "Mini-Boss", "Boss", "Big Boss", "Rare", "Special", "Legacy", "Event" }

local Cache = {}

local function Read(Config, Key)
	local Ok, Value = pcall(function()
		return Config[Key]
	end)
	return if Ok then Value else nil
end

-- { Tags = its tags, Is = a set of its rank and tags, Label = name and tags }, kept per name
function ZombieKinds.Of(Name)
	local Info = Cache[Name]
	if Info then
		return Info
	end

	local Found, Is = {}, {}
	local Ok, Config = pcall(function()
		return Game.Configs.Zombies:Get(Name)
	end)

	if Ok and type(Config) == "table" then
		for _, Tag in Tags do
			if Read(Config, Tag .. "Tag") then
				table.insert(Found, Tag)
				Is[Tag] = true
			end
		end

		local Threat = tonumber(Read(Config, "ThreatLevel"))
		for _, Rank in Ranks do
			if Threat and Threat >= Rank[1] then
				Is[Rank[2] ] = true
				break
			end
		end
	end

	Info = { Tags = Found, Is = Is, Label = if #Found > 0 then string.format("%s [%s]", Name, table.concat(Found, ", ")) else Name }
	Cache[Name] = Info
	return Info
end

-- whether Show Only lets this one through: with nothing picked every zombie is shown
function ZombieKinds.Passes(Info)
	local Flag = States["Visuals/Zombies/Only"]
	local Wanted = Flag and Flag.Value

	if type(Wanted) ~= "table" then
		return true
	end

	local Any = false
	for Kind, On in Wanted do
		if On then
			if Info.Is[Kind] then
				return true
			end
			Any = true
		end
	end

	return not Any
end

return ZombieKinds
end function __DIST.l()
local Base = __DIST.load('d')
local ZombieKinds = __DIST.load('k')

-- Read by Features/Visuals/Zombies.luau. The text settings come from the Players tab's Style section.
-- No health bar: zombies have no Humanoid (they animate through an AnimationController) and the game sends no zombie
-- health to clients.
return function(self)
	local Tab = Base.Window:Tab({
		Name = "Zombies",
		Icon = "smile",
	})

	--@ esp
	do
		local Section = Tab:Section({ Name = "ESP", Icon = "smile", Side = 1 })

		Section:Toggle({
			Name = "Enabled",
			Default = false,
			KeybindName = "Zombie ESP",
			Tooltip = "Draws information over zombies.",
			Needs = "Draws", Flag = "Visuals/Zombies/Enabled",
		})

		local Boxes = Section:Toggle({
			Name = "Boxes",
			Default = false,
			Color = Color3.fromRGB(255, 170, 60),
			Tooltip = "A box fitted to the body from every angle.",
			Needs = "Draws", Flag = "Visuals/Zombies/Boxes",
		})
		Boxes:Settings():Segmented({
			Name = "Box Style",
			Options = { "Full", "Corners" },
			Default = "Full",
			Tooltip = "The whole box or its corners.",
			Flag = "Visuals/Zombies/BoxStyle",
		})
		Boxes:Settings():Toggle({ Name = "Fill", Default = true, Tooltip = "A see-through wash of the box color inside it, deeper towards the feet.", Flag = "Visuals/Zombies/BoxFill" })

		Section:Toggle({
			Name = "Names",
			Default = false,
			Color = Color3.fromRGB(255, 170, 60),
			Tooltip = "The name you learn by inspecting a zombie, \"Infected\" before that.",
			Needs = "Draws", Flag = "Visuals/Zombies/Names",
		})
		Section:Toggle({
			Name = "Skeleton",
			Default = false,
			Color = Color3.fromRGB(255, 170, 60),
			Tooltip = "Lines through the joints.",
			Needs = "Draws", Flag = "Visuals/Zombies/Skeleton",
		})

		Section:Toggle({
			Name = "On Map",
			Default = false,
			Color = Color3.fromRGB(255, 170, 60),
			Tooltip = "A dot on the game's map for every zombie your game has loaded. Rest the pointer on one for its name.",
			Flag = "Visuals/Zombies/Map",
		})

		Section:Divider({ Text = "Info" })
		Section:Toggle({ Name = "Distance", Default = false, Tooltip = "Studs from you.", Needs = "Draws", Flag = "Visuals/Zombies/Distance" })
		Section:Toggle({
			Name = "Type",
			Default = false,
			Tooltip = "What kind of zombie it is, its Rare, Special, Legacy or Event tag, and whether it is buried.",
			Needs = "Draws", Flag = "Visuals/Zombies/Type",
		})
		Section:Toggle({
			Name = "Chase Flag",
			Default = false,
			Tooltip = "CHASING beside a zombie that is attacking, ALERT beside one that is investigating.",
			Needs = "Draws", Flag = "Visuals/Zombies/Chase",
		})
	end

	--@ chams
	do
		local Section = Tab:Section({ Name = "Chams", Icon = "cube", Side = 1 })

		Section:Toggle({
			Name = "Enabled",
			Default = false,
			KeybindName = "Zombie Chams",
			Color = Color3.fromRGB(255, 170, 60),
			Tooltip = "Colors every limb of a zombie.",
			Flag = "Visuals/Zombies/Highlight",
		})
		Section:Toggle({ Name = "Through Walls", Default = true, Tooltip = "Drawn on top of everything. Off: hidden where a wall is in the way.", Flag = "Visuals/Zombies/ChamsWalls" })
	end

	--@ range, for the ESP, chams and alerts
	do
		local Section = Tab:Section({ Name = "Range", Icon = "layout", Side = 1 })

		Section:Dropdown({
			Name = "Show Only",
			Options = ZombieKinds.Options,
			Default = {},
			Multi = true,
			MaxRows = 8,
			Tooltip = "Shows only zombies of the kinds picked here, on the ESP, chams, map and radar. Nothing picked shows every zombie. The boss ranks are the ones the game's journal uses.",
			Flag = "Visuals/Zombies/Only",
		})

		Section:Slider({
			Name = "Max Distance",
			Min = 50,
			Max = 1500,
			Default = 300,
			Suffix = "st",
			Tooltip = "Zombies further away are ignored.",
			Flag = "Visuals/Zombies/MaxDistance",
		})
		Section:Slider({
			Name = "Max Drawn",
			Min = 5,
			Max = 100,
			Default = 30,
			Tooltip = "Only the nearest ones are drawn and highlighted.",
			Flag = "Visuals/Zombies/MaxCount",
		})
	end

	--@ preview and editor
	do
		local Section = Tab:Section({ Name = "Preview", Icon = "user", Side = 2 })

		local function Part(Name)
			return Base.Flags["Visuals/Zombies/" .. Name]
		end
		local function Style(Name)
			return Base.Flags["Visuals/Players/" .. Name]
		end

		-- the preview reads the lines under and beside the box as one list; here each is a toggle of its own
		local Info = setmetatable({ Options = { "Distance", "Held Item" } }, {
			__index = function(_, Key)
				if Key == "Value" then
					return { Distance = Part("Distance").Value == true, ["Held Item"] = Part("Type").Value == true }
				end
				return nil
			end,
		})

		-- one zombie near you is shown, the same one while it is there
		local Shown = nil

		local Preview = Section:EspPreview({
			Flag = "Visuals/Zombies/Layout",
			Subject = function()
				if Shown and Shown.Parent then
					return Shown
				end

				local Folder = workspace:FindFirstChild("Zombies")
				for _, Model in if Folder then Folder:GetChildren() else {} do
					if Model:FindFirstChild("HumanoidRootPart") then
						Shown = Model
						return Model
					end
				end

				return nil
			end,
			Words = { Name = "Infected", Item = "Special Infected", Flags = "CHASING" },
			Parts = {
				Enabled = Part("Enabled"), Box = Part("Boxes"), BoxStyle = Part("BoxStyle"), BoxFill = Part("BoxFill"),
				Name = Part("Names"), Skeleton = Part("Skeleton"), Flags = Part("Chase"), Info = Info,
				Font = Style("Font"), TextSize = Style("TextSize"), Outline = Style("TextOutline"),
			},
		})

		-- quick switches for the same settings as the ESP section
		local Names = { "Box", "Name", "Skeleton", "Distance", "Type", "Chase" }
		local Toggles = { Box = "Boxes", Name = "Names", Skeleton = "Skeleton", Distance = "Distance", Type = "Type", Chase = "Chase" }

		local Elements = Section:Chips({
			Name = "Elements",
			Options = Names,
			Default = {},
			Multi = true,
			NoSave = true,
			Callback = function(Value)
				for _, Name in Names do
					Part(Toggles[Name]):Set(Value[Name] == true)
				end
			end,
		})

		Preview.OnDraw = function()
			local On, Same = {}, true

			for _, Name in Names do
				local Value = Part(Toggles[Name]).Value == true
				if Value then
					table.insert(On, Name)
				end
				Same = Same and (Elements.Value[Name] == true) == Value
			end

			if not Same then
				Elements:Set(On, true)
			end
		end

		Section:Button({
			Name = "Reset Layout",
			Tooltip = "Text can be dragged to any side of the box in the preview. This puts it back.",
			Callback = function()
				Preview:Set(nil)
			end,
		})
	end

	--@ alerts
	do
		local Section = Tab:Section({ Name = "Alerts", Icon = "bomb", Side = 2 })

		local Horde = Section:Toggle({
			Name = "Horde Warning",
			Default = false,
			Tooltip = "Labels groups of zombies and notifies you when one appears.",
			Flag = "Visuals/Zombies/Horde",
		})

		Horde:Settings():Slider({
			Name = "Horde Size",
			Min = 3,
			Max = 30,
			Default = 8,
			Tooltip = "How many zombies close together count as a horde.",
			Flag = "Visuals/Zombies/HordeSize",
		})

		Section:Toggle({
			Name = "Special Zombie Alert",
			Default = false,
			Tooltip = "Notifies you when a Rare, Special, Legacy or Event zombie comes within Max Distance.",
			Flag = "Visuals/Zombies/Special",
		})
	end
end
end function __DIST.m()
local Base = __DIST.load('d')

-- Read by Features/Visuals/Loot.luau. Rarity and category come from the game's item data (RareItem, SpecialItem,
-- LegacyItem and EventItem marks, and the item Type). Containers are left out of the filters: the game only learns
-- what is inside one when it is opened, so they cannot be filtered or hidden when empty. Items have no worth in the
-- game's data, so there is no value option.
return function(self)
	local Tab = Base.Window:Tab({
		Name = "Loot",
		Icon = "search",
	})

	--@ loot esp
	do
		local Section = Tab:Section({ Name = "Loot ESP", Icon = "search", Side = 1, Needs = "Draws" })

		local Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			KeybindName = "Loot ESP",
			Tooltip = "Marks lootable containers and items.",
			Flag = "World/Loot/Enabled",
		})
		Section:Toggle({ Name = "Containers", Default = true, Color = Color3.fromRGB(255, 220, 90), Tooltip = "Furniture you can search.", Flag = "World/Loot/Containers" })
		Section:Toggle({ Name = "Items", Default = true, Color = Color3.fromRGB(120, 200, 255), Tooltip = "Items lying in the world.", Flag = "World/Loot/Items" })
		Section:Toggle({ Name = "Category Colors", Default = true, Tooltip = "Items take a color from their kind, and rare ones their own. Off: every item uses the Items color.", Flag = "World/Loot/CategoryColors" })
		Section:Toggle({ Name = "Show Names", Default = true, Tooltip = "Off: loot shows as a dot only.", Flag = "World/Loot/Names" })
		Section:Slider({
			Name = "Max Distance",
			Min = 25,
			Max = 1000,
			Default = 250,
			Suffix = "st",
			Tooltip = "Loot, corpses and deployables further away are not marked.",
			Flag = "World/Loot/MaxDistance",
		})
		Section:Textbox({
			Name = "Watchlist",
			Placeholder = "Watch for: m4a1, medkit",
			Default = "",
			Tooltip = "Item names or parts of names, split by commas. Matching items get their own color, show whatever the filters say, and head their list.",
			Flag = "World/Loot/Watchlist",
		})
		Section:Colorpicker({ Name = "Watchlist Color", Default = Color3.fromRGB(255, 60, 220), Flag = "World/Loot/WatchColor" })
	end

	--@ item filters, for item marks and the alert
	do
		local Section = Tab:Section({ Name = "Item Filters", Icon = "layout", Side = 2 })

		Section:Chips({
			Name = "Rarity",
			Options = { "Normal", "Rare", "Special", "Legacy", "Event" },
			Default = { "Normal", "Rare", "Special", "Legacy", "Event" },
			Multi = true,
			Flag = "World/Loot/Rarity",
			Tooltip = "The rarity marks the game gives items.",
		})
		Section:Chips({
			Name = "Category",
			Options = { "Weapons", "Ammo", "Attachments", "Medical", "Food", "Clothing", "Other" },
			Default = { "Weapons", "Ammo", "Attachments", "Medical", "Food", "Clothing", "Other" },
			Multi = true,
			Flag = "World/Loot/Category",
			Tooltip = "The kind of item, from its type in the game's item data.",
		})
	end

	--@ alert
	do
		local Section = Tab:Section({ Name = "Item Alert", Icon = "bomb", Side = 2 })

		local Alert = Section:Toggle({
			Name = "Item Alert",
			Default = false,
			Tooltip = "Notifies you once when an item that passes the filters comes in range. Works without the ESP.",
			Flag = "World/Loot/Alert",
		})
		Section:Slider({
			Name = "Alert Range",
			Min = 25,
			Max = 500,
			Default = 100,
			Suffix = "st",
			Tooltip = "How close an item must be to notify you.",
			Flag = "World/Loot/AlertRange",
		})
	end
end
end function __DIST.n()
local Base = __DIST.load('d')

-- Read by Features/Visuals/World.luau (lighting and the field of view) and Features/Misc/Movement.luau (third person).
-- No weather option: the client has no rain, snow or weather code. No foliage option: the map is built from parts and
-- nothing in the client tells bushes apart from loot, ladders and windows.
-- The vehicle ESP (Features/Visuals/Vehicles.luau) takes its text size and outline from the Players tab's Style box, and
-- has no fuel or health: the game only reads those from the server when you inspect a vehicle. Corpses, deployables and
-- events are read by Features/Visuals/Loot.luau.
return function(self)
	local Tab = Base.Window:Tab({
		Name = "World",
		Icon = "globe",
	})

	--@ vehicle esp
	do
		local Section = Tab:Section({ Name = "Vehicle ESP", Icon = "cube", Side = 1 })

		local Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			KeybindName = "Vehicle ESP",
			Tooltip = "Draws information over every vehicle in range, cars and boats.",
			Flag = "Visuals/Vehicles/Enabled",
		})

		local Boxes = Section:Toggle({
			Name = "Boxes",
			Default = false,
			Color = Color3.fromRGB(180, 140, 255),
			Tooltip = "A box that turns with the vehicle.",
			Needs = "Draws", Flag = "Visuals/Vehicles/Boxes",
		})
		Boxes:Settings():Segmented({
			Name = "Box Style",
			Options = { "Full", "Corners" },
			Default = "Full",
			Tooltip = "The whole box or its corners.",
			Flag = "Visuals/Vehicles/BoxStyle",
		})
		Boxes:Settings():Toggle({ Name = "Fill", Default = true, Tooltip = "A see-through wash of the box color inside it, deeper towards the feet.", Flag = "Visuals/Vehicles/BoxFill" })

		Section:Toggle({
			Name = "Names",
			Default = false,
			Color = Color3.fromRGB(180, 140, 255),
			Tooltip = "The vehicle's name, like Humvee or Speed Boat.",
			Needs = "Draws", Flag = "Visuals/Vehicles/Names",
		})
		Section:Toggle({ Name = "Distance", Default = false, Tooltip = "Studs from you, under the box.", Needs = "Draws", Flag = "Visuals/Vehicles/Distance" })
		Section:Toggle({
			Name = "Tracers",
			Default = false,
			Color = Color3.fromRGB(180, 140, 255),
			Tooltip = "A line from the bottom of the screen to each vehicle.",
			Needs = "Draws", Flag = "Visuals/Vehicles/Tracers",
		})
		Section:Toggle({
			Name = "Highlight",
			Default = false,
			Color = Color3.fromRGB(180, 140, 255),
			Tooltip = "Colors the vehicle through walls. Only the nearest 25 are highlighted: the game draws no more at once.",
			Flag = "Visuals/Vehicles/Highlight",
		})
		Section:Toggle({
			Name = "On Map",
			Default = false,
			Color = Color3.fromRGB(180, 140, 255),
			Tooltip = "A square on the game's map for every vehicle. Rest the pointer on one for its name.",
			Flag = "Visuals/Vehicles/Map",
		})
		Section:Slider({
			Name = "Max Distance",
			Min = 100,
			Max = 5000,
			Default = 2000,
			Suffix = " studs",
			Tooltip = "Vehicles farther than this are not drawn.",
			Flag = "Visuals/Vehicles/MaxDistance",
		})
	end

	--@ radar, filled in by Features/Visuals/Radar.luau
	do
		local Section = Tab:Section({ Name = "Radar", Icon = "target", Side = 1 })

		Section:Toggle({ Name = "Enabled", Default = false, KeybindName = "Radar", Tooltip = "A small radar of what is around you, turning with your view. Drag it while the menu is open.", Flag = "Visuals/Radar/Enabled" })
		Section:Toggle({ Name = "Players", Default = true, Color = Color3.fromRGB(255, 70, 70), Tooltip = "Players your game has loaded. Your squad is green.", Flag = "Visuals/Radar/Players" })
		Section:Toggle({ Name = "Zombies", Default = true, Color = Color3.fromRGB(255, 170, 60), Tooltip = "Zombies your game has loaded. Show Only on the Zombies tab applies.", Flag = "Visuals/Radar/Zombies" })
		Section:Toggle({ Name = "Vehicles", Default = true, Color = Color3.fromRGB(180, 140, 255), Tooltip = "Cars and boats.", Flag = "Visuals/Radar/Vehicles" })
		Section:Slider({ Name = "Range", Min = 50, Max = 1500, Default = 300, Suffix = " st", Tooltip = "How far the edge of the radar is from you.", Flag = "Visuals/Radar/Range" })
		Section:Slider({ Name = "Size", Min = 120, Max = 320, Default = 180, Suffix = " px", Flag = "Visuals/Radar/Size" })

		-- made here, on the menu's own thread, like the event card below
		Base.RadarPanel = Base.Window:Panel({ Name = "Radar", Size = 180, X = 14, Y = 60 })
		Base.MapLayer = Base.Window:Layer("Map Markers")
	end

	--@ world objects
	do
		local Section = Tab:Section({ Name = "World Objects", Icon = "cube", Side = 1 })

		Section:Toggle({ Name = "Deployables", Default = false, Color = Color3.fromRGB(255, 140, 90), Tooltip = "Tents, traps, barricades and storage.", Needs = "Draws", Flag = "World/Deployables" })
		Section:Toggle({ Name = "Corpses", Default = false, Color = Color3.fromRGB(200, 120, 255), Tooltip = "Marks bodies, within Max Distance on the Loot tab.", Needs = "Draws", Flag = "World/Corpses" })
		Section:Toggle({ Name = "Reveal Map", Default = false, Tooltip = "Clears the fog on the map and shows every place name. Only does something on servers where the map has fog.", Flag = "World/RevealMap" })
	end

	--@ event finder
	do
		local Section = Tab:Section({ Name = "Events", Icon = "globe", Side = 1 })

		Section:Toggle({ Name = "Event Markers", Default = false, Color = Color3.fromRGB(255, 205, 80), Tooltip = "Each event's name and distance, where it is.", Needs = "Upvalues", Flag = "World/Events/Markers" })
		Section:Toggle({ Name = "Event List", Default = false, Tooltip = "A panel of the events and how far off they are. Drag it while the menu is open.", Needs = "Upvalues", Flag = "World/Events/List" })

		-- made here, on the menu's own thread; Features/Visuals/Loot.luau only fills it in
		Base.EventCard = Base.Window:Card({
			Title = "Events",
			Icon = "globe",
			Rows = 8,
			ValueWidth = 64,
			Top = 0.12,
			Empty = "No events announced",
			Shown = function()
				return Base.Flags["World/Events/List"].Value == true
			end,
		})
	end

	--@ light
	do
		local Section = Tab:Section({ Name = "Lighting", Icon = "globe", Side = 2 })

		local Full = Section:Toggle({
			Name = "Fullbright",
			Default = false,
			Color = Color3.fromRGB(178, 178, 178),
			Tooltip = "Lights everything, night included. The box beside it picks the colour of the light.",
			Flag = "World/Fullbright",
		})
		Section:Slider({ Name = "Strength", Min = 0, Max = 100, Default = 100, Suffix = "%", Tooltip = "How far from the game's own light toward yours. Lower keeps some of the night.", Flag = "World/Fullbright/Strength" })
		Section:Toggle({ Name = "No Shadows", Default = false, Tooltip = "Turns off shadows everywhere.", Flag = "World/NoShadows" })

		local Time = Section:Toggle({ Name = "Custom Time", Default = false, Tooltip = "Lights the world as it would be at this hour.", Needs = "Upvalues", Flag = "World/CustomTime" })
		Section:Slider({
			Name = "Time of Day",
			Min = 0,
			Max = 24,
			Default = 12,
			Decimals = 1,
			Suffix = "h",
			Tooltip = "0 and 24 are midnight, 12 is noon.",
			Needs = "Upvalues", Flag = "World/TimeOfDay",
		})
	end

	--@ sky
	do
		local Section = Tab:Section({ Name = "Sky and Fog", Icon = "globe", Side = 2 })

		Section:Toggle({ Name = "No Fog", Default = false, Tooltip = "Clears the haze and distance fog.", Flag = "World/NoFog" })

		local Fog = Section:Toggle({ Name = "Custom Fog", Default = false, Tooltip = "Sets how thick the air is yourself.", Flag = "World/Fog/Custom", LockedWhen = "World/NoFog", LockedReason = "Turn off No Fog first" })
		Section:Slider({ Name = "Fog Thickness", Min = 0, Max = 100, Default = 30, Suffix = "%", Tooltip = "Higher hides things sooner.", Flag = "World/Fog/Density", LockedWhen = "World/NoFog", LockedReason = "Turn off No Fog first" })
		Section:Slider({ Name = "Haze", Min = 0, Max = 10, Default = 1, Decimals = 1, Tooltip = "Glow along the horizon.", Flag = "World/Fog/Haze", LockedWhen = "World/NoFog", LockedReason = "Turn off No Fog first" })

		Section:Toggle({
			Name = "Sky Tint",
			Default = false,
			Color = Color3.fromRGB(120, 170, 255),
			Tooltip = "Tints the sky and haze.",
			Flag = "World/SkyColor",
			LockedWhen = "World/NoFog",
			LockedReason = "Needs fog: turn off No Fog first",
		})

		Section:Toggle({ Name = "No Clouds", Default = false, Tooltip = "Removes the clouds from the sky.", Flag = "World/NoClouds" })

		local Clouds = Section:Toggle({ Name = "Custom Clouds", Default = false, Color = Color3.fromRGB(255, 255, 255), Tooltip = "Sets the clouds yourself, in the colour beside it.", Flag = "World/Clouds/Custom", LockedWhen = "World/NoClouds", LockedReason = "Turn off No Clouds first" })
		Section:Slider({ Name = "Cloud Cover", Min = 0, Max = 100, Default = 50, Suffix = "%", Tooltip = "How much of the sky they fill.", Flag = "World/Clouds/Cover", LockedWhen = "World/NoClouds", LockedReason = "Turn off No Clouds first" })
		Section:Slider({ Name = "Cloud Thickness", Min = 0, Max = 100, Default = 50, Suffix = "%", Tooltip = "How solid they look.", Flag = "World/Clouds/Density", LockedWhen = "World/NoClouds", LockedReason = "Turn off No Clouds first" })

		Section:Toggle({ Name = "No Sun or Moon", Default = false, Tooltip = "Hides the sun and the moon.", Flag = "World/NoSunMoon" })
	end

	--@ color
	do
		local Section = Tab:Section({ Name = "Color", Icon = "smile", Side = 2 })

		Section:Toggle({ Name = "Color Tint", Default = false, Color = Color3.fromRGB(255, 224, 196), Tooltip = "Washes the whole screen in the colour beside it.", Flag = "World/ColorTint" })
		Section:Slider({ Name = "Exposure", Min = -2, Max = 2, Default = 0, Decimals = 2, Tooltip = "Brightens or darkens what the camera sees. 0 is the game's own.", Flag = "World/Exposure" })
		Section:Slider({ Name = "Brightness", Min = -0.5, Max = 0.5, Default = 0, Decimals = 2, Tooltip = "Added to the game's own brightness.", Flag = "World/Brightness" })
		Section:Slider({ Name = "Contrast", Min = -1, Max = 1, Default = 0, Decimals = 2, Tooltip = "Added to the game's own contrast. Higher makes people stand out.", Flag = "World/Contrast" })
		Section:Slider({
			Name = "Saturation",
			Min = -1,
			Max = 1,
			Default = 0,
			Decimals = 2,
			Tooltip = "Added to the game's own saturation. -1 is grey, 1 is vivid.",
			Flag = "World/Saturation",
		})
	end
end
end function __DIST.o()
local Base = __DIST.load('d')

-- What your camera shows and how you look to yourself: camera options, screen effects taken away, free cam, and your
-- body, costume and weapon colours. Read by Features/Visuals/World.luau, Cosmetics.luau and Features/Misc/Movement.luau.
return function(self)
	local Tab = Base.Window:Tab({
		Name = "View",
		Icon = "cube",
	})

	local Materials = {
		"SmoothPlastic", "Plastic", "Neon", "ForceField", "Glass", "Metal", "DiamondPlate", "Foil", "Ice", "Marble",
		"Granite", "Slate", "Pebble", "Wood", "Concrete", "Brick",
	}

	--@ camera
	do
		local Section = Tab:Section({ Name = "Camera", Icon = "target", Side = 1 })

		local Fov = Section:Toggle({ Name = "Field of View", Default = false, Tooltip = "Replaces the game's FoV setting, aiming still zooms from it.", Flag = "World/FOV/Enabled" })
		Section:Slider({ Name = "FoV", Min = 60, Max = 120, Default = 90, Suffix = "°", Tooltip = "Your field of view when not aiming.", Flag = "World/FOV/Amount" })
	end

	--@ removals
	do
		local Section = Tab:Section({ Name = "Removals", Icon = "layout", Side = 1 })

		Section:Toggle({ Name = "No Camera Shake", Default = false, Tooltip = "Removes the flinch from nearby shots and the jump and landing bob.", Needs = "Upvalues", Flag = "World/NoShake" })

		Section:Toggle({ Name = "No Blur", Default = false, Tooltip = "Removes the damage, menu and radial menu blur.", Flag = "World/NoBlur" })
		Section:Toggle({ Name = "No Bloom", Default = false, Tooltip = "Removes the glow around bright lights.", Flag = "World/NoBloom" })
		Section:Toggle({ Name = "No Sun Rays", Default = false, Tooltip = "Removes the rays from the sun.", Flag = "World/NoSunRays" })
		Section:Toggle({ Name = "No Damage Flash", Default = false, Tooltip = "Removes the washed out colour and blur when you are hit.", Flag = "World/NoDamageFlash" })
		Section:Toggle({ Name = "No Water Blur", Default = false, Tooltip = "Removes the blur and tint when your camera is under water.", Flag = "World/NoWater" })
	
	end


	--@ extras
	do
		local Section = Tab:Section({ Name = "Extras", Icon = "layout", Side = 1 })

		Section:Toggle({ Name = "Aspect Ratio", Default = false, Tooltip = "Stretches the picture.", Flag = "Extras/Aspect/Enabled" })
		Section:Slider({ Name = "Width", Min = 50, Max = 150, Default = 100, Suffix = "%", Flag = "Extras/Aspect/Width" })
		Section:Slider({ Name = "Height", Min = 50, Max = 150, Default = 75, Suffix = "%", Flag = "Extras/Aspect/Height" })
		Section:Toggle({ Name = "Join/Leave Logs", Default = false, Tooltip = "Says when a player joins or leaves.", Flag = "Extras/JoinLeave" })
	end

	--@ body
	do
		local Section = Tab:Section({ Name = "Character", Icon = "smile", Side = 2 })

		local Body = Section:Toggle({
			Name = "Recolor Body",
			Default = false,
			Color = Color3.fromRGB(255, 120, 200),
			Tooltip = "Paints your character one color. A costume takes over from this.",
			Flag = "Cosmetics/Body/Enabled",
		})
		Section:Toggle({
			Name = "Rainbow",
			Default = false,
			Tooltip = "Cycles the color through the rainbow.",
			Flag = "Cosmetics/Body/Rainbow",
		})
		Section:Toggle({
			Name = "Clothes And Hair",
			Default = true,
			Tooltip = "Paints your clothes, gear and hair too, not only the skin.",
			Flag = "Cosmetics/Body/Clothes",
		})
		Section:Dropdown({
			Name = "Material",
			Options = Materials,
			Default = "SmoothPlastic",
			Multi = false,
			MaxRows = 8,
			Tooltip = "Neon glows, ForceField shimmers, Glass is see-through.",
			Flag = "Cosmetics/Body/Material",
		})
		Section:Slider({
			Name = "Transparency",
			Min = 0,
			Max = 0.95,
			Default = 0,
			Decimals = 2,
			Tooltip = "How see-through your body is.",
			Flag = "Cosmetics/Body/Transparency",
		})
	end

	--@ costume
	do
		local Section = Tab:Section({ Name = "Costume", Icon = "smile", Side = 2 })

		local Steve = Section:Toggle({
			Name = "Steve",
			Default = false,
			Tooltip = "Hides your body and puts a Steve model over it. Your hitbox and what other players see do not change.",
			Flag = "Cosmetics/Steve",
		})
		Section:Slider({
			Name = "Size",
			Min = 0.5,
			Max = 2,
			Default = 1,
			Decimals = 2,
			Suffix = "x",
			Tooltip = "The model is fitted to your height first. This is on top of that.",
			Flag = "Cosmetics/Steve/Size",
		})
		Section:Slider({
			Name = "Height",
			Min = -3,
			Max = 3,
			Default = 0,
			Decimals = 1,
			Suffix = " st",
			Tooltip = "Moves the model up or down.",
			Flag = "Cosmetics/Steve/Height",
		})
	end

	--@ gun
	do
		local Section = Tab:Section({ Name = "Weapon", Icon = "target", Side = 2 })

		local Gun = Section:Toggle({
			Name = "Recolor Weapon",
			Default = false,
			Color = Color3.fromRGB(80, 200, 255),
			Tooltip = "Paints the weapon you are holding, guns and melee alike.",
			Flag = "Cosmetics/Gun/Enabled",
		})
		Section:Toggle({
			Name = "Rainbow",
			Default = false,
			Tooltip = "Cycles the color through the rainbow.",
			Flag = "Cosmetics/Gun/Rainbow",
		})
		Section:Toggle({
			Name = "Plain Color",
			Default = true,
			Tooltip = "Takes the weapon's textures off while this is on, so the color is the only thing you see. With it off the color only tints the textures.",
			Flag = "Cosmetics/Gun/Plain",
		})
		Section:Dropdown({
			Name = "Material",
			Options = Materials,
			Default = "Neon",
			Multi = false,
			MaxRows = 8,
			Tooltip = "Neon glows, ForceField shimmers, Glass is see-through.",
			Flag = "Cosmetics/Gun/Material",
		})
		Section:Slider({
			Name = "Transparency",
			Min = 0,
			Max = 0.95,
			Default = 0,
			Decimals = 2,
			Tooltip = "How see-through the weapon is.",
			Flag = "Cosmetics/Gun/Transparency",
		})
	end
end
end function __DIST.p()
local Base = __DIST.load('d')
local Game = __DIST.load('j')

-- What is drawn around your shots: the crosshair and hit marker, bullet tracers, hit messages and hit sounds. Read by
-- Features/Visuals/Crosshair.luau and Features/Combat/Tracers.luau and HitNotify.luau.
return function(self)
	local Tab = Base.Window:Tab({
		Name = "Effects",
		Icon = "bullet",
	})

	local Enabled -- the crosshair's


	--@ kill feed preview
	do
		local Section = Tab:Section({ Name = "Kill Feed Preview", Icon = "target", Side = 1 })

		local Name

		-- picking someone fills the name in
		Section:PlayerList({
			Name = "Players",
			Actions = {},
			Height = 4 * 30 + 4,
			Empty = "No one else is here",
			NoSave = true,
			OnSelect = function(Player)
				if Player then
					Name:Set(Game.ShownName(Player))
				end
			end,
		})

		Name = Section:Textbox({ Name = "Name", Placeholder = "Player", Tooltip = "The other player in the line.", Flag = "Visuals/KillFeed/Name" })
		local Distance = Section:Textbox({ Name = "Distance", Placeholder = "100", Tooltip = "In studs. Left blank or not a number, it is 100.", Flag = "Visuals/KillFeed/Distance" })
		Section:Segmented({ Name = "Line", Options = { "You Killed", "Killed You" }, Default = "You Killed", Tooltip = "Whether you got them or they got you.", Flag = "Visuals/KillFeed/Line" })

		-- Features/Visuals/KillFeed.luau writes the line. The boxes are read as they are, typed in or not yet confirmed.
		Section:Button({
			Name = "Show Kill",
			Callback = function()
				if Game.ShowFakeKill then
					Game.ShowFakeKill(Name.Instance.Text, Distance.Instance.Text)
				end
			end,
		})
	end



	--@ shape
	do
		local Section = Tab:Section({ Name = "Crosshair", Icon = "target", Side = 1, Needs = "Draws" })

		Enabled = Section:Toggle({
			Name = "Enabled",
			Default = false,
			Color = Color3.fromRGB(255, 255, 255),
			KeybindName = "Crosshair",
			Tooltip = "Draws your own crosshair on the screen.",
			Flag = "Visuals/Crosshair/Enabled",
		})

		local Settings = Enabled:Settings()
		Settings:Segmented({
			Name = "Position",
			Options = { "Center", "Mouse" },
			Default = "Center",
			Tooltip = "Screen centre or your mouse.",
			Flag = "Visuals/Crosshair/Position",
		})
		Settings:Toggle({ Name = "Hide Game Crosshair", Default = true, Tooltip = "Hides the game's own crosshair while yours is on.", Needs = "Hooks", Flag = "Visuals/Crosshair/HideGame" })
		Settings:Toggle({ Name = "Outline", Default = true, Tooltip = "A dark border for any background.", Flag = "Visuals/Crosshair/Outline" })
		Settings:Toggle({ Name = "Rainbow", Default = false, Tooltip = "Cycles colors instead of the swatch.", Flag = "Visuals/Crosshair/Rainbow" })

		local Style = Section:Segmented({
			Name = "Style",
			Options = { "Cross", "Star", "Triangle", "Circle" },
			Default = "Cross",
			Tooltip = "The shape of the crosshair.",
			Flag = "Visuals/Crosshair/Style",
		})
		Section:Slider({ Name = "Length", Min = 2, Max = 40, Default = 8, Suffix = "px", Tooltip = "How long each line is.", Flag = "Visuals/Crosshair/Length" })
		Section:Slider({ Name = "Gap", Min = 0, Max = 40, Default = 4, Suffix = "px", Tooltip = "Space between the centre and the lines.", Flag = "Visuals/Crosshair/Gap" })
		Section:Slider({ Name = "Thickness", Min = 1, Max = 6, Default = 2, Suffix = "px", Tooltip = "How thick the lines are.", Flag = "Visuals/Crosshair/Thickness" })
		Section:Toggle({ Name = "Center Dot", Default = true, Tooltip = "A dot in the middle.", Flag = "Visuals/Crosshair/Dot" })
		Section:Toggle({ Name = "T Style", Default = false, Tooltip = "Leaves out the top line.", Flag = "Visuals/Crosshair/TStyle", DependsOn = Style, DependsValue = "Cross" })
	end

	--@ motion
	do
		local Section = Tab:Section({ Name = "Crosshair Motion", Icon = "reset", Side = 1, Needs = "Draws" })

		local Rotation = Section:Dropdown({
			Name = "Rotation",
			Options = { "Off", "Constant", "On Shoot", "Swing" },
			Default = "Off",
			Multi = false,
			Tooltip = "Spins all the time, while you shoot, or swings back and forth.",
			Flag = "Visuals/Crosshair/Rotation",
		})
		Section:Slider({
			Name = "Rotation Speed",
			Min = 10,
			Max = 720,
			Default = 120,
			Suffix = "°/s",
			Tooltip = "How fast it turns.",
			Flag = "Visuals/Crosshair/Speed",
			DependsOn = Rotation,
			DependsValue = { "Constant", "On Shoot", "Swing" },
		})
		Section:Toggle({ Name = "Pulse", Default = false, Tooltip = "The gap breathes in and out.", Flag = "Visuals/Crosshair/Pulse" })

		Section:Divider({ Text = "Dynamic" })
		Section:Toggle({ Name = "Follow Spread", Default = true, Tooltip = "The gap grows with your gun's real spread.", Flag = "Visuals/Crosshair/Spread" })
		Section:Toggle({ Name = "Kick When Firing", Default = true, Tooltip = "Opens up for a moment while you shoot.", Flag = "Visuals/Crosshair/Kick" })
	end

end
end function __DIST.q()--// Skins: the game's weapon skins, put on any gun, and its clothing and gear, worn on your character
-- A skin is a module under ReplicatedStorage.WeaponSkins holding, per pattern, a texture and a tint for two channels.
-- The game paints a gun by the SkinId the server keeps on the item (Libraries/GunBuilder.lua applyFirearmSkin). The
-- same painting is done here to the model in your hands, so any skin shows on your screen. For a skin your account
-- owns the game is also asked to paint the item, which is what everyone else then sees.

local Base = __DIST.load('d')
local Game = __DIST.load('j')

local Window = Base.Window
local Flag = "Skins/Choices"
local TextureName = "Skin Texture" -- the game's name for them, so its own cleanup takes these off too

local Skins = {
	List = {}, -- { Id, Name, Data, Color, Chance, Packs }, by name
	ById = {},
	Packs = {}, -- the names of the shop's packs that have skins, by name
	Weapons = {}, -- { Name, Label, Template }, by label
	ByName = {},
	Bared = {}, -- SpecialMesh -> the texture Plain Color took off it (Features/Visuals/Cosmetics.luau)
}

-- Calls into the game are made on a thread of their own: one that has run the game's code can come back with the game's
-- lower permissions, and those cannot make the menu's objects. None of these calls yield.
local function Aside(Callback)
	local Results
	task.spawn(function()
		Results = table.pack(pcall(Callback))
	end)

	if Results and Results[1] then
		return table.unpack(Results, 2, Results.n)
	end
	return nil
end

--// Your choices, a skin per weapon, kept with your configs
local Listeners = {}
local Choices = { Value = {}, ResetTo = { Value = {} } } -- ResetTo: what a shared config leaves out

function Choices:Set(Value)
	self.Value = if type(Value) == "table" then table.clone(Value) else {}
	for _, Listener in Listeners do
		task.spawn(Listener)
	end
end

Window.Flags[Flag] = Choices
if Window.UnclaimedValues and Window.UnclaimedValues[Flag] ~= nil then
	Choices:Set(Window.UnclaimedValues[Flag])
	Window.UnclaimedValues[Flag] = nil
end

--// Character skins: an item of the game's worn on your own screen over what you really wear, a choice per slot
-- Shirts and trousers that are only a texture are kept on the server, so of those slots only the 3D ones can be shown.
Skins.Slots = { "Hat", "Accessory", "Vest", "Backpack", "Belt", "Top", "Bottom" }

local OutfitFlag = "Skins/Outfit"
local OutfitListeners = {}
local Outfit = { Value = {}, ResetTo = { Value = {} } } -- slot -> item name

function Outfit:Set(Value)
	self.Value = if type(Value) == "table" then table.clone(Value) else {}
	for _, Listener in OutfitListeners do
		task.spawn(Listener)
	end
end

Window.Flags[OutfitFlag] = Outfit
if Window.UnclaimedValues and Window.UnclaimedValues[OutfitFlag] ~= nil then
	Outfit:Set(Window.UnclaimedValues[OutfitFlag])
	Window.UnclaimedValues[OutfitFlag] = nil
end

function Skins.Outfit(): { [string]: string }
	return Outfit.Value
end

function Skins.Wear(Slot: string, Name: string?)
	local New = table.clone(Outfit.Value)
	New[Slot] = Name
	Outfit:Set(New)
end

function Skins.Undress()
	Outfit:Set({})
end

function Skins.OnOutfit(Listener)
	table.insert(OutfitListeners, Listener)
end

-- slot -> { { Name, Model, Label, Template, Clothing } } by label, once the game's data is read. Hides: item name -> what
-- it hides of you besides limbs, which are marked on the models
local Worn = nil

function Skins.Wearables()
	if Worn then
		return Worn
	end

	local Items, ItemData = Aside(function()
		return Game.Libraries.Resources:Find("ReplicatedStorage.Assets.Items"), Game.Configs.ItemData
	end)
	if not (Items and ItemData) then
		return nil
	end

	local Found, Taken, Hides = {}, {}, {}
	for _, Slot in Skins.Slots do
		Found[Slot] = {}
	end

	for Name, Config in ItemData do
		if Config.HidesHair or Config.HidesFaceDecal then
			Hides[Name] = { Hair = Config.HidesHair and true, Face = Config.HidesFaceDecal and true }
		end

		local Slot = Config.EquipSlot
		local List = Slot and Found[Slot]
		if not List or ((Slot == "Top" or Slot == "Bottom") and not Config.Is3DClothing) then
			continue
		end

		local Model = Config.RealName or Config.DisplayName
		local Template = (Model and Items:FindFirstChild(Model)) or Items:FindFirstChild(Name)
		if Template then
			local Label = Config.DisplayName or Name
			if Taken[Label] then
				Label = `{Label} ({Name})`
			end
			Taken[Label] = true
			table.insert(List, { Name = Name, Model = Model, Label = Label, Template = Template, Clothing = Config.Is3DClothing == true })
		end
	end

	for _, List in Found do
		table.sort(List, function(A, B)
			return A.Label < B.Label
		end)
	end

	Found.Hides = Hides
	Worn = Found
	return Worn
end

function Skins.OnChanged(Listener)
	table.insert(Listeners, Listener)
end

function Skins.Get(Weapon: string): string?
	return Choices.Value[Weapon]
end

function Skins.Set(Weapon: string, Id: string?)
	local New = table.clone(Choices.Value)
	New[Weapon] = Id
	Choices:Set(New)
end

function Skins.SetAll(Id: string?)
	local New = {}
	if Id then
		for _, Weapon in Skins.Weapons do
			New[Weapon.Name] = Id
		end
	end
	Choices:Set(New)
end

--// What the game has
-- The shop's packs say which skins they hold (Configs/ShopConfig.lua reads the same folders). A rolled pack gives each
-- skin a weight, and its share of the pack's weights is its chance. A skin in several packs keeps its best chance.
local function ReadPacks()
	local Shop = game:GetService("ReplicatedStorage"):FindFirstChild("ShopConfig")
	if not Shop then
		return
	end

	local Seen = {}
	for _, FolderName in { "Skins", "ItemPacks", "Products", "Passes" } do
		local Folder = Shop:FindFirstChild(FolderName)

		for _, Module in if Folder then Folder:GetDescendants() else {} do
			if not Module:IsA("ModuleScript") or string.sub(Module.Name, 1, 1) == "." then
				continue
			end

			local Config = Aside(function()
				return require(Module)
			end)
			if type(Config) ~= "table" then
				continue
			end

			local Pack = Config.DisplayName or Module.Name
			local function Holds(Id)
				local Skin = Skins.ById[Id]
				if Skin then
					Skin.Packs[Pack] = true
					Seen[Pack] = true
				end
				return Skin
			end

			if type(Config.RollsSkins) == "table" then
				local Total = 0
				for _, Weight in Config.RollsSkins do
					Total += Weight
				end

				for Id, Weight in Config.RollsSkins do
					local Skin = Holds(Id)
					local Chance = Total > 0 and Weight / Total
					if Skin and Chance and (not Skin.Chance or Chance > Skin.Chance) then
						Skin.Chance = Chance
					end
				end
			end

			for _, Id in if type(Config.GivesSkins) == "table" then Config.GivesSkins else {} do
				Holds(Id)
			end
		end
	end

	table.clear(Skins.Packs)
	for Pack in Seen do
		table.insert(Skins.Packs, Pack)
	end
	table.sort(Skins.Packs)
end

-- the game's own names for how likely a thing is (Interface/.../Journal/Records.lua), used for a skin's chance
function Skins.Rarity(Chance: number?): string
	if not Chance then
		return "No Drop Chance"
	elseif Chance >= 0.25 then
		return "Common"
	elseif Chance >= 0.1 then
		return "Uncommon"
	elseif Chance >= 0.03 then
		return "Rare"
	end
	return "Very Rare"
end

-- true once the skins and weapons are read, false while the game is not ready for it
function Skins.Load(): boolean
	if #Skins.List > 0 then
		return true
	end

	local SkinFolder, Items, ItemData = Aside(function()
		local Resources = Game.Libraries.Resources
		return Resources:Find("ReplicatedStorage.WeaponSkins"), Resources:Find("ReplicatedStorage.Assets.Items"), Game.Configs.ItemData
	end)

	if not (SkinFolder and Items and ItemData) then
		return false
	end

	local List = {}
	for _, Module in SkinFolder:GetDescendants() do
		if Module:IsA("ModuleScript") then
			local Data = Aside(function()
				return require(Module)
			end)

			local First = type(Data) == "table" and type(Data.Patterns) == "table" and Data.Patterns["1"]
			if First and First.Channel1 and First.Channel2 then
				local Entry = {
					Id = Module.Name,
					Name = Data.DisplayName or Module.Name,
					Data = Data,
					Color = Color3.new(First.Channel1[2], First.Channel1[3], First.Channel1[4]),
					Packs = {},
				}
				table.insert(List, Entry)
				Skins.ById[Entry.Id] = Entry
			end
		end
	end
	table.sort(List, function(A, B)
		return A.Name < B.Name
	end)

	local Weapons = {}
	local Taken = {} -- two items can share a display name, the list is picked from by it
	for Name, Config in ItemData do
		local Template = Config.CanTakeCosmeticSkins and Items:FindFirstChild(Name)
		if Template then
			local Label = Config.DisplayName or Name
			if Taken[Label] then
				Label = `{Label} ({Name})`
			end
			Taken[Label] = true

			local Weapon = { Name = Name, Label = Label, Template = Template }
			table.insert(Weapons, Weapon)
			Skins.ByName[Name] = Weapon
		end
	end
	table.sort(Weapons, function(A, B)
		return A.Label < B.Label
	end)

	ReadPacks()

	Skins.List, Skins.Weapons = List, Weapons
	return #List > 0
end

--// Painting (as the game does it, without calling its code)
function Skins.Strip(Model: Instance)
	for _, Object in Model:GetDescendants() do
		if Object:IsA("Texture") and Object.Name == TextureName then
			Object:Destroy()
		elseif Object:IsA("SpecialMesh") then
			local Color = Object:GetAttribute("OriginalVertexColor")
			local Texture = Object:GetAttribute("OriginalTextureId")

			if Color then
				Object.VertexColor = Color
			end
			if Texture then
				Object.TextureId = Texture
				Skins.Bared[Object] = nil
			end
		end
	end
end

local function Tint(Channel)
	return Color3.new(Channel[2], Channel[3], Channel[4])
end

local function NewTexture(Part, Image, Color, Layer, Face)
	local Texture = Instance.new("Texture")
	Texture.Name = TextureName
	Texture.Texture = Image
	Texture.Color3 = Color
	Texture.Transparency = Part.Transparency
	Texture.ZIndex = Layer
	if Face then
		Texture.Face = Face
	end
	Texture.Parent = Part
	return Texture
end

-- paints the model and returns what was put on it, to see later whether the game has repainted it
function Skins.Paint(Model: Instance, Data)
	Skins.Strip(Model)

	-- one texture a part is enough to see later whether they were taken off: they all are, or none
	local Record = { Textures = {}, Meshes = {}, Patterned = 0 }

	for _, Part in Model:GetDescendants() do
		local Key = Part:GetAttribute("SkinPattern")
		if Key then
			Record.Patterned += 1
		end
		if Key and not Data.Patterns[Key] then
			Key = Part:GetAttribute("BackupPattern")
		end

		local Pattern = Key and Data.Patterns[Key]
		if not Pattern then
			continue
		end

		local First, Second = Pattern.Channel1, Pattern.Channel2

		if Part:IsA("MeshPart") then
			for _, Face in Enum.NormalId:GetEnumItems() do
				NewTexture(Part, First[1], Tint(First), 1, Face)
				NewTexture(Part, Second[1], Tint(Second), 2, Face)
			end
			table.insert(Record.Textures, Part:FindFirstChild(TextureName))
		else
			local Mesh = Part:FindFirstChildOfClass("SpecialMesh")
			if Mesh then
				if not Mesh:GetAttribute("OriginalVertexColor") then
					Mesh:SetAttribute("OriginalVertexColor", Mesh.VertexColor)
				end
				if not Mesh:GetAttribute("OriginalTextureId") then
					Mesh:SetAttribute("OriginalTextureId", Mesh.TextureId)
				end

				local Color = Tint(First)
				Mesh.VertexColor = Vector3.new(Color.R, Color.G, Color.B)
				Mesh.TextureId = First[1]
				table.insert(Record.Meshes, { Mesh = Mesh, TextureId = Mesh.TextureId })

				local Texture = Part:FindFirstChildOfClass("Texture")
				if Texture then
					Texture.Texture = Second[1]
					Texture.Color3 = Tint(Second)
					Texture.Transparency = Part.Transparency
					table.insert(Record.Textures, Texture)
				else
					table.insert(Record.Textures, NewTexture(Part, Second[1], Tint(Second), 1))
				end
			end
		end
	end

	Record.Count = #Model:GetDescendants()
	return Record
end

-- the game repainted it, or something was attached to it since
local function Stale(Model, Record): boolean
	local Inside = Model:GetDescendants()
	if #Inside ~= Record.Count then
		-- only a part a skin goes on counts: the game also puts its reload sounds in the gun
		local Patterned = 0
		for _, Object in Inside do
			if Object:GetAttribute("SkinPattern") then
				Patterned += 1
			end
		end

		if Patterned ~= Record.Patterned then
			return true
		end
		Record.Count = #Inside
	end
	for _, Texture in Record.Textures do
		if not Texture.Parent then
			return true
		end
	end
	for _, Entry in Record.Meshes do
		if (Skins.Bared[Entry.Mesh] or Entry.Mesh.TextureId) ~= Entry.TextureId then
			return true
		end
	end
	return false
end

--// Your own guns
local Painted = {} -- model -> what was put on it

local function Character()
	return Aside(function()
		local Current = Game.Classes.Players.get()
		return Current and Current.Character
	end)
end

-- the gun in your hands, as the item's name
function Skins.Held(): string?
	local Own = Character()
	local Item = Own and Own.EquippedItem
	return Item and Item.Name
end

-- the skin the server has on what you hold, put back when yours is taken off
local function RealSkin(Own, Name)
	local Item = Own.EquippedItem
	if Item and Item.Name == Name then
		return Skins.ById[Item.SkinId]
	end

	local Equipment = Own.Inventory and Own.Inventory.Equipment
	for _, Slot in { "Primary", "Secondary" } do
		local Gun = Equipment and Equipment[Slot]
		if Gun and Gun.Name == Name then
			return Skins.ById[Gun.SkinId]
		end
	end

	return nil
end

function Skins.Apply()
	if not next(Choices.Value) and not next(Painted) then
		return
	end

	local Own = Character()
	local Model = Own and Own.Instance
	if not Model then
		return
	end

	for _, FolderName in { "Equipped", "Equipment" } do
		local Folder = Model:FindFirstChild(FolderName)

		for _, Gun in if Folder then Folder:GetChildren() else {} do
			local Skin = Skins.ById[Choices.Value[Gun.Name] ]
			local Record = Painted[Gun]

			if Skin then
				if not Record or Record.Id ~= Skin.Id or Stale(Gun, Record) then
					Record = Skins.Paint(Gun, Skin.Data)
					Record.Id = Skin.Id
					Painted[Gun] = Record
				end
			elseif Record then
				Skins.Strip(Gun)
				local Real = RealSkin(Own, Gun.Name)
				if Real then
					Skins.Paint(Gun, Real.Data)
				end
				Painted[Gun] = nil
			end
		end
	end

	for Gun in Painted do
		if not Gun.Parent then
			Painted[Gun] = nil
		end
	end
end

--// The server's side
function Skins.Favorite(Id: string): boolean
	return Aside(function()
		return Game.Libraries.Purchases:IsSkinFavorited(Id)
	end) == true
end

function Skins.Owned(Id: string): boolean
	return Aside(function()
		return Game.Libraries.Purchases:HasSkin(Id)
	end) == true
end

-- asks the game to paint every one of this weapon you carry, as its own Skins page does. Only for a skin you own: the
-- server decides, and everyone sees what it accepts
function Skins.PaintReal(Weapon: string, Id: string): number
	if not Skins.Owned(Id) then
		return 0
	end

	local Own = Character()
	local Inventory = Own and Own.Inventory
	if not Inventory then
		return 0
	end

	local Items = {}
	local function Add(Item)
		if Item and Item.Name == Weapon and Item.SkinId ~= Id then
			table.insert(Items, Item)
		end
	end

	for _, Item in Inventory.Equipment or {} do
		Add(Item)
	end
	for _, Container in Inventory.Containers or {} do
		if Container.IsCarried then
			for _, Item in Container.Occupants do
				Add(Item)
			end
		end
	end

	for _, Item in Items do
		task.spawn(function()
			Inventory:Request("Paint", Item.Id, Id)
		end)
	end
	return #Items
end

--// Keeping them painted
local Running = task.spawn(function()
	local Told = nil

	while true do
		if #Skins.List == 0 then
			if next(Choices.Value) then
				Skins.Load()
			end
		else
			local Ok, Problem = pcall(Skins.Apply)
			if not Ok and Problem ~= Told then
				Told = Problem
				warn("[Stratos] skins:", Problem)
			end
		end
		task.wait(0.1)
	end
end)

Base.OnCleanup(function()
	task.cancel(Running)

	for Gun in Painted do
		pcall(Skins.Strip, Gun)

		local Own = Character()
		local Real = Own and RealSkin(Own, Gun.Name)
		if Real then
			pcall(Skins.Paint, Gun, Real.Data)
		end
	end
	table.clear(Painted)
end)

return Skins
end function __DIST.r()
local Base = __DIST.load('d')
local Skins = __DIST.load('q')

local States = Base.Flags

local RarityColors = {
	["Very Rare"] = Color3.fromRGB(235, 75, 75),
	["Rare"] = Color3.fromRGB(170, 85, 240),
	["Uncommon"] = Color3.fromRGB(75, 140, 255),
	["Common"] = Color3.fromRGB(150, 165, 185),
	["No Drop Chance"] = Color3.fromRGB(230, 185, 60),
}

-- 0.025 -> "2.5%"
local function Percent(Chance)
	local Number = Chance * 100
	return if Number >= 10 then `{math.round(Number)}%` else `{math.round(Number * 10) / 10}%`
end

-- true when A goes before B. Ties, and the plain name sort, go by name
local function ByName(A, B)
	return A.Name < B.Name
end

local function ByChance(A, B, RarestFirst)
	-- skins with no chance go last either way: there is nothing to rank them by
	if (A.Chance == nil) ~= (B.Chance == nil) then
		return A.Chance ~= nil
	end
	if A.Chance ~= B.Chance then
		if RarestFirst then
			return A.Chance < B.Chance
		end
		return A.Chance > B.Chance
	end
	return ByName(A, B)
end

local Sorts = {
	["Rarest First"] = function(A, B)
		return ByChance(A, B, true)
	end,
	["Most Common First"] = function(A, B)
		return ByChance(A, B, false)
	end,
	["Name A to Z"] = ByName,
	["Name Z to A"] = function(A, B)
		return ByName(B, A)
	end,
	["Color"] = function(A, B)
		local HueA, SaturationA = A.Color:ToHSV()
		local HueB, SaturationB = B.Color:ToHSV()
		-- greys have no real hue, they go after the colors
		local GreyA, GreyB = SaturationA < 0.15, SaturationB < 0.15
		if GreyA ~= GreyB then
			return GreyB
		end
		if not GreyA and HueA ~= HueB then
			return HueA < HueB
		end
		return ByName(A, B)
	end,
	["Owned First"] = function(A, B)
		if A.Owned ~= B.Owned then
			return A.Owned
		end
		return ByName(A, B)
	end,
}

-- The skin changer's page. Painting your guns is Skins.luau's work, this only picks.
return function(self)
	local Tab = Base.Window:Tab({
		Name = "Skins",
		Icon = "cube",
		Wide = true,
	})

	-- the weapon and the cards first, so a whole page of them is in view, the rest under
	local Section = Tab:Section({ Name = "Weapon Skins", Icon = "cube" })

	local First = Section:Row()
	local Weapon = First:Dropdown({
		Name = "Weapon",
		Options = {},
		Multi = false,
		MaxRows = 8,
		Tooltip = "The gun the cards below are for.",
		Flag = "Skins/Weapon",
	})
	local Sort = First:Dropdown({
		Name = "Sort By",
		Options = { "Rarest First", "Most Common First", "Name A to Z", "Name Z to A", "Color", "Owned First" },
		Default = "Rarest First",
		Multi = false,
		Flag = "Skins/Sort",
	})
	local Second = Section:Row()
	local Rarity = Second:Dropdown({
		Name = "Rarity",
		Options = { "All", "Very Rare", "Rare", "Uncommon", "Common", "No Drop Chance" },
		Default = "All",
		Multi = false,
		Tooltip = "By the skin's chance in its shop pack. No Drop Chance: not rolled by any pack.",
		Flag = "Skins/Rarity",
	})
	local Pack = Second:Dropdown({
		Name = "Pack",
		Options = { "All Packs" },
		Default = "All Packs",
		Multi = false,
		MaxRows = 8,
		Flag = "Skins/Pack",
	})
	local Third = Section:Row()
	local Show = Third:Dropdown({
		Name = "Show",
		Options = { "Everything", "Owned", "Not Owned", "Favorites" },
		Default = "Everything",
		Multi = false,
		Flag = "Skins/Show",
	})
	local Search = Third:Textbox({ Name = "Search", Placeholder = "Search skins", NoSave = true })

	local Gallery
	local Chosen = nil -- the weapon's item name

	--// Previews
	local Clean = {} -- item name -> a copy of the gun made ready to be looked at

	local function Prepared(Entry)
		local Model = Clean[Entry.Name]
		if Model then
			return Model
		end

		Model = Entry.Template:Clone()

		-- what the game hides when it shows a gun: the handle and the spare magazine its reload moves
		local Animation = Model:FindFirstChild("AmmoAnimation")
		for _, Part in if Animation then Animation:GetDescendants() else {} do
			if Part:IsA("BasePart") then
				Part.Transparency = 1
			end
		end
		if Model.PrimaryPart then
			Model.PrimaryPart.Transparency = 1
		end

		Clean[Entry.Name] = Model
		return Model
	end

	-- the gun side on, filling the card
	local function Frame(Viewport, Model)
		local Box, Size = Model:GetBoundingBox()
		local Side = if Size.X <= Size.Z then Box.RightVector else Box.LookVector
		local Long, Thick = math.max(Size.X, Size.Z), math.min(Size.X, Size.Z)

		local Camera = Instance.new("Camera")
		Camera.FieldOfView = 30
		local Half = math.tan(math.rad(Camera.FieldOfView / 2))
		local Aspect = 1.6 -- the cards are wider than tall
		local Distance = math.max(Long / 2 / (Half * Aspect), Size.Y / 2 / Half) * 1.08 + Thick / 2

		Camera.CFrame = CFrame.lookAt(Box.Position + Side * Distance, Box.Position)
		Camera.Parent = Viewport
		Viewport.CurrentCamera = Camera
	end

	local function Draw(Entry, Skin)
		return function(Viewport)
			local Model = Prepared(Entry):Clone()
			if Skin then
				Skins.Paint(Model, Skin.Data)
			end
			Viewport.Ambient = Color3.fromRGB(200, 200, 200)
			Viewport.LightColor = Color3.fromRGB(255, 255, 255)
			Viewport.LightDirection = Vector3.new(-1, -2, -1)
			Model.Parent = Viewport
			Frame(Viewport, Model)
		end
	end

	--// Cards
	-- every card is a painted 3D model, so a list is only built while the page can be seen (the gun you hold changes
	-- it, menu open or not). One left over is built when the page is next looked at
	local CardsDue, WardrobeDue = false, false

	local function Shown()
		return Base.Window.Visible and Base.Window.CurrentTab == Tab
	end

	local function Cards()
		CardsDue = not Shown()
		if CardsDue then
			return
		end

		local Entry = Chosen and Skins.ByName[Chosen]
		if not Entry then
			Gallery:SetItems({})
			return
		end

		local Filter = string.lower(Search.Value or "")
		local Wanted, Kind, From = Show.Value, Rarity.Value, Pack.Value
		local Found = {}

		for _, Skin in Skins.List do
			local Owned = Skins.Owned(Skin.Id)

			if Filter ~= "" and not string.find(string.lower(Skin.Name), Filter, 1, true) then
				continue
			end
			if Kind ~= "All" and Skins.Rarity(Skin.Chance) ~= Kind then
				continue
			end
			if From ~= "All Packs" and not Skin.Packs[From] then
				continue
			end
			if (Wanted == "Owned" and not Owned) or (Wanted == "Not Owned" and Owned) then
				continue
			end
			if Wanted == "Favorites" and not Skins.Favorite(Skin.Id) then
				continue
			end

			table.insert(Found, { Skin = Skin, Name = Skin.Name, Chance = Skin.Chance, Color = Skin.Color, Owned = Owned })
		end
		table.sort(Found, Sorts[Sort.Value] or Sorts["Rarest First"])

		local Items = {}
		-- Default takes the skin off, it is there whatever is filtered out
		if Filter == "" then
			table.insert(Items, { Key = false, Name = "Default", Draw = Draw(Entry, nil) })
		end

		for _, One in Found do
			local Skin = One.Skin
			table.insert(Items, {
				Key = Skin.Id,
				Name = Skin.Name,
				Color = RarityColors[Skins.Rarity(Skin.Chance)],
				Tag = if One.Owned then "OWNED" else nil,
				Note = Skin.Chance and Percent(Skin.Chance),
				Draw = Draw(Entry, Skin),
			})
		end

		Gallery:SetItems(Items)
		Gallery:SetSelected(Skins.Get(Chosen) or false)
	end

	Gallery = Section:Gallery({
		Name = "Skin Cards",
		Columns = 4,
		CellHeight = 78,
		Height = 246,
		Empty = "Waiting for the game to load its skins",
		Callback = function(Id)
			if not Chosen then
				return
			end

			Skins.Set(Chosen, Id or nil)
			if Id and States["Skins/Real"].Value then
				Skins.PaintReal(Chosen, Id)
			end
		end,
	})

	--@ character skins
	local Character = Tab:Section({ Name = "Character Skins", Icon = "smile" })

	local Top = Character:Row()
	local Slot = Top:Dropdown({
		Name = "Slot",
		Options = table.clone(Skins.Slots),
		Default = "Hat",
		Multi = false,
		MaxRows = 8,
		Tooltip = "Where it is worn. Top and Bottom list the 3D pieces: plain shirts and trousers cannot be shown.",
		Flag = "Skins/Slot",
	})
	local Find = Top:Textbox({ Name = "Search", Placeholder = "Search items", NoSave = true })

	local Outfit
	local Items = nil -- what can be worn, once read

	-- the item seen from the front, filling the card
	local function Wear(Template)
		return function(Viewport)
			local Model = Template:Clone()
			Viewport.Ambient = Color3.fromRGB(200, 200, 200)
			Viewport.LightColor = Color3.fromRGB(255, 255, 255)
			Viewport.LightDirection = Vector3.new(-1, -2, 1)
			Model.Parent = Viewport

			-- the primary parts are only what the rest hangs on, and the game hides them
			for _, Part in Model:GetDescendants() do
				if Part:IsA("BasePart") and Part.Parent:IsA("Model") and Part.Parent.PrimaryPart == Part then
					Part.Transparency = 1
				end
			end

			local Box, Size = Model:GetBoundingBox()
			local Camera = Instance.new("Camera")
			Camera.FieldOfView = 30
			local Half = math.tan(math.rad(Camera.FieldOfView / 2))
			local Distance = math.max(Size.X / 2 / (Half * 1.6), Size.Y / 2 / Half) * 1.15 + Size.Z / 2
			Camera.CFrame = CFrame.lookAt(Box.Position + Vector3.new(0.35, 0.15, -1).Unit * Distance, Box.Position)
			Camera.Parent = Viewport
			Viewport.CurrentCamera = Camera
		end
	end

	local function Wardrobe()
		WardrobeDue = Items ~= nil and not Shown()
		if not Items or WardrobeDue then
			return
		end

		local Wanted = string.lower(Find.Value or "")
		local List = {}
		if Wanted == "" then
			table.insert(List, { Key = false, Name = "Your Own" })
		end
		for _, Item in Items[Slot.Value] or {} do
			if Wanted == "" or string.find(string.lower(Item.Label), Wanted, 1, true) then
				table.insert(List, { Key = Item.Name, Name = Item.Label, Draw = Wear(Item.Template) })
			end
		end

		Outfit:SetItems(List)
		Outfit:SetSelected(Skins.Outfit()[Slot.Value] or false)
	end

	Outfit = Character:Gallery({
		Name = "Outfit Cards",
		Columns = 4,
		CellHeight = 78,
		Height = 246,
		Empty = "Waiting for the game to load its items",
		Callback = function(Name)
			Skins.Wear(Slot.Value, Name or nil)
		end,
	})
	Character:Button({
		Name = "Take Everything Off",
		Tooltip = "Back to what you really wear. Character skins only change what you see.",
		Callback = function()
			Skins.Undress()
		end,
	})

	Slot:OnChanged(Wardrobe)
	Find:OnChanged(Wardrobe)
	Skins.OnOutfit(function()
		Outfit:SetSelected(Skins.Outfit()[Slot.Value] or false)
	end)

	local Loader = task.spawn(function()
		repeat
			Items = Skins.Wearables()
			if not Items then
				task.wait(1)
			end
		until Items
		Wardrobe()
	end)

	--@ options
	local Options = Tab:Section({ Name = "Options", Icon = "gear" })

	Options:Toggle({
		Name = "Follow Held Weapon",
		Default = true,
		Tooltip = "Picks the gun you are holding in the list above.",
		Flag = "Skins/Follow",
	})
	Options:Toggle({
		Name = "Real Skin When Owned",
		Default = true,
		Tooltip = "For skins marked OWNED the game is asked to paint your gun, so everyone sees it. Any other skin shows on your screen only.",
		Flag = "Skins/Real",
	})
	Options:Button({
		Name = "Use This Skin On Every Gun",
		Callback = function()
			local Id = Chosen and Skins.Get(Chosen)
			if not Id then
				Base.Notify({ Text = "Pick a skin first.", Icon = "cube" })
				return
			end
			Skins.SetAll(Id)
		end,
	})
	Options:Button({
		Name = "Clear All Skins",
		Confirm = true,
		Callback = function()
			Skins.SetAll(nil)
		end,
	})

	--// Keeping the page in step
	local NameOf = {} -- label in the list -> item name

	local function Pick(Name)
		if Name == Chosen or not Skins.ByName[Name] then
			return
		end

		Chosen = Name
		Cards()
	end

	Weapon:OnChanged(function(Label)
		if NameOf[Label] then
			Pick(NameOf[Label])
		end
	end)
	for _, Control in { Search, Sort, Rarity, Pack, Show } do
		Control:OnChanged(Cards)
	end
	Skins.OnChanged(function()
		if Chosen then
			Gallery:SetSelected(Skins.Get(Chosen) or false)
		end
	end)

	local Follower = task.spawn(function()
		while not Skins.Load() do
			task.wait(1)
		end

		local Labels = {}
		for _, Entry in Skins.Weapons do
			table.insert(Labels, Entry.Label)
			NameOf[Entry.Label] = Entry.Name
		end
		Weapon:SetOptions(Labels)

		local Packs = table.clone(Skins.Packs)
		table.insert(Packs, 1, "All Packs")
		Pack:SetOptions(Packs)

		local Held = nil
		local First = NameOf[Weapon.Value] or (Skins.Weapons[1] and Skins.Weapons[1].Name)
		if First then
			Pick(First)
			Weapon:Set(Skins.ByName[First].Label)
		end

		while true do
			-- only when what you hold changes, so another gun can be picked from the list while you hold one
			local Now = Skins.Held()
			if States["Skins/Follow"].Value and Now ~= Held and Skins.ByName[Now] then
				Weapon:Set(Skins.ByName[Now].Label)
				Pick(Now)
			end
			Held = Now
			task.wait(0.25)
		end
	end)

	local Builder = task.spawn(function()
		while true do
			task.wait(0.1)

			if (CardsDue or WardrobeDue) and Shown() then
				if CardsDue then
					Cards()
				end
				if WardrobeDue then
					Wardrobe()
				end
			end
		end
	end)

	Base.OnCleanup(function()
		task.cancel(Follower)
		task.cancel(Loader)
		task.cancel(Builder)
	end)
end
end function __DIST.s()
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Base = __DIST.load('d')
local Game = __DIST.load('j')
local Targeting = __DIST.load('g')
local Motion = __DIST.load('h')
local Ballistics = __DIST.load('i')
local States = Base.Flags

return function()
	if typeof(mousemoverel) ~= "function" then
		Base.Notify("Aimbot needs mousemoverel, which your executor does not have.", "info")
		return
	end

	local Step = "Stratos Aim"
	local Locked = nil
	local Focused = true
	local Rest = Vector2.zero -- sub-pixel movement carried to the next frame
	local Warned = false

	local Circle = nil
	if typeof(Drawing) == "table" then
		Circle = Drawing.new("Circle")
		Circle.Thickness = 1
		Circle.NumSides = 64
		Circle.Filled = false
		Circle.Color = Color3.fromRGB(255, 255, 255)
		Circle.Visible = false
	end

	local function Pick()
		local Filters = { Targeting.Allowed }
		if States["Aim/Squad"].Value then
			table.insert(Filters, Game.Checks["Team Check"])
		end
		if States["Aim/Visible"].Value then
			table.insert(Filters, Game.Checks["Visible Only"])
		end

		local Options = {
			Radius = States["Aim/Distance"].Value,
			FOV = States["Aim/FOV"].Value,
			Filters = Filters,
			Mode = "Mouse",
			Parts = if States["Aim/Head"].Value then { "Head" } else { "UpperTorso", "Torso" },
		}

		-- stay on the current target while it still passes every check
		if Locked then
			local Only = table.clone(Options)
			Only.Filters = table.clone(Filters)
			table.insert(Only.Filters, 1, function(_, Character)
				return Character == Locked
			end)

			local Character, Part = Targeting.GetClosest(Only)
			if Character then
				return Character, Part
			end
		end

		return Targeting.GetClosest(Options)
	end

	local function AimPoint(Character, Part)
		local Root = Character:FindFirstChild("HumanoidRootPart")
		if not Root or Game.Missing or not States["Aim/Prediction"].Value then
			return Part.Position
		end

		Motion.Record(Character, Root.Position)

		local Current = Game.Classes.Players.get()
		local Gun = Game.ActiveGun(Current and Current.Character)
		if not Gun or not Gun.FireConfig then
			return Part.Position
		end

		local Velocity = Motion.GetVelocity(Character)
		local Flat = Vector3.new(Velocity.X, 0, Velocity.Z)
		local _, _, Point = Ballistics.Solve(
			workspace.CurrentCamera.CFrame.Position,
			Part.Position,
			function(Time)
				return Flat * Time
			end,
			Game.MuzzleSpeed(Gun),
			Vector3.new(0, Game.Configs.Globals.ProjectileGravity, 0)
		)

		return Point or Part.Position
	end

	local function Update(Delta)
		local Camera = workspace.CurrentCamera
		local Mouse = UserInputService:GetMouseLocation()
		local Enabled = States["Aim/Enabled"].Value

		if Circle then
			Circle.Visible = Enabled and States["Aim/ShowFOV"].Value
			Circle.Position = Mouse
			Circle.Radius = States["Aim/FOV"].Value
		end

		if not Enabled or not Camera or not Focused or UserInputService:GetFocusedTextBox()
			or not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
		then
			Locked, Rest = nil, Vector2.zero
			return
		end

		local Character, Part = Pick()
		Locked = Character
		if not Character or not Part then
			Rest = Vector2.zero
			return
		end

		local Screen, OnScreen = Camera:WorldToViewportPoint(AimPoint(Character, Part))
		if not OnScreen then
			return
		end

		local Alpha = 1 - math.exp(-States["Aim/Speed"].Value * Delta)
		local Move = (Vector2.new(Screen.X, Screen.Y) - Mouse) * Alpha + Rest
		if Move.X ~= Move.X or Move.Y ~= Move.Y then
			return
		end

		local X, Y = math.round(Move.X), math.round(Move.Y)
		Rest = Move - Vector2.new(X, Y)
		if X ~= 0 or Y ~= 0 then
			mousemoverel(X, Y)
		end
	end

	RunService:BindToRenderStep(Step, Enum.RenderPriority.Camera.Value + 1, function(Delta)
		local Ok, Error = pcall(Update, Delta)
		if not Ok and not Warned then
			Warned = true
			warn(`[Stratos] aimbot: {Error}`)
		end
	end)

	local Gained = UserInputService.WindowFocused:Connect(function()
		Focused = true
	end)
	local Lost = UserInputService.WindowFocusReleased:Connect(function()
		Focused = false
	end)

	Base.OnCleanup(function()
		RunService:UnbindFromRenderStep(Step)
		Gained:Disconnect()
		Lost:Disconnect()
		if Circle then
			Circle:Remove()
		end
	end)
end
end function __DIST.t()--@ tracks threads, connections and drawings so they are all released on cleanup

local Tracker = { Threads = {}, Drawings = {}, Connections = {} }

local Base = __DIST.load('d')

function Tracker.NewThread(Callback, ...)
	local Thread = task.spawn(Callback, ...)
	table.insert(Tracker.Threads, Thread)
	return Thread
end

function Tracker.Drawing(Type: string, Properties: {})
	local Object = Drawing.new(Type)
	for Property, Value in Properties do
		Object[Property] = Value
	end

	table.insert(Tracker.Drawings, Object)
	return Object
end

function Tracker.Connection(Connection)
	table.insert(Tracker.Connections, Connection)
	return Connection
end

function Tracker.Cleanup()
	for _, Thread in Tracker.Threads do
		if coroutine.status(Thread) ~= "dead" then
			-- a thread that cannot be stopped is an error, and everything after it has to be released all the same
			pcall(task.cancel, Thread)
		end
	end

	for _, Connection in Tracker.Connections do
		pcall(Connection.Disconnect, Connection)
	end

	for _, Draw in Tracker.Drawings do
		pcall(function()
			Draw:Remove()
		end)
	end

	table.clear(Tracker.Threads)
	table.clear(Tracker.Drawings)
	table.clear(Tracker.Connections)
end

Base.OnCleanup(function()
	Tracker.Cleanup()
end)

return Tracker
end function __DIST.u()--[[
	The executor's immediate drawing (DrawingImmediate), or for an executor without it the same calls done with drawing
	objects (Drawing.new). Nil when the executor can draw neither way.

	The stand-in keeps its objects between frames: each call of a frame takes the next one of its kind, only what differs
	from last time is written, and the ones left over are hidden. Paint callbacks run by layer, a higher one drawn over
	a lower one, after everything else the frame's RenderStepped had to say.
]]


local Support = __DIST.load('b')

if Support.Immediate then
	return DrawingImmediate
end

if not Support.Drawing then
	return nil
end

local RunService = game:GetService("RunService")
local Base = __DIST.load('d')

local Immediate = { Fonts = Drawing.Fonts }

local Layers = {} -- layer -> { Work = { paint callbacks }, Pools = { kind -> drawing objects }, Used = { kind -> count } }
local Order = {} -- the layers, lowest first
local Current, Sequence = nil, 0

local function LayerOf(Number)
	local Layer = Layers[Number]
	if not Layer then
		Layer = { Number = Number, Work = {}, Pools = {}, Used = {} }
		Layers[Number] = Layer
		table.insert(Order, Layer)
		table.sort(Order, function(A, B)
			return A.Number < B.Number
		end)
	end
	return Layer
end

local function Put(Entry, Key, Value)
	if Entry.Last[Key] ~= Value then
		Entry.Last[Key] = Value
		Entry.Object[Key] = Value
	end
end

-- the next object of a kind in the layer being painted, drawn over everything painted before it
local function Take(Kind)
	local Pool = Current.Pools[Kind]
	if not Pool then
		Pool = {}
		Current.Pools[Kind] = Pool
	end

	local Index = (Current.Used[Kind] or 0) + 1
	Current.Used[Kind] = Index

	local Entry = Pool[Index]
	if not Entry then
		Entry = { Object = Drawing.new(Kind), Last = {} }
		Pool[Index] = Entry
	end

	Sequence += 1
	Put(Entry, "ZIndex", Current.Number * 100000 + Sequence)
	return Entry
end

local function Finish(Entry, Color, Opacity)
	Put(Entry, "Color", Color)
	Put(Entry, "Transparency", Opacity)
	Put(Entry, "Visible", true)
end

function Immediate.Line(From, To, Color, Opacity, Thickness)
	local Entry = Take("Line")
	Put(Entry, "From", From)
	Put(Entry, "To", To)
	Put(Entry, "Thickness", Thickness)
	Finish(Entry, Color, Opacity)
end

local function Circle(Center, Radius, Color, Opacity, Sides, Thickness, Filled)
	local Entry = Take("Circle")
	Put(Entry, "Position", Center)
	Put(Entry, "Radius", Radius)
	Put(Entry, "NumSides", Sides)
	Put(Entry, "Filled", Filled)
	Put(Entry, "Thickness", Thickness)
	Finish(Entry, Color, Opacity)
end

function Immediate.Circle(Center, Radius, Color, Opacity, Sides, Thickness)
	Circle(Center, Radius, Color, Opacity, Sides, Thickness, false)
end

function Immediate.FilledCircle(Center, Radius, Color, Opacity, Sides)
	Circle(Center, Radius, Color, Opacity, Sides, 1, true)
end

local function Triangle(A, B, C, Color, Opacity, Thickness, Filled)
	local Entry = Take("Triangle")
	Put(Entry, "PointA", A)
	Put(Entry, "PointB", B)
	Put(Entry, "PointC", C)
	Put(Entry, "Filled", Filled)
	Put(Entry, "Thickness", Thickness)
	Finish(Entry, Color, Opacity)
end

function Immediate.Triangle(A, B, C, Color, Opacity, Thickness)
	Triangle(A, B, C, Color, Opacity, Thickness, false)
end

function Immediate.FilledTriangle(A, B, C, Color, Opacity)
	Triangle(A, B, C, Color, Opacity, 1, true)
end

local function Square(Position, Size, Color, Opacity, Thickness, Filled)
	local Entry = Take("Square")
	Put(Entry, "Position", Position)
	Put(Entry, "Size", Size)
	Put(Entry, "Filled", Filled)
	Put(Entry, "Thickness", Thickness)
	Finish(Entry, Color, Opacity)
end

-- drawing objects have no rounded corners, nothing here asks for them
function Immediate.Rectangle(Position, Size, Color, Opacity, _, Thickness)
	Square(Position, Size, Color, Opacity, Thickness, false)
end

function Immediate.FilledRectangle(Position, Size, Color, Opacity)
	Square(Position, Size, Color, Opacity, 1, true)
end

local function Text(Position, Font, Size, Color, Opacity, String, Center, Outline, OutlineColor)
	local Entry = Take("Text")
	Put(Entry, "Position", Position)
	Put(Entry, "Font", Font)
	Put(Entry, "Size", Size)
	Put(Entry, "Text", String)
	Put(Entry, "Center", Center == true)
	Put(Entry, "Outline", Outline)
	if Outline then
		Put(Entry, "OutlineColor", OutlineColor)
	end
	Finish(Entry, Color, Opacity)
end

function Immediate.Text(Position, Font, Size, Color, Opacity, String, Center)
	Text(Position, Font, Size, Color, Opacity, String, Center, false)
end

-- a drawing object's outline fades with its text, there is no opacity of its own for it
function Immediate.OutlinedText(Position, Font, Size, Color, Opacity, OutlineColor, _, String, Center)
	Text(Position, Font, Size, Color, Opacity, String, Center, true, OutlineColor)
end

function Immediate.GetPaint(Number)
	local Layer = LayerOf(Number)

	return {
		Connect = function(_, Work)
			table.insert(Layer.Work, Work)

			return {
				Disconnect = function()
					local At = table.find(Layer.Work, Work)
					if At then
						table.remove(Layer.Work, At)
					end
				end,
			}
		end,
	}
end

local function Paint()
	for _, Layer in Order do
		Current, Sequence = Layer, 0
		table.clear(Layer.Used)

		for _, Work in Layer.Work do
			local Ok, Problem = pcall(Work)
			if not Ok then
				warn("[Stratos] drawing:", Problem)
			end
		end

		for Kind, Pool in Layer.Pools do
			for Index = (Layer.Used[Kind] or 0) + 1, #Pool do
				Put(Pool[Index], "Visible", false)
			end
		end
	end

	Current = nil
end

-- painted once everything has said what it wants drawn this frame: deferred from RenderStepped, which is still before
-- the frame is drawn
local Unloaded = false
local Connection = RunService.RenderStepped:Connect(function()
	task.defer(function()
		if not Unloaded then
			Paint()
		end
	end)
end)

Base.OnCleanup(function()
	Unloaded = true
	Connection:Disconnect()

	for _, Layer in Order do
		for _, Pool in Layer.Pools do
			for _, Entry in Pool do
				pcall(function()
					Entry.Object:Remove()
				end)
			end
			table.clear(Pool)
		end
	end
end)

return Immediate
end function __DIST.v()--[[
	The ESP drawn with interface objects instead of drawing calls, for the ScreenGui ESP option. It takes the same calls
	as the kit in Core/Esp and follows the CS:GO cheats' own ESP (Neverlose, gamesense): sharp one pixel boxes between two
	black edges, a thin health bar in the color of the health, a small outlined name, and tiny capitals for the weapon,
	distance and flags. Because it keeps the objects of each body from frame to frame, it can add what
	drawing cannot: glows (UIShadow), gradients, a light that runs round each box, a health bar that drains, the damage
	rising off someone you hit, a white flash, a fade in.

	It costs more frame rate than drawing: every body is a few dozen objects. What keeps that down is that a property is
	only written when it changes, the objects are reused, and a body that is not on screen is one hidden frame.

	A feature says whose drawing follows with Body(Key). Anything drawn before it does that, or after Body(), belongs to
	nobody in particular and is matched up by the order it is drawn in.
]]


local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")

local Base = __DIST.load('d')

local White, Black = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
local Red = Color3.fromRGB(255, 40, 40)
local Yellow = Color3.fromRGB(255, 220, 40)
local Green = Color3.fromRGB(60, 255, 60)

-- the font setting's faces: names in the plain one, the small capitals in the bold one
local FontNames = { Plex = "Arial", UI = "SourceSans", System = "Arial", Mono = "RobotoMono" }
local BoldNames = { Plex = "ArialBold", UI = "SourceSansBold", System = "ArialBold", Mono = "RobotoMono" }

local Intro = 0.2 -- seconds someone new takes to fade in
local ForgetIntro = 1.5 -- gone for less than this, they come back without fading in again
local Destroy = 15 -- seconds unseen after which a body's objects are destroyed
local SweepSpeed = 70 -- degrees a second of the light that runs round a box
local DamageTime = 0.8 -- seconds the damage number rises for

local HasShadow = pcall(function()
	Instance.new("UIShadow"):Destroy()
end)

local function HealthColor(Fraction)
	return if Fraction > 0.5 then Yellow:Lerp(Green, Fraction * 2 - 1) else Red:Lerp(Yellow, Fraction * 2)
end

--// Objects. What was last written is kept beside each one, so that only a change reaches the engine
local function Make(Class, Parent, Properties)
	local Object = Instance.new(Class)

	if Object:IsA("GuiObject") then
		Object.BorderSizePixel = 0
	end
	if Properties then
		for Key, Value in Properties do
			Object[Key] = Value
		end
	end
	Object.Parent = Parent

	return { Object = Object, Last = {} }
end

local function Put(Node, Key, Value)
	if Node.Last[Key] ~= Value then
		Node.Last[Key] = Value
		Node.Object[Key] = Value
	end
end

local function Place(Node, X, Y)
	if Node.X ~= X or Node.Y ~= Y then
		Node.X, Node.Y = X, Y
		Node.Object.Position = UDim2.fromOffset(X, Y)
	end
end

local function Size(Node, Width, Height)
	if Node.Width ~= Width or Node.Height ~= Height then
		Node.Width, Node.Height = Width, Height
		Node.Object.Size = UDim2.fromOffset(Width, Height)
	end
end

-- a see-through amount in steps of a fiftieth, so that a slow fade is not written every frame
local function Clear(Opacity)
	return math.floor((1 - math.clamp(Opacity, 0, 1)) * 50 + 0.5) / 50
end

local function Frame(Parent, ZIndex, Properties)
	local Node = Make("Frame", Parent, Properties)
	Node.Object.ZIndex = ZIndex
	return Node
end

local function Round(Node)
	Make("UICorner", Node.Object, { CornerRadius = UDim.new(0.5, 0) })
end

-- mitred, so that a line round a box keeps sharp corners
local function Stroke(Node, Color, Thickness)
	return Make("UIStroke", Node.Object, { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Color, Thickness = Thickness })
end

local function Gradient(Node, Rotation, Transparency)
	local Properties = { Rotation = Rotation }
	if Transparency then
		Properties.Transparency = Transparency
	end
	return Make("UIGradient", Node.Object, Properties)
end

-- a gradient built from one color is rebuilt only when that color changes
local function Tint(Node, Color, Build)
	if Node.Tint ~= Color then
		Node.Tint = Color
		Node.Object.Color = Build(Color)
	end
end

local function Solid(...)
	local Keys = {}
	local Colors = { ... }
	for Index, Color in Colors do
		table.insert(Keys, ColorSequenceKeypoint.new((Index - 1) / (#Colors - 1), Color))
	end
	return ColorSequence.new(Keys)
end

local function Sheen(Color)
	return Solid(Color, Color:Lerp(White, 0.4), Color, Color:Lerp(Black, 0.15), Color)
end

-- darker towards the foot of the health bar
local function Shaded(Color)
	return Solid(Color:Lerp(Black, 0.4), Color)
end

local function Shadow(Node, Blur, Spread, Inset, Behind)
	if not HasShadow then
		return nil
	end

	return Make("UIShadow", Node.Object, {
		BlurRadius = UDim.new(0, Blur),
		Spread = UDim2.fromOffset(Spread, Spread),
		Inset = Inset == true,
		ShowBehindParent = Behind == true,
	})
end

local function Glow(Node, Color, Opacity, On)
	if Node then
		Put(Node, "Enabled", On)
		if On then
			Put(Node, "Color", Color)
			Put(Node, "Transparency", Clear(Opacity))
		end
	end
end

local function Fade(Keys)
	local Points = {}
	for _, Key in Keys do
		table.insert(Points, NumberSequenceKeypoint.new(Key[1], Key[2]))
	end
	return NumberSequence.new(Points)
end

local Centered = Vector2.new(0.5, 0.5)

return function(Layer, OnCleanup)
	local Screen = Make("ScreenGui", nil, {
		Name = "StratosEsp",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ScreenInsets = Enum.ScreenInsets.None,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 10 + Layer, -- under the menu
	}).Object

	local Placed = typeof(gethui) == "function" and pcall(function()
		Screen.Parent = gethui()
	end)
	if not Placed then
		Screen.Parent = game:GetService("CoreGui")
	end

	local Gui = {}
	local Bodies = {}
	local Loose, Current
	local Number, Sequence, Dirty = 0, 0, false
	local Now, Delta = os.clock(), 0
	local Style = { Font = "Plex", TextSize = 15, Outline = true, Glow = true, Animate = true }
	local Widths, Measured = {}, 0

	local function NewBody()
		local Root = Frame(Screen, 1, { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) })
		return { Root = Root, Pools = {}, Used = {}, Seen = 0, Shown = -math.huge, Born = Now, Phase = math.random(), Ease = 1, Flash = 0 }
	end

	-- what follows is this body's
	local function Use(Key)
		local Body
		if Key == nil then
			Loose = Loose or NewBody()
			Body = Loose
		else
			Body = Bodies[Key]
			if not Body then
				Body = NewBody()
				Bodies[Key] = Body
			end
		end
		Current = Body

		if Body.Seen == Number then
			return
		end

		if Now - Body.Shown > ForgetIntro then
			Body.Born = Now
			Body.Health = nil
			Body.FlashAt = nil
		end
		Body.Seen, Body.Shown = Number, Now
		table.clear(Body.Used)

		-- nearer bodies are drawn later, and lie over the farther ones. What is nobody's lies over all of them
		Sequence += 1
		Put(Body.Root, "ZIndex", if Body == Loose then 100000 else Sequence)

		-- how far someone new has faded in
		Body.Ease = if Style.Animate and Body ~= Loose then math.clamp((Now - Body.Born) / Intro, 0, 1) else 1
		Body.Flash = if Style.Animate and Body.FlashAt then math.clamp(1 - (Now - Body.FlashAt) / 0.35, 0, 1) else 0
		Body.Accent = nil
	end

	-- the next object of a kind for the current body, made the first time
	local function Take(Kind, Build)
		local Pool = Current.Pools[Kind]
		if not Pool then
			Pool = {}
			Current.Pools[Kind] = Pool
		end

		local Index = (Current.Used[Kind] or 0) + 1
		Current.Used[Kind] = Index

		local Element = Pool[Index]
		if not Element then
			Element = Build(Current.Root.Object)
			Pool[Index] = Element
		end
		Put(Element.Root, "Visible", true)

		return Element
	end

	--// Frames
	-- a new frame, with the text and effect settings for it
	function Gui.Begin(Given)
		if Given then
			Style.Font, Style.TextSize = Given.Font, Given.TextSize
			Style.Outline, Style.Glow, Style.Animate = Given.Outline, Given.Glow, Given.Animate
		end

		local Time = os.clock()
		Delta = math.min(Time - Now, 0.1)
		Now = Time
		Number += 1
		Sequence, Dirty = 0, true
		Use(nil)
	end

	-- a frame with nothing in it yet
	function Gui.Clear()
		Gui.Begin(nil)
	end

	function Gui.Body(Key)
		Use(Key)
	end

	-- after everything has drawn: what was not used this frame is hidden
	local function Flush()
		if not Dirty then
			return
		end
		Dirty = false

		local function Trim(Body)
			for Kind, Pool in Body.Pools do
				for Index = (Body.Used[Kind] or 0) + 1, #Pool do
					Put(Pool[Index].Root, "Visible", false)
				end
			end
		end

		if Loose then
			Trim(Loose)
		end

		for Key, Body in Bodies do
			if Body.Seen == Number then
				Put(Body.Root, "Visible", true)
				Trim(Body)
			else
				Put(Body.Root, "Visible", false)
				if Now - Body.Shown > Destroy then
					Body.Root.Object:Destroy()
					Bodies[Key] = nil
				end
			end
		end
	end

	local Unloaded = false
	local Connection = RunService.RenderStepped:Connect(function()
		task.defer(function()
			if not Unloaded then
				Flush()
			end
		end)
	end)

	-- back to drawing: everything goes
	function Gui.Hide()
		for Key, Body in Bodies do
			Body.Root.Object:Destroy()
			Bodies[Key] = nil
		end
		if Loose then
			Loose.Root.Object:Destroy()
			Loose = nil
		end
		Dirty = false
	end

	OnCleanup(function()
		Unloaded = true
		Connection:Disconnect()
		Screen:Destroy()
	end)

	--// Boxes
	-- the wash inside a box, deeper towards the feet
	local function BuildFill(Parent)
		local Node = Frame(Parent, 2)
		Gradient(Node, 90, Fade({ { 0, 0.98 }, { 1, 0.78 } }))
		return Node
	end

	local function DrawFill(Node, Left, Top, Width, Height, Color, Opacity, On)
		Put(Node, "Visible", On)
		if On then
			Place(Node, Left, Top)
			Size(Node, Width, Height)
			Put(Node, "BackgroundColor3", Color)
			Put(Node, "BackgroundTransparency", Clear(Opacity))
		end
	end

	local function BuildBox(Parent)
		local Element = { Root = Frame(Parent, 3, { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }) }
		local Root = Element.Root.Object

		-- under everything: the glow, outside the box only
		Element.Halo = Frame(Root, 1, { BackgroundTransparency = 1 })
		Element.Glow = Shadow(Element.Halo, 9, 2, false, false)
		Element.Fill = BuildFill(Root)

		-- a black line, the colored one inside it, and a black one inside that
		Element.Outline = Frame(Root, 3, { BackgroundTransparency = 1 })
		Element.OutlineStroke = Stroke(Element.Outline, Black, 1)
		Element.Inline = Frame(Root, 3, { BackgroundTransparency = 1 })
		Element.InlineStroke = Stroke(Element.Inline, Black, 1)
		Element.Rim = Frame(Root, 4, { BackgroundTransparency = 1 })
		Element.Line = Stroke(Element.Rim, White, 1)
		Element.Sweep = Make("UIGradient", Element.Line.Object)

		return Element
	end

	local function BuildCorners(Parent)
		local Element = { Root = Frame(Parent, 3, { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }), Bars = {} }
		local Root = Element.Root.Object
		Element.Fill = BuildFill(Root)

		for Index = 1, 8 do
			local Bar = Frame(Root, 4)
			Element.Bars[Index] = { Node = Bar, Edge = Stroke(Bar, Black, 1), Glow = Shadow(Bar, 8, 3, false, true) }
		end

		return Element
	end

	-- how bright the glow is just now: it breathes a little, each body out of step with the others
	local function Breath()
		return if Style.Animate then 0.85 + 0.15 * math.sin(Now * 3 + Current.Phase * 6.3) else 1
	end

	function Gui.Box(Left, Top, Right, Bottom, Color, Opacity, Kind, Fill)
		Current.Accent = Color

		local Width, Height = Right - Left, Bottom - Top
		local Shade = Color:Lerp(White, Current.Flash)
		local Alpha = Opacity * Current.Ease
		local Shine = Style.Glow and Height >= 24

		if Kind == "Corners" then
			local Element = Take("Corners", BuildCorners)
			DrawFill(Element.Fill, Left, Top, Width, Height, Shade, Alpha, Fill == true)

			local Length = math.max(math.floor(math.min(Width, Height) * 0.25), 3)

			for Index, Bar in Element.Bars do
				local Which = math.ceil(Index / 2)
				local Upright = Index % 2 == 0
				local RightSide, Low = Which % 2 == 0, Which > 2
				local X = if RightSide then Right else Left
				local Y = if Low then Bottom else Top

				local BarWidth, BarHeight = Length, 1
				if Upright then
					BarWidth, BarHeight = 1, Length
				end

				Place(Bar.Node, if RightSide then X - BarWidth + 1 else X, if Low then Y - BarHeight + 1 else Y)
				Size(Bar.Node, BarWidth, BarHeight)
				Put(Bar.Node, "BackgroundColor3", Shade)
				Put(Bar.Node, "BackgroundTransparency", Clear(Alpha))
				Put(Bar.Edge, "Transparency", Clear(Alpha))
				Glow(Bar.Glow, Shade, Alpha * Breath(), Shine)
			end
			return
		end

		local Element = Take("Box", BuildBox)
		DrawFill(Element.Fill, Left, Top, Width, Height, Shade, Alpha, Fill == true)

		-- a stroke lies outside its frame: the frames are stepped in a pixel each
		Place(Element.Outline, Left, Top)
		Size(Element.Outline, Width, Height)
		Put(Element.OutlineStroke, "Transparency", Clear(Alpha))
		Place(Element.Rim, Left + 1, Top + 1)
		Size(Element.Rim, Width - 2, Height - 2)
		Put(Element.Line, "Transparency", Clear(Alpha))
		Place(Element.Inline, Left + 2, Top + 2)
		Size(Element.Inline, Width - 4, Height - 4)
		Put(Element.InlineStroke, "Transparency", Clear(Alpha * 0.85))

		Tint(Element.Sweep, Shade, Sheen)
		Put(Element.Sweep, "Rotation", if Style.Animate then math.floor((Now * SweepSpeed + Current.Phase * 360) % 360) else 90)

		Place(Element.Halo, Left, Top)
		Size(Element.Halo, Width, Height)
		Glow(Element.Glow, Shade, Alpha * 0.6 * Breath(), Shine)
	end

	--// Text
	local function Measure(Text, Height, FontName)
		local Key = Height .. FontName
		local Known = Widths[Key]
		if not Known then
			Known = {}
			Widths[Key] = Known
		end

		local Width = Known[Text]
		if not Width then
			local Ok, Bounds = pcall(TextService.GetTextSize, TextService, Text, Height, Enum.Font[FontName], Vector2.new(2000, 2000))
			Width = if Ok then math.ceil(Bounds.X) else math.ceil(#Text * Height * 0.55)
			Known[Text] = Width

			-- distances make new texts all the time: what was measured is thrown away now and then
			Measured += 1
			if Measured > 3000 then
				table.clear(Widths)
				Measured = 0
			end
		end

		return Width
	end

	local function BuildText(Parent)
		local Label = Make("TextLabel", Parent, { ZIndex = 8, BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Center })
		return { Root = Label, Edge = Make("UIStroke", Label.Object, { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Color = Black, Thickness = 1 }) }
	end

	-- the size a line is written at: "Info" (weapon, distance) and "Flag" lines are small capitals
	local function PointsOf(Height, Tag)
		if Tag == "Flag" then
			return math.max(Height - 3, 9)
		elseif Tag == "Info" then
			return math.max(Height - 5, 9)
		end
		return Height - 3
	end

	-- X is where the text starts (Align 0), its middle (0.5) or where it ends (1)
	local function Label(Text, X, Y, Align, Color, Opacity, Height, Tag)
		local Element = Take("Text", BuildText)
		local Small = Tag == "Info" or Tag == "Flag"
		local Name = if Small then BoldNames[Style.Font] or BoldNames.Plex else FontNames[Style.Font] or FontNames.Plex
		local Points = PointsOf(Height, Tag)
		if Small then
			Text = string.upper(Text)
		end
		local Width = Measure(Text, Points, Name) + 4
		Width += Width % 2
		local Alpha = Opacity * Current.Ease

		local Node = Element.Root
		-- held against its own side, so that a word lines up with the box whatever it measures
		Put(Node, "TextXAlignment", if Align == 0 then Enum.TextXAlignment.Left elseif Align == 1 then Enum.TextXAlignment.Right else Enum.TextXAlignment.Center)
		Place(Node, math.floor(X - Width * Align), math.floor(Y))
		Size(Node, Width, Points + 2)
		Put(Node, "Font", Enum.Font[Name])
		Put(Node, "TextSize", Points)
		Put(Node, "Text", Text)
		Put(Node, "TextColor3", Color)
		Put(Node, "TextTransparency", Clear(Alpha))
		Put(Element.Edge, "Transparency", Clear(if Style.Outline then Alpha else 0))
	end

	function Gui.Text(Text, Position, Color, Opacity, Height, Left)
		Label(Text, Position.X, Position.Y, if Left then 0 else 0.5, Color, Opacity, Height or Style.TextSize)
	end

	function Gui.Stack(Lines, X, Y, Opacity, Above, Used)
		Used = Used or #Lines
		local Step = Style.TextSize - 1
		local Top = if Above then Y - Used * Step else Y

		for Index = 1, Used do
			Label(Lines[Index][1], X, Top + (Index - 1) * Step, 0.5, Lines[Index][2], Opacity, Style.TextSize)
		end
	end

	function Gui.Side(Side, Lines, Left, Top, Right, Bottom, Room)
		local Y = Top - 2

		if Side == "Top" then
			Y = Top - 4 - Room
			for _, Line in Lines do
				Y -= PointsOf(Line[4], Line[5]) + 1
			end
		elseif Side == "Bottom" then
			Y = Bottom + 3 + Room
		end

		for _, Line in Lines do
			local X, Align = (Left + Right) / 2, 0.5
			if Side == "Right" then
				X, Align = Right + 4 + Room, 0
			elseif Side == "Left" then
				X, Align = Left - 4 - Room, 1
			end

			Label(Line[1], X, Y, Align, Line[2], Line[3], Line[4], Line[5])
			Y += PointsOf(Line[4], Line[5]) + 1
		end
	end

	--// Health
	local function BuildNumber(Parent)
		local Node = Make("TextLabel", Parent, { ZIndex = 8, BackgroundTransparency = 1, Font = Enum.Font.ArialBold, Size = UDim2.fromOffset(30, 12) })
		return Node, Make("UIStroke", Node.Object, { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Color = Black, Thickness = 1 })
	end

	local function BuildHealth(Parent)
		local Element = { Root = Frame(Parent, 5, { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }) }
		local Root = Element.Root.Object

		Element.Track = Frame(Root, 5, { BackgroundColor3 = Color3.fromRGB(20, 20, 20) })
		Element.TrackEdge = Stroke(Element.Track, Black, 1)

		-- what was just lost, white, which drains after it
		Element.Chip = Frame(Root, 6, { BackgroundColor3 = White })
		Element.Under = Frame(Root, 6)
		Element.Glow = Shadow(Element.Under, 8, 3, false, true)

		Element.Colors = Gradient(Element.Under, 0)

		Element.Text, Element.TextEdge = BuildNumber(Root)
		Element.Damage, Element.DamageEdge = BuildNumber(Root)

		return Element
	end

	function Gui.Health(Left, Top, Right, Bottom, Fraction, Opacity, Side)
		local State = Current.Health
		if not State then
			State = { Shown = Fraction, Chip = Fraction, Last = Fraction, HitAt = -math.huge, Damage = 0 }
			Current.Health = State
		end

		if Fraction < State.Last - 0.01 then
			-- hits that follow each other add up, as long as the number is still on screen
			local Still = Now - State.HitAt < DamageTime
			State.Damage = (if Still then State.Damage else 0) + (State.Last - Fraction)
			State.HitAt = Now
			Current.FlashAt = Now
		end
		State.Last = Fraction

		if Style.Animate then
			State.Shown += (Fraction - State.Shown) * math.min(Delta * 16, 1)
			if State.Chip < State.Shown then
				State.Chip = State.Shown
			elseif Now - State.HitAt > 0.4 then
				State.Chip += (State.Shown - State.Chip) * math.min(Delta * 6, 1)
			end
		else
			State.Shown, State.Chip = Fraction, Fraction
		end

		local Element = Take("Health", BuildHealth)
		local Lying = Side == "Top" or Side == "Bottom"
		local Length = if Lying then Right - Left else Bottom - Top
		local Fill = math.floor(Length * State.Shown + 0.5)
		local Lost = math.floor(Length * State.Chip + 0.5)
		local Alpha = Opacity * Current.Ease
		local Color = HealthColor(State.Shown)
		local Hurt = Fraction < 0.995

		local X, Y
		if Lying then
			X, Y = Left, if Side == "Top" then Top - 6 else Bottom + 4
		else
			X, Y = if Side == "Right" then Right + 4 else Left - 6, Top
		end

		local function Lay(Node, From)
			if Lying then
				Place(Node, X, Y)
				Size(Node, From, 2)
			else
				Place(Node, X, Y + Length - From)
				Size(Node, 2, From)
			end
		end

		Lay(Element.Track, Length)
		Put(Element.Track, "BackgroundTransparency", Clear(Alpha * 0.85))
		Put(Element.TrackEdge, "Transparency", Clear(Alpha))
		Lay(Element.Chip, Lost)
		Put(Element.Chip, "Visible", Lost > Fill)
		Put(Element.Chip, "BackgroundTransparency", Clear(Alpha))

		-- the color of the health, in whole hundredths so that the gradient is not rebuilt every frame
		local Tone = math.floor(State.Shown * 100 + 0.5)
		if Element.Tone ~= Tone then
			Element.Tone = Tone
			Element.Colors.Object.Color = Shaded(HealthColor(Tone / 100))
		end
		Lay(Element.Under, Fill)
		Put(Element.Under, "BackgroundColor3", White)
		Put(Element.Under, "BackgroundTransparency", Clear(Alpha))
		Put(Element.Colors, "Rotation", if Lying then 0 else -90)
		-- nearly gone: the glow beats
		local Beat = if Fraction < 0.3 and Style.Animate then 0.3 + 0.7 * math.abs(math.sin(Now * 7)) else 0.55
		Glow(Element.Glow, Color, Alpha * Beat, Style.Glow)

		-- the number rides the top of the bar
		local At, Height
		if Lying then
			At, Height = X + Fill, Y + 1
		else
			At, Height = X + 1, Y + Length - Fill
		end

		Put(Element.Text, "Visible", Hurt)
		if Hurt then
			Place(Element.Text, At - 15, Height - 6)
			Put(Element.Text, "TextSize", math.max(Style.TextSize - 6, 9))
			Put(Element.Text, "Text", tostring(math.floor(State.Shown * 100 + 0.5)))
			Put(Element.Text, "TextColor3", White)
			Put(Element.Text, "TextTransparency", Clear(Alpha))
			Put(Element.TextEdge, "Transparency", Clear(Alpha))
		end

		-- the damage rising off them
		local Age = (Now - State.HitAt) / DamageTime
		local Rising = Style.Animate and Age < 1
		Put(Element.Damage, "Visible", Rising)
		if Rising then
			local Away = if Side == "Right" then 4 else -34
			Place(Element.Damage, At + Away, math.floor(Height - 10 - 18 * (1 - (1 - Age) ^ 2)))
			Put(Element.Damage, "TextSize", math.max(Style.TextSize - 2, 11))
			Put(Element.Damage, "Text", "-" .. math.floor(State.Damage * 100 + 0.5))
			Put(Element.Damage, "TextColor3", White:Lerp(Red, math.min(Age * 2, 1)))
			Put(Element.Damage, "TextTransparency", Clear(Alpha * (1 - Age * Age)))
			Put(Element.DamageEdge, "Transparency", Clear(Alpha * (1 - Age * Age)))
		end

		if Lying then
			return 6
		end
		return if Hurt then 14 else 6
	end

	--// Lines
	local function BuildSegment(Parent)
		local Node = Frame(Parent, 4, { AnchorPoint = Centered })
		return { Root = Node, Edge = Stroke(Node, Black, 1) }
	end

	-- a frame laid from one point to another
	local function Join(Node, From, To)
		local Across, Down = To.X - From.X, To.Y - From.Y
		local Length = math.sqrt(Across * Across + Down * Down)

		Place(Node, math.floor((From.X + To.X) / 2 + 0.5), math.floor((From.Y + To.Y) / 2 + 0.5))
		Size(Node, math.floor(Length + 1), 1)
		Put(Node, "Rotation", math.floor(math.deg(math.atan2(Down, Across)) * 2 + 0.5) / 2)
	end

	local function Segment(From, To, Color, Opacity, Edged)
		local Element = Take("Segment", BuildSegment)
		Join(Element.Root, From, To)
		Put(Element.Root, "BackgroundColor3", Color)
		Put(Element.Root, "BackgroundTransparency", Clear(Opacity * Current.Ease))
		Put(Element.Edge, "Enabled", Edged)
		Put(Element.Edge, "Transparency", Clear(Opacity * Current.Ease * 0.55))
	end

	function Gui.Line(From, To, Color, Opacity)
		Segment(From, To, Color, Opacity, false)
	end

	function Gui.Stroke(From, To, Color, Opacity)
		Segment(From, To, Color, Opacity, Style.Outline)
	end

	function Gui.Lines(Points, Count, Color, Opacity, Bare)
		local Shade = Color:Lerp(White, Current.Flash)
		for Index = 1, Count, 2 do
			Segment(Points[Index], Points[Index + 1], Shade, Opacity, Style.Outline and not Bare)
		end
	end

	--// Markers
	local function BuildRing(Parent)
		local Element = { Root = Frame(Parent, 4, { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }) }
		local Root = Element.Root.Object

		Element.Outline = Frame(Root, 3, { AnchorPoint = Centered, BackgroundTransparency = 1 })
		Element.OutlineStroke = Stroke(Element.Outline, Black, 1)
		Element.Glow = Shadow(Element.Outline, 10, 2, false, false)
		Round(Element.Outline)
		Element.Rim = Frame(Root, 4, { AnchorPoint = Centered, BackgroundTransparency = 1 })
		Element.Line = Stroke(Element.Rim, White, 1)
		Round(Element.Rim)
		return Element
	end

	function Gui.Ring(Center, Radius, Color, Opacity)
		local Element = Take("Ring", BuildRing)
		local Across = math.floor(Radius * 2 + 0.5)
		local Shade = Color:Lerp(White, Current.Flash)
		local Alpha = Opacity * Current.Ease
		local X, Y = math.floor(Center.X + 0.5), math.floor(Center.Y + 0.5)

		Place(Element.Rim, X, Y)
		Size(Element.Rim, Across, Across)
		Put(Element.Line, "Color", Shade)
		Put(Element.Line, "Transparency", Clear(Alpha))
		Place(Element.Outline, X, Y)
		Size(Element.Outline, Across + 2, Across + 2)
		Put(Element.OutlineStroke, "Transparency", Clear(if Style.Outline then Alpha else 0))
		Glow(Element.Glow, Shade, Alpha * 0.7, Style.Glow and Across >= 8)
	end

	local function BuildSnap(Parent)
		local Node = Frame(Parent, 0, { AnchorPoint = Centered })
		Gradient(Node, 0, Fade({ { 0, 0.85 }, { 1, 0 } }))
		return { Root = Node }
	end

	function Gui.Snapline(From, To, Color, Opacity)
		local Element = Take("Snap", BuildSnap)
		Join(Element.Root, From, To)
		Put(Element.Root, "BackgroundColor3", Color)
		Put(Element.Root, "BackgroundTransparency", Clear(Opacity * Current.Ease))
	end

	local function BuildDot(Parent)
		local Node = Frame(Parent, 4, { AnchorPoint = Centered, Size = UDim2.fromOffset(4, 4) })
		return { Root = Node, Edge = Stroke(Node, Black, 1), Glow = Shadow(Node, 10, 5, false, true) }
	end

	-- a mark on a spot in the world: a small lit square. Nothing about it moves: there can be hundreds
	function Gui.Dot(X, Y, Color, Opacity)
		local Element = Take("Dot", BuildDot)
		local Alpha = Opacity * Current.Ease

		Place(Element.Root, math.floor(X + 0.5), math.floor(Y + 0.5))
		Put(Element.Root, "BackgroundColor3", Color)
		Put(Element.Root, "BackgroundTransparency", Clear(Alpha))
		Put(Element.Edge, "Transparency", Clear(Alpha))
		Glow(Element.Glow, Color, Alpha * 0.8, Style.Glow)
	end

	local function BuildArrow(Parent)
		local Image = Base.Icons.arrow
		local Node = if Image
			then Make("ImageLabel", Parent, { ZIndex = 9, AnchorPoint = Centered, BackgroundTransparency = 1, Image = Image, Size = UDim2.fromOffset(40, 40) })
			-- an executor that cannot load pictures of our own gets a plain triangle
			else Make("TextLabel", Parent, { ZIndex = 9, AnchorPoint = Centered, BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 22, Text = utf8.char(9654), Size = UDim2.fromOffset(40, 40) })
		return { Root = Node, Picture = Image ~= nil }
	end

	-- at Center, pointing along Direction, for someone off screen: it pulses
	function Gui.Arrow(Center, Direction, Color, Opacity)
		local Element = Take("Arrow", BuildArrow)
		local Pulse = if Style.Animate then 0.75 + 0.25 * math.sin(Now * 5 + Current.Phase * 6.3) else 1
		local Alpha = Opacity * Current.Ease * Pulse

		Place(Element.Root, math.floor(Center.X + 0.5), math.floor(Center.Y + 0.5))
		Put(Element.Root, "Rotation", math.floor(math.deg(math.atan2(Direction.Y, Direction.X)) + 0.5))
		if Element.Picture then
			Put(Element.Root, "ImageColor3", Color)
			Put(Element.Root, "ImageTransparency", Clear(Alpha))
		else
			Put(Element.Root, "TextColor3", Color)
			Put(Element.Root, "TextTransparency", Clear(Alpha))
		end
	end

	return Gui
end
end function __DIST.w()--[[
	The drawing kit shared by the player, zombie, loot and vehicle ESP, in the classic shooter style: one pixel lines
	with a black edge and plain outlined text, nothing behind it. Boxes, arrows and loot marks have a soft glow, the box
	fill deepens towards the feet and the health bar runs from red to green along its length.

	Everything is drawn with immediate drawing (https://volt.rs/docs/drawing/immediate, Core/Immediate.luau where an
	executor has none): nothing is kept between frames. A feature calls Begin, then the pieces below, which write draw
	commands into a queue that the paint callback replays. With ScreenGui ESP on, the same calls go to Core/EspGui
	instead, which draws with interface objects; Body says whose drawing follows, which only that one needs.

	Nothing is required here, the flags and the cleanup are handed in. Layer is the paint layer: a higher one is drawn
	over a lower one. The ESP uses 0 to 2 (players on top), aim indicators and the crosshair are above at 3 and 4.
]]


local Black = Color3.new(0, 0, 0)
local Red = Color3.fromRGB(255, 40, 40)
local Yellow = Color3.fromRGB(255, 220, 40)
local Green = Color3.fromRGB(60, 255, 60)

local FadeStart = 0.35 -- share of the range past which things fade
local FadeFloor = 0.45 -- opacity left at the far end of the range
local FillTop, FillBottom = 0.02, 0.4 -- of the box color, at the top of a filled box and at its foot
local FillBand, FillBands = 8, 10 -- the fill is painted in bands: at least this tall, and no more than this many
local GlowFrom = 24 -- boxes shorter than this get no glow, it would swallow them
local HealthBand, HealthBands = 4, 12 -- the health bar's colors, in steps at least this long and no more than this many
local SnapParts = 6 -- the pieces a snapline fades in over
local White = Color3.new(1, 1, 1)

local FontSizes = { Small = 13, Medium = 15, Large = 18 }
local FontNames = { UI = "UI", System = "System", Plex = "Plex", Mono = "Monospace" }

-- how many arguments each draw function takes
local Arity = {
	Line = 5, Circle = 6, FilledCircle = 5, Triangle = 6, FilledTriangle = 5,
	Rectangle = 6, FilledRectangle = 5, Text = 7, OutlinedText = 9,
}

return function(States, OnCleanup, Layer)
	local Immediate = __DIST.load('u')
	local Fonts = (Immediate and Immediate.Fonts) or (Drawing and Drawing.Fonts) or {}

	local Kit = {
		Ready = Immediate ~= nil,
		TextSize = 15,
	}

	local Queue, Count = {}, 0
	local Font = Fonts.Plex or Fonts.UI or 2
	local Outline = true
	local Fading = true
	local Glow = true

	local function Push(Kind, A, B, C, D, E, F, G, H, I)
		Count += 1
		local Command = Queue[Count]
		if not Command then
			Command = {}
			Queue[Count] = Command
		end

		Command[1], Command[2], Command[3], Command[4], Command[5] = Kind, A, B, C, D
		Command[6], Command[7], Command[8], Command[9], Command[10] = E, F, G, H, I
	end

	Kit.Push = Push

	--// Frame
	if Immediate then
		local Paint = Immediate.GetPaint(Layer):Connect(function()
			for Index = 1, Count do
				local Command = Queue[Index]
				local Kind = Command[1]
				Immediate[Kind](table.unpack(Command, 2, Arity[Kind] + 1))
			end
		end)

		OnCleanup(function()
			Count = 0
			pcall(function()
				Paint:Disconnect()
			end)
		end)
	end

	function Kit.Body() end

	--// Drawing or ScreenGui
	-- the pieces a feature draws with, swapped for Core/EspGui's while ScreenGui ESP is on
	local Pieces = { "Line", "Lines", "Stroke", "Snapline", "Ring", "Text", "Stack", "Box", "Side", "Health", "Dot", "Arrow", "Body" }
	local Drawn = {}
	local Gui, UsingGui = nil, false
	local Style = {}

	local function Choose()
		local Toggle = States["Visuals/Players/ScreenGui"]
		local Want = Toggle ~= nil and Toggle.Value == true
		if Want == UsingGui then
			return
		end
		UsingGui = Want

		if Want then
			Gui = Gui or __DIST.load('v')(Layer, OnCleanup)
			for _, Name in Pieces do
				Drawn[Name] = Drawn[Name] or Kit[Name]
				Kit[Name] = Gui[Name]
			end
		else
			for _, Name in Pieces do
				Kit[Name] = Drawn[Name]
			end
			Gui.Hide()
		end
	end

	-- nothing this frame
	function Kit.Clear()
		Choose()
		Count = 0
		if UsingGui then
			Gui.Clear()
		end
	end

	-- a new frame: the queue is emptied and the text settings are read from the Players tab's Style section
	function Kit.Begin()
		Choose()
		Count = 0

		Font = Fonts[FontNames[States["Visuals/Players/Font"].Value] or "Plex"] or Fonts.Plex or 2
		Kit.TextSize = FontSizes[States["Visuals/Players/TextSize"].Value] or FontSizes.Medium
		Outline = States["Visuals/Players/TextOutline"].Value
		Fading = States["Visuals/Players/Fade"].Value
		Glow = States["Visuals/Players/Glow"].Value

		if UsingGui then
			Style.Font, Style.TextSize = States["Visuals/Players/Font"].Value, Kit.TextSize
			Style.Outline, Style.Glow = Outline, Glow
			Style.Animate = States["Visuals/Players/GuiAnimations"].Value
			Gui.Begin(Style)
		end
	end

	-- the share of its opacity something keeps at this distance
	function Kit.Fade(Distance, Range)
		if not Fading then
			return 1
		end

		local Far = (Distance / math.max(Range, 1) - FadeStart) / (1 - FadeStart)
		return 1 - math.clamp(Far, 0, 1) * (1 - FadeFloor)
	end

	--// Lines and text
	function Kit.Line(From, To, Color, Opacity)
		Push("Line", From, To, Color, Opacity, 1)
	end

	-- lines given as { From, To, From, To, ... }, the first Count points of it. With Outline on, every black edge is drawn
	-- before any color, so that where two lines meet neither is cut by the other's edge. Bare leaves the edges out: on a
	-- body a few dozen pixels tall they only smear it, and they are half of its lines
	function Kit.Lines(Points, Count, Color, Opacity, Bare)
		if Outline and not Bare then
			for Index = 1, Count, 2 do
				Push("Line", Points[Index], Points[Index + 1], Black, Opacity * 0.75, 3)
			end
		end

		for Index = 1, Count, 2 do
			Push("Line", Points[Index], Points[Index + 1], Color, Opacity, 1)
		end
	end

	local Pair = {}

	function Kit.Stroke(From, To, Color, Opacity)
		Pair[1], Pair[2] = From, To
		Kit.Lines(Pair, 2, Color, Opacity)
	end

	-- a line from the edge of the screen to a body: faint where it starts and full where it arrives
	function Kit.Snapline(From, To, Color, Opacity)
		local Step = (To - From) / SnapParts
		local At = From

		for Index = 1, SnapParts do
			local Next = if Index == SnapParts then To else From + Step * Index
			Push("Line", At, Next, Color, Opacity * (0.15 + 0.85 * Index / SnapParts), 1)
			At = Next
		end
	end

	function Kit.Ring(Center, Radius, Color, Opacity)
		if Outline then
			Push("Circle", Center, Radius, Black, Opacity * 0.75, 20, 3)
		end
		Push("Circle", Center, Radius, Color, Opacity, 20, 1)
	end

	-- Position is the top middle of the text, or its top left when Left is true
	function Kit.Text(Text, Position, Color, Opacity, Size, Left)
		Size = Size or Kit.TextSize

		if Outline then
			Push("OutlinedText", Position, Font, Size, Color, Opacity, Black, Opacity, Text, not Left)
		else
			Push("Text", Position, Font, Size, Color, Opacity, Text, not Left)
		end
	end

	-- A stack of text, { { Text, Color }, ... }, the first Used of them (all of them when Used is left out). Y is the
	-- bottom of the stack when Above is true, its top when it is not.
	function Kit.Stack(Lines, X, Y, Opacity, Above, Used)
		Used = Used or #Lines
		local Step = Kit.TextSize - 1
		local Top = if Above then Y - Used * Step else Y

		for Index = 1, Used do
			Kit.Text(Lines[Index][1], Vector2.new(X, Top + (Index - 1) * Step), Lines[Index][2], Opacity)
		end
	end

	--// Boxes
	-- Style is "Full" or "Corners", Fill washes the inside with the box color, deeper towards the feet
	function Kit.Box(Left, Top, Right, Bottom, Color, Opacity, Style, Fill)
		local Width, Height = Right - Left, Bottom - Top
		local Halo = Glow and Height >= GlowFrom
		local Position, Size

		if Halo or Style ~= "Corners" then
			Position, Size = Vector2.new(Left, Top), Vector2.new(Width, Height)
		end

		if Fill then
			local Bands = math.clamp(Height // FillBand, 1, FillBands)
			local Y = Top

			for Index = 1, Bands do
				local Next = Top + math.floor(Height * Index / Bands + 0.5)
				local Share = FillTop + (FillBottom - FillTop) * (Index - 0.5) / Bands
				Push("FilledRectangle", Vector2.new(Left, Y), Vector2.new(Width, Next - Y), Color, Opacity * Share, 0)
				Y = Next
			end
		end

		if Style == "Corners" then
			local Length = math.max(math.floor(math.min(Width, Height) * 0.25), 3)

			-- the glow and then the black edges first, so that the colored lines are drawn over them
			for Pass = if Halo then 1 else 2, 2 do
				local Under, Share, Thickness = Black, 1, 3
				if Pass == 1 then
					Under, Share, Thickness = Color, 0.45, 5
				end

				for Index = 1, 4 do
					local X, Across = Left, 1
					local Y, Down = Top, 1
					if Index % 2 == 0 then X, Across = Right, -1 end
					if Index > 2 then Y, Down = Bottom, -1 end

					Push("Line", Vector2.new(X - Across, Y), Vector2.new(X + Across * (Length + 1), Y), Under, Opacity * Share, Thickness)
					Push("Line", Vector2.new(X, Y - Down), Vector2.new(X, Y + Down * (Length + 1)), Under, Opacity * Share, Thickness)
				end
			end

			for Index = 1, 4 do
				local X, Across = Left, Length
				local Y, Down = Top, Length
				if Index % 2 == 0 then X, Across = Right, -Length end
				if Index > 2 then Y, Down = Bottom, -Length end

				local Point = Vector2.new(X, Y)
				Push("Line", Point, Vector2.new(X + Across, Y), Color, Opacity, 1)
				Push("Line", Point, Vector2.new(X, Y + Down), Color, Opacity, 1)
			end
		else
			if Halo then
				Push("Rectangle", Position, Size, Color, Opacity * 0.14, 0, 7)
				Push("Rectangle", Position, Size, Color, Opacity * 0.3, 0, 5)
			end
			Push("Rectangle", Position, Size, Black, Opacity, 0, 3)
			Push("Rectangle", Position, Size, Color, Opacity, 0, 1)
		end
	end

	--// Around a box
	-- Text on one side of a box: { { Text, Color, Opacity, Size }, ... }, the first line at the top. Clear is the room
	-- to leave on that side for the health bar.
	function Kit.Side(Side, Lines, Left, Top, Right, Bottom, Clear)
		local Y = Top - 2

		if Side == "Top" then
			Y = Top - 3 - Clear
			for _, Line in Lines do
				Y -= Line[4] - 1
			end
		elseif Side == "Bottom" then
			Y = Bottom + 2 + Clear
		end

		for _, Line in Lines do
			local Text, Size = Line[1], Line[4]

			if Side == "Right" then
				Kit.Text(Text, Vector2.new(Right + 4 + Clear, Y), Line[2], Line[3], Size, true)
			elseif Side == "Left" then
				-- the draw functions have no right alignment, so the width is taken as half the size per letter
				Kit.Text(Text, Vector2.new(Left - 4 - Clear - #Text * Size * 0.25, Y), Line[2], Line[3], Size)
			else
				Kit.Text(Text, Vector2.new((Left + Right) / 2, Y), Line[2], Line[3], Size)
			end

			Y += Size - 1
		end
	end

	--// Health
	-- red when empty, yellow at half, green when full
	local function HealthColor(Fraction)
		return if Fraction > 0.5 then Yellow:Lerp(Green, Fraction * 2 - 1) else Red:Lerp(Yellow, Fraction * 2)
	end

	-- A thin bar along one side of the box, red at its start and green at its end, filled as far as the health goes. It
	-- fills from the bottom when it stands and from the left when it lies. A hurt one says how much. Returns the room it
	-- takes on that side.
	function Kit.Health(Left, Top, Right, Bottom, Fraction, Opacity, Side)
		local Hurt = Fraction < 0.995
		local Text = if Hurt then tostring(math.floor(Fraction * 100 + 0.5)) else ""
		local Size = math.max(Kit.TextSize - 2, 11)
		local Lying = Side == "Top" or Side == "Bottom"
		local Length = if Lying then Right - Left else Bottom - Top
		local Fill = math.floor(Length * Fraction + 0.5)
		local Bands = math.clamp(Length // HealthBand, 1, HealthBands)
		local X, Y, TextX, TextY

		if Lying then
			Y = if Side == "Top" then Top - 7 else Bottom + 3
			Push("FilledRectangle", Vector2.new(Left - 1, Y), Vector2.new(Length + 2, 4), Black, Opacity, 0)
			TextX, TextY = Right + 3 + #Text * Size * 0.25, Y + 2 - Size / 2
		else
			X = if Side == "Right" then Right + 3 else Left - 7
			Push("FilledRectangle", Vector2.new(X, Top - 1), Vector2.new(4, Length + 2), Black, Opacity, 0)
			TextX = if Side == "Right" then X + 6 + #Text * Size * 0.25 else X - 2 - #Text * Size * 0.25
			TextY = Bottom - Fill - Size / 2
		end

		-- each step has the color of its own place on the bar, cut off where the health ends
		local From = 0
		for Index = 1, Bands do
			local To = math.min(math.floor(Length * Index / Bands + 0.5), Fill)
			if To <= From then
				break
			end

			local Color = HealthColor((Index - 0.5) / Bands)
			if Lying then
				Push("FilledRectangle", Vector2.new(Left + From, Y + 1), Vector2.new(To - From, 2), Color, Opacity, 0)
			else
				Push("FilledRectangle", Vector2.new(X + 1, Bottom - To), Vector2.new(2, To - From), Color, Opacity, 0)
			end
			From = To
		end

		if Hurt then
			Kit.Text(Text, Vector2.new(TextX, TextY), White, Opacity, Size)
		end

		if Side == "Top" or Side == "Bottom" then
			return 7
		end
		return if Hurt then 25 else 7
	end

	--// Markers
	-- the small diamond that marks a spot in the world: a circle of four sides
	function Kit.Dot(X, Y, Color, Opacity)
		local Center = Vector2.new(X, Y)

		if Glow then
			Push("FilledCircle", Center, 8, Color, Opacity * 0.2, 4)
		end
		Push("FilledCircle", Center, 5, Black, Opacity, 4)
		Push("FilledCircle", Center, 3.5, Color, Opacity, 4)
	end

	-- a notched arrowhead at Center pointing along Direction, for someone off screen
	function Kit.Arrow(Center, Direction, Color, Opacity, Size)
		local Side = Vector2.new(-Direction.Y, Direction.X)
		local Tip = Center + Direction * Size
		local Back = Center - Direction * Size * 0.2
		local Left = Back + Side * Size * 0.7
		local Right = Back - Side * Size * 0.7
		local Notch = Center + Direction * Size * 0.2

		if Glow then
			Push("Line", Tip, Left, Color, Opacity * 0.22, 6)
			Push("Line", Left, Notch, Color, Opacity * 0.22, 6)
			Push("Line", Notch, Right, Color, Opacity * 0.22, 6)
			Push("Line", Right, Tip, Color, Opacity * 0.22, 6)
		end

		Push("FilledTriangle", Tip, Left, Notch, Color, Opacity)
		Push("FilledTriangle", Tip, Notch, Right, Color, Opacity)
		Push("Line", Tip, Left, Black, Opacity, 1)
		Push("Line", Left, Notch, Black, Opacity, 1)
		Push("Line", Notch, Right, Black, Opacity, 1)
		Push("Line", Right, Tip, Black, Opacity, 1)
	end

	return Kit
end
end function __DIST.x()
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Base = __DIST.load('d')
local Tracker = __DIST.load('t')
local Esp = __DIST.load('w')
local Game = __DIST.load('j')
local Targeting = __DIST.load('g')
local States = Base.Flags

local LocalPlayer = Players.LocalPlayer

local NearPlane = 0.1 -- studs in front of the camera, anything closer cannot be projected
local CullRadius = 6 -- studs around the root that always hold the whole body, even lying down
local RetryDelay = 1 -- seconds between new looks at a character that is still loading
local LookLength = 6 -- studs, how long the view direction line is
local ArrowSize = 12 -- pixels from the middle of an off-screen arrow to its tip

local White = Color3.new(1, 1, 1)
local ItemColor = Color3.fromRGB(210, 210, 210) -- the held item line under a box

local ChamsInflate = 1.04 -- adornments a little bigger than the limb, so they never sink into it
local VisibleEvery = 0.12 -- seconds between line of sight checks for one character

-- how close someone's aim has to pass by you, in studs, growing with the distance, for the aim warning
local AimMiss = 4
local AimSpread = 0.07

-- what the flags column says for the way someone moves (the MoveState their client reports)
local Stances = {
	Crouching = "CROUCH", Running = "RUN", Swimming = "SWIM", SprintSwimming = "SWIM",
	Climbing = "CLIMB", Sitting = "SIT",
}

local AimFlag = Color3.fromRGB(255, 90, 90)
local LightFlag = Color3.fromRGB(255, 220, 90)
local BinocularFlag = Color3.fromRGB(110, 215, 255)
local ReloadFlag = Color3.fromRGB(255, 160, 60)
local InventoryFlag = Color3.fromRGB(190, 140, 255)

-- the attachment slots worth reading off someone else's gun
local AttachmentSlots = { "Sight", "Barrel", "Underbarrel" }

-- The R15 limbs the box is fitted to. The root part is left out: it is an invisible block around the hips that does
-- not follow the pose, and it would make the box wider than the body.
local BodyNames = {
	"Head", "UpperTorso", "LowerTorso",
	"LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand",
	"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
}

-- The skeleton runs through the joints. A joint is the Motor6D inside the part it moves (the game's animator uses
-- the same names), and its world position is where that part's C1 sits. "Head" and the hands and feet use the part's
-- centre, so the lines reach the end of each limb.
local Joints = {
	Neck = { "Head", "Neck" },
	Waist = { "UpperTorso", "Waist" },
	LeftShoulder = { "LeftUpperArm", "LeftShoulder" },
	LeftElbow = { "LeftLowerArm", "LeftElbow" },
	LeftWrist = { "LeftHand", "LeftWrist" },
	RightShoulder = { "RightUpperArm", "RightShoulder" },
	RightElbow = { "RightLowerArm", "RightElbow" },
	RightWrist = { "RightHand", "RightWrist" },
	LeftHip = { "LeftUpperLeg", "LeftHip" },
	LeftKnee = { "LeftLowerLeg", "LeftKnee" },
	LeftAnkle = { "LeftFoot", "LeftAnkle" },
	RightHip = { "RightUpperLeg", "RightHip" },
	RightKnee = { "RightLowerLeg", "RightKnee" },
	RightAnkle = { "RightFoot", "RightAnkle" },
}

local Bones = {
	{ "Head", "Neck" }, { "Neck", "Waist" },
	{ "Neck", "LeftShoulder" }, { "LeftShoulder", "LeftElbow" }, { "LeftElbow", "LeftWrist" }, { "LeftWrist", "LeftHand" },
	{ "Neck", "RightShoulder" }, { "RightShoulder", "RightElbow" }, { "RightElbow", "RightWrist" }, { "RightWrist", "RightHand" },
	{ "Waist", "LeftHip" }, { "LeftHip", "LeftKnee" }, { "LeftKnee", "LeftAnkle" }, { "LeftAnkle", "LeftFoot" },
	{ "Waist", "RightHip" }, { "RightHip", "RightKnee" }, { "RightKnee", "RightAnkle" }, { "RightAnkle", "RightFoot" },
}

-- the ends of the limbs, drawn to the part's centre
local Ends = { Head = "Head", LeftHand = "LeftHand", RightHand = "RightHand", LeftFoot = "LeftFoot", RightFoot = "RightFoot" }

return function(self)
	local Animators = Game.Classes.Animators
	local PlayerList = Game.Interface.PlayerList

	local ItemData
	pcall(function()
		ItemData = Game.Configs.ItemData
	end)

	-- chams adornments only render while they are in the game, so they go in the executor's hidden folder when there is one
	local ChamsParent = CoreGui
	if typeof(gethui) == "function" then
		pcall(function()
			ChamsParent = gethui()
		end)
	end

	-- one entry per character or corpse model, holding its cached parts and its chams
	local Entries = {}
	local Corpses = {}

	-- The shapes and labels come from Core/Esp: the game state is read in RenderStepped, where the characters are, and
	-- every shape for the frame is queued there for the paint callback.
	local Kit = Esp(States, Base.OnCleanup, 2)

	if not Kit.Ready then
		warn("[Stratos] player ESP: this executor cannot draw, only chams will show")
	end

	--// Chams
	-- One BoxHandleAdornment per limb instead of a Highlight. Roblox only draws 31 Highlights at a time, adornments have
	-- no such limit, they follow the limb they are on with no work from us, and each one can be colored on its own. With
	-- Through Walls they draw on top of everything. Each character is also checked for line of sight now and then, so
	-- someone you can see and someone behind a wall can have different colors.
	local function HideChams(Entry)
		if Entry.ChamsShown then
			for _, Adornment in Entry.Chams do
				Adornment.Visible = false
			end
			Entry.ChamsShown = false
		end
	end

	local function DestroyChams(Entry)
		for _, Adornment in Entry.Chams do
			pcall(function()
				Adornment:Destroy()
			end)
		end
		table.clear(Entry.Chams)
		Entry.ChamsShown = false
		Entry.ChamState = nil
	end

	local function UnwatchSizes(Entry)
		for _, Connection in Entry.SizeWatch do
			Connection:Disconnect()
		end
		table.clear(Entry.SizeWatch)
		table.clear(Entry.Sizes)
	end

	local function Remove(Entry)
		for _, Connection in Entry.Connections do
			Connection:Disconnect()
		end

		UnwatchSizes(Entry)
		DestroyChams(Entry)
		Entries[Entry.Model] = nil
	end

	--// Parts
	-- The parts, joints and humanoid are looked up once and kept. A model that gains or loses a child is looked at
	-- again, and one that is still loading its limbs is retried every RetryDelay seconds.
	local function Rebuild(Entry)
		local Model = Entry.Model
		local Parts, Named = {}, {}

		for _, Name in BodyNames do
			local Part = Model:FindFirstChild(Name)
			if Part and Part:IsA("BasePart") then
				table.insert(Parts, Part)
				Named[Name] = Part
			end
		end

		-- not an R15 body: every part directly in the model except the root
		if #Parts == 0 then
			for _, Child in Model:GetChildren() do
				if Child:IsA("BasePart") and Child.Name ~= "HumanoidRootPart" then
					table.insert(Parts, Child)
				end
			end
		end

		local Motors = {}
		for Key, Joint in Joints do
			local Part = Named[Joint[1] ]
			local Motor = Part and Part:FindFirstChild(Joint[2])
			if Motor and Motor:IsA("Motor6D") then
				Motors[Key] = Motor
			end
		end

		-- the same limbs as before keep the same table, so the chams are not rebuilt for nothing
		local Old = Entry.Parts
		local Same = Old ~= nil and #Old == #Parts
		if Same then
			for Index, Part in Parts do
				if Old[Index] ~= Part then
					Same = false
					break
				end
			end
		end

		-- the box reads every limb's size every frame: it is kept, and read again only after the limb says it changed
		if not Same then
			UnwatchSizes(Entry)
			for Index, Part in Parts do
				table.insert(Entry.SizeWatch, Part:GetPropertyChangedSignal("Size"):Connect(function()
					Entry.Sizes[Index] = nil
				end))
			end
		end

		Entry.Parts = if Same then Old else Parts
		Entry.Named = Named
		Entry.Motors = Motors
		Entry.Root = Model:FindFirstChild("HumanoidRootPart") or Model.PrimaryPart or Parts[1]
		Entry.Humanoid = Model:FindFirstChildOfClass("Humanoid")
		Entry.Dirty = #Parts < #BodyNames
		Entry.NextRebuild = os.clock() + RetryDelay
	end

	local function GetEntry(Model, Player, Dead)
		local Entry = Entries[Model]
		if Entry then
			Entry.Player = Player
			return Entry
		end

		Entry = {
			Model = Model,
			Player = Player,
			Dead = Dead,
			Chams = {},
			ChamsShown = false,
			Connections = {},
			Sizes = {},
			SizeWatch = {},
			Dirty = true,
			NextRebuild = 0,
		}

		local function MarkDirty()
			Entry.Dirty = true
			Entry.NextRebuild = 0
		end

		table.insert(Entry.Connections, Model.ChildAdded:Connect(MarkDirty))
		table.insert(Entry.Connections, Model.ChildRemoved:Connect(MarkDirty))

		Entries[Model] = Entry
		return Entry
	end

	--// Corpses
	-- dead players are left in workspace.Corpses as a copy of their body, the folder is watched instead of read every frame
	local function WatchCorpses(Folder)
		for _, Child in Folder:GetChildren() do
			if Child:IsA("Model") then
				Corpses[Child] = true
			end
		end

		Tracker.Connection(Folder.ChildAdded:Connect(function(Child)
			if Child:IsA("Model") then
				Corpses[Child] = true
			end
		end))

		Tracker.Connection(Folder.ChildRemoved:Connect(function(Child)
			Corpses[Child] = nil
		end))
	end

	Tracker.NewThread(function()
		local Folder = workspace:WaitForChild("Corpses", 30)
		if Folder then
			WatchCorpses(Folder)
		end
	end)

	--// Game state
	-- The game's animator for a character holds what other clients sent about it: States.EquippedItem (with the
	-- item's ItemName and the names of its Attachments), LookDirection, MoveState, Zooming, Light and Binoculars. Animators.find only returns one that already exists. A destroyed
	-- animator is emptied with table.clear (Destroyed included), so a kept one is only trusted while it has States.
	local function GetAnimator(Entry, Now)
		local Kept = Entry.Animator
		if Kept and Kept.States and not Kept.Destroyed then
			return Kept
		end

		if Now < (Entry.NextAnimator or 0) then
			return nil
		end

		Entry.NextAnimator = Now + RetryDelay

		local Ok, Animator = pcall(Animators.find, Entry.Model)
		Entry.Animator = if Ok then Animator else nil
		return Entry.Animator
	end

	local function DisplayName(Name)
		local Data = ItemData and ItemData[Name]
		return if type(Data) == "table" and Data.DisplayName then Data.DisplayName else Name
	end

	-- the item in their hands, with what is fitted to it when WithAttachments is on
	local function HeldItem(Entry, Now, WithAttachments)
		local Animator = GetAnimator(Entry, Now)
		local Equipped = Animator and Animator.States and Animator.States.EquippedItem
		local Name = type(Equipped) == "table" and Equipped.ItemName or nil

		-- the item's model is put in the character's Equipped folder under the item's name
		if not Name or Name == "" then
			local Folder = Entry.Model:FindFirstChild("Equipped")
			local Item = Folder and Folder:FindFirstChildWhichIsA("Model")
			Name = Item and Item.Name
		end

		if not Name then
			return nil
		end

		local Attachments = WithAttachments and type(Equipped) == "table" and Equipped.Attachments
		if type(Attachments) ~= "table" then
			return DisplayName(Name)
		end

		-- the text is put together again only when the item or something on it is another one
		local Kept = Entry.Held
		if not Kept then
			Kept = { Fitted = {} }
			Entry.Held = Kept
		end

		local Same = Kept.Name == Name
		for _, Slot in AttachmentSlots do
			local Attachment = Attachments[Slot]
			if Kept.Fitted[Slot] ~= Attachment then
				Kept.Fitted[Slot] = Attachment
				Same = false
			end
		end

		if Same then
			return Kept.Text
		end

		local Fitted = {}
		for _, Slot in AttachmentSlots do
			local Attachment = Attachments[Slot]
			if type(Attachment) == "string" and Attachment ~= "" then
				table.insert(Fitted, DisplayName(Attachment))
			end
		end

		local Text = DisplayName(Name)
		if #Fitted > 0 then
			Text ..= ` [{table.concat(Fitted, ", ")}]`
		end

		Kept.Name, Kept.Text = Name, Text
		return Text
	end

	-- a state that is off as false, nil or an empty string, and on as true or the name of an item
	local function IsOn(Value)
		return Value == true or (type(Value) == "string" and Value ~= "")
	end

	-- InventorySearch is written by the server. Their client only ever says "Inventory Opened" and "Inventory Closed",
	-- and says nothing when the menu is shut with its own X button. Nobody can aim with it open, so someone who starts
	-- aiming while the state is still on has closed it: it is not shown again until the state has gone off. Followed
	-- every frame, off screen and out of range too, so that going off is not missed.
	local function TrackInventory(Entry, Now)
		local Animator = GetAnimator(Entry, Now)
		local Known = Animator and Animator.States
		local Open = Known ~= nil and Known.InventorySearch == true
		local Aiming = Known ~= nil and (Known.Zooming == true or IsOn(Known.Binoculars))

		if not Open then
			Entry.ClosedInventory = nil
		elseif Aiming and Entry.WasAiming == false then
			Entry.ClosedInventory = true
		end

		Entry.WasAiming = Aiming
		Entry.InInventory = Open and not Aiming and not Entry.ClosedInventory
	end

	--// The text around one body, by side
	-- The tables are kept and filled again: making new ones for every body every frame is what costs
	local Sides = { Top = {}, Bottom = {}, Left = {}, Right = {} }
	local Clear = { Top = 0, Bottom = 0, Left = 0, Right = 0 }
	local Lines, LineCount = {}, 0

	local function ClearSides()
		LineCount = 0
		for Side, List in Sides do
			table.clear(List)
			Clear[Side] = 0
		end
	end

	-- Tag is "Name", "Info" or "Flag": ScreenGui ESP writes the last two in small capitals
	local function AddLine(Side, Text, Color, Opacity, Size, Tag)
		LineCount += 1
		local Line = Lines[LineCount]
		if not Line then
			Line = {}
			Lines[LineCount] = Line
		end

		Line[1], Line[2], Line[3], Line[4], Line[5] = Text, Color, Opacity, Size or Kit.TextSize, Tag
		table.insert(Sides[Side], Line)
	end

	local function AddFlags(Entry, Now, Side, Opacity, Size)
		-- heard by Features/Combat/Threats.luau, it needs no animator
		if Game.IsReloading and Game.IsReloading(Entry.Model) then
			AddLine(Side, "RELOAD", ReloadFlag, Opacity, Size, "Flag")
		end

		local Animator = GetAnimator(Entry, Now)
		local Known = Animator and Animator.States
		if not Known then
			return
		end

		if Known.Zooming == true then
			AddLine(Side, "AIM", AimFlag, Opacity, Size, "Flag")
		end

		local Stance = Stances[Known.MoveState]
		if Stance then
			AddLine(Side, Stance, White, Opacity, Size, "Flag")
		end

		if IsOn(Known.Light) then
			AddLine(Side, "LIGHT", LightFlag, Opacity, Size, "Flag")
		end

		if IsOn(Known.Binoculars) then
			AddLine(Side, "BINOCS", BinocularFlag, Opacity, Size, "Flag")
		end

		if Entry.InInventory then
			AddLine(Side, "INVENTORY", InventoryFlag, Opacity, Size, "Flag")
		end
	end

	-- zoomed in, with the line of their view passing through where you stand
	local function IsAimingAt(Entry, Now, Head, Target)
		local Animator = GetAnimator(Entry, Now)
		local Known = Animator and Animator.States
		if not Known or Known.Zooming ~= true then
			return false
		end

		local Look = Known.LookDirection
		if typeof(Look) ~= "Vector3" or Look.Magnitude < 0.01 then
			return false
		end

		Look = Look.Unit
		local Offset = Target - Head.Position
		local Along = Offset:Dot(Look)

		return Along > 0 and (Offset - Look * Along).Magnitude <= math.max(AimMiss, Along * AimSpread)
	end

	local function LookDirection(Entry, Now, Head)
		local Animator = GetAnimator(Entry, Now)
		local Look = Animator and Animator.States and Animator.States.LookDirection

		if typeof(Look) == "Vector3" and Look.Magnitude > 0.01 then
			return Look.Unit
		end

		return Head.CFrame.LookVector
	end

	-- who is in your squad changes now and then, not every frame, so each character is asked about twice a second
	local function IsSquad(Entry, Now)
		if Now < (Entry.NextSquad or 0) then
			return Entry.Squad == true
		end

		Entry.NextSquad = Now + 0.5

		local Ok, Result = pcall(PlayerList.IsSquadCharacter, PlayerList, Entry.Model)
		Entry.Squad = Ok and Result == true
		return Entry.Squad
	end

	--// Projection
	-- Points are moved into the camera's space once (Inverse * point) and projected by hand, the same maths as
	-- Camera:WorldToViewportPoint: x and y divided by the depth, scaled by the vertical field of view. Doing it here
	-- saves a call into the engine for each of the 120 corners a character has.
	local Inverse = CFrame.identity
	local HalfW, HalfH, Scale = 0, 0, 1
	local TanX, TanY, SecX, SecY = 1, 1, 1, 1

	local function ToScreen(Relative)
		local Depth = -Relative.Z
		return Vector2.new(HalfW + Relative.X / Depth * Scale, HalfH - Relative.Y / Depth * Scale)
	end

	-- a segment on screen, both ends already in the camera's space, cut at the near plane so one end behind the camera
	-- does not flip across the screen
	local function Segment(A, B)
		local DepthA, DepthB = -A.Z, -B.Z

		if DepthA <= NearPlane and DepthB <= NearPlane then
			return nil, nil
		end

		if DepthA <= NearPlane then
			A = A:Lerp(B, (NearPlane - DepthA) / (DepthB - DepthA))
		elseif DepthB <= NearPlane then
			B = B:Lerp(A, (NearPlane - DepthB) / (DepthA - DepthB))
		end

		return ToScreen(A), ToScreen(B)
	end

	-- A sphere of CullRadius around the root against the sides of the view. It is cheap and only rules out characters
	-- that are surely off screen, the fitted box decides the rest.
	local function MaybeVisible(Relative)
		local Depth = -Relative.Z

		if Depth < -CullRadius then
			return false
		end

		return math.abs(Relative.X) <= Depth * TanX + CullRadius * SecX
			and math.abs(Relative.Y) <= Depth * TanY + CullRadius * SecY
	end

	-- The fitted box. Every limb is a box of its own, turned with the limb (Part.CFrame) and as big as Part.Size. Its
	-- 8 corners are projected and the box on screen is the smallest rectangle around all of them. Because the corners
	-- turn with the limbs, a body seen from the side gives a narrow rectangle, from the front a wide one, and a
	-- crouching or prone body a short or long one. Returns nil when a corner is behind the near plane: the camera is
	-- inside or touching the character and no honest rectangle exists.
	local function FitBox(Entry)
		local Sizes, Real = Entry.Sizes, Game.HitboxRealSizes
		-- the edges as x and y over the depth, turned into pixels at the end
		local MinX, MinY, MaxX, MaxY = math.huge, math.huge, -math.huge, -math.huge

		for Index, Part in Entry.Parts do
			local Relative = Inverse * Part.CFrame
			-- an enlarged head (Hitbox Expander) still draws at its real size
			local Size = Real and Real[Part]
			if Size then
				-- read again once it is no longer enlarged, whether or not the change has been told yet
				Sizes[Index] = nil
			else
				Size = Sizes[Index]
				if not Size then
					Size = Part.Size
					Sizes[Index] = Size
				end
			end

			local Half = Size * 0.5
			local Centre = Relative.Position
			local Across, Up, Back = Relative.XVector * Half.X, Relative.YVector * Half.Y, Relative.ZVector * Half.Z

			-- the eight corners, two at a time
			for Edge = 1, 4 do
				local Middle = if Edge <= 2 then Centre + Across else Centre - Across
				Middle = if Edge % 2 == 1 then Middle + Up else Middle - Up

				local A, B = Middle + Back, Middle - Back
				local DepthA, DepthB = -A.Z, -B.Z
				if DepthA <= NearPlane or DepthB <= NearPlane then
					return nil
				end

				local LeftX, RightX = A.X / DepthA, B.X / DepthB
				if LeftX > RightX then LeftX, RightX = RightX, LeftX end
				if LeftX < MinX then MinX = LeftX end
				if RightX > MaxX then MaxX = RightX end

				local LowY, HighY = A.Y / DepthA, B.Y / DepthB
				if LowY > HighY then LowY, HighY = HighY, LowY end
				if LowY < MinY then MinY = LowY end
				if HighY > MaxY then MaxY = HighY end
			end
		end

		if MinX == math.huge then
			return nil
		end

		return HalfW + MinX * Scale, HalfH - MaxY * Scale, HalfW + MaxX * Scale, HalfH - MinY * Scale
	end

	--// Settings for one frame
	local function ToggleColor(Flag)
		local Toggle = States[Flag]
		return Toggle.Color.Value, 1 - Toggle.Color.Alpha
	end

	-- squad members are drawn in the squad color, keeping the see-through amount of the element's own color
	-- the colour of whoever is being drawn when the player list marks them, over the squad's and the usual ones
	local MarkColors = { Whitelist = Color3.fromRGB(96, 200, 120), Target = Color3.fromRGB(230, 88, 88) }
	local Marked = nil

	local function MarkOf(Player)
		if Targeting.IsSpared(Player) then
			return MarkColors.Whitelist
		end
		return if Targeting.IsPreferred(Player) then MarkColors.Target else nil
	end

	local function Pick(Squad, Settings, Color, Opacity)
		return Marked or (if Squad then Settings.SquadColor else Color), Opacity
	end

	-- Real health, as a share of full. The server keeps each player's health in AR2's own stat, not in the Humanoid, so
	-- Humanoid.Health stays at full. The only health it sends this client is that of your squad, in "Squad Data Update":
	-- PlayerList keeps it in a table ({ [UserId] = { Character, Health = { Health, Bonus, ... }, Dead } }) that is the
	-- only upvalue of PlayerList.IsSquadCharacter, found once a frame by the frame loop, and only while the health bar
	-- is on. Anyone else is estimated from the damage you dealt them.
	local SquadData = nil

	local function GetHealth(Entry, Model)
		local Squad = SquadData

		if Squad then
			for _, Member in Squad do
				if type(Member) == "table" and Member.Character == Model and type(Member.Health) == "table" then
					local Health = Member.Health[1]
					if type(Health) == "number" then
						return math.clamp(Health / 100, 0, 1)
					end
				end
			end
		end

		-- in case the server ever moves a Humanoid: only trusted once it is not full, as a full one says nothing
		local Humanoid = Entry.Humanoid
		if Humanoid and Humanoid.Parent and Humanoid.MaxHealth > 0 and Humanoid.Health < Humanoid.MaxHealth then
			return math.clamp(Humanoid.Health / Humanoid.MaxHealth, 0, 1)
		end

		-- everyone else: full minus the damage your own bullets did (Features/Combat/HitNotify keeps the count)
		if Entry.Player and Game.EstimateHealth then
			return Game.EstimateHealth(Entry.Player)
		end

		return nil
	end

	local function JointPoint(Entry, Key)
		local Ending = Ends[Key]
		if Ending then
			local Part = Entry.Named[Ending]
			return Part and Part.Position
		end

		-- where the moving part's C1 sits is the joint, it follows every animation
		local Motor = Entry.Motors[Key]
		local Part = Motor and Motor.Part1
		if Part then
			return Part.CFrame * Motor.C1.Position
		end

		local Fallback = Entry.Named[Joints[Key][1] ]
		return Fallback and Fallback.Position
	end

	-- the joints of the body being drawn, in the camera's space: most are the end of two or three bones
	local Spots = {}

	local function SpotOf(Entry, Key)
		local Spot = Spots[Key]
		if not Spot then
			local Point = JointPoint(Entry, Key)
			Spot = Point and Inverse * Point
			Spots[Key] = Spot
		end
		return Spot
	end

	local Strokes = {} -- the bones of the body being drawn, as Kit.Lines takes them
	local SmallBody = 60 -- pixels: a skeleton shorter than this is drawn without its black edges

	local function DrawSkeleton(Entry, Color, Opacity, Bare)
		table.clear(Spots)
		local Count = 0

		for _, Bone in Bones do
			local From, To = SpotOf(Entry, Bone[1]), SpotOf(Entry, Bone[2])

			if From and To then
				local A, B = Segment(From, To)
				if A then
					Strokes[Count + 1], Strokes[Count + 2] = A, B
					Count += 2
				end
			end
		end

		Kit.Lines(Strokes, Count, Color, Opacity, Bare)
	end

	local function DrawArrow(Relative, Color, Opacity)
		-- camera space x and y point the right way on screen even for someone behind you
		local Direction = Vector2.new(Relative.X, -Relative.Y)
		Direction = if Direction.Magnitude > 0.001 then Direction.Unit else Vector2.new(0, 1)

		local Center = Vector2.new(HalfW, HalfH) + Direction * (math.min(HalfW, HalfH) * 0.8)
		Kit.Arrow(Center, Direction, Color, Opacity, ArrowSize)
	end

	-- whether the head (or root) can be seen from the camera, nothing but the world in between
	local SightParams = RaycastParams.new()
	SightParams.FilterType = Enum.RaycastFilterType.Exclude
	SightParams.IgnoreWater = true
	SightParams.RespectCanCollide = true

	local function CanSee(Entry, Camera, Now)
		if Now < (Entry.NextSight or 0) then
			return Entry.Seen
		end
		Entry.NextSight = Now + VisibleEvery

		local Target = Entry.Named.Head or Entry.Root
		local From = Camera.CFrame.Position
		local Ignore = { Entry.Model, Camera }
		if LocalPlayer.Character then
			table.insert(Ignore, LocalPlayer.Character)
		end
		local Characters = workspace:FindFirstChild("Characters")
		if Characters then
			table.insert(Ignore, Characters)
		end
		local Effects = workspace:FindFirstChild("Effects")
		if Effects then
			table.insert(Ignore, Effects)
		end
		if Targeting.Vehicle then
			table.insert(Ignore, Targeting.Vehicle)
		end
		SightParams.FilterDescendantsInstances = Ignore

		Entry.Seen = workspace:Raycast(From, Target.Position - From, SightParams) == nil
		return Entry.Seen
	end

	local function UpdateChams(Entry, Show, Settings, Squad, Camera, Now, Relative)
		if not Show or not Settings.Chams then
			HideChams(Entry)
			return
		end

		-- off screen none of the adornments can be seen and they follow the limbs by themselves: color, fade and line of
		-- sight wait until the body is back, and are done in that same frame (the zombie ESP does the same)
		if Entry.ChamsShown and Entry.ChamsFor == Entry.Parts and not Entry.Dead and not MaybeVisible(Relative) then
			return
		end

		-- the limbs changed (still loading, or rebuilt): new adornments for the new set
		if Entry.ChamsFor ~= Entry.Parts then
			DestroyChams(Entry)
			Entry.ChamsFor = Entry.Parts

			for _, Part in Entry.Parts do
				local Adornment = Instance.new("BoxHandleAdornment")
				Adornment.Adornee = Part
				Adornment.ZIndex = 5
				Adornment.Visible = false
				Adornment.Parent = ChamsParent
				Entry.Chams[Part] = Adornment
			end
		end

		local Color
		if Marked then
			Color = Marked
		elseif Squad then
			Color = Settings.SquadColor
		elseif Settings.Rainbow then
			Color = Settings.RainbowColor
		elseif Settings.VisibleCheck and CanSee(Entry, Camera, Now) then
			Color = Settings.VisibleColor
		else
			Color = Settings.ChamsColor
		end

		local Transparency = 1 - Settings.Fill * Settings.ChamsOpacity * Settings.Pulse

		-- What was written is kept and compared with, instead of reading each property back: a read is a call into the
		-- engine, and a character has 15 adornments. Sizes are looked at a few times a second, a limb changes size
		-- only when the hitbox expander or the game resizes it.
		local State = Entry.ChamState
		if not State then
			State = { Sizes = {}, NextSize = 0 }
			Entry.ChamState = State
		end

		local Resize = Now >= State.NextSize
		if Resize then
			State.NextSize = Now + 0.25
		end

		local Recolor = State.Color ~= Color
		local Fade = State.Transparency == nil or math.abs(State.Transparency - Transparency) > 0.004
		local Walls = State.Walls ~= Settings.Walls
		local Show = not Entry.ChamsShown
		local Real = Game.HitboxRealSizes

		-- most frames nothing changed, and the adornments are not walked at all
		if not (Resize or Recolor or Fade or Walls or Show) then
			return
		end

		for Part, Adornment in Entry.Chams do
			if Resize then
				local Size = ((Real and Real[Part]) or Part.Size) * ChamsInflate

				if State.Sizes[Part] ~= Size then
					State.Sizes[Part] = Size
					Adornment.Size = Size
				end
			end

			if Recolor then
				Adornment.Color3 = Color
			end
			if Walls then
				Adornment.AlwaysOnTop = Settings.Walls
			end
			if Fade then
				Adornment.Transparency = Transparency
			end
			if Show then
				Adornment.Visible = true
			end
		end

		State.Color, State.Walls = Color, Settings.Walls
		if Fade then
			State.Transparency = Transparency
		end

		Entry.ChamsShown = true
	end

	--// One character
	local function Update(Entry, Settings, Origin, Now, Camera)
		local Model = Entry.Model

		if Entry.Dirty and Now >= Entry.NextRebuild then
			Rebuild(Entry)
		end

		local Root = Entry.Root
		if not Root or not Root.Parent or #Entry.Parts == 0 then
			HideChams(Entry)
			return
		end

		local Dead = Entry.Dead
		local Squad = not Dead and IsSquad(Entry, Now)
		Marked = Entry.Player and MarkOf(Entry.Player) or nil
		local Show = if Dead then Settings.Show["Dead Players"] elseif Squad then Settings.Show["Squad Members"] else Settings.Show.Enemies
		local Position = Root.Position
		local Distance = (Position - Origin).Magnitude
		local Relative = Inverse * Position

		Show = Show == true and Distance <= Settings.MaxDistance
		UpdateChams(Entry, Show, Settings, Squad, Camera, Now, Relative)

		Entry.Distance = Distance

		if not Dead then
			TrackInventory(Entry, Now)
		end

		if not Show or not Settings.Enabled then
			return
		end

		Kit.Body(Entry)

		local Fade = Kit.Fade(Distance, Settings.MaxDistance)
		local Head = Entry.Named.Head
		local Warned = Settings.Warn and not Dead and not Squad and Head ~= nil and Settings.Mine ~= nil
			and IsAimingAt(Entry, Now, Head, Settings.Mine)
		local Left, Top, Right, Bottom
		local OffScreen = not MaybeVisible(Relative)

		if not OffScreen then
			Left, Top, Right, Bottom = FitBox(Entry)

			-- fitted, but the whole box is past an edge of the screen
			if Left and (Right < 0 or Left > HalfW * 2 or Bottom < 0 or Top > HalfH * 2) then
				Left, OffScreen = nil, true
			elseif not Left and Relative.Z > 0 then
				-- just behind the camera: no box fits, but they are off screen all the same
				OffScreen = true
			end
		end

		if not Left then
			-- Off screen gets an arrow. Otherwise the camera is inside or touching the body: nothing is drawn for
			-- that moment rather than a box stretched across the screen.
			if OffScreen and Settings.Arrows and not Dead then
				local Color, Opacity = Pick(Squad, Settings, Settings.ArrowColor, Settings.ArrowOpacity)
				if Warned then
					Color, Opacity = Settings.WarnColor, Settings.WarnOpacity
				end
				DrawArrow(Relative, Color, Opacity * Fade)
			end

			return
		end

		-- one pixel around the limbs so the line sits just outside the body instead of on it
		Left, Top = math.floor(Left) - 1, math.floor(Top) - 1
		Right, Bottom = math.ceil(Right) + 1, math.ceil(Bottom) + 1
		local Middle = (Left + Right) / 2

		-- boxes and skeletons change color for someone aiming at you, or else for someone you can see
		local Override
		if Warned then
			Override = Settings.WarnColor
		elseif Settings.Sight and not Marked and not Squad and not Dead and CanSee(Entry, Camera, Now) then
			Override = Settings.SightColor
		end

		if Settings.Snaplines and not Dead then
			local Color, Opacity = Pick(Squad, Settings, Settings.SnaplineColor, Settings.SnaplineOpacity)
			Kit.Snapline(Vector2.new(HalfW, HalfH * 2), Vector2.new(Middle, Bottom), Override or Color, Opacity * Fade)
		end

		if Settings.Boxes then
			local Color, Opacity = Pick(Squad, Settings, Settings.BoxColor, Settings.BoxOpacity)
			Color = Override or Color
			Kit.Box(Left, Top, Right, Bottom, Color, Opacity * Fade, Settings.BoxStyle, Settings.BoxFill)
		end

		if Settings.Skeleton then
			local Color, Opacity = Pick(Squad, Settings, Settings.SkeletonColor, Settings.SkeletonOpacity)
			DrawSkeleton(Entry, Override or Color, Opacity * Fade, Bottom - Top < SmallBody)
		end

		if Settings.HeadDot and Head then
			local Point = Inverse * Head.Position
			local Depth = -Point.Z

			if Depth > NearPlane then
				local Color, Opacity = Pick(Squad, Settings, Settings.HeadDotColor, Settings.HeadDotOpacity)
				local Radius = math.clamp(((Game.HitboxRealSizes and Game.HitboxRealSizes[Head]) or Head.Size).Y * 0.5 / Depth * Scale, 2, 60)
				Kit.Ring(ToScreen(Point), Radius, Color, Opacity * Fade)
			end
		end

		if Settings.Look and Head and not Dead then
			local At = Head.Position
			local From, To = Segment(Inverse * At, Inverse * (At + LookDirection(Entry, Now, Head) * LookLength))
			if From then
				local Color, Opacity = Pick(Squad, Settings, Settings.LookColor, Settings.LookOpacity)
				Kit.Stroke(From, To, Color, Opacity * Fade)
			end
		end

		-- the health bar and the text go on the sides picked in the preview on the Players tab
		local Layout = Settings.Layout
		ClearSides()

		if Settings.Health and not Dead then
			-- no bar at all when the health is not known, rather than a full one that never moves
			local Fraction = GetHealth(Entry, Model)
			if Fraction then
				Clear[Layout.Health] = Kit.Health(Left, Top, Right, Bottom, Fraction, Fade, Layout.Health)
			end
		end

		if Settings.Names then
			local Name = if Dead then "Corpse"
				elseif Entry.Player then Game.ShownName(Entry.Player, Settings.DisplayName)
				else Model.Name

			local Color, Opacity = Pick(Squad, Settings, Settings.NameColor, Settings.NameOpacity)
			AddLine(Layout.Name, Name, Color, Opacity * Fade, nil, "Name")
		end

		if Settings.Distance then
			local Studs = math.round(Distance)
			if Entry.Studs ~= Studs then
				Entry.Studs, Entry.StudsText = Studs, string.format("%d studs", Studs)
			end
			AddLine(Layout.Distance, Entry.StudsText, White, Fade, nil, "Info")
		end

		if (Settings.Item or Settings.Attachments) and not Dead then
			local Item = HeldItem(Entry, Now, Settings.Attachments)
			if Item then
				AddLine(Layout.Item, Item, ItemColor, Fade, nil, "Info")
			end
		end

		if not Dead and (Settings.Flags or Warned) then
			local Size = math.max(Kit.TextSize - 3, 11)
			if Warned then
				AddLine(Layout.Flags, "AIMING AT YOU", Settings.WarnColor, Fade, Size, "Flag")
			end
			if Settings.Flags then
				AddFlags(Entry, Now, Layout.Flags, Fade, Size)
			end
		end

		for Side, List in Sides do
			if #List > 0 then
				Kit.Side(Side, List, Left, Top, Right, Bottom, Clear[Side])
			end
		end
	end

	--// Every frame
	local Settings = {}
	local Seen = {}
	local Order = {} -- this frame's entries, farthest first so that nearer ones are drawn over them
	local Hidden = false

	local function Farthest(A, B)
		return (A.Distance or 0) > (B.Distance or 0)
	end

	Tracker.Connection(RunService.RenderStepped:Connect(function()
		local Enabled = States["Visuals/Players/Enabled"].Value
		local Chams = States["Visuals/Chams/Enabled"].Value

		-- the queue is rebuilt from nothing every frame
		Kit.Begin()

		if not Enabled and not Chams then
			-- everything off: drop every entry once, then do nothing until something is switched back on. Kept, those of
			-- people who leave or respawn meanwhile would keep their connections and adornments
			if not Hidden then
				for _, Entry in Entries do
					Remove(Entry)
				end
				Hidden = true
			end
			return
		end
		Hidden = false

		local Camera = workspace.CurrentCamera
		if not Camera then
			return
		end

		local Viewport = Camera.ViewportSize
		Inverse = Camera.CFrame:Inverse()
		HalfW, HalfH = Viewport.X / 2, Viewport.Y / 2
		TanY = math.tan(math.rad(Camera.FieldOfView) / 2)
		TanX = TanY * Viewport.X / math.max(Viewport.Y, 1)
		SecX, SecY = math.sqrt(1 + TanX * TanX), math.sqrt(1 + TanY * TanY)
		Scale = HalfH / TanY

		Settings.Enabled = Enabled
		Settings.Show = States["Visuals/Players/Show"].Value or {}
		Settings.MaxDistance = States["Visuals/Players/MaxDistance"].Value
		Settings.SquadColor = States["Visuals/Players/SquadColor"].Value

		Settings.Boxes = States["Visuals/Players/Boxes"].Value
		Settings.BoxColor, Settings.BoxOpacity = ToggleColor("Visuals/Players/Boxes")
		Settings.BoxStyle = States["Visuals/Players/BoxStyle"].Value
		Settings.BoxFill = States["Visuals/Players/BoxFill"].Value
		Settings.Names = States["Visuals/Players/Names"].Value
		Settings.NameColor, Settings.NameOpacity = ToggleColor("Visuals/Players/Names")
		-- the Info chips: { Distance = true, ["Held Item"] = true, ["Health Bar"] = true }
		local Info = States["Visuals/Players/Info"].Value or {}
		Settings.Health = Info["Health Bar"] == true
		Settings.Distance = Info.Distance == true
		Settings.Item = Info["Held Item"] == true
		Settings.Attachments = Info.Attachments == true
		Settings.Flags = States["Visuals/Players/Flags"].Value
		Settings.Sight = States["Visuals/Players/Visible"].Value
		Settings.SightColor = States["Visuals/Players/Visible"].Color.Value
		Settings.Warn = States["Visuals/Players/AimWarning"].Value
		Settings.WarnColor, Settings.WarnOpacity = ToggleColor("Visuals/Players/AimWarning")
		Settings.Snaplines = States["Visuals/Players/Snaplines"].Value
		Settings.SnaplineColor, Settings.SnaplineOpacity = ToggleColor("Visuals/Players/Snaplines")
		Settings.Skeleton = States["Visuals/Players/Skeleton"].Value
		Settings.SkeletonColor, Settings.SkeletonOpacity = ToggleColor("Visuals/Players/Skeleton")
		Settings.Arrows = States["Visuals/Players/Arrows"].Value
		Settings.ArrowColor, Settings.ArrowOpacity = ToggleColor("Visuals/Players/Arrows")
		Settings.HeadDot = States["Visuals/Players/HeadDot"].Value
		Settings.HeadDotColor, Settings.HeadDotOpacity = ToggleColor("Visuals/Players/HeadDot")
		Settings.Look = States["Visuals/Players/Look"].Value
		Settings.LookColor, Settings.LookOpacity = ToggleColor("Visuals/Players/Look")

		SquadData = nil
		if Settings.Health then
			local Read = PlayerList and PlayerList.IsSquadCharacter
			if typeof(Read) == "function" then
				local Ok, Value = pcall(debug.getupvalue, Read, 1)
				if Ok and type(Value) == "table" then
					SquadData = Value
				end
			end
		end

		Settings.DisplayName = States["Visuals/Players/NameSource"].Value == "Display Name"
		Settings.Layout = States["Visuals/Players/Layout"].Value

		Settings.Chams = Chams
		Settings.ChamsColor, Settings.ChamsOpacity = ToggleColor("Visuals/Chams/Enabled")
		Settings.Walls = States["Visuals/Chams/Walls"].Value
		Settings.Fill = States["Visuals/Chams/Fill"].Value
		Settings.VisibleCheck = States["Visuals/Chams/Visible"].Value
		Settings.VisibleColor = States["Visuals/Chams/Visible"].Color.Value

		-- Pulse breathes the fill between about half and full, Rainbow walks the hue around once every four seconds
		local Effect = States["Visuals/Chams/Effect"].Value
		Settings.Pulse = if Effect == "Pulse" then 0.55 + 0.45 * math.sin(os.clock() * 4) else 1
		Settings.Rainbow = Effect == "Rainbow"
		Settings.RainbowColor = Color3.fromHSV((os.clock() * 0.25) % 1, 0.75, 1)

		-- distances are from your character, or from the camera while you have none
		local Mine = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		local Origin = if Mine then Mine.Position else Camera.CFrame.Position
		local Now = os.clock()
		Settings.Mine = Mine and Mine.Position

		table.clear(Seen)
		table.clear(Order)

		for _, Player in Players:GetPlayers() do
			local Character = Player ~= LocalPlayer and Player.Character
			if Character and Character.Parent then
				Seen[Character] = true
				table.insert(Order, GetEntry(Character, Player, false))
			end
		end

		if Settings.Show["Dead Players"] then
			for Corpse in Corpses do
				if Corpse.Parent then
					Seen[Corpse] = true
					table.insert(Order, GetEntry(Corpse, nil, true))
				end
			end
		end

		table.sort(Order, Farthest)

		for _, Entry in Order do
			Update(Entry, Settings, Origin, Now, Camera)
		end

		-- characters that are gone (player left, respawned, corpse cleaned up or no longer shown) lose their drawings
		for Model, Entry in Entries do
			if not Seen[Model] then
				Remove(Entry)
			end
		end
	end))

	Base.OnCleanup(function()
		for _, Entry in Entries do
			Remove(Entry)
		end
		table.clear(Entries)
		table.clear(Corpses)
	end)
end
end function __DIST.y()
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Base = __DIST.load('d')
local Tracker = __DIST.load('t')
local Esp = __DIST.load('w')
local Game = __DIST.load('j')
local ZombieKinds = __DIST.load('k')
local States = Base.Flags

local LocalPlayer = Players.LocalPlayer

local NearPlane = 0.1 -- studs in front of the camera, anything closer cannot be projected
local CullRadius = 6 -- studs around the root that always hold the whole body
local RetryDelay = 1 -- seconds between new looks at a zombie that is still loading
local ChamsInflate = 1.04 -- adornments a little bigger than the limb, so they never sink into it
local MeasureEvery = 0.25 -- seconds between new looks at the sizes and joints of a body
local StatesEvery = 0.5 -- seconds between new looks for a zombie's state values and its learnt name
local TopSpeed = 60 -- studs a second, more than any zombie runs
local LongestSkip = 60 -- studs of movement after which a zombie out of range is looked at again whatever its distance was
local HordeEvery = 0.5 -- seconds between horde searches
local HordeLink = 20 -- studs, zombies this close to each other belong to the same horde
local HordeCooldown = 30 -- seconds between two horde notifications

local White = Color3.new(1, 1, 1)
local Muted = Color3.fromRGB(210, 210, 210)
local HordeColor = Color3.fromRGB(255, 90, 60)

-- the flag beside the box for what a zombie is doing (its AgroState), nothing for a wandering one
local Behaviors = {
	Attacking = { "CHASING", Color3.fromRGB(255, 70, 70) },
	Investigating = { "ALERT", Color3.fromRGB(255, 215, 70) },
}

-- the values read out of a zombie's Animator folder
local StateNames = { "AgroState", "Buried" }

-- unusual zombies are marked in a color of their own
local TagColors = {
	Rare = Color3.fromRGB(255, 215, 90),
	Special = Color3.fromRGB(255, 95, 200),
	Legacy = Color3.fromRGB(255, 140, 50),
	Event = Color3.fromRGB(70, 235, 215),
}

-- Zombies are R15 rigs with the same limbs and Motor6D names as players (the game's zombie animator waits for
-- exactly these). The root part is left out of the box, it does not follow the pose.
local BodyNames = {
	"Head", "UpperTorso", "LowerTorso",
	"LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand",
	"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
}

local Joints = {
	Neck = { "Head", "Neck" },
	Waist = { "UpperTorso", "Waist" },
	LeftShoulder = { "LeftUpperArm", "LeftShoulder" },
	LeftElbow = { "LeftLowerArm", "LeftElbow" },
	LeftWrist = { "LeftHand", "LeftWrist" },
	RightShoulder = { "RightUpperArm", "RightShoulder" },
	RightElbow = { "RightLowerArm", "RightElbow" },
	RightWrist = { "RightHand", "RightWrist" },
	LeftHip = { "LeftUpperLeg", "LeftHip" },
	LeftKnee = { "LeftLowerLeg", "LeftKnee" },
	LeftAnkle = { "LeftFoot", "LeftAnkle" },
	RightHip = { "RightUpperLeg", "RightHip" },
	RightKnee = { "RightLowerLeg", "RightKnee" },
	RightAnkle = { "RightFoot", "RightAnkle" },
}

local Bones = {
	{ "Head", "Neck" }, { "Neck", "Waist" },
	{ "Neck", "LeftShoulder" }, { "LeftShoulder", "LeftElbow" }, { "LeftElbow", "LeftWrist" }, { "LeftWrist", "LeftHand" },
	{ "Neck", "RightShoulder" }, { "RightShoulder", "RightElbow" }, { "RightElbow", "RightWrist" }, { "RightWrist", "RightHand" },
	{ "Waist", "LeftHip" }, { "LeftHip", "LeftKnee" }, { "LeftKnee", "LeftAnkle" }, { "LeftAnkle", "LeftFoot" },
	{ "Waist", "RightHip" }, { "RightHip", "RightKnee" }, { "RightKnee", "RightAnkle" }, { "RightAnkle", "RightFoot" },
}

local Ends = { Head = "Head", LeftHand = "LeftHand", RightHand = "RightHand", LeftFoot = "LeftFoot", RightFoot = "RightFoot" }

return function(self)
	local Inspect
	pcall(function()
		Inspect = Game.Interface.Inspect
	end)

	local ChamsParent = CoreGui
	if typeof(gethui) == "function" then
		pcall(function()
			ChamsParent = gethui()
		end)
	end

	local Models = {} -- every model in workspace.Zombies
	local Entries = {}

	-- the same drawing kit as the player ESP, see Core/Esp
	local Kit = Esp(States, Base.OnCleanup, 1)

	if not Kit.Ready then
		warn("[Stratos] zombie ESP: this executor cannot draw, only the highlight and alerts will work")
	end

	-- the name the game shows after you inspected this zombie, "Infected" (the game's own word) until then
	local function KnownName(Entry, Now)
		if Now < Entry.NextName then
			return Entry.KnownName
		end
		Entry.NextName = Now + StatesEvery
		Entry.KnownName = "Infected"

		if Inspect and Inspect.GetKnownName then
			local Ok, Name = pcall(Inspect.GetKnownName, Inspect, Entry.Model)
			if Ok and type(Name) == "string" then
				Entry.KnownName = Name
			end
		end
		return Entry.KnownName
	end

	-- the animator states are replicated as values in the model's Animator folder, Buried and AgroState among them. The
	-- value objects are kept and only looked for again now and then, so a state costs one read
	local function StateOf(Entry, Name, Now)
		local States = Entry.States

		if Now >= Entry.NextStates then
			Entry.NextStates = Now + StatesEvery

			local Folder = Entry.Model:FindFirstChild("Animator")
			for _, Key in StateNames do
				local Value = Folder and Folder:FindFirstChild(Key)
				States[Key] = if Value and Value:IsA("ValueBase") then Value else nil
			end
		end

		local Value = States[Name]
		return if Value then (Value :: any).Value else nil
	end

	--// Chams
	local function HideChams(Entry)
		if Entry.ChamsShown then
			for _, Adornment in Entry.Chams do
				Adornment.Visible = false
			end
			Entry.ChamsShown = false
		end
	end

	local function DestroyChams(Entry)
		for _, Adornment in Entry.Chams do
			pcall(function()
				Adornment:Destroy()
			end)
		end
		table.clear(Entry.Chams)
		Entry.ChamsShown = false
		Entry.ChamsFor = nil
		Entry.ChamState = nil
	end

	local function Remove(Entry)
		for _, Connection in Entry.Connections do
			Connection:Disconnect()
		end

		DestroyChams(Entry)
		Entries[Entry.Model] = nil
		Entry.Gone = true
	end

	local function UpdateChams(Entry, Settings)
		if Entry.ChamsFor ~= Entry.Parts then
			DestroyChams(Entry)
			Entry.ChamsFor = Entry.Parts

			for _, Part in Entry.Parts do
				local Adornment = Instance.new("BoxHandleAdornment")
				Adornment.Adornee = Part
				Adornment.ZIndex = 5
				Adornment.AlwaysOnTop = Settings.ChamsWalls
				Adornment.Visible = false
				Adornment.Parent = ChamsParent
				Entry.Chams[Part] = Adornment
			end
		end

		local Color = Settings.HighlightColor
		-- half see-through at full color opacity, the color's own alpha fades it further
		local Transparency = 1 - Settings.HighlightOpacity * 0.5

		-- what was written is kept and compared with instead of read back, sizes are looked at a few times a second
		local State = Entry.ChamState
		if not State then
			State = { Sizes = {}, NextSize = 0 }
			Entry.ChamState = State
		end

		local Now = os.clock()
		local Resize = Now >= State.NextSize
		if Resize then
			State.NextSize = Now + 0.25
		end

		if State.Walls ~= Settings.ChamsWalls then
			State.Walls = Settings.ChamsWalls
			for _, Adornment in Entry.Chams do
				Adornment.AlwaysOnTop = Settings.ChamsWalls
			end
		end

		local Recolor = State.Color ~= Color
		local Fade = State.Transparency == nil or math.abs(State.Transparency - Transparency) > 0.004
		local Show = not Entry.ChamsShown
		local Real = Game.HitboxRealSizes

		-- most frames nothing changed, and the adornments are not walked at all
		if not (Resize or Recolor or Fade or Show) then
			return
		end

		for Part, Adornment in Entry.Chams do
			if Resize then
				local Size = ((Real and Real[Part]) or Part.Size) * ChamsInflate

				if State.Sizes[Part] ~= Size then
					State.Sizes[Part] = Size
					Adornment.Size = Size
				end
			end

			if Recolor then
				Adornment.Color3 = Color
			end
			if Fade then
				Adornment.Transparency = Transparency
			end
			if Show then
				Adornment.Visible = true
			end
		end

		State.Color = Color
		if Fade then
			State.Transparency = Transparency
		end

		Entry.ChamsShown = true
	end

	--// Parts
	local function Rebuild(Entry)
		local Model = Entry.Model
		local Parts, Named = {}, {}

		for _, Name in BodyNames do
			local Part = Model:FindFirstChild(Name)
			if Part and Part:IsA("BasePart") then
				table.insert(Parts, Part)
				Named[Name] = Part
			end
		end

		local Motors = {}
		for Key, Joint in Joints do
			local Part = Named[Joint[1] ]
			local Motor = Part and Part:FindFirstChild(Joint[2])
			if Motor and Motor:IsA("Motor6D") then
				Motors[Key] = Motor
			end
		end

		-- the same limbs as before keep the same table, so the chams are not rebuilt for nothing
		local Old = Entry.Parts
		local Same = Old ~= nil and #Old == #Parts
		if Same then
			for Index, Part in Parts do
				if Old[Index] ~= Part then
					Same = false
					break
				end
			end
		end

		Entry.Parts = if Same then Old else Parts
		Entry.Named = Named
		Entry.Motors = Motors
		Entry.Root = Model:FindFirstChild("HumanoidRootPart") or Model.PrimaryPart or Parts[1]
		Entry.Dirty = #Parts < #BodyNames
		Entry.NextRebuild = os.clock() + RetryDelay
	end

	local function GetEntry(Model)
		local Entry = Entries[Model]
		if Entry then
			return Entry
		end

		Entry = {
			Model = Model,
			Type = ZombieKinds.Of(Model.Name),
			Parts = {},
			Named = {},
			Motors = {},
			Chams = {},
			ChamsShown = false,
			Connections = {},
			Dirty = true,
			NextRebuild = 0,
			Distance = 0,
			Skip = 0,
			States = {},
			NextStates = 0,
			NextName = 0,
			Halves = {},
			Frames = {},
			NextMeasure = 0,
			JointLimbs = {},
			JointOffsets = {},
			NextJoints = 0,
		}

		local function MarkDirty()
			Entry.Dirty = true
			Entry.NextRebuild = 0
		end

		table.insert(Entry.Connections, Model.ChildAdded:Connect(MarkDirty))
		table.insert(Entry.Connections, Model.ChildRemoved:Connect(MarkDirty))

		Entries[Model] = Entry
		return Entry
	end

	--// The zombies folder is watched instead of read every frame
	local function WatchFolder(Folder)
		for _, Child in Folder:GetChildren() do
			if Child:IsA("Model") then
				Models[Child] = true
			end
		end

		Tracker.Connection(Folder.ChildAdded:Connect(function(Child)
			if Child:IsA("Model") then
				Models[Child] = true
			end
		end))

		Tracker.Connection(Folder.ChildRemoved:Connect(function(Child)
			Models[Child] = nil
			local Entry = Entries[Child]
			if Entry then
				Remove(Entry)
			end
		end))
	end

	Tracker.NewThread(function()
		local Folder = workspace:WaitForChild("Zombies", 30)
		if Folder then
			WatchFolder(Folder)
		end
	end)

	--// Projection, the same hand-made projection as the player ESP
	local Inverse = CFrame.identity
	local HalfW, HalfH, Scale = 0, 0, 1
	local TanX, TanY, SecX, SecY = 1, 1, 1, 1

	local function ToScreen(Relative)
		local Depth = -Relative.Z
		return Vector2.new(HalfW + Relative.X / Depth * Scale, HalfH - Relative.Y / Depth * Scale)
	end

	-- both ends are in the camera's space already
	local function Segment(A, B)
		local DepthA, DepthB = -A.Z, -B.Z

		if DepthA <= NearPlane and DepthB <= NearPlane then
			return nil, nil
		end

		if DepthA <= NearPlane then
			A = A:Lerp(B, (NearPlane - DepthA) / (DepthB - DepthA))
		elseif DepthB <= NearPlane then
			B = B:Lerp(A, (NearPlane - DepthB) / (DepthA - DepthB))
		end

		return ToScreen(A), ToScreen(B)
	end

	local function MaybeVisible(Relative)
		local Depth = -Relative.Z

		if Depth < -CullRadius then
			return false
		end

		return math.abs(Relative.X) <= Depth * TanX + CullRadius * SecX
			and math.abs(Relative.Y) <= Depth * TanY + CullRadius * SecY
	end

	-- Half the size of every limb. A limb does not change size while it moves, so this is read a few times a second
	-- instead of every frame (at uneven times, so that everyone's do not fall in the same frame).
	local function Measure(Entry, Now)
		local Real = Game.HitboxRealSizes

		for Index, Part in Entry.Parts do
			-- an enlarged head (Hitbox Expander) still draws at its real size
			Entry.Halves[Index] = ((Real and Real[Part]) or Part.Size) * 0.5
		end

		Entry.MeasuredFor = Entry.Parts
		Entry.NextMeasure = Now + MeasureEvery * (0.75 + math.random() * 0.5)
	end

	local function FitBox(Entry, Now)
		if Entry.MeasuredFor ~= Entry.Parts or Now >= Entry.NextMeasure then
			Measure(Entry, Now)
		end

		local Halves, Frames = Entry.Halves, Entry.Frames
		-- the edges as x and y over the depth, turned into pixels at the end
		local MinX, MinY, MaxX, MaxY = math.huge, math.huge, -math.huge, -math.huge

		for Index, Part in Entry.Parts do
			local Relative = Inverse * Part.CFrame
			Frames[Index] = Relative

			local Centre = Relative.Position
			local Half = Halves[Index]
			local Across, Up, Back = Relative.XVector * Half.X, Relative.YVector * Half.Y, Relative.ZVector * Half.Z

			-- the eight corners, two at a time
			for Edge = 1, 4 do
				local Middle = if Edge <= 2 then Centre + Across else Centre - Across
				Middle = if Edge % 2 == 1 then Middle + Up else Middle - Up

				local A, B = Middle + Back, Middle - Back
				local DepthA, DepthB = -A.Z, -B.Z
				if DepthA <= NearPlane or DepthB <= NearPlane then
					return nil
				end

				local LeftX, RightX = A.X / DepthA, B.X / DepthB
				if LeftX > RightX then LeftX, RightX = RightX, LeftX end
				if LeftX < MinX then MinX = LeftX end
				if RightX > MaxX then MaxX = RightX end

				local LowY, HighY = A.Y / DepthA, B.Y / DepthB
				if LowY > HighY then LowY, HighY = HighY, LowY end
				if LowY < MinY then MinY = LowY end
				if HighY > MaxY then MaxY = HighY end
			end
		end

		if MinX == math.huge then
			return nil
		end

		return HalfW + MinX * Scale, HalfH - MaxY * Scale, HalfW + MaxX * Scale, HalfH - MinY * Scale
	end

	--// Pieces
	local function ToggleColor(Flag)
		local Toggle = States[Flag]
		return Toggle.Color.Value, 1 - Toggle.Color.Alpha
	end

	-- Which limb each joint moves with, and where in that limb it sits: the C1 of the motor, which follows every animation.
	-- The game never changes a C1, so this too is read a few times a second.
	local function FindJoints(Entry, Now)
		local Limbs, Offsets = Entry.JointLimbs, Entry.JointOffsets
		table.clear(Limbs)

		for Key, Joint in Joints do
			local Motor = Entry.Motors[Key]
			local Part = Motor and Motor.Part1
			local Index = Part and table.find(Entry.Parts, Part)

			if Index then
				Limbs[Key], Offsets[Key] = Index, Motor.C1.Position
			else
				Limbs[Key], Offsets[Key] = table.find(Entry.Parts, Entry.Named[Joint[1] ]), Vector3.zero
			end
		end

		-- the ends of the limbs are drawn to the part's centre
		for Key, Name in Ends do
			Limbs[Key], Offsets[Key] = table.find(Entry.Parts, Entry.Named[Name]), Vector3.zero
		end

		Entry.JointsFor = Entry.Parts
		Entry.NextJoints = Now + MeasureEvery * (0.75 + math.random() * 0.5)
	end

	-- the joints of the body being drawn, in the camera's space and on the screen
	local Spots, Points = {}, {}

	-- after FitBox, which leaves every limb's place in the camera's space in Entry.Frames
	local Strokes = {} -- the bones of the body being drawn, as Kit.Lines takes them

	local SmallBody = 60 -- pixels: a skeleton shorter than this is drawn without its black edges

	local function DrawSkeleton(Entry, Now, Color, Opacity, Bare)
		if Entry.JointsFor ~= Entry.Parts or Now >= Entry.NextJoints then
			FindJoints(Entry, Now)
		end

		table.clear(Spots)
		table.clear(Points)
		local Count = 0

		for Key, Index in Entry.JointLimbs do
			local Spot = Entry.Frames[Index] * Entry.JointOffsets[Key]
			Spots[Key] = Spot
			if -Spot.Z > NearPlane then
				Points[Key] = ToScreen(Spot)
			end
		end

		for _, Bone in Bones do
			local From, To = Bone[1], Bone[2]
			local A, B = Points[From], Points[To]

			if not (A and B) then
				A = nil
				if Spots[From] and Spots[To] then
					A, B = Segment(Spots[From], Spots[To])
				end
			end

			if A then
				Strokes[Count + 1], Strokes[Count + 2] = A, B
				Count += 2
			end
		end

		Kit.Lines(Strokes, Count, Color, Opacity, Bare)
	end

	--// One zombie
	local DefaultLayout = { Name = "Top", Distance = "Bottom", Item = "Bottom", Flags = "Right" }

	-- The text around one body, by side. The tables are kept: a body has up to a dozen lines and there are many bodies.
	local Sides = { Top = {}, Bottom = {}, Left = {}, Right = {} }
	local Lines, LineCount = {}, 0

	local function ClearSides()
		LineCount = 0
		for _, List in Sides do
			table.clear(List)
		end
	end

	-- Tag is "Name", "Info" or "Flag": ScreenGui ESP writes the last two in small capitals
	local function AddLine(Side, Text, Color, Opacity, Size, Tag)
		LineCount += 1
		local Line = Lines[LineCount]
		if not Line then
			Line = {}
			Lines[LineCount] = Line
		end

		Line[1], Line[2], Line[3], Line[4], Line[5] = Text, Color, Opacity, Size or Kit.TextSize, Tag
		table.insert(Sides[Side], Line)
	end

	-- one line of the text around a body, on the side the layout puts it
	local function Add(Layout, Key, ...)
		AddLine(Layout[Key] or DefaultLayout[Key], ...)
	end

	local function DistanceText(Entry)
		local Studs = math.round(Entry.Distance)
		if Entry.Studs ~= Studs then
			Entry.Studs, Entry.StudsText = Studs, string.format("%d studs", Studs)
		end
		return Entry.StudsText
	end

	local function Draw(Entry, Settings, Now)
		local Left, Top, Right, Bottom = FitBox(Entry, Now)
		if not Left or Right < 0 or Left > HalfW * 2 or Bottom < 0 or Top > HalfH * 2 then
			return
		end

		Left, Top = math.floor(Left) - 1, math.floor(Top) - 1
		Right, Bottom = math.ceil(Right) + 1, math.ceil(Bottom) + 1
		local Middle = (Left + Right) / 2

		Kit.Body(Entry)

		local Unusual = TagColors[Entry.Type.Tags[1] ]
		local Fade = Kit.Fade(Entry.Distance, Settings.MaxDistance)

		if Settings.Boxes then
			Kit.Box(Left, Top, Right, Bottom, Settings.BoxColor, Settings.BoxOpacity * Fade, Settings.BoxStyle, Settings.BoxFill)
		end

		if Settings.Skeleton then
			DrawSkeleton(Entry, Now, Settings.SkeletonColor, Settings.SkeletonOpacity * Fade, Bottom - Top < SmallBody)
		end

		-- the text goes on the sides picked in the preview on this tab, in the order the preview stacks it
		local Layout = Settings.Layout
		ClearSides()

		if Settings.Names then
			Add(Layout, "Name", KnownName(Entry, Now), Unusual or Settings.NameColor, Settings.NameOpacity * Fade, nil, "Name")
		end

		if Settings.Distance then
			Add(Layout, "Distance", DistanceText(Entry), Muted, Fade, nil, "Info")
		end

		if Settings.Type then
			local Text = Entry.Type.Label
			if StateOf(Entry, "Buried", Now) == true then
				Text ..= " (buried)"
			end
			Add(Layout, "Item", Text, Unusual or White, Fade, nil, "Info")
		end

		local Behavior = Settings.Chase and Behaviors[StateOf(Entry, "AgroState", Now)]
		if Behavior then
			Add(Layout, "Flags", Behavior[1], Behavior[2], Fade, math.max(Kit.TextSize - 3, 11), "Flag")
		end

		for Side, List in Sides do
			if #List > 0 then
				Kit.Side(Side, List, Left, Top, Right, Bottom, 0)
			end
		end
	end

	--// Hordes
	-- Zombies are linked when they stand within HordeLink studs of each other, and a group of linked zombies is a
	-- horde once it has HordeSize members. Searched a couple of times a second, the label follows the members every frame.
	-- Candidates come nearest first: two that differ by more than HordeLink in how far they are from you cannot be that
	-- close to each other, so each is only compared with the few that follow it.
	local Hordes = {}
	local NextHorde = 0
	local LastHordeAlert = -math.huge

	local function FindHordes(Candidates, Size)
		table.clear(Hordes)

		local Total = #Candidates
		local Parent = table.create(Total, 0)
		for Index = 1, Total do
			Parent[Index] = Index
		end

		local function Find(Index)
			while Parent[Index] ~= Index do
				Parent[Index] = Parent[Parent[Index] ]
				Index = Parent[Index]
			end
			return Index
		end

		local LinkSquared = HordeLink * HordeLink
		for A = 1, Total - 1 do
			local First = Candidates[A]
			local PositionA, Furthest = First.Position, First.Distance + HordeLink + 0.01
			for B = A + 1, Total do
				local Second = Candidates[B]
				if Second.Distance > Furthest then
					break
				end

				local Offset = Second.Position - PositionA
				if Offset:Dot(Offset) <= LinkSquared then
					local RootA, RootB = Find(A), Find(B)
					if RootA ~= RootB then
						Parent[RootA] = RootB
					end
				end
			end
		end

		local Groups = {}
		for Index, Entry in Candidates do
			local Root = Find(Index)
			local Group = Groups[Root]
			if not Group then
				Group = {}
				Groups[Root] = Group
			end
			table.insert(Group, Entry)
		end

		for _, Group in Groups do
			if #Group >= Size then
				table.insert(Hordes, Group)
			end
		end
	end

	local function DrawHordes(Settings, Origin)
		Kit.Body()

		local Closest, ClosestSize = math.huge, 0

		for _, Group in Hordes do
			local Sum, Alive = Vector3.zero, 0
			for _, Entry in Group do
				local Root = Entry.Root
				if Root and Root.Parent then
					Sum += Root.Position
					Alive += 1
				end
			end

			if Alive > 0 then
				local Centre = Sum / Alive
				local Distance = (Centre - Origin).Magnitude
				if Distance < Closest then
					Closest, ClosestSize = Distance, Alive
				end

				local Relative = Inverse * (Centre + Vector3.new(0, 8, 0))
				if -Relative.Z > NearPlane then
					local Point = ToScreen(Relative)
					local Text = string.format("HORDE x%d   %d studs", Alive, math.round(Distance))
					Kit.Text(Text, Point, HordeColor, 1, Kit.TextSize + 2)
				end
			end
		end

		return Closest, ClosestSize
	end

	--// Every frame
	local Settings = {}
	local Candidates, Previous = {}, {} -- the zombies in range, nearest first, this frame's and the last one's
	local Hidden = false

	-- How far you and a zombie can have moved towards each other since the start, at most. A zombie that was 100 studs
	-- past the range is left alone until this has grown by 100: most of them are far away and stay there.
	local Travelled = 0
	local LastOrigin, LastTime, LastRange = nil, 0, 0

	local function Look(Entry, Origin, Now)
		Entry.LookedAt = Now

		if Entry.Dirty and Now >= Entry.NextRebuild then
			Rebuild(Entry)
		end

		local Root = Entry.Root
		if Root and #Entry.Parts > 0 then
			local Position = Root.Position
			local Distance = (Position - Origin).Magnitude

			if Distance > Settings.MaxDistance then
				Entry.Skip = Travelled + math.min(Distance - Settings.MaxDistance, LongestSkip)
			elseif Root.Parent and Entry.Model.Parent then
				Entry.Position, Entry.Distance = Position, Distance
				table.insert(Candidates, Entry)
				return
			end
		end

		HideChams(Entry)
	end

	-- Candidates start out in last frame's order, which is nearly right: an insertion sort gets through that in one pass
	local function Arrange()
		for Index = 2, #Candidates do
			local Entry = Candidates[Index]
			local Distance = Entry.Distance
			local At = Index - 1

			while At > 0 and Candidates[At].Distance > Distance do
				Candidates[At + 1] = Candidates[At]
				At -= 1
			end

			if At + 1 ~= Index then
				Candidates[At + 1] = Entry
			end
		end
	end

	Tracker.Connection(RunService.RenderStepped:Connect(function()
		local Enabled = States["Visuals/Zombies/Enabled"].Value
		local Highlight = States["Visuals/Zombies/Highlight"].Value
		local Horde = States["Visuals/Zombies/Horde"].Value
		local Special = States["Visuals/Zombies/Special"].Value

		Kit.Begin()

		if not Enabled and not Highlight and not Horde and not Special then
			if not Hidden then
				for _, Entry in Entries do
					DestroyChams(Entry)
				end
				-- forgotten, so switching the warning back on can alert again
				table.clear(Hordes)
				table.clear(Candidates)
				Hidden = true
			end
			return
		end
		Hidden = false

		local Camera = workspace.CurrentCamera
		if not Camera then
			return
		end

		local Viewport = Camera.ViewportSize
		Inverse = Camera.CFrame:Inverse()
		HalfW, HalfH = Viewport.X / 2, Viewport.Y / 2
		TanY = math.tan(math.rad(Camera.FieldOfView) / 2)
		TanX = TanY * Viewport.X / math.max(Viewport.Y, 1)
		SecX, SecY = math.sqrt(1 + TanX * TanX), math.sqrt(1 + TanY * TanY)
		Scale = HalfH / TanY

		Settings.MaxDistance = States["Visuals/Zombies/MaxDistance"].Value
		Settings.MaxCount = States["Visuals/Zombies/MaxCount"].Value
		Settings.Boxes = States["Visuals/Zombies/Boxes"].Value
		Settings.BoxColor, Settings.BoxOpacity = ToggleColor("Visuals/Zombies/Boxes")
		Settings.BoxStyle = States["Visuals/Zombies/BoxStyle"].Value
		Settings.BoxFill = States["Visuals/Zombies/BoxFill"].Value
		Settings.Names = States["Visuals/Zombies/Names"].Value
		Settings.NameColor, Settings.NameOpacity = ToggleColor("Visuals/Zombies/Names")
		Settings.Skeleton = States["Visuals/Zombies/Skeleton"].Value
		Settings.SkeletonColor, Settings.SkeletonOpacity = ToggleColor("Visuals/Zombies/Skeleton")
		Settings.HighlightColor, Settings.HighlightOpacity = ToggleColor("Visuals/Zombies/Highlight")
		Settings.Type = States["Visuals/Zombies/Type"].Value
		Settings.Chase = States["Visuals/Zombies/Chase"].Value
		Settings.Distance = States["Visuals/Zombies/Distance"].Value
		Settings.ChamsWalls = States["Visuals/Zombies/ChamsWalls"].Value
		Settings.Layout = States["Visuals/Zombies/Layout"].Value

		local Mine = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		local Origin = if Mine then Mine.Position else Camera.CFrame.Position
		local Now = os.clock()

		if LastOrigin then
			Travelled += (Origin - LastOrigin).Magnitude + (Now - LastTime) * TopSpeed + math.max(Settings.MaxDistance - LastRange, 0)
		end
		LastOrigin, LastTime, LastRange = Origin, Now, Settings.MaxDistance

		-- every zombie in range, the rest is never projected. The ones of the last frame go first, in their order
		Candidates, Previous = Previous, Candidates
		table.clear(Candidates)

		for _, Entry in Previous do
			if not Entry.Gone then
				Look(Entry, Origin, Now)
			end
		end

		for Model in Models do
			local Entry = GetEntry(Model)
			if Entry.LookedAt ~= Now and Travelled >= Entry.Skip then
				Look(Entry, Origin, Now)
			end
		end

		Arrange()

		-- an unusual zombie is announced once, when it first comes in range
		if Special then
			for _, Entry in Candidates do
				if not Entry.Announced and #Entry.Type.Tags > 0 then
					Entry.Announced = true
					Base.Notify({
						Text = string.format("%s zombie nearby: %s  |  %d studs", table.concat(Entry.Type.Tags, ", "), Entry.Model.Name, math.round(Entry.Distance)),
						Icon = "info",
					})
				end
			end
		end

		if Horde then
			if Now >= NextHorde then
				NextHorde = Now + HordeEvery
				local HadHorde = #Hordes > 0
				FindHordes(Candidates, States["Visuals/Zombies/HordeSize"].Value)

				if not HadHorde and #Hordes > 0 and Now - LastHordeAlert >= HordeCooldown then
					LastHordeAlert = Now
					local Biggest = 0
					for _, Group in Hordes do
						Biggest = math.max(Biggest, #Group)
					end
					Base.Notify({ Text = string.format("Horde nearby: %d zombies close together", Biggest), Icon = "info" })
				end
			end
		elseif #Hordes > 0 then
			table.clear(Hordes)
		end

		-- the nearest MaxCount of the kinds Show Only asks for
		local Picked = 0
		for _, Entry in Candidates do
			Entry.Picked = Picked < Settings.MaxCount and ZombieKinds.Passes(Entry.Type)
			if Entry.Picked then
				Picked += 1
			end
		end

		-- only those are drawn and highlighted, farthest first, so that nearer ones are drawn over them
		for Index = #Candidates, 1, -1 do
			local Entry = Candidates[Index]

			if not Entry.Picked then
				HideChams(Entry)
				continue
			end

			local Visible = MaybeVisible(Inverse * Entry.Position)

			-- the adornments follow the limbs by themselves, so those off screen need nothing until they are back on it
			if not Highlight then
				HideChams(Entry)
			elseif Visible then
				UpdateChams(Entry, Settings)
			end

			if Enabled and Visible then
				Draw(Entry, Settings, Now)
			end
		end

		-- last, so that the horde labels are over the zombies they stand for
		if Horde then
			DrawHordes(Settings, Origin)
		end
	end))

	Base.OnCleanup(function()
		for _, Entry in Entries do
			Remove(Entry)
		end
		table.clear(Entries)
		table.clear(Models)
		table.clear(Hordes)
		table.clear(Candidates)
		table.clear(Previous)
	end)
end
end function __DIST.z()
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local Base = __DIST.load('d')
local Support = __DIST.load('b')
local Tracker = __DIST.load('t')
local Esp = __DIST.load('w')
local Game = __DIST.load('j')
local States = Base.Flags

local LocalPlayer = Players.LocalPlayer

local ScanEvery = 0.25 -- seconds between looks at the world, the frames in between only draw what was found
local MaxDraw = 250 -- marks drawn at most, the nearest ones win
local MaxAlerts = 3 -- notifications at once, the rest are folded into one line
local ListLines = 5 -- names in one list before the rest are counted
local ListReach = 80 -- pixels, marks this close sideways share a list

local ItemCategoryColors = {
	Weapons = Color3.fromRGB(255, 100, 100),
	Ammo = Color3.fromRGB(255, 205, 80),
	Attachments = Color3.fromRGB(90, 210, 255),
	Medical = Color3.fromRGB(90, 235, 140),
	Food = Color3.fromRGB(255, 150, 70),
	Clothing = Color3.fromRGB(185, 140, 255),
	Other = Color3.fromRGB(200, 210, 225),
}

local RarityColors = {
	Rare = Color3.fromRGB(255, 225, 90),
	Special = Color3.fromRGB(255, 95, 200),
	Legacy = Color3.fromRGB(255, 120, 40),
	Event = Color3.fromRGB(70, 235, 215),
}

-- The game registers every loot spot, searchable piece of furniture and placed deployable as an entity on a tagged
-- instance (Libraries/World, one tag per entity class). The entity holds the state the server syncs to us.
local NodeTag, GroupTag, DeployableTag = "Entity Loot Node", "Entity Loot Group", "Entity Deployable"

-- item Type -> the Category chip it belongs to (Configs/ItemData, the Type field the game's info panels show)
local TypeCategories = {
	Firearm = "Weapons", Melee = "Weapons", Explosive = "Weapons", ["Placed Explosive"] = "Weapons", Detonator = "Weapons",
	Ammo = "Ammo",
	Attachment = "Attachments",
	Medical = "Medical",
	Consumable = "Food",
	Backpack = "Clothing",
}

-- Configs/Globals CosmeticSlots: items worn in these slots are clothing
local ClothingSlots = { Accessory = true, Belt = true, Bottom = true, Hat = true, Top = true, Vest = true }

-- the item data marks the game's hover text turns into the Rare / Special / Legacy / Event labels
local RarityMarks = { Rare = "RareItem", Special = "SpecialItem", Legacy = "LegacyItem", Event = "EventItem" }

-- The game tells you of its events (crashes, convoys, camps and the like) by putting a marker on your map ("Add Map
-- Marker", Interface/Map.lua) and taking it off again ("Remove Map Marker"). Both are heard here by going in front of the
-- game's handlers, which sit in a table that is an upvalue of Network.Add. Which events you are told about is up to the
-- server. Ones announced before this ran are read back off the map: its position there is the world position, flattened.
local function FindEvents()
	local Events = {} -- [id] = { Name, Position, Flat }
	local Kit = Esp(States, Base.OnCleanup, 0)

	local function Clean(Text)
		Text = string.gsub(tostring(Text), "<[^>]->", "")
		Text = string.gsub(Text, "%s+", " ")
		return (string.match(Text, "^%s*(.-)%s*$"))
	end

	local function ReadMap(Add, Remove)
		local Markers, Corner, Span
		for _, Value in debug.getupvalues(Remove) do
			if type(Value) == "table" then
				Markers = Value
			end
		end
		for _, Value in debug.getupvalues(Add) do
			if typeof(Value) == "CFrame" then
				Corner = Value
			elseif typeof(Value) == "Vector3" then
				Span = Value
			end
		end

		if not Markers or not Corner or not Span then
			return
		end

		for Id, Marker in Markers do
			local Label = Marker:FindFirstChild("TextLabel")
			local At = Marker.Position
			local World = Corner:PointToWorldSpace(Vector3.new(At.X.Scale * Span.X, 0, At.Y.Scale * Span.Z))

			if Label and not Events[Id] then
				Events[Id] = { Name = Clean(Label.Text), Position = World, Flat = true }
			end
		end
	end

	Tracker.NewThread(function()
		local Handlers

		-- the event markers are read out of the map script's handlers, which takes upvalues
		if not Support.Upvalues then
			return
		end

		while not Handlers do
			for _, Value in debug.getupvalues(Game.Libraries.Network.Add) do
				if type(Value) == "table" and rawget(Value, "Add Map Marker") and rawget(Value, "Remove Map Marker") then
					Handlers = Value
					break
				end
			end

			if not Handlers then
				task.wait(2) -- the map's script has not loaded yet
			end
		end

		local Add, Remove = Handlers["Add Map Marker"], Handlers["Remove Map Marker"]

		local function Added(Id, Data, ...)
			pcall(function()
				Events[Id] = { Name = Clean(Data.MapText), Position = Data.WorldPosition, Flat = false }
			end)
			return Add(Id, Data, ...)
		end

		local function Removed(Id, ...)
			Events[Id] = nil
			return Remove(Id, ...)
		end

		Handlers["Add Map Marker"], Handlers["Remove Map Marker"] = Added, Removed

		Base.OnCleanup(function()
			if Handlers["Add Map Marker"] == Added then
				Handlers["Add Map Marker"] = Add
			end
			if Handlers["Remove Map Marker"] == Removed then
				Handlers["Remove Map Marker"] = Remove
			end
		end)

		local Ok, Problem = pcall(ReadMap, Add, Remove)
		if not Ok then
			warn("[Stratos] event finder: could not read the map: " .. tostring(Problem))
		end
	end)

	-- where an event is as seen from here: one read off the map has no height, so it is put level with the camera
	local function Where(Event, Camera)
		local Position = Event.Position
		if Event.Flat then
			Position = Vector3.new(Position.X, Camera.CFrame.Position.Y, Position.Z)
		end

		local Mine = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		return Position, (Position - (if Mine then Mine.Position else Camera.CFrame.Position)).Magnitude
	end

	if Kit.Ready then
		Tracker.Connection(RunService.RenderStepped:Connect(function()
			Kit.Clear()

			local Toggle = States["World/Events/Markers"]
			local Camera = workspace.CurrentCamera
			if not Toggle.Value or not Camera or not next(Events) then
				return
			end

			Kit.Begin()

			local Color, Opacity = Toggle.Color.Value, 1 - Toggle.Color.Alpha
			for _, Event in Events do
				local Position, Distance = Where(Event, Camera)
				local Point = Camera:WorldToViewportPoint(Position)

				if Point.Z > 0 then
					Kit.Stack({ { Event.Name, Color }, { `{math.round(Distance)} st`, Color } }, Point.X, Point.Y, Opacity, true)
				end
			end
		end))
	end

	Tracker.NewThread(function()
		while true do
			task.wait(0.5)

			local Camera = workspace.CurrentCamera
			if not States["World/Events/List"].Value or not Base.EventCard or not Camera then
				continue
			end

			local List = {}
			for _, Event in Events do
				local _, Distance = Where(Event, Camera)
				table.insert(List, { Event.Name, `{math.round(Distance)} st`, nil, Distance })
			end

			table.sort(List, function(A, B)
				return A[4] < B[4]
			end)

			Base.EventCard:Set(if #List > 0 then { Rows = List } else nil)
		end
	end)
end

return function(self)
	FindEvents()

	local Entities = Game.Libraries.Entities

	local ItemData
	pcall(function()
		ItemData = Game.Configs.ItemData
	end)

	local function CategoryOf(Data)
		if not Data then
			return "Other"
		end
		if Data.SubType == "Magazine" then
			return "Ammo"
		end
		if Data.EquipSlot and ClothingSlots[Data.EquipSlot] then
			return "Clothing"
		end
		return TypeCategories[Data.Type] or "Other"
	end

	-- the color for an item: a rare one has its own, the rest go by kind
	local function ColorOf(Data, Fallback, ByCategory)
		if not ByCategory then
			return Fallback
		end

		local Rarity
		if Data then
			for Option, Field in RarityMarks do
				if Data[Field] then
					Rarity = Option
					break
				end
			end
		end

		return (Rarity and RarityColors[Rarity]) or ItemCategoryColors[CategoryOf(Data)] or Fallback
	end

	local function PassesFilters(Data, Rarities, Categories)
		if not Categories[CategoryOf(Data)] then
			return false
		end

		local Marked = false
		if Data then
			for Option, Field in RarityMarks do
				if Data[Field] then
					Marked = true
					if Rarities[Option] then
						return true
					end
				end
			end
		end

		return not Marked and Rarities.Normal == true
	end

	-- the Watchlist box, "m4a1, medkit": each word matches any item whose name has it in
	local function WatchWords()
		local Words = {}
		for Piece in string.gmatch(string.lower(States["World/Loot/Watchlist"].Value or ""), "[^,]+") do
			local Word = string.match(Piece, "^%s*(.-)%s*$")
			if Word ~= "" then
				table.insert(Words, Word)
			end
		end
		return Words
	end

	local function IsWatched(Name, Words)
		-- no watchlist, the usual case: nothing to lower case for every item of every scan
		if not Words[1] then
			return false
		end

		local Lower = string.lower(Name)
		for _, Word in Words do
			if string.find(Lower, Word, 1, true) then
				return true
			end
		end
		return false
	end

	--// Index
	-- Tagged instances are kept in sets as they come and go, so a scan never walks the whole map. Only the ones in
	-- workspace count: the map's stored copies carry the same tags.
	local Tagged = { [NodeTag] = {}, [GroupTag] = {}, [DeployableTag] = {} }

	for Tag, Set in Tagged do
		local function Add(Instance)
			if Instance:IsDescendantOf(workspace) then
				-- what class it is never changes, so it is asked once here and not by every scan
				Set[Instance] = Instance:IsA("BasePart")
			end
		end

		for _, Instance in CollectionService:GetTagged(Tag) do
			Add(Instance)
		end

		Tracker.Connection(CollectionService:GetInstanceAddedSignal(Tag):Connect(Add))
		Tracker.Connection(CollectionService:GetInstanceRemovedSignal(Tag):Connect(function(Instance)
			Set[Instance] = nil
		end))
	end

	-- the live entity for an instance, nil until the server has answered for it or once it is gone
	local function EntityOf(Instance)
		local Entity = Entities:Find(Instance)
		if Entity and not Entity.Destroyed and Entity.GetState then
			return Entity
		end
		return nil
	end

	local function PartOf(Instance)
		if Instance:IsA("BasePart") then
			return Instance
		end
		if Instance:IsA("Model") then
			return Instance.PrimaryPart or Instance:FindFirstChildWhichIsA("BasePart", true)
		end
		return nil
	end

	local function DisplayName(Name)
		local Data = ItemData and ItemData[Name]
		return Data and Data.DisplayName or Name, Data
	end

	-- placed charges are named after the item's DeployableModelName, not the item (ItemInitializers/Placed Explosive)
	local DeployableNames = {}
	pcall(function()
		for _, Data in ItemData do
			if type(Data) == "table" and type(Data.DeployableModelName) == "string" and Data.DisplayName then
				DeployableNames[Data.DeployableModelName] = Data.DisplayName
			end
		end
	end)

	--// Scan
	-- Builds the list of marks to draw, watched items first and then nearest first:
	-- { Part, Label, Color, Opacity, Distance, Loot, Watched }.
	-- Mark tables are reused.
	local Marks, MarkCount = {}, 0
	local Alerted = {}

	local function AddMark(Part, Label, Color, Opacity, Distance, Loot, Watched)
		MarkCount += 1
		local Mark = Marks[MarkCount]
		if not Mark then
			Mark = {}
			Marks[MarkCount] = Mark
		end
		Mark.Part, Mark.Label, Mark.Color, Mark.Opacity, Mark.Distance, Mark.Loot = Part, Label, Color, Opacity, Distance, Loot
		Mark.Watched = Watched == true
	end

	local function ToggleColor(Flag)
		local Toggle = States[Flag]
		return Toggle.Color.Value, 1 - Toggle.Color.Alpha
	end

	local function Scan()
		MarkCount = 0

		local Enabled = States["World/Loot/Enabled"].Value
		local ShowContainers = Enabled and States["World/Loot/Containers"].Value
		local ShowItems = Enabled and States["World/Loot/Items"].Value
		local ShowDeployables = States["World/Deployables"].Value
		local Alert = States["World/Loot/Alert"].Value
		local ShowCorpses = States["World/Corpses"].Value

		if not (ShowContainers or ShowItems or ShowDeployables or ShowCorpses or Alert) then
			return
		end

		local Camera = workspace.CurrentCamera
		local Mine = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		local Origin = if Mine then Mine.Position elseif Camera then Camera.CFrame.Position else nil
		if not Origin then
			return
		end

		local MaxDistance = States["World/Loot/MaxDistance"].Value
		local AlertRange = States["World/Loot/AlertRange"].Value
		local Rarities = States["World/Loot/Rarity"].Value or {}
		local Categories = States["World/Loot/Category"].Value or {}

		-- items: every loot node holds the items on it in its DrawItems state, keyed by item id, each with the item's
		-- Name (and BagEmpty for bags). The node draws each one as a model kept in LootModels under the same id, which
		-- is unparented while it is being picked up.
		if ShowItems or Alert then
			local Reach = math.max(if ShowItems then MaxDistance else 0, if Alert then AlertRange else 0)
			local ItemColor, ItemOpacity = ToggleColor("World/Loot/Items")
			local ByCategory = States["World/Loot/CategoryColors"].Value
			local Words = WatchWords()
			local WatchColor = States["World/Loot/WatchColor"].Value
			local NewAlerts, Extra = {}, 0

			for Node, Solid in Tagged[NodeTag] do
				if not Solid or (Node.Position - Origin).Magnitude > Reach + 10 then
					continue
				end

				local Entity = EntityOf(Node)
				local Items = Entity and Entity:GetState("DrawItems")
				if type(Items) ~= "table" then
					continue
				end

				local Models = Entity.LootModels or {}
				for Key, Item in Items do
					if type(Item) ~= "table" or type(Item.Name) ~= "string" then
						continue
					end

					local Model = Models[Key]
					if Model and not Model.Parent then
						continue
					end

					local Part = Model and Model.PrimaryPart or Node
					local Distance = (Part.Position - Origin).Magnitude
					local Name, Data = DisplayName(Item.Name)

					-- a watched item shows whatever the filters say
					local Watched = IsWatched(Name, Words)
					if not Watched and not PassesFilters(Data, Rarities, Categories) then
						continue
					end

					if ShowItems and Distance <= MaxDistance then
						local Color = if Watched then WatchColor else ColorOf(Data, ItemColor, ByCategory)
						AddMark(Part, if Item.BagEmpty == true then Name .. " (empty)" else Name, Color, ItemOpacity, Distance, true, Watched)
					end

					if Alert and Distance <= AlertRange then
						local Id = tostring(Entity.Id) .. tostring(Key)
						if not Alerted[Id] then
							Alerted[Id] = true
							if #NewAlerts < MaxAlerts then
								table.insert(NewAlerts, `{Name} nearby ({math.floor(Distance)} studs)`)
							else
								Extra += 1
							end
						end
					end
				end
			end

			for _, Text in NewAlerts do
				Base.Notify({ Text = Text, Icon = "search" })
			end
			if Extra > 0 then
				Base.Notify({ Text = `{Extra} more items nearby`, Icon = "search" })
			end
		end

		-- containers: what is inside is only sent when one is opened, so they are all marked
		if ShowContainers then
			local Color, Opacity = ToggleColor("World/Loot/Containers")

			for Group in Tagged[GroupTag] do
				local Part = Group:IsA("Model") and Group.PrimaryPart
				if not Part then
					continue
				end

				local Distance = (Part.Position - Origin).Magnitude
				local Entity = Distance <= MaxDistance and EntityOf(Group)
				if not Entity then
					continue
				end

				local Interactable = Entity.Interactable
				local Label = Interactable and Interactable.VicinityTitle or "Container"
				if Entity:GetState("Locked") == true then
					Label ..= " (locked)"
				end

				AddMark(Part, Label, Color, Opacity, Distance, true)
			end
		end

		if ShowDeployables then
			local Color, Opacity = ToggleColor("World/Deployables")

			for Deployable in Tagged[DeployableTag] do
				local Part = PartOf(Deployable)
				if not Part then
					continue
				end

				local Distance = (Part.Position - Origin).Magnitude
				if Distance <= MaxDistance and EntityOf(Deployable) then
					AddMark(Part, DeployableNames[Deployable.Name] or (DisplayName(Deployable.Name)), Color, Opacity, Distance)
				end
			end
		end

		-- bodies lie in workspace.Corpses (Classes/Players.lua)
		local Corpses = ShowCorpses and workspace:FindFirstChild("Corpses")
		if Corpses then
			local Color, Opacity = ToggleColor("World/Corpses")

			for _, Corpse in Corpses:GetChildren() do
				local Part = PartOf(Corpse)
				if not Part then
					continue
				end

				local Distance = (Part.Position - Origin).Magnitude
				if Distance <= MaxDistance then
					AddMark(Part, if Players:FindFirstChild(Corpse.Name) then `{Corpse.Name}'s body` else "Corpse", Color, Opacity, Distance)
				end
			end
		end

		-- watched first, then nearest first: the draw cap drops the far ones, and a list is headed by what matters
		for Index = MarkCount + 1, #Marks do
			Marks[Index].Part = nil
		end
		local Sorted = table.move(Marks, 1, MarkCount, 1, {})
		table.sort(Sorted, function(A, B)
			if A.Watched ~= B.Watched then
				return A.Watched
			end
			return A.Distance < B.Distance
		end)
		table.move(Sorted, 1, MarkCount, 1, Marks)
	end

	Tracker.NewThread(function()
		while true do
			local Ok, Error = pcall(Scan)
			if not Ok then
				MarkCount = 0
				warn("[Stratos] loot ESP:", Error)
			end
			task.wait(ScanEvery)
		end
	end)

	--// Draw
	-- The same drawing kit as the player ESP (Core/Esp). Marks that would write over each other share one list: the
	-- loot of a shelf reads top to bottom instead of as a pile of names.
	local Kit = Esp(States, Base.OnCleanup, 0)

	if not Kit.Ready then
		warn("[Stratos] loot ESP: this executor cannot draw, nothing will be shown")
		return
	end

	Base.OnCleanup(function()
		MarkCount = 0
		table.clear(Marks)
	end)

	local Shown = {} -- { Mark, X, Y, Distance, Opacity } of the marks on screen this frame, nearest first
	local Lists, ListCount = {}, 0

	local function AddLine(List, Text, Color)
		List.Used += 1
		local Line = List.Lines[List.Used]
		if not Line then
			Line = {}
			List.Lines[List.Used] = Line
		end
		Line[1], Line[2] = Text, Color
	end

	-- puts a mark's name in the list near it, or starts one
	local function AddToList(X, Y, Mark, Distance, Color, Opacity, Height)
		local List

		for Index = 1, ListCount do
			local Other = Lists[Index]
			if math.abs(Other.X - X) < ListReach and math.abs(Other.Y - Y) < Height then
				List = Other
				break
			end
		end

		if not List then
			ListCount += 1
			List = Lists[ListCount]
			if not List then
				List = { Lines = {} }
				Lists[ListCount] = List
			end

			List.X, List.Y, List.Used, List.Extra, List.Opacity = X, Y, 0, 0, Opacity
		end

		if List.Used < ListLines then
			-- written out again only when the name or the number of studs is another one
			local Studs = math.floor(Distance)
			if Mark.Studs ~= Studs or Mark.Named ~= Mark.Label then
				Mark.Studs, Mark.Named, Mark.Text = Studs, Mark.Label, `{Mark.Label} [{Studs}]`
			end
			AddLine(List, Mark.Text, Color)
		else
			List.Extra += 1
		end
	end

	Tracker.Connection(RunService.RenderStepped:Connect(function()
		Kit.Clear()

		local Camera = workspace.CurrentCamera
		if MarkCount == 0 or not Camera then
			return
		end

		Kit.Begin()

		local LootNames = States["World/Loot/Names"].Value
		local Range = States["World/Loot/MaxDistance"].Value

		local Mine = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		local Origin = if Mine then Mine.Position else Camera.CFrame.Position

		-- projected by hand, the same maths as Camera:WorldToViewportPoint, which is a call into the engine per mark
		local Viewport = Camera.ViewportSize
		local Inverse = Camera.CFrame:Inverse()
		local HalfW, HalfH = Viewport.X / 2, Viewport.Y / 2
		local Scale = HalfH / math.tan(math.rad(Camera.FieldOfView) / 2)

		local Total = 0

		for Index = 1, MarkCount do
			if Total >= MaxDraw then
				break
			end

			local Mark = Marks[Index]
			local Part = Mark.Part
			if not Part then
				continue
			end

			local Position = Part.Position
			local Relative = Inverse * Position
			local Depth = -Relative.Z
			if Depth <= 0.1 then
				continue
			end

			local X, Y = HalfW + Relative.X / Depth * Scale, HalfH - Relative.Y / Depth * Scale
			if X < 0 or X > Viewport.X or Y < 0 or Y > Viewport.Y then
				continue
			end

			-- an item being picked up has its model unparented, the part keeps its parent. Asked last: most marks are
			-- behind or beside you and are never asked
			if not Part:IsDescendantOf(workspace) then
				continue
			end

			Total += 1
			local Entry = Shown[Total]
			if not Entry then
				Entry = {}
				Shown[Total] = Entry
			end

			Entry.Mark, Entry.X, Entry.Y = Mark, X, Y
			Entry.Distance = (Position - Origin).Magnitude
			Entry.Opacity = Mark.Opacity * Kit.Fade(Entry.Distance, Range)
		end

		-- the dots, farthest first
		for Index = Total, 1, -1 do
			local Entry = Shown[Index]
			Kit.Body(Entry.Mark)
			Kit.Dot(Entry.X, Entry.Y, Entry.Mark.Color, Entry.Opacity)
		end

		-- the names, nearest first so that the nearest heads each list
		Kit.Body()
		ListCount = 0

		for Index = 1, Total do
			local Entry = Shown[Index]
			local Mark = Entry.Mark

			-- Show Names only covers loot, deployables and bodies always carry their name
			if LootNames or not Mark.Loot then
				AddToList(Entry.X, Entry.Y, Mark, Entry.Distance, Mark.Color, Entry.Opacity, Kit.TextSize * 2.5)
			end
		end

		for Index = ListCount, 1, -1 do
			local List = Lists[Index]

			if List.Extra > 0 then
				AddLine(List, `+{List.Extra} more`, Color3.fromRGB(210, 210, 210))
			end

			Kit.Stack(List.Lines, List.X, List.Y - 5, List.Opacity, true, List.Used)
		end
	end))
end
end function __DIST.A()
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Base = __DIST.load('d')
local Support = __DIST.load('b')
local Tracker = __DIST.load('t')
local Game = __DIST.load('j')
local States = Base.Flags

local White = Color3.new(1, 1, 1)

-- The game's Lighting library writes Lighting, its ColorCorrection, SunRays, Bloom, Atmosphere and the terrain Clouds
-- from a Heartbeat stepper (every frame on Ultra, down to every 10s on Low). The water check writes WaterBlur and
-- UnderWater on Stepped. Both run before rendering, so every value here is written again right before the frame is
-- drawn (render step priority Last), and the game's own value is kept to put back.
return function(self)
	local LightingLib = Game.Libraries.Lighting
	local Cameras = Game.Libraries.Cameras
	local UserSettings = Game.Libraries.UserSettings

	-- [Object][Property] = { Original, Written, Asked, Frame }
	local Overrides = {}
	local Frame = 0

	-- Value is the value to write, or a function of the game's own value. Whatever differs from what was written last
	-- frame was written by the game, so that becomes the value to restore
	local function Set(Object, Property, Value)
		local Props = Overrides[Object]
		if not Props then
			Props = {}
			Overrides[Object] = Props
		end

		local Current = Object[Property]
		local Entry = Props[Property]

		if not Entry then
			Entry = { Original = Current }
			Props[Property] = Entry
		elseif Current ~= Entry.Written then
			Entry.Original = Current
		end

		if type(Value) == "function" then
			Value = Value(Entry.Original)
		end

		-- floats come back rounded, so what is there is read back once and what was asked for is kept beside it: comparing
		-- the two would write the same value again every frame
		if Current ~= Entry.Written or Value ~= Entry.Asked then
			if Current ~= Value then
				Object[Property] = Value
				Current = Object[Property]
			end
			Entry.Written, Entry.Asked = Current, Value
		end
		Entry.Frame = Frame
	end

	-- puts back what the game had, unless the game already wrote something new
	local function Release(Object, Property, Entry)
		pcall(function()
			if Object[Property] == Entry.Written then
				Object[Property] = Entry.Original
			end
		end)

		Overrides[Object][Property] = nil
		if next(Overrides[Object]) == nil then
			Overrides[Object] = nil
		end
	end

	-- everything not set again this frame was turned off
	local function ReleaseStale()
		for Object, Props in Overrides do
			for Property, Entry in Props do
				if Entry.Frame ~= Frame then
					Release(Object, Property, Entry)
				end
			end
		end
	end

	local function ReleaseAll()
		for Object, Props in Overrides do
			for Property, Entry in Props do
				Release(Object, Property, Entry)
			end
		end
	end

	-- post effects can sit in Lighting or the camera (the damage blur is made in Lighting and destroyed after)
	local function Disable(Effect)
		Set(Effect, "Enabled", false)
	end

	-- the post effects the toggles turn off, found in one pass over Lighting and the camera instead of one pass each
	local EffectFlags = {
		BlurEffect = "World/NoBlur",
		DepthOfFieldEffect = "World/NoBlur",
		BloomEffect = "World/NoBloom",
		SunRaysEffect = "World/NoSunRays",
	}
	local WaterEffects = { "WaterBlur", "UnderWater" }
	local FieldNames = { "FP Camera FoV", "TP Camera FoV" }
	local Holders = {}

	local function DisableEffects()
		Holders[1], Holders[2] = Lighting, workspace.CurrentCamera

		for Index = 1, 2 do
			local Holder = Holders[Index]
			if Holder then
				for _, Child in Holder:GetChildren() do
					local Flag = EffectFlags[Child.ClassName]
					if Flag and States[Flag].Value then
						Disable(Child)
					end
				end
			end
		end
	end

	--@ custom time
	-- SetMode(Mode, Minutes) pins the time the game lights the world for (the main menu uses it). Its upvalues are the
	-- pinned time, the mode (nil in game, the menu sets its own) and the stepper. Pinning the time makes the game build
	-- the whole profile (sun, colors, fog) for that hour instead of only moving the sun.
	local PinnedTime = nil

	local function ReadMode()
		local Ok, Pinned, Mode = pcall(function()
			return debug.getupvalue(LightingLib.SetMode, 1), debug.getupvalue(LightingLib.SetMode, 2)
		end)

		if Ok and (Pinned == nil or type(Pinned) == "number") and (Mode == nil or type(Mode) == "string") then
			return true, Pinned, Mode
		end

		return false
	end

	local function UpdateTime()
		local Valid, Pinned, Mode = ReadMode()
		local Wanted = States["World/CustomTime"].Value and (States["World/TimeOfDay"].Value * 60) % 1440 or nil

		-- only in game: the menu scenes pin a mode and a time of their own
		if not Valid or Mode ~= nil then
			PinnedTime = nil
			return
		end

		if Wanted and Pinned ~= Wanted then
			LightingLib:SetMode(nil, Wanted)
			PinnedTime = Wanted
		elseif not Wanted and PinnedTime and Pinned == PinnedTime then
			LightingLib:SetMode(nil, nil)
			PinnedTime = nil
		end
	end

	--@ camera shake
	-- The character camera has two springs it adds on top of the view: one pushed by Flinch (bullets passing close,
	-- explosions) and one pushed by jumping, vaulting and landing. Both rest at zero, so they are held there right
	-- before the camera steps (its render step is at priority 10).
	local function ShakeSprings()
		local Camera = Cameras:GetCamera("Character")
		if not Camera then
			return
		end

		local Bob, Flinch

		local Ok, Value = pcall(debug.getupvalue, Camera.GetAnimationSpringValue, 1)
		if Ok and type(Value) == "table" and type(Value.SnapTo) == "function" then
			Bob = Value
		end

		local Found, Upvalues = pcall(debug.getupvalues, Camera.Flinch)
		if Found then
			for _, Upvalue in Upvalues do
				if type(Upvalue) == "table" and typeof(rawget(Upvalue, "p")) == "Vector3" and typeof(rawget(Upvalue, "v")) == "Vector3" then
					Flinch = Upvalue
				end
			end
		end

		return Bob, Flinch
	end

	local Bob, FlinchSpring

	RunService:BindToRenderStep("Stratos No Shake", 9, function()
		-- No Flinch (Movement tab) holds only the flinch spring, No Camera Shake both
		local Shake, Flinched = States["World/NoShake"].Value, false
		if not Shake and not Flinched then
			return
		end

		if not Bob or not FlinchSpring then
			Bob, FlinchSpring = ShakeSprings()
		end

		if Bob and Shake then
			Bob:SnapTo()
		end

		if FlinchSpring then
			FlinchSpring.p = Vector3.zero
			FlinchSpring.v = Vector3.zero
		end
	end)

	--@ players on the map
	-- the map has a view of its own for staff that marks every character (Interface/Map.lua EnableGodview), switched on
	-- and off here
	local Godview = false

	Tracker.NewThread(function()
		while true do
			local Wanted = States["Visuals/Players/Map"].Value

			if Wanted ~= Godview then
				local Ok, Problem = pcall(function()
					local Map = Game.Interface.Map
					if Wanted then
						Map:EnableGodview()
					else
						Map:DisableGodview()
					end
				end)

				if Ok then
					Godview = Wanted
				else
					warn("[Stratos] players on map: " .. tostring(Problem))
					task.wait(5)
				end
			end

			task.wait(0.5)
		end
	end)

	Base.OnCleanup(function()
		if Godview then
			pcall(function()
				Game.Interface.Map:DisableGodview()
			end)
		end
	end)

	--@ everything written over the game
	local Switches = {
		"World/Fullbright", "World/NoShadows", "World/CustomTime", "World/NoFog", "World/Fog/Custom", "World/SkyColor",
		"World/NoClouds", "World/Clouds/Custom", "World/NoSunMoon", "World/ColorTint", "World/NoBlur", "World/NoBloom",
		"World/NoSunRays", "World/NoWater", "World/NoDamageFlash", "World/FOV/Enabled",
	}
	-- sliders that do something on their own, 0 leaves the game's value alone
	local Amounts = { "World/Exposure", "World/Brightness", "World/Contrast", "World/Saturation" }

	local function AnythingOn()
		for _, Flag in Switches do
			if States[Flag].Value then
				return true
			end
		end
		for _, Flag in Amounts do
			if States[Flag].Value ~= 0 then
				return true
			end
		end
		return false
	end

	-- A property is set once a frame, so everything that touches one is folded into its single write: Fullbright
	-- first (by its strength), then the slider on top. These work out one property each from the game's own value and the
	-- settings of this frame, which Light reads
	local Strength, Exposure, Brightness, Contrast, Saturation = 0, 0, 0, 0, 0
	local LightColor, Tint = White, nil

	local function LitColor(Original)
		return Original:Lerp(LightColor, Strength)
	end
	local function LitBrightness(Original)
		return math.max(Original, 2 * Strength)
	end
	local function LitExposure(Original)
		return Original + (math.max(Original, 0) - Original) * Strength + Exposure
	end
	local function GradeBrightness(Original)
		return Original + (math.max(Original, 0) - Original) * Strength + Brightness
	end
	local function GradeContrast(Original)
		return Original + (math.min(Original, 0) - Original) * Strength + Contrast
	end
	local function GradeTint(Original)
		return if Tint.Value then Tint.Color.Value else Original:Lerp(White, Strength)
	end
	local function GradeSaturation(Original)
		return math.clamp(Original + Saturation, -1, 1)
	end

	local function Light(Correction)
		local Full = States["World/Fullbright"]
		Strength = if Full.Value then States["World/Fullbright/Strength"].Value / 100 else 0
		Exposure = States["World/Exposure"].Value

		if Full.Value then
			LightColor = Full.Color.Value
			Set(Lighting, "Ambient", LitColor)
			Set(Lighting, "OutdoorAmbient", LitColor)
			Set(Lighting, "Brightness", LitBrightness)
		end

		if Full.Value or Exposure ~= 0 then
			Set(Lighting, "ExposureCompensation", LitExposure)
		end

		if not Correction then
			return
		end

		Brightness = States["World/Brightness"].Value
		Contrast = States["World/Contrast"].Value
		Saturation = States["World/Saturation"].Value
		Tint = States["World/ColorTint"]

		-- a dark grade darkens the night as much as the light does, so Fullbright lifts it too
		if Full.Value or Brightness ~= 0 then
			Set(Correction, "Brightness", GradeBrightness)
		end

		if Full.Value or Contrast ~= 0 then
			Set(Correction, "Contrast", GradeContrast)
		end

		if Full.Value or Tint.Value then
			Set(Correction, "TintColor", GradeTint)
		end

		if Saturation ~= 0 then
			Set(Correction, "Saturation", GradeSaturation)
		end
	end

	local function Sky()
		local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
		local NoFog = States["World/NoFog"].Value

		if NoFog then
			Set(Lighting, "FogEnd", 1e6)
			Set(Lighting, "FogStart", 1e6)
		end

		if Atmosphere then
			if NoFog then
				Set(Atmosphere, "Density", 0)
				Set(Atmosphere, "Haze", 0)
			elseif States["World/Fog/Custom"].Value then
				Set(Atmosphere, "Density", States["World/Fog/Density"].Value / 100)
				Set(Atmosphere, "Haze", States["World/Fog/Haze"].Value)
			end

			local Tint = States["World/SkyColor"]
			if Tint.Value then
				Set(Atmosphere, "Color", Tint.Color.Value)
				Set(Atmosphere, "Decay", Tint.Color.Value)
			end
		end

		local Clouds = workspace.Terrain:FindFirstChildOfClass("Clouds")
		if Clouds then
			local Custom = States["World/Clouds/Custom"]
			if States["World/NoClouds"].Value then
				Set(Clouds, "Enabled", false)
			elseif Custom.Value then
				Set(Clouds, "Enabled", true)
				Set(Clouds, "Cover", States["World/Clouds/Cover"].Value / 100)
				Set(Clouds, "Density", States["World/Clouds/Density"].Value / 100)
				Set(Clouds, "Color", Custom.Color.Value)
			end
		end

		-- the game swaps the sky with the area, the one left behind is put back by ReleaseStale
		if States["World/NoSunMoon"].Value then
			local Box = Lighting:FindFirstChildOfClass("Sky")
			if Box then
				Set(Box, "CelestialBodiesShown", false)
			end
		end
	end

	-- Being hit adds a grade and a blur of its own that fade out (Classes/Characters.lua damageEffect). Neither is
	-- named, so they carry the class's default name, which for the grade is also the name of the game's own one
	local DamageNames = {
		ColorCorrectionEffect = { ColorCorrection = true, ColorCorrectionEffect = true },
		BlurEffect = { Blur = true, BlurEffect = true },
	}

	local function DisableDamageFlash(Correction)
		for _, Child in Lighting:GetChildren() do
			local Names = DamageNames[Child.ClassName]
			if Names and Names[Child.Name] and Child ~= Correction then
				Disable(Child)
			end
		end
	end

	RunService:BindToRenderStep("Stratos Lighting", Enum.RenderPriority.Last.Value, function()
		-- nothing on and nothing written by an earlier frame: the common case costs a few reads
		if next(Overrides) == nil and not PinnedTime and not AnythingOn() then
			return
		end

		Frame += 1

		-- the pinned time is only read from the game when it matters: it is wanted, or it was pinned by this
		if PinnedTime or States["World/CustomTime"].Value then
			pcall(UpdateTime)
		end

		-- the game's own grade is the first of that name, anything added later comes after it
		local Correction = Lighting:FindFirstChild("ColorCorrection")

		Light(Correction)
		Sky()

		if States["World/NoShadows"].Value then
			Set(Lighting, "GlobalShadows", false)
		end

		-- the game pins its own time, this only covers the static configs that ignore it
		if States["World/CustomTime"].Value and PinnedTime then
			Set(Lighting, "ClockTime", PinnedTime / 60)
		end

		if States["World/NoBlur"].Value or States["World/NoBloom"].Value or States["World/NoSunRays"].Value then
			DisableEffects()
		end

		if States["World/NoDamageFlash"].Value then
			DisableDamageFlash(Correction)
		end

		if States["World/NoWater"].Value then
			for _, Name in WaterEffects do
				local Effect = Lighting:FindFirstChild(Name)
				if Effect and Effect:IsA("PostEffect") then
					Disable(Effect)
				end
			end
		end

		-- The camera reads the FoV settings every frame and zooms from them when aiming, so writing the setting
		-- (locally, the server copy is not touched) moves the base and keeps the aim zoom working
		if States["World/FOV/Enabled"].Value then
			local Amount = States["World/FOV/Amount"].Value

			for _, Name in FieldNames do
				local Config = UserSettings:GetSettingConfig(Name)
				if type(Config) == "table" and type(Config.Value) == "number" then
					Set(Config, "Value", Amount)
				end
			end
		end

		ReleaseStale()
	end)

	Base.OnCleanup(function()
		RunService:UnbindFromRenderStep("Stratos Lighting")
		RunService:UnbindFromRenderStep("Stratos No Shake")
		ReleaseAll()

		local Valid, Pinned, Mode = ReadMode()
		if PinnedTime and Valid and Mode == nil and Pinned == PinnedTime then
			pcall(LightingLib.SetMode, LightingLib, nil, nil)
		end
		PinnedTime = nil
	end)
end
end function __DIST.B()
local RunService = game:GetService("RunService")
local Base = __DIST.load('d')
local Game = __DIST.load('j')
local Skins = __DIST.load('q')
local States = Base.Flags

local StepName = "Stratos Cosmetics"

-- What hides hair, a face or a texture. As good as 1 to the eye, but not the 1 the game hides those with, so that the game
-- hiding one meanwhile can be told apart and is what is given back
local Unseen = 0.9995

-- the limbs, as the game names them (Libraries/Wardrobe.lua). The character object has no list of them: the animator
-- keeps one, but the model itself is all that is needed.
local LimbNames = {
	"Head", "LowerTorso", "UpperTorso", "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperArm", "LeftLowerArm",
	"LeftHand", "RightUpperLeg", "RightLowerLeg", "RightFoot", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
}

-- All of this is drawn on this client only.
-- The character (Classes/Characters.lua) is a model of R15 limbs, found by name in Character.Instance, with the hair in
-- a "Hair" folder, the clothes and gear in "Equipment" and the weapon in hand in "Equipped" (Abstracts/Animators/
-- Character.lua). The game recolors the skin with a plain Color on the limbs (Libraries/Wardrobe.lua SetSkinColor), so
-- the same is done here, and the game's own writes to a limb's Transparency (hiding a limb under a 3D clothing item)
-- are kept: anything it hides stays hidden.
-- The Steve costume is parts welded to the limbs, drawn over a body that is hidden. Its parts cannot collide, be hit by a ray
-- or be touched, and carry no mass, so nothing about how you move or what is hit changes. They live in the camera,
-- not in the character, so nothing in the character's own model is added to. First person fades them the way the game
-- fades the limb each is welded to.
return function(self)
	-- Part -> what it was before this touched it, for each thing being changed. Not weak tables: the script's handle of a
	-- part can be collected while the part lives on, and its original would be lost with it
	local Groups = {
		Body = {},
		Gun = {},
		Hidden = {},
		Outfit = {}, -- your real gear, out of the way of a character skin
	}

	-- the part's entry, and its transparency as it is now
	local function Entered(Group, Part)
		local Entry = Group[Part]
		local Current = Part.Transparency

		if not Entry then
			-- painted already: what it had before the paint is its own, not what the paint shows now
			local Painted = if Group == Groups.Outfit or Group == Groups.Hidden then Groups.Body[Part] else nil
			Entry = { Transparency = if Painted then Painted.Transparency else Current }

			-- what hides a part only ever changes its transparency. Saving its colour here would save the paint it may be
			-- wearing, and hand that back as its own
			if Group ~= Groups.Hidden and Group ~= Groups.Outfit and Part:IsA("BasePart") then
				Entry.Color, Entry.Material = Part.Color, Part.Material
			end

			Group[Part] = Entry
			Entry.Gone = Part.Destroying:Connect(function()
				Group[Part] = nil
				if Entry.Mesh then
					Skins.Bared[Entry.Mesh] = nil
				end
			end)
		elseif Current ~= Entry.Wrote then
			-- not what was written last: the game changed it (hiding a limb, a magazine). That is the value to give back
			Entry.Transparency = Current
		end

		return Entry, Current
	end

	-- the texture taken off a SpecialMesh, back on it
	local function Retexture(Entry)
		local Mesh = Entry.Mesh
		if Mesh and Skins.Bared[Mesh] then
			Mesh.TextureId = Skins.Bared[Mesh]
			Skins.Bared[Mesh] = nil
		end
		Entry.Mesh = nil
	end

	local function GiveBack(Group, Part, Entry)
		Group[Part] = nil
		Entry.Gone:Disconnect()
		Retexture(Entry)

		if Part.Parent then
			pcall(function()
				-- anything else on it than what was written here is newer, and the game's own
				if Entry.Shown or Part.Transparency == Entry.Wrote then
					Part.Transparency = Entry.Transparency
				end

				if Entry.Color then
					Part.Color, Part.Material = Entry.Color, Entry.Material
				end

				if Entry.TextureID then
					Part.TextureID = Entry.TextureID
				end

				if Entry.Removed then
					for _, Appearance in Entry.Removed do
						Appearance.Parent = Part
					end
				end
			end)
		end
	end

	local function Restore(Group)
		for Part, Entry in Group do
			GiveBack(Group, Part, Entry)
		end
	end

	local function Paint(Group, Part, Color, Material, Transparency, Plain)
		-- gone meanwhile, or out of sight under a character skin
		local Covered = Groups.Outfit[Part]
		if (not Group[Part] and not Part.Parent) or (Covered and not Covered.Shown) then
			return
		end

		local Entry, Current = Entered(Group, Part)

		-- hidden by the game, and so left hidden
		if Entry.Transparency >= 0.99 then
			Entry.Wrote = nil
			return
		end

		if Part.Color ~= Color then
			Part.Color = Color
		end

		if Part.Material ~= Material then
			Part.Material = Material
		end

		local Wanted = math.max(Entry.Transparency, Transparency)
		-- read back, not Wanted: the property holds less precision than a Lua number (0.35 comes back as 0.3499999...), and
		-- comparing with what was asked for would take our own value for the game's and give it back as the original
		if Current ~= Entry.Wrote or Wanted ~= Entry.Asked then
			Part.Transparency = Wanted
			Entry.Wrote, Entry.Asked = Part.Transparency, Wanted
		end

		-- textures come back when Plain is turned off while the paint stays on
		if not Plain and Entry.Plain then
			Entry.Plain = nil
			pcall(function()
				if Entry.TextureID then
					Part.TextureID = Entry.TextureID
				end

				for _, Appearance in Entry.Removed or {} do
					Appearance.Parent = Part
				end

				Retexture(Entry)
			end)
			Entry.TextureID, Entry.Removed = nil, nil
		end

		if Plain and not Entry.Plain and not Part:IsA("MeshPart") then
			-- the older parts are drawn by a SpecialMesh, which has a texture of its own
			Entry.Plain, Entry.Mesh = true, Part:FindFirstChildOfClass("SpecialMesh")
		elseif Plain and not Entry.Plain then
			Entry.Plain, Entry.Removed = true, {}

			if Part.TextureID ~= "" then
				Entry.TextureID = Part.TextureID
				pcall(function()
					Part.TextureID = ""
				end)
			end

			for _, Child in Part:GetChildren() do
				if Child:IsA("SurfaceAppearance") then
					table.insert(Entry.Removed, Child)
					Child.Parent = nil
				end
			end
		end

		-- looked at every frame: a skin put on meanwhile writes its own texture, which is then the one to give back
		local Mesh = Entry.Mesh
		if Mesh and Mesh.TextureId ~= "" then
			-- where the game keeps the first one (Libraries/GunBuilder.lua), or a skin put on now would note an empty one
			if not Mesh:GetAttribute("OriginalTextureId") then
				Mesh:SetAttribute("OriginalTextureId", Mesh.TextureId)
			end

			Skins.Bared[Mesh] = Mesh.TextureId
			Mesh.TextureId = ""
		end
	end

	-- A texture lying on a weapon's part, which is what a skin is made of. How see-through it is, is its own: the part
	-- under it does not change that
	local function PaintTexture(Texture, Transparency, Plain)
		local Known = Groups.Gun[Texture]
		if not Known and not Texture.Parent then
			return
		end

		local Before = Known and Known.Wrote
		local Entry, Current = Entered(Groups.Gun, Texture)

		-- a skin's textures are made as see-through as the part is at that moment, which can be the paint's doing
		if Current ~= Before then
			local Under = Groups.Gun[Texture.Parent]
			if Under and Current == Under.Wrote then
				Entry.Transparency = Under.Transparency
			end
		end

		if Entry.Transparency >= 0.99 then
			Entry.Wrote = nil
			return
		end

		local Wanted = if Plain then Unseen else math.max(Entry.Transparency, Transparency)
		if Current ~= Entry.Wrote or Wanted ~= Entry.Asked then
			Texture.Transparency = Wanted
			Entry.Wrote, Entry.Asked = Texture.Transparency, Wanted
		end
	end

	local function Hide(Part, Group, Value)
		local Entry, Current = Entered(Group or Groups.Hidden, Part)

		if Current ~= Entry.Wrote then
			Part.Transparency = Value or 1
			Entry.Wrote = Part.Transparency
		end
	end

	-- the parts and decals under a folder of the character, and of those the parts and the textures
	local Lists = {}

	local function Forget(Name)
		local List = Lists[Name]
		if List and List.Added then
			List.Added:Disconnect()
			List.Removing:Disconnect()
		end
		Lists[Name] = nil
	end

	-- A list is only made again when something was added or removed under its folder, on the frame it happens: a gun that was
	-- just taken out is painted as it appears. It is a new table each time, so that a change can be told by it.
	local function Listed(Name, Folder)
		local List = Lists[Name]

		if not List or List.Folder ~= Folder or List.Dirty then
			Forget(Name)

			List = { Folder = Folder, Items = {}, Parts = {}, Textures = {}, Dirty = false }
			Lists[Name] = List

			if Folder then
				local function Changed(Item)
					if Item:IsA("BasePart") or Item:IsA("Decal") then
						List.Dirty = true
					end
				end

				for _, Item in Folder:GetDescendants() do
					if Item:IsA("BasePart") then
						table.insert(List.Items, Item)
						table.insert(List.Parts, Item)
					elseif Item:IsA("Decal") then
						table.insert(List.Items, Item)
						if Item:IsA("Texture") then
							table.insert(List.Textures, Item)
						end
					end
				end

				List.Added = Folder.DescendantAdded:Connect(Changed)
				List.Removing = Folder.DescendantRemoving:Connect(Changed)
			end
		end

		return List.Items, List.Parts, List.Textures
	end

	--// Costume
	local Costume = nil -- { For, Folder, Parts = { { Part, Mirror } } }
	local Failed, FailedSign = nil, nil -- the model and settings a costume could not be built for, so it is not tried again every frame

	local function DestroyCostume()
		if Costume then
			Costume.Folder:Destroy()
			Costume = nil
		end
	end

	--// The model
	-- A model someone else uploaded to Roblox, loaded by the client the way it loads any asset (GetObjects). Only the
	-- visible parts and what draws them (their meshes, textures, decals) are kept: every script, constraint and joint in
	-- what comes back is thrown away, and nothing of it is ever parented anywhere until it is a copy made here.
	-- It is fitted to your height. The parts are not welded to one place: a blocky character has a head, a body, arms and
	-- legs as separate parts and has to move when you do, so each part follows the limb of yours it is closest to, in the
	-- pose it is standing in.
	local Asset = 10596556692
	local HeadTurn = 180 -- its head faces the wrong way and it has no face decal to tell that by
	local Templates = {} -- asset id -> { Model, Frame, Size, Count }, or false when it would not load
	local Loading = {}
	local MaxParts = 400

	local function Fetch(Id)
		if Loading[Id] then
			return
		end

		Loading[Id] = true

		task.spawn(function()
			local Ok, Objects = pcall(function()
				return game:GetObjects("rbxassetid://" .. Id)
			end)

			if not Ok or type(Objects) ~= "table" then
				Ok, Objects = pcall(function()
					return { game:GetService("InsertService"):LoadAsset(Id) }
				end)
			end

			local Template = Instance.new("Model")
			local Count = 0

			if Ok and type(Objects) == "table" then
				for _, Object in Objects do
					for _, Item in Object:GetDescendants() do
						if Item:IsA("LuaSourceContainer") then
							Item:Destroy()
						end
					end

					local Items = Object:GetDescendants()
					table.insert(Items, Object)

					for _, Item in Items do
						-- what is seen: not a root part or anything made invisible, and not too many of them
						if Item:IsA("BasePart") and Item.Name ~= "HumanoidRootPart" and Item.Transparency < 0.99 and Count < MaxParts then
							local Clone = Item:Clone()
							Clone:ClearAllChildren()

							for _, Child in Item:GetChildren() do
								if Child:IsA("SpecialMesh") or Child:IsA("SurfaceAppearance") or Child:IsA("Texture") or Child:IsA("Decal") then
									Child:Clone().Parent = Clone
								end
							end

							Clone.Parent = Template
							Count += 1
						end
					end

					pcall(function() Object:Destroy() end)
				end
			end

			if Count == 0 then
				Templates[Id] = false
				warn(`[Stratos] costume: asset {Id} gave no parts`)
				Template:Destroy()
			else
				local Frame, Size = Template:GetBoundingBox()

				-- which way the head looks: the way its face decal points, found in the frame it will be placed in. Only the
				-- head is turned to face the same way as the body (the body is left as the model has it). One that has no
				-- face decal (a face painted into a texture) cannot be told: Mesh Turn is for that.
				local Facing = nil
				local FacePart = nil
				local Best = 0

				for _, Part in Template:GetChildren() do
					for _, Child in Part:GetChildren() do
						if Child:IsA("Decal") then
							local Name = string.lower(Child.Name)
							local Weight = if Name == "face" then 3 elseif string.lower(Part.Name) == "head" and Child.Face == Enum.NormalId.Front then 2 else 0

							if Weight > Best then
								local Direction = Frame:VectorToObjectSpace(Part.CFrame:VectorToWorldSpace(Vector3.FromNormalId(Child.Face)))
								Direction = Vector3.new(Direction.X, 0, Direction.Z)

								if Direction.Magnitude > 0.5 then
									Best, Facing, FacePart = Weight, Direction.Unit, Part
								end
							end
						end
					end
				end

				-- with no face decal the head is the highest part, and Head Turn (and the turn known for this asset) is all there is
				if not FacePart then
					local Highest = -math.huge

					for _, Part in Template:GetChildren() do
						local Y = Frame:ToObjectSpace(Part.CFrame).Position.Y

						if Part:IsA("BasePart") and Y > Highest then
							Highest, FacePart = Y, Part
						end
					end
				end

				if FacePart then
					FacePart:SetAttribute("StratosFace", true)
				end

				Templates[Id] = { Model = Template, Frame = Frame, Size = Size, Count = Count, Id = Id, Facing = Facing }
			end
		end)
	end

	-- the limbs of yours that follow a part: arms and legs follow themselves in first person, the rest follows the head
	local Following = {
		LeftUpperArm = true, LeftLowerArm = true, LeftHand = true, RightUpperArm = true, RightLowerArm = true, RightHand = true,
		LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true, RightUpperLeg = true, RightLowerLeg = true, RightFoot = true,
	}

	local function BuildSteve(Model, Body)
		local Template = Templates[Asset]

		if Template == nil then
			Fetch(Asset)
			return nil, "loading", true
		elseif not Template then
			return nil, "the model would not load"
		end

		for _, Limb in { "UpperTorso", "LowerTorso", "Head", "LeftFoot", "RightFoot" } do
			if not Body[Limb] then
				return nil, "the character has no " .. Limb
			end
		end

		local Torso, Lower, Head = Body.UpperTorso, Body.LowerTorso, Body.Head
		local Folder = Instance.new("Folder")
		Folder.Name = "Stratos Costume"
		local Made = { For = Model, Folder = Folder, Parts = {} }

		local function Local(Point)
			return Torso.CFrame:PointToObjectSpace(Point)
		end

		-- fitted from the soles to the top of the head
		local Soles = math.huge
		for _, Foot in { Body.LeftFoot, Body.RightFoot } do
			Soles = math.min(Soles, Local(Foot.Position - Foot.CFrame.UpVector * (Foot.Size.Y / 2)).Y)
		end

		local Top = Local(Head.Position + Head.CFrame.UpVector * (Head.Size.Y / 2)).Y
		local Fit = (Top - Soles) * States["Cosmetics/Steve/Size"].Value / math.max(Template.Size.Y, 0.01)
		local Centre = CFrame.new(Local(Lower.Position).X, (Top + Soles) / 2 + States["Cosmetics/Steve/Height"].Value, Local(Lower.Position).Z)

		local Copy = Template.Model:Clone()

		-- the head turned about itself so the face looks forward (-Z). The parts inside it (a hat layer) turn with it.
		local Turn, Pivot, Pivoted, PivotHalf = CFrame.identity, nil, nil, nil
		if Template.Facing then
			Turn = CFrame.lookAt(Vector3.zero, Template.Facing):Inverse().Rotation
		end

		Turn *= CFrame.Angles(0, math.rad(if Template.Facing then 0 else HeadTurn), 0)

		for _, Part in Copy:GetChildren() do
			if Part:IsA("BasePart") and Part:GetAttribute("StratosFace") then
				Pivoted, Pivot, PivotHalf = Part, Template.Frame:ToObjectSpace(Part.CFrame), Part.Size / 2 * 1.2
			end
		end

		local function InHead(Part)
			if not Pivoted then
				return false
			end

			if Part == Pivoted then
				return true
			end

			local At = Pivot:PointToObjectSpace(Template.Frame:ToObjectSpace(Part.CFrame).Position)
			return math.abs(At.X) <= PivotHalf.X and math.abs(At.Y) <= PivotHalf.Y and math.abs(At.Z) <= PivotHalf.Z
		end

		local Hosts = {}
		for Limb, Part in Body do
			table.insert(Hosts, { Name = Limb, Part = Part, Half = Part.Size / 2 })
		end

		for _, Part in Copy:GetChildren() do
			if Part:IsA("BasePart") then
				local Relative = Template.Frame:ToObjectSpace(Part.CFrame)

				Part.Anchored, Part.CanCollide, Part.CanQuery, Part.CanTouch = false, false, false, false
				Part.Massless, Part.CastShadow = true, false

				if InHead(Part) then
					local Spun = Turn * (Relative.Position - Pivot.Position)
					Relative = CFrame.new(Pivot.Position + Spun) * (Turn * Relative.Rotation)
				end

				Part.Size = Part.Size * Fit
				Part.CFrame = Torso.CFrame * Centre * (CFrame.new(Relative.Position * Fit) * Relative.Rotation)

				-- a mesh drawn by a SpecialMesh is sized by its own scale, not by the part's
				for _, Child in Part:GetChildren() do
					if Child:IsA("SpecialMesh") and Child.MeshType == Enum.MeshType.FileMesh then
						Child.Scale *= Fit
						Child.Offset *= Fit
					end
				end

				-- the limb of yours closest to it: inside a limb is nearest, or else the shortest way to its box
				local Host, Best = Torso, math.huge
				local HostName = "UpperTorso"

				for _, Candidate in Hosts do
					local At = Candidate.Part.CFrame:PointToObjectSpace(Part.Position)
					local Out = Vector3.new(math.max(math.abs(At.X) - Candidate.Half.X, 0), math.max(math.abs(At.Y) - Candidate.Half.Y, 0), math.max(math.abs(At.Z) - Candidate.Half.Z, 0))
					local Distance = Out.Magnitude * 1000 + At.Magnitude

					if Distance < Best then
						Host, Best, HostName = Candidate.Part, Distance, Candidate.Name
					end
				end

				Part.Parent = Folder

				local Weld = Instance.new("WeldConstraint")
				Weld.Part0, Weld.Part1 = Host, Part
				Weld.Parent = Part

				table.insert(Made.Parts, { Part = Part, Mirror = if Following[HostName] then Host else Head })
			end
		end

		Copy:Destroy()
		return Made
	end

	-- everything the costume replaces is hidden (limbs, face, hair, clothes, gear), and what is put back is put back
	local function HideReal(Model, Limbs)
		for Name, Part in Limbs do
			Hide(Part)

			local Face = Name == "Head" and Part:FindFirstChild("Face")
			if Face then
				Hide(Face, nil, Unseen)
			end
		end

		for _, Item in Listed("Hair", Model:FindFirstChild("Hair")) do
			Hide(Item, nil, Unseen)
		end

		for _, Item in Listed("Equipment", Model:FindFirstChild("Equipment")) do
			Hide(Item)
		end
	end

	--// Character skins (Skins.luau: what you chose)
	-- The item's model is welded to your limbs the way the game dresses a character (Libraries/Wardrobe.lua), but it
	-- lives in the camera like the costume: nothing is added to the character, and nothing about it can collide or be hit.
	-- What you really wear in that slot is made see-through while it is on.
	-- { For, Choices, Folder, Parts = { { Part, Mirror } }, Slots, and what it hides: Limbs, Hat, Hair, Face, Hides }
	local Outfit = nil

	-- whether something worn in this slot is taken over by a character skin. The two accessory slots are "Accessory1" and
	-- "Accessory2"
	local function Replaced(Slot)
		return type(Slot) == "string" and Outfit.Slots[(string.gsub(Slot, "%d+$", ""))] == true
	end

	-- What clothes hide of the body under them, by the game's own rules (Libraries/Wardrobe.lua, resolveLimbHiding and
	-- resolveAttributes). For what you really wear, or (Skinned) for what is seen: the same with the character skins in
	-- the place of the gear they replace.
	local function Hiding(Skinned)
		local Model = Outfit.For
		local Limbs = if Skinned then table.clone(Outfit.Limbs) else {}
		local Hat, Hair, Face = Skinned and Outfit.Hat, Skinned and Outfit.Hair, Skinned and Outfit.Face
		local Equipment, Bin = Model:FindFirstChild("Equipment"), Model:FindFirstChild("Hair")

		for _, Item in if Equipment then Equipment:GetChildren() else {} do
			local Slot = Item:GetAttribute("EquipSlot")
			if Skinned and Replaced(Slot) then
				continue
			end

			if Item:IsA("Model") then
				-- 3D clothing is a model per limb
				for _, Piece in if string.find(Item.Name, "3D Clothing", 1, true) then Item:GetChildren() else { Item } do
					if Piece:GetAttribute("HidesLimb") and Piece.PrimaryPart then
						Limbs[Piece.PrimaryPart.Name] = true
					end
				end
			end

			local Rule = Outfit.Hides[Item:GetAttribute("ItemName") or Item.Name]
			Hat = Hat or Slot == "Hat"
			Hair = Hair or (Rule and Rule.Hair)
			Face = Face or (Rule and Rule.Face)
		end

		-- some hair is made to show under a hat, unless the item says otherwise
		local Under = Hat and Bin and Bin:GetAttribute("VisibleUnderHats")
		return { Limbs = Limbs, Hair = (Hair or (Hat and not Under)) == true, Face = Face == true }
	end

	-- Shown by this though the game hides it. What to give back is worked out again: the game showing it meanwhile writes
	-- the same 0 as this, so it cannot be told from the part. The game hides limbs with 0.999 and the rest with 1.
	local function Unshow(Part, Entry, Real)
		local Limb = Part.Parent == Outfit.For
		local Hidden = if Limb then Real.Limbs[Part.Name] elseif Part:IsA("Decal") then Real.Face else Real.Hair
		Entry.Transparency = if not Hidden then 0 elseif Limb then 0.999 else 1

		-- the paint took the 0 for the part's own
		local Painted = Groups.Body[Part]
		if Painted then
			Painted.Transparency, Painted.Wrote = Entry.Transparency, Entry.Transparency
		end
	end

	-- What the character skins hide or show differently from what you really wear: part -> true (hidden) or false (shown).
	-- Only made again when your real gear or hair changes.
	local function Settle(Gear, Hair)
		local Model, Real, Seen = Outfit.For, Hiding(false), Hiding(true)
		local Before, Forced = Outfit.Forced, {}
		Outfit.Gear, Outfit.HairItems, Outfit.Forced, Outfit.Covered = Gear, Hair, Forced, {}

		for _, Set in { Real.Limbs, Seen.Limbs } do
			for Name in Set do
				local Limb = Model:FindFirstChild(Name)
				if Limb and Real.Limbs[Name] ~= Seen.Limbs[Name] then
					Forced[Limb] = Seen.Limbs[Name] == true
				end
			end
		end

		if Real.Hair ~= Seen.Hair then
			for _, Item in Hair do
				if Item:IsA("BasePart") then
					Forced[Item] = Seen.Hair
				end
			end
		end

		local Head = Real.Face ~= Seen.Face and Model:FindFirstChild("Head")
		local Face = Head and Head:FindFirstChild("Face")
		if Face then
			Forced[Face] = Seen.Face
		end

		for Part, Hidden in Before do
			local Entry = Groups.Outfit[Part]
			if Entry and Forced[Part] ~= Hidden then
				if Entry.Shown then
					Unshow(Part, Entry, Real)
				end
				GiveBack(Groups.Outfit, Part, Entry)
			end
		end

		-- your real gear in the slots that are taken over
		local Equipment = Model:FindFirstChild("Equipment")
		for _, Part in Gear do
			local Item = Part
			while Item.Parent and Item.Parent ~= Equipment do
				Item = Item.Parent
			end

			if Replaced(Item:GetAttribute("EquipSlot")) then
				table.insert(Outfit.Covered, Part)
			end
		end
	end

	-- 0 is written over what the game hides it with, but not over what the body paint makes of it
	local function Show(Part)
		local Entry, Current = Entered(Groups.Outfit, Part)
		local Painted = Groups.Body[Part]

		Entry.Shown = true
		if Current ~= Entry.Wrote and not (Painted and Current == Painted.Wrote) then
			Part.Transparency = 0
			Entry.Wrote = 0
		end
	end

	local function Undress()
		if Outfit then
			local Real = Hiding(false)
			for Part, Entry in Groups.Outfit do
				if Entry.Shown then
					Unshow(Part, Entry, Real)
				end
			end

			Outfit.Folder:Destroy()
			Outfit = nil
		end
		Restore(Groups.Outfit)
	end

	-- one piece of a clothing or gear model, whose primary part is named after the limb it goes on
	local function Attach(Model, Piece, Made)
		local Primary = Piece.PrimaryPart
		local Limb = Primary and Model:FindFirstChild(Primary.Name)
		if not Limb then
			Piece:Destroy()
			return
		end

		if Piece:GetAttribute("HidesLimb") then
			Made.Limbs[Limb.Name] = true
		end

		local Parts = {}
		for _, Item in Piece:GetDescendants() do
			if Item:IsA("BasePart") then
				table.insert(Parts, { Part = Item, Offset = Primary.CFrame:ToObjectSpace(Item.CFrame) })
			end
		end
		-- the joints and scripts it came with go first, or they would pull at the welds
		for _, Item in Piece:GetDescendants() do
			if Item:IsA("JointInstance") or Item:IsA("WeldConstraint") or Item:IsA("Constraint") or Item:IsA("LuaSourceContainer") then
				Item:Destroy()
			end
		end

		-- as the game does: the primary part is only the point the rest hangs on
		Primary.Transparency = 1
		local Decal = Primary:FindFirstChildOfClass("Decal")
		if Decal then
			Decal:Destroy()
		end

		local Mirror = if Following[Limb.Name] then Limb else Model:FindFirstChild("Head") or Limb
		for _, Entry in Parts do
			local Part = Entry.Part
			Part.Anchored, Part.CanCollide, Part.CanQuery, Part.CanTouch, Part.Massless = false, false, false, false, true
			Part.CFrame = Limb.CFrame * Entry.Offset

			local Weld = Instance.new("Weld")
			Weld.Part0, Weld.Part1, Weld.C0 = Limb, Part, Entry.Offset
			Weld.Parent = Part

			table.insert(Made.Parts, { Part = Part, Mirror = Mirror })
		end
	end

	local function Dress(Model, Choices)
		local Wearables = Skins.Wearables()
		if not Wearables then
			return nil
		end

		local Folder = Instance.new("Folder")
		Folder.Name = "Stratos Outfit"
		local Made = {
			For = Model, Choices = Choices, Folder = Folder, Parts = {}, Slots = {}, Limbs = {}, Forced = {},
			Hides = Wearables.Hides or {},
		}

		for Slot, Name in Choices do
			for _, Item in Wearables[Slot] or {} do
				if Item.Name ~= Name then
					continue
				end

				local Copy = Item.Template:Clone()
				Copy.Parent = Folder
				local Before = #Made.Parts
				for _, Piece in if Item.Clothing then Copy:GetChildren() else { Copy } do
					if Piece:IsA("Model") then
						Attach(Model, Piece, Made)
					end
				end
				if #Made.Parts > Before then
					local Rule = Made.Hides[Item.Model]
					Made.Slots[Slot] = true
					Made.Hat = Made.Hat or Slot == "Hat"
					Made.Hair = Made.Hair or (Rule and Rule.Hair)
					Made.Face = Made.Face or (Rule and Rule.Face)
				end
				break
			end
		end

		Folder.Parent = workspace.CurrentCamera
		return Made
	end

	local function DressStep(Model, Costumed)
		local Choices = Skins.Outfit()
		if Costumed or not next(Choices) then
			if Outfit or next(Groups.Outfit) then
				Undress()
			end
			return
		end

		-- choosing makes a new table each time
		if not Outfit or Outfit.For ~= Model or Outfit.Choices ~= Choices or Outfit.Folder.Parent ~= workspace.CurrentCamera then
			Undress()
			Outfit = Dress(Model, Choices)
			if not Outfit then
				return
			end
		end

		local Gear, Hair = Listed("Equipment", Model:FindFirstChild("Equipment")), Listed("Hair", Model:FindFirstChild("Hair"))
		if Outfit.Gear ~= Gear or Outfit.HairItems ~= Hair then
			Settle(Gear, Hair)
		end

		for _, Part in Outfit.Covered do
			Hide(Part, Groups.Outfit)
		end
		for Part, Hidden in Outfit.Forced do
			if Hidden then
				Hide(Part, Groups.Outfit, Unseen)
			else
				Show(Part)
			end
		end

		-- first person fades the limbs, and what hangs on them goes with them
		for _, Entry in Outfit.Parts do
			local Fade = Entry.Mirror.LocalTransparencyModifier
			if Entry.Part.LocalTransparencyModifier ~= Fade then
				Entry.Part.LocalTransparencyModifier = Fade
			end
		end
	end

	local Limbs, Found, FoundAt, Missing = {}, nil, 0, false
	local PaintedFolders = { "Hair", "Equipment" } -- with the skin, when clothes are painted too
	local Told = false -- the notice that the model is loading, said once

	--// Every frame, after the game has written the character for it
	local function Step()
		local Wanted = States["Cosmetics/Steve"].Value
		local Body, Gun = States["Cosmetics/Body/Enabled"], States["Cosmetics/Gun/Enabled"]

		-- the common case: nothing is on, and nothing is left to put back
		if not (Wanted or Body.Value or Gun.Value or Costume or Outfit or next(Skins.Outfit()))
			and not (next(Groups.Body) or next(Groups.Gun) or next(Groups.Hidden) or next(Groups.Outfit)) then
			Failed = nil
			for Name in Lists do
				Forget(Name)
			end
			return
		end

		local Current = Game.Classes.Players.get()
		local Character = Current and Current.Character
		local Model = Character and not Character.Destroyed and Character.Instance
		local Now = os.clock()

		if not Model or not Model.Parent then
			DestroyCostume()
			Undress()
			return
		end

		-- the limbs of this model, found again when the model changes or one is still missing
		if Found ~= Model or (Now - FoundAt > 1 and Missing) then
			Found, FoundAt, Missing = Model, Now, false
			table.clear(Limbs)

			for _, Name in LimbNames do
				local Limb = Model:FindFirstChild(Name)

				if Limb and Limb:IsA("BasePart") then
					Limbs[Name] = Limb
				else
					Missing = true
				end
			end
		end

		--// Costume
		-- what it was built with, so that it is built again when the menu changes it
		local Signed = Wanted and string.format("%.2f|%.2f", States["Cosmetics/Steve/Size"].Value, States["Cosmetics/Steve/Height"].Value)

		if Wanted and not (Failed == Model and FailedSign == Signed) then
			if Costume and (Costume.For ~= Model or Costume.Sign ~= Signed) then
				DestroyCostume()
			end

			if not Costume then
				local Ok, Made, Reason, Pending = pcall(BuildSteve, Model, Limbs)

				if Ok and Made then
					Made.Folder.Parent = workspace.CurrentCamera
					Made.Sign = Signed
					Costume = Made
					Told = false
				elseif Ok and Pending then
					-- the model is still on its way
					if not Told then
						Told = true
						Base.Notify("Loading Steve...", "info")
					end
				else
					Failed, FailedSign = Model, Signed
					warn("[Stratos] costume:", if Ok then Reason else Made)
					Base.Notify("Steve could not be built: " .. tostring(if Ok then Reason else Made), "info")
				end
			end
		else
			if not Wanted then
				Failed = nil
			end
			DestroyCostume()
		end

		if Costume then
			-- what the body paint changed is put back first, so it is not taken for how the limbs were
			if next(Groups.Body) then
				Restore(Groups.Body)
			end
			if Outfit then
				Undress()
			end

			if Costume.Folder.Parent ~= workspace.CurrentCamera then
				Costume.Folder.Parent = workspace.CurrentCamera
			end

			HideReal(Model, Limbs)

			-- fades like the limb it is welded to: first person hides the head and the body, not the arms. The body is
			-- also hidden whenever the camera is inside it, so it can never close the view in.
			local Head = Limbs.Head
			local Inside = (workspace.CurrentCamera.CFrame.Position - Head.Position).Magnitude < 3

			for _, Entry in Costume.Parts do
				local Fade = if Inside and Entry.Mirror == Head then 1 else Entry.Mirror.LocalTransparencyModifier

				if Entry.Part.LocalTransparencyModifier ~= Fade then
					Entry.Part.LocalTransparencyModifier = Fade
				end
			end
		elseif next(Groups.Hidden) then
			Restore(Groups.Hidden)
		end

		--// Character skins
		DressStep(Model, Costume ~= nil)

		--// Body
		if Body.Value and not Costume then
			local Color = Body.Color.Value

			if States["Cosmetics/Body/Rainbow"].Value then
				Color = Color3.fromHSV((Now * 0.25) % 1, 0.8, 1)
			end

			local Material = Enum.Material[States["Cosmetics/Body/Material"].Value] or Enum.Material.SmoothPlastic
			local Transparency = States["Cosmetics/Body/Transparency"].Value

			for _, Part in Limbs do
				Paint(Groups.Body, Part, Color, Material, Transparency, false)
			end

			if States["Cosmetics/Body/Clothes"].Value then
				for _, Name in PaintedFolders do
					local _, Parts = Listed(Name, Model:FindFirstChild(Name))
					for _, Part in Parts do
						Paint(Groups.Body, Part, Color, Material, Transparency, false)
					end
				end

				for _, Entry in if Outfit then Outfit.Parts else {} do
					Paint(Groups.Body, Entry.Part, Color, Material, Transparency, false)
				end
			end
		elseif next(Groups.Body) then
			Restore(Groups.Body)
		end

		--// Weapon
		if Gun.Value then
			local Color = Gun.Color.Value

			if States["Cosmetics/Gun/Rainbow"].Value then
				Color = Color3.fromHSV((Now * 0.25 + 0.5) % 1, 0.8, 1)
			end

			local Material = Enum.Material[States["Cosmetics/Gun/Material"].Value] or Enum.Material.Neon
			local Transparency = States["Cosmetics/Gun/Transparency"].Value
			local Plain = States["Cosmetics/Gun/Plain"].Value

			local _, Parts, Textures = Listed("Equipped", Model:FindFirstChild("Equipped"))
			for _, Part in Parts do
				Paint(Groups.Gun, Part, Color, Material, Transparency, Plain)
			end
			for _, Texture in Textures do
				PaintTexture(Texture, Transparency, Plain)
			end
		elseif next(Groups.Gun) then
			Restore(Groups.Gun)
		end
	end

	-- after the game's last write of the frame, so what it wrote is what is changed
	-- an error is told once, with where it happened, not left to repeat every frame
	local ToldError = nil

	RunService:BindToRenderStep(StepName, Enum.RenderPriority.Last.Value + 2, function()
		local Ok, Error = xpcall(Step, debug.traceback)

		if not Ok and Error ~= ToldError then
			ToldError = Error
			warn("[Stratos] cosmetics:", Error)
		end
	end)

	Base.OnCleanup(function()
		pcall(RunService.UnbindFromRenderStep, RunService, StepName)

		for Name in Lists do
			Forget(Name)
		end
		DestroyCostume()
		Undress()

		for _, Group in Groups do
			Restore(Group)
		end
	end)
end
end function __DIST.C()
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Base = __DIST.load('d')
local Tracker = __DIST.load('t')
local Game = __DIST.load('j')
local States = Base.Flags

local Black = Color3.new(0, 0, 0)

-- the same immediate drawing as the player ESP (see Features/Visuals/Players.luau), on a layer above it
local Immediate = __DIST.load('u')
local PaintLayer = 4

-- where each style puts its rays, in degrees clockwise from straight up
local Rays = {
	Cross = { 0, 90, 180, 270 },
	Star = { 0, 45, 90, 135, 180, 225, 270, 315 },
	Triangle = { 0, 120, 240 },
	Circle = {},
}

return function(self)
	local Bullets = Game.Libraries.Bullets
	local Raycasting = Game.Libraries.Raycasting

	--// Draw queue
	-- Filled in RenderStepped, replayed by the paint callback, the outlines pushed before what they wrap
	local Queue, Count = {}, 0

	local function Push(Kind, A, B, C, D, E, F)
		Count += 1
		local Command = Queue[Count]
		if not Command then
			Command = {}
			Queue[Count] = Command
		end

		Command[1], Command[2], Command[3], Command[4], Command[5], Command[6], Command[7] = Kind, A, B, C, D, E, F
	end

	local Arity = { Line = 5, Circle = 6, FilledCircle = 5 }

	if Immediate then
		local Paint = Immediate.GetPaint(PaintLayer):Connect(function()
			for Index = 1, Count do
				local Command = Queue[Index]
				local Kind = Command[1]
				Immediate[Kind](table.unpack(Command, 2, Arity[Kind] + 1))
			end
		end)

		Base.OnCleanup(function()
			Count = 0
			pcall(function()
				Paint:Disconnect()
			end)
		end)
	else
		warn("[Stratos] crosshair: this executor cannot draw")
	end

	-- every bullet that lands tells the crosshair whether it hit someone
	local HitTime = -math.huge

	Tracker.Connection(Bullets.LocalHit:Connect(function(Part)
		if Raycasting:IsHitCharacter(Part) or Raycasting:IsHitZombie(Part) then
			HitTime = os.clock()
		end
	end))

	local Angle = 0
	local Kick = 0
	local Spread = 0

	-- the gun's own spread as a size on the screen: the cone's angle, scaled by how big the screen is at that field of view
	local function GunSpread(Camera)
		local Current = Game.Classes.Players.get()
		local Character = Current and Current.Character
		local View = Game.Libraries.Cameras:GetCamera("Character")

		if not Character or not View then
			return 0
		end

		local Radians = Bullets:GetSpreadAngle(Character, View)
		local Half = math.tan(math.rad(Camera.FieldOfView) / 2)

		return math.tan(Radians) / Half * (Camera.ViewportSize.Y / 2)
	end

	Tracker.Connection(RunService.RenderStepped:Connect(function(Delta)
		local Toggle = States["Visuals/Crosshair/Enabled"]

		-- the queue is rebuilt from nothing every frame
		Count = 0

		local Camera = workspace.CurrentCamera
		-- the hit marker is drawn with or without a crosshair
		local Drawn = Toggle.Value
		if not (Drawn or false) or not Camera then
			return
		end

		-- on its own the marker only has something to draw for a moment after a hit
		local Now = os.clock()
		if not Drawn and Now - HitTime >= math.max(0.05, 0.05) then
			Kick, Spread = 0, 0
			return
		end

		local Length = States["Visuals/Crosshair/Length"].Value
		local Thickness = States["Visuals/Crosshair/Thickness"].Value
		local Style = States["Visuals/Crosshair/Style"].Value
		local Outlined = States["Visuals/Crosshair/Outline"].Value
		local Gap = States["Visuals/Crosshair/Gap"].Value

		local Center = if States["Visuals/Crosshair/Position"].Value == "Mouse"
			then UserInputService:GetMouseLocation()
			else Camera.ViewportSize / 2

		--// Dynamic gap
		local Smooth = 1 - math.exp(-Delta * 14)

		local SpreadNow = 0
		if Drawn and States["Visuals/Crosshair/Spread"].Value then
			local Ok, Value = pcall(GunSpread, Camera)
			SpreadNow = if Ok and type(Value) == "number" then Value else 0
		end
		Spread += (SpreadNow - Spread) * Smooth

		-- holding the fire button with a gun out
		local Firing = false
		if States["Visuals/Crosshair/Kick"].Value or States["Visuals/Crosshair/Rotation"].Value == "On Shoot" then
			local Current = Game.Classes.Players.get()
			local Equipped = Current and Current.Character and Current.Character.EquippedItem
			Firing = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and Equipped ~= nil and Equipped.Type == "Firearm"
		end
		Kick = if Firing then 1 else math.max(Kick - Delta * 5, 0)

		local KickGap = if States["Visuals/Crosshair/Kick"].Value then Kick * 5 else 0
		local Breath = if States["Visuals/Crosshair/Pulse"].Value then math.sin(Now * 5) * 2.5 else 0

		Gap = math.max(Gap + Spread + KickGap + Breath, 0)

		--// Rotation
		local Mode = States["Visuals/Crosshair/Rotation"].Value
		local Speed = States["Visuals/Crosshair/Speed"].Value

		if Mode == "Constant" then
			Angle = (Angle + Speed * Delta) % 360
		elseif Mode == "On Shoot" then
			Angle = (Angle + Speed * Delta * Kick) % 360
		elseif Mode == "Swing" then
			Angle = math.sin(Now * 2) * Speed / 6
		else
			Angle = 0
		end

		--// Color
		local Color = Toggle.Color.Value
		local Opacity = 1 - Toggle.Color.Alpha

		if States["Visuals/Crosshair/Rainbow"].Value then
			Color = Color3.fromHSV((Now * 0.25) % 1, 1, 1)
		end

		local Marker = { Value = false }
		local Duration = math.max(0.05, 0.05)
		local Age = (Now - HitTime) / Duration

		if Marker.Value and false and Age < 1 then
			Color = Marker.Color.Value:Lerp(Color, math.clamp(Age, 0, 1))
		end

		if Drawn then
			--// Rays
			local Set = Rays[Style] or Rays.Cross
			local Outlines = {}
			local Colored = {}

			for _, Degrees in Set do
				if Style == "Cross" and Degrees == 0 and States["Visuals/Crosshair/TStyle"].Value then
					continue
				end

				local Radians = math.rad(Degrees + Angle)
				local Direction = Vector2.new(math.sin(Radians), -math.cos(Radians))
				local From, To = Center + Direction * Gap, Center + Direction * (Gap + Length)

				table.insert(Colored, { From, To })
				-- a little longer at both ends so the border wraps the tips too
				table.insert(Outlines, { From - Direction, To + Direction })
			end

			-- the dark border first, under the colored lines
			if Outlined then
				for _, Pair in Outlines do
					Push("Line", Pair[1], Pair[2], Black, Opacity * 0.8, Thickness + 2)
				end
			end

			for _, Pair in Colored do
				Push("Line", Pair[1], Pair[2], Color, Opacity, Thickness)
			end

			--// Ring
			if Style == "Circle" then
				local Radius = Gap + Length / 2

				if Outlined then
					Push("Circle", Center, Radius, Black, Opacity * 0.8, 48, Thickness + 2)
				end
				Push("Circle", Center, Radius, Color, Opacity, 48, Thickness)
			end

			--// Dot
			if States["Visuals/Crosshair/Dot"].Value then
				if Outlined then
					Push("FilledCircle", Center, Thickness + 1, Black, Opacity * 0.8, 16)
				end
				Push("FilledCircle", Center, Thickness, Color, Opacity, 16)
			end
		end

		--// Hit marker: four diagonal marks that snap outward, shorten and fade
		if Marker.Value and Age < 1 then
			local Life = math.clamp(Age, 0, 1)
			local Fade = 1 - Life * Life
			local Out = Gap + 4 + (1 - (1 - Life) ^ 3) * 9
			local Reach = 10 - Life * 4
			local Color = Marker.Color.Value

			-- the glow under all four, then the dark edges, then the marks
			for Pass = 1, 3 do
				local Under, Share, Wide = Color, 0.25, Thickness + 4
				if Pass == 2 then
					Under, Share, Wide = Black, 0.85, Thickness + 2
				elseif Pass == 3 then
					Under, Share, Wide = Color, 1, Thickness
				end

				for Index = 1, 4 do
					local Radians = math.rad(45 + (Index - 1) * 90)
					local Direction = Vector2.new(math.sin(Radians), -math.cos(Radians))

					Push("Line", Center + Direction * Out, Center + Direction * (Out + Reach), Under, Fade * Share, Wide)
				end
			end
		end
	end))
end
end function __DIST.D()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Base = __DIST.load('d')
local States = Base.Flags

return function()
	local Step = "Stratos Aspect Ratio"

	-- after the game's camera step, which rewrites the CFrame every frame, so nothing has to be restored
	RunService:BindToRenderStep(Step, Enum.RenderPriority.Last.Value + 1, function()
		local Camera = workspace.CurrentCamera
		if not Camera or not States["Extras/Aspect/Enabled"].Value then
			return
		end

		local Width = States["Extras/Aspect/Width"].Value / 100
		local Height = States["Extras/Aspect/Height"].Value / 100
		Camera.CFrame *= CFrame.new(0, 0, 0, Width, 0, 0, 0, Height, 0, 0, 0, 1)
	end)

	local function Announce(Player, Verb)
		if States["Extras/JoinLeave"].Value then
			Base.Notify(`{Player.Name} {Verb}`, "info")
		end
	end

	local Joined = Players.PlayerAdded:Connect(function(Player)
		Announce(Player, "joined")
	end)
	local Left = Players.PlayerRemoving:Connect(function(Player)
		Announce(Player, "left")
	end)

	Base.OnCleanup(function()
		RunService:UnbindFromRenderStep(Step)
		Joined:Disconnect()
		Left:Disconnect()
	end)
end
end function __DIST.E()
local Players = game:GetService("Players")
local Base = __DIST.load('d')
local Game = __DIST.load('j')
local States = Base.Flags

local LocalPlayer = Players.LocalPlayer

local DefaultName = "Player"
local DefaultDistance = 100
local LongestName = 20 -- Roblox's own limit for names
local FarthestDistance = 100000

-- Writes a made-up kill line into the game's own kill feed, on this screen only: GameLogs:Log draws a line and does
-- nothing else. Nothing is sent, and the death screen, which listens for the server's lines, is not told.
return function()
	-- what was typed, without the marks the feed would read as rich text
	local function CleanName(Text)
		local Name = string.match((string.gsub(Text, "[<>&%c]", "")), "^%s*(.-)%s*$")
		if Name == "" or not utf8.len(Name) then
			return DefaultName
		end

		-- cut between characters, never through one
		local Cut = utf8.offset(Name, LongestName + 1)
		return if Cut then string.sub(Name, 1, Cut - 1) else Name
	end

	-- "4,000", "4000" and "4000 studs" all mean the same; anything else is the default
	local function CleanDistance(Text)
		local Plain = string.gsub(string.lower(Text), "[%s,]", "")
		Plain = string.gsub(string.gsub(Plain, "studs?$", ""), "st$", "")

		local Number = tonumber(Plain)
		if not Number or Number ~= Number or Number < 0 or Number == math.huge then
			Number = DefaultDistance
		end

		-- the game writes the number plain, with no comma
		return tostring(math.round(math.min(Number, FarthestDistance)))
	end

	Game.ShowFakeKill = function(TypedName, TypedDistance)
		local Name = CleanName(TypedName)
		local Distance = CleanDistance(TypedDistance)
		local Line = if States["Visuals/KillFeed/Line"].Value == "Killed You"
			then `<b>{Name}</b> killed <b>you</b> at {Distance} studs`
			else `<b>{LocalPlayer.Name}</b> killed <b>{Name}</b> at {Distance} studs`

		-- the game's code runs on a thread of its own, so the menu's keeps its access
		task.spawn(function()
			local Ok, Error = pcall(function()
				if Game.Libraries.UserSettings:GetSetting("Kill Feed") == "Off" then
					Base.Notify("Turn on Kill Feed in the game's settings first.", "info")
					return
				end

				Game.Interface.GameLogs:Log("Death", Line)
			end)

			if not Ok then
				warn(`[Stratos] kill feed preview: {Error}`)
			end
		end)
	end

	Base.OnCleanup(function()
		Game.ShowFakeKill = nil
	end)
end
end function __DIST.F()
local Base = __DIST.load('d')
local Tracker = __DIST.load('t')
local Game = __DIST.load('j')
local States = Base.Flags

return function()
	local Revealed = false

	-- the map has its own switch for this, which the game never uses. It runs on a thread of its own, since a thread
	-- that has run the game's code can lose the access the menu needs.
	local function Reveal(Value)
		task.spawn(function()
			local Ok, Error = pcall(function()
				Game.Interface.Map:SetRevealed(Value)
			end)

			if not Ok then
				warn(`[Stratos] reveal map: {Error}`)
			end
		end)
	end

	Base.OnCleanup(function()
		if Revealed then
			Revealed = false
			Reveal(false)
		end
	end)

	Tracker.NewThread(function()
		while true do
			local Value = States["World/RevealMap"].Value == true

			if Value ~= Revealed then
				Revealed = Value
				Reveal(Value)
			end

			task.wait(0.25)
		end
	end)
end
end function __DIST.G()
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Base = __DIST.load('d')
local Tracker = __DIST.load('t')
local Targeting = __DIST.load('g')
local Game = __DIST.load('j')
local ZombieKinds = __DIST.load('k')
local States = Base.Flags

local LocalPlayer = Players.LocalPlayer

local GatherEvery = 0.1 -- seconds between new looks at who and what is there
local SquadEvery = 1 -- seconds a squad answer is kept
local HoverReach = 8 -- pixels from the pointer within which a map dot gives its name
local SquadColor = Color3.fromRGB(96, 200, 120)
local Black = Color3.new(0, 0, 0)
local White = Color3.new(1, 1, 1)

-- What is around you, in two places: dots on the game's own map for vehicles and zombies (players are on it with the
-- game's own markers, Visuals > Players > Players On Map), and a radar of your own. Both are drawn in the menu's
-- ScreenGui, never in the game's interface.
return function()
	local Panel, Layer = Base.RadarPanel, Base.MapLayer
	if not Panel or not Layer then
		return
	end

	local function New(Class, Properties, Parent)
		local Object = Instance.new(Class)
		for Key, Value in Properties do
			Object[Key] = Value
		end
		Object.Parent = Parent
		return Object
	end

	--// dots, kept and reused: only what differs from last time is written
	local function Pool(Parent)
		local Dots, Used = {}, 0
		local Kept = {}

		function Kept.Begin()
			Used = 0
		end

		function Kept.Put(X, Y, Size, Color, Transparency, Round)
			Used += 1
			local Dot = Dots[Used]

			if not Dot then
				local Frame = New("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, ZIndex = 3 }, Parent)
				Dot = {
					Frame = Frame,
					Corner = New("UICorner", { CornerRadius = UDim.new(0, 0) }, Frame),
					Stroke = New("UIStroke", { Color = Black, Thickness = 1 }, Frame),
				}
				Dots[Used] = Dot
			end

			X, Y = math.round(X), math.round(Y)

			if Dot.X ~= X or Dot.Y ~= Y then
				Dot.X, Dot.Y = X, Y
				Dot.Frame.Position = UDim2.fromOffset(X, Y)
			end
			if Dot.Size ~= Size then
				Dot.Size = Size
				Dot.Frame.Size = UDim2.fromOffset(Size, Size)
			end
			if Dot.Color ~= Color then
				Dot.Color = Color
				Dot.Frame.BackgroundColor3 = Color
			end
			if Dot.Transparency ~= Transparency then
				Dot.Transparency = Transparency
				Dot.Frame.BackgroundTransparency = Transparency
				Dot.Stroke.Transparency = Transparency
			end
			if Dot.Round ~= Round then
				Dot.Round = Round
				Dot.Corner.CornerRadius = UDim.new(if Round then 1 else 0, 0)
			end
			if not Dot.Shown then
				Dot.Shown = true
				Dot.Frame.Visible = true
			end
		end

		-- the ones this time had no use for
		function Kept.End()
			for Index = Used + 1, #Dots do
				local Dot = Dots[Index]
				if Dot.Shown then
					Dot.Shown = false
					Dot.Frame.Visible = false
				end
			end
		end

		return Kept
	end

	--// the radar's face, placed by scale so that it follows the size
	local Face = New("Frame", {
		Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(14, 14, 16), BackgroundTransparency = 0.3,
		BorderSizePixel = 0,
	}, Panel)
	New("UICorner", { CornerRadius = UDim.new(1, 0) }, Face)
	New("UIStroke", { Color = Black, Thickness = 2 }, Face)

	local Ring = New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.5, 0.5),
		BackgroundTransparency = 1, BorderSizePixel = 0,
	}, Panel)
	New("UICorner", { CornerRadius = UDim.new(1, 0) }, Ring)
	New("UIStroke", { Color = White, Transparency = 0.85, Thickness = 1 }, Ring)

	for _, Line in {
		{ UDim2.fromScale(0.5, 0.03), UDim2.new(0, 1, 0.94, 0) },
		{ UDim2.fromScale(0.03, 0.5), UDim2.new(0.94, 0, 0, 1) },
	} do
		New("Frame", { Position = Line[1], Size = Line[2], BackgroundColor3 = White, BackgroundTransparency = 0.85, BorderSizePixel = 0 }, Panel)
	end

	-- you, in the middle, with a tick the way you look (which is always up)
	New("Frame", {
		AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(2, 10),
		BackgroundColor3 = White, BorderSizePixel = 0, ZIndex = 4,
	}, Panel)
	local Me = New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(6, 6),
		BackgroundColor3 = White, BorderSizePixel = 0, ZIndex = 4,
	}, Panel)
	New("UICorner", { CornerRadius = UDim.new(1, 0) }, Me)
	New("UIStroke", { Color = Black, Thickness = 1 }, Me)

	local RadarDots = Pool(Panel)

	--// the map's marks: a window over the game's map window, which cuts off what is outside it
	local Window = New("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true }, Layer)
	local MapDots = Pool(Window)
	local Tip = New("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(200, 16), BackgroundTransparency = 1,
		BorderSizePixel = 0, TextColor3 = White, TextStrokeColor3 = Black, TextStrokeTransparency = 0,
		Font = Enum.Font.GothamMedium, TextSize = 13, Visible = false, ZIndex = 5,
	}, Window)

	--// who and what is there
	-- Read on a thread of its own, since it calls into the game and a thread that has can lose the access the menu needs.
	local Things = {}
	local Squad = {} -- character -> { answer, when to ask again }
	local Names = {} -- vehicle -> its name
	local Map = nil -- { Gui, Clip, Drag, Origin, East, South }

	local function IsSquad(Character, Now)
		local Known = Squad[Character]

		if not Known or Now >= Known[2] then
			local Ok, Result = pcall(function()
				return Game.Interface.PlayerList:IsSquadCharacter(Character)
			end)
			Known = { Ok and Result == true, Now + SquadEvery }
			Squad[Character] = Known
		end

		return Known[1]
	end

	local function VehicleName(Model)
		local Name = Names[Model]

		if not Name then
			local Ok, Result = pcall(function()
				return Game.Interface.Vehicle:GetDisplayName(Model)
			end)
			Name = if Ok and type(Result) == "string" then Result else Model.Name
			Names[Model] = Name
		end

		return Name
	end

	-- the map places a world point by a straight rule (Interface/Map.lua getMapPos), so three points give all of it
	local function FindMap()
		local Module = Game.Interface.Map
		local Clip = Module.Gui:FindFirstChild("ClipBin")
		local Drag = Clip and Clip:FindFirstChild("DragBin")

		if not Drag then
			return
		end

		local Origin = Module.getMapPos(Vector3.zero)
		Map = {
			Gui = Module.Gui, Clip = Clip, Drag = Drag, Origin = Origin,
			East = (Module.getMapPos(Vector3.new(1000, 0, 0)) - Origin) / 1000,
			South = (Module.getMapPos(Vector3.new(0, 0, 1000)) - Origin) / 1000,
		}
	end

	local function Gather(Wanted)
		local Found = {}
		local Now = os.clock()

		if Wanted.Players then
			for _, Player in Players:GetPlayers() do
				local Character = Player ~= LocalPlayer and Player.Character
				local Root = Character and Character:FindFirstChild("HumanoidRootPart")

				if Root then
					table.insert(Found, { Kind = "Players", Part = Root, Color = IsSquad(Character, Now) and SquadColor or nil })
				end
			end

			for Character in Squad do
				if not Character.Parent then
					Squad[Character] = nil
				end
			end
		end

		if Wanted.Zombies then
			local Folder = workspace:FindFirstChild("Zombies")

			for _, Model in if Folder then Folder:GetChildren() else {} do
				local Root = Model:IsA("Model") and (Model:FindFirstChild("HumanoidRootPart") or Model.PrimaryPart)

				if Root then
					local Kind = ZombieKinds.Of(Model.Name)

					if ZombieKinds.Passes(Kind) then
						table.insert(Found, { Kind = "Zombies", Part = Root, Name = Kind.Label, Unusual = next(Kind.Is) ~= nil })
					end
				end
			end
		end

		if Wanted.Vehicles then
			local Folder = workspace:FindFirstChild("Vehicles")

			for _, Model in if Folder then Folder:GetChildren() else {} do
				if Model:IsA("Model") and Model ~= Targeting.Vehicle then
					local Part = Model.PrimaryPart

					table.insert(Found, {
						Kind = "Vehicles", Part = Part, Model = Model,
						Position = if Part then nil else Model:GetPivot().Position,
						Name = VehicleName(Model),
					})
				end
			end

			for Model in Names do
				if not Model.Parent then
					Names[Model] = nil
				end
			end
		end

		Things = Found
	end

	local function Where(Thing)
		local Part = Thing.Part

		if Part then
			return if Part.Parent then Part.Position else nil
		end

		return if Thing.Model.Parent then Thing.Position else nil
	end

	local function ColorOf(Flag)
		local Toggle = States[Flag]
		return Toggle.Color.Value, 1 - Toggle.Color.Alpha
	end

	--// radar
	local ShownSize = nil

	local function DrawRadar()
		local Size = States["Visuals/Radar/Size"].Value
		if Size ~= ShownSize then
			ShownSize = Size
			Panel.Size = UDim2.fromOffset(Size, Size)
		end

		local Camera = workspace.CurrentCamera
		if not Camera then
			return
		end

		local Root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		local Origin = if Root then Root.Position else Camera.CFrame.Position

		-- up on the radar is the way the camera faces; its right vector stays level even when it looks straight down
		local Right = Camera.CFrame.RightVector * Vector3.new(1, 0, 1)
		if Right.Magnitude < 1e-3 then
			return
		end
		Right = Right.Unit
		local Forward = Vector3.new(Right.Z, 0, -Right.X)

		local Half = Size / 2
		local Reach = Half - 5
		local Scale = Reach / States["Visuals/Radar/Range"].Value

		local Looks = {}
		for Kind, Flag in { Players = "Visuals/Radar/Players", Zombies = "Visuals/Radar/Zombies", Vehicles = "Visuals/Radar/Vehicles" } do
			if States[Flag].Value then
				local Color, Transparency = ColorOf(Flag)
				Looks[Kind] = { Color = Color, Transparency = Transparency }
			end
		end

		RadarDots.Begin()

		for _, Thing in Things do
			local Look = Looks[Thing.Kind]
			local Position = Look and Where(Thing)

			if Position then
				local Offset = Position - Origin
				local X, Y = Offset:Dot(Right) * Scale, -Offset:Dot(Forward) * Scale

				if X * X + Y * Y <= Reach * Reach then
					local Width = if Thing.Kind == "Zombies" then (if Thing.Unusual then 7 else 4) else 6
					RadarDots.Put(Half + X, Half + Y, Width, Thing.Color or Look.Color, Look.Transparency, Thing.Kind ~= "Vehicles")
				end
			end
		end

		RadarDots.End()
	end

	--// map
	local function DrawMap(Zombies, Vehicles)
		local Corner, Size = Map.Clip.AbsolutePosition, Map.Clip.AbsoluteSize
		local Inside = Corner - Layer.AbsolutePosition
		Window.Position = UDim2.fromOffset(Inside.X, Inside.Y)
		Window.Size = UDim2.fromOffset(Size.X, Size.Y)

		-- the map itself, which is moved and zoomed inside that window
		local Start, Span = Map.Drag.AbsolutePosition - Corner, Map.Drag.AbsoluteSize
		local Mouse = UserInputService:GetMouseLocation() - GuiService:GetGuiInset() - Corner

		local Looks = {}
		if Zombies then
			local Color, Transparency = ColorOf("Visuals/Zombies/Map")
			Looks.Zombies = { Color = Color, Transparency = Transparency }
		end
		if Vehicles then
			local Color, Transparency = ColorOf("Visuals/Vehicles/Map")
			Looks.Vehicles = { Color = Color, Transparency = Transparency }
		end

		local Near, NearAt, NearDistance = nil, nil, HoverReach

		MapDots.Begin()

		for _, Thing in Things do
			local Look = Looks[Thing.Kind]
			local Position = Look and Where(Thing)

			if Position then
				local At = Map.Origin + Map.East * Position.X + Map.South * Position.Z
				local X, Y = Start.X + At.X * Span.X, Start.Y + At.Y * Span.Y

				if X >= 0 and Y >= 0 and X <= Size.X and Y <= Size.Y then
					local Vehicle = Thing.Kind == "Vehicles"
					local Width = if Vehicle then 8 elseif Thing.Unusual then 8 else 5
					MapDots.Put(X, Y, Width, Look.Color, Look.Transparency, not Vehicle)

					local Distance = (Vector2.new(X, Y) - Mouse).Magnitude
					if Distance <= NearDistance then
						Near, NearAt, NearDistance = Thing, Vector2.new(X, Y), Distance
					end
				end
			end
		end

		MapDots.End()

		if Near then
			Tip.Text = Near.Name
			Tip.Position = UDim2.fromOffset(math.round(NearAt.X), math.round(NearAt.Y) - 6)
		end
		Tip.Visible = Near ~= nil
	end

	local NextGather = 0

	Tracker.Connection(RunService.RenderStepped:Connect(function()
		local Radar = States["Visuals/Radar/Enabled"].Value
		local ZombieMap = States["Visuals/Zombies/Map"].Value
		local VehicleMap = States["Visuals/Vehicles/Map"].Value
		local OnMap = Map ~= nil and (ZombieMap or VehicleMap) and Map.Gui.Enabled

		Panel.Visible = Radar
		Layer.Visible = OnMap

		if not Radar and not ZombieMap and not VehicleMap then
			return
		end

		local Now = os.clock()
		if Now >= NextGather then
			NextGather = Now + GatherEvery

			if not Map and (ZombieMap or VehicleMap) then
				task.spawn(pcall, FindMap)
			end

			-- nothing is read while there is nothing to draw it on
			if Radar or OnMap then
				task.spawn(Gather, {
					Players = Radar and States["Visuals/Radar/Players"].Value,
					Zombies = (Radar and States["Visuals/Radar/Zombies"].Value) or (OnMap and ZombieMap),
					Vehicles = (Radar and States["Visuals/Radar/Vehicles"].Value) or (OnMap and VehicleMap),
				})
			end
		end

		if Radar then
			DrawRadar()
		end

		if OnMap then
			DrawMap(ZombieMap, VehicleMap)
		end
	end))

	Base.OnCleanup(function()
		Panel.Visible = false
		Layer.Visible = false
	end)
end
end function __DIST.H()
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Base = __DIST.load('d')
local Tracker = __DIST.load('t')
local Esp = __DIST.load('w')
local Targeting = __DIST.load('g')
local Game = __DIST.load('j')
local States = Base.Flags

local LocalPlayer = Players.LocalPlayer

local NearPlane = 0.1 -- studs in front of the camera, anything closer cannot be projected
local MaxHighlights = 25 -- Roblox draws at most 31 highlights at once, the player and zombie chams use none
local Muted = Color3.fromRGB(210, 210, 210)

-- Every vehicle is a model in workspace.Vehicles (the server keeps them all there, up to Configs/VehicleLimits.MaxVehicles).
-- The box is the model's own bounding box, which turns with the vehicle, so it fits from every angle.
return function(self)
	local ChamsParent = CoreGui
	if typeof(gethui) == "function" then
		pcall(function()
			ChamsParent = gethui()
		end)
	end

	-- the same drawing kit as the player ESP, see Core/Esp
	local Kit = Esp(States, Base.OnCleanup, 0)

	if not Kit.Ready then
		warn("[Stratos] vehicle ESP: this executor cannot draw, only the highlight will work")
	end

	--// Names, from the vehicle's own Config module, the same way the game's mouse-over text gets them
	local Names = {}

	local function NameOf(Model)
		local Name = Names[Model]
		if not Name then
			local Ok, Result = pcall(function()
				return Game.Interface.Vehicle:GetDisplayName(Model)
			end)
			Name = if Ok and type(Result) == "string" then Result else Model.Name
			Names[Model] = Name
		end
		return Name
	end

	--// Highlights, one per vehicle in range
	local Highlights = {}
	local Shown = {} -- highlight -> what was last written to it, so that only changes are written

	local function ShowHighlight(Model, Color, Opacity)
		local Highlight = Highlights[Model]

		if not Highlight or not Highlight.Parent then
			Highlight = Instance.new("Highlight")
			Highlight.Name = "StratosVehicle"
			Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			Highlight.OutlineTransparency = 0
			Highlight.Parent = ChamsParent
			Highlights[Model] = Highlight
		end

		local Last = Shown[Highlight]
		if not Last then
			Last = {}
			Shown[Highlight] = Last
			Highlight.Adornee = Model
		end

		if Last.Color ~= Color then
			Last.Color = Color
			Highlight.FillColor = Color
			Highlight.OutlineColor = Color
		end

		if Last.Opacity ~= Opacity then
			Last.Opacity = Opacity
			Highlight.FillTransparency = 1 - Opacity * 0.35
		end

		if not Last.Enabled then
			Last.Enabled = true
			Highlight.Enabled = true
		end
	end

	local function HideHighlight(Model)
		local Highlight = Highlights[Model]
		local Last = Highlight and Shown[Highlight]
		if Last and Last.Enabled then
			Last.Enabled = false
			Highlight.Enabled = false
		end
	end

	--// Projection, the same hand-made projection as the player ESP
	local Inverse = CFrame.identity
	local HalfW, HalfH, Scale = 0, 0, 1

	-- the screen box around an oriented box, or nil when any corner is behind the camera
	local function FitBox(Frame, Size)
		local Relative = Inverse * Frame
		local Half = Size * 0.5
		local Centre = Relative.Position
		local X = Relative.XVector * Half.X
		local Y = Relative.YVector * Half.Y
		local Z = Relative.ZVector * Half.Z

		local MinX, MinY, MaxX, MaxY = math.huge, math.huge, -math.huge, -math.huge

		for Corner = 0, 7 do
			local Point = Centre
				+ (if Corner % 2 == 0 then X else -X)
				+ (if Corner % 4 < 2 then Y else -Y)
				+ (if Corner < 4 then Z else -Z)

			local Depth = -Point.Z
			if Depth <= NearPlane then
				return nil
			end

			local ScreenX = HalfW + Point.X / Depth * Scale
			local ScreenY = HalfH - Point.Y / Depth * Scale

			if ScreenX < MinX then MinX = ScreenX end
			if ScreenX > MaxX then MaxX = ScreenX end
			if ScreenY < MinY then MinY = ScreenY end
			if ScreenY > MaxY then MaxY = ScreenY end
		end

		return MinX, MinY, MaxX, MaxY
	end

	-- one point on the screen, nil when it is behind the camera
	local function Project(Position)
		local Point = Inverse * Position
		local Depth = -Point.Z
		if Depth <= NearPlane then
			return nil
		end
		return Vector2.new(HalfW + Point.X / Depth * Scale, HalfH - Point.Y / Depth * Scale)
	end

	--// Pieces
	local function ToggleColor(Flag)
		local Toggle = States[Flag]
		return Toggle.Color.Value, 1 - Toggle.Color.Alpha
	end

	--// One vehicle
	local function Draw(Model, Frame, Size, Distance, Settings)
		Kit.Body(Model)

		local Left, Top, Right, Bottom = FitBox(Frame, Size)
		local Fade = Kit.Fade(Distance, Settings.MaxDistance)

		if not Left then
			-- the box reaches behind the camera: the name is still shown where the middle of the vehicle is
			local Middle = Project(Frame.Position)
			if Middle and Settings.Names then
				Kit.Text(NameOf(Model), Middle, Settings.NameColor, Settings.NameOpacity * Fade)
			end
			return
		end

		if Right < 0 or Left > HalfW * 2 or Bottom < 0 or Top > HalfH * 2 then
			return
		end

		Left, Top = math.floor(Left) - 1, math.floor(Top) - 1
		Right, Bottom = math.ceil(Right) + 1, math.ceil(Bottom) + 1
		local Middle = (Left + Right) / 2

		if Settings.Boxes then
			Kit.Box(Left, Top, Right, Bottom, Settings.BoxColor, Settings.BoxOpacity * Fade, Settings.BoxStyle, Settings.BoxFill)
		end

		if Settings.Tracers then
			Kit.Snapline(Vector2.new(HalfW, HalfH * 2), Vector2.new(Middle, Bottom), Settings.TracerColor, Settings.TracerOpacity * Fade)
		end

		if Settings.Names then
			Kit.Text(NameOf(Model), Vector2.new(Middle, Top - Kit.TextSize - 2), Settings.NameColor, Settings.NameOpacity * Fade)
		end

		if Settings.Distance then
			Kit.Text(string.format("%d studs", math.round(Distance)), Vector2.new(Middle, Bottom + 2), Muted, Fade)
		end
	end

	-- Model:GetBoundingBox walks every part of the model, and a vehicle has hundreds, so it was the most expensive thing
	-- in the frame. The box is measured once a second and in between it is carried along by the primary part (the
	-- shape of a vehicle does not change, its position does). One without a primary part is measured more often.
	local Boxes = {}

	-- a vehicle that is gone takes its highlight and what was kept about it
	local SweptAt = 0

	local function Sweep(Now)
		if Now - SweptAt < 1 then
			return
		end
		SweptAt = Now

		local Folder = workspace:FindFirstChild("Vehicles")

		for _, Kept in { Names, Highlights, Boxes } do
			for Model, Value in Kept do
				if Model.Parent ~= Folder then
					if Kept == Highlights then
						Shown[Value] = nil
						pcall(Value.Destroy, Value)
					end
					Kept[Model] = nil
				end
			end
		end
	end

	local function BoxOf(Model, Now)
		local Cached = Boxes[Model]
		local Primary = Model.PrimaryPart

		if Cached and Now < Cached.Until then
			if Cached.Offset and Primary and Primary.Parent then
				return Primary.CFrame * Cached.Offset, Cached.Size
			elseif not Cached.Offset then
				return Cached.Frame, Cached.Size
			end
		end

		local Frame, Size = Model:GetBoundingBox()

		if Cached then
			table.clear(Cached)
		else
			Cached = {}
			Boxes[Model] = Cached
		end

		Cached.Size = Size
		if Primary and Primary.Parent then
			Cached.Offset = Primary.CFrame:ToObjectSpace(Frame)
			Cached.Until = Now + 1 + math.random()
		else
			Cached.Frame = Frame
			Cached.Until = Now + 0.2
		end

		return Frame, Size
	end

	--// Every frame
	local Settings = {}
	local Candidates = {}
	local Hidden = false

	local function ByDistance(A, B)
		return A.Distance < B.Distance
	end

	local function HideAll()
		for Model in Highlights do
			HideHighlight(Model)
		end
	end

	Tracker.Connection(RunService.RenderStepped:Connect(function()
		Kit.Begin()
		Sweep(os.clock())

		if not States["Visuals/Vehicles/Enabled"].Value then
			if not Hidden then
				HideAll()
				Hidden = true
			end
			return
		end
		Hidden = false

		local Camera = workspace.CurrentCamera
		local Folder = workspace:FindFirstChild("Vehicles")
		if not Camera or not Folder then
			return
		end

		local Viewport = Camera.ViewportSize
		Inverse = Camera.CFrame:Inverse()
		HalfW, HalfH = Viewport.X / 2, Viewport.Y / 2
		Scale = HalfH / math.tan(math.rad(Camera.FieldOfView) / 2)

		Settings.Boxes = States["Visuals/Vehicles/Boxes"].Value
		Settings.BoxColor, Settings.BoxOpacity = ToggleColor("Visuals/Vehicles/Boxes")
		Settings.BoxStyle = States["Visuals/Vehicles/BoxStyle"].Value
		Settings.Names = States["Visuals/Vehicles/Names"].Value
		Settings.NameColor, Settings.NameOpacity = ToggleColor("Visuals/Vehicles/Names")
		Settings.Distance = States["Visuals/Vehicles/Distance"].Value
		Settings.Tracers = States["Visuals/Vehicles/Tracers"].Value
		Settings.TracerColor, Settings.TracerOpacity = ToggleColor("Visuals/Vehicles/Tracers")
		local Highlight = States["Visuals/Vehicles/Highlight"].Value
		local HighlightColor, HighlightOpacity = ToggleColor("Visuals/Vehicles/Highlight")
		local MaxDistance = States["Visuals/Vehicles/MaxDistance"].Value
		Settings.MaxDistance = MaxDistance
		Settings.BoxFill = States["Visuals/Vehicles/BoxFill"].Value

		local Mine = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		local Origin = if Mine then Mine.Position else Camera.CFrame.Position
		local Now = os.clock()

		-- every vehicle in range, the rest is never projected
		table.clear(Candidates)

		for _, Model in Folder:GetChildren() do
			local Primary = Model:IsA("Model") and Model.PrimaryPart
			local Far = Primary and (Primary.Position - Origin).Magnitude > MaxDistance + 100

			if Model:IsA("Model") and Model ~= Targeting.Vehicle and not Far then
				local Frame, Size = BoxOf(Model, Now)
				local Distance = (Frame.Position - Origin).Magnitude

				if Distance <= MaxDistance then
					table.insert(Candidates, { Model = Model, Frame = Frame, Size = Size, Distance = Distance })
					continue
				end
			end

			HideHighlight(Model)
		end

		table.sort(Candidates, ByDistance)

		for Index, Candidate in Candidates do
			if Highlight and Index <= MaxHighlights then
				ShowHighlight(Candidate.Model, HighlightColor, HighlightOpacity)
			else
				HideHighlight(Candidate.Model)
			end

		end

		-- farthest first, so that nearer ones are drawn over them
		for Index = #Candidates, 1, -1 do
			local Candidate = Candidates[Index]
			Draw(Candidate.Model, Candidate.Frame, Candidate.Size, Candidate.Distance, Settings)
		end
	end))

	Base.OnCleanup(function()
		for _, Highlight in Highlights do
			pcall(Highlight.Destroy, Highlight)
		end
		table.clear(Highlights)
		table.clear(Shown)
	end)
end
end function __DIST.I()-- Generated by Pipeline/Build.luau, do not edit

return {
	Interface = {
		{ Category = "Combat", Name = "Aim", Load = __DIST.load('e') },
		{ Category = "Visuals", Name = "Players", Load = __DIST.load('f') },
		{ Category = "Visuals", Name = "Zombies", Load = __DIST.load('l') },
		{ Category = "Visuals", Name = "Loot", Load = __DIST.load('m') },
		{ Category = "Visuals", Name = "World", Load = __DIST.load('n') },
		{ Category = "Visuals", Name = "View", Load = __DIST.load('o') },
		{ Category = "Visuals", Name = "Effects", Load = __DIST.load('p') },
		{ Category = "Visuals", Name = "Skins", Load = __DIST.load('r') },
	},
	Features = {
		{ Category = "Combat", Name = "Aim", Load = __DIST.load('s') },
		{ Category = "Visuals", Name = "Players", Load = __DIST.load('x') },
		{ Category = "Visuals", Name = "Zombies", Load = __DIST.load('y') },
		{ Category = "Visuals", Name = "Loot", Load = __DIST.load('z') },
		{ Category = "Visuals", Name = "World", Load = __DIST.load('A') },
		{ Category = "Visuals", Name = "Cosmetics", Load = __DIST.load('B') },
		{ Category = "Visuals", Name = "Crosshair", Load = __DIST.load('C') },
		{ Category = "Visuals", Name = "Extras", Load = __DIST.load('D') },
		{ Category = "Visuals", Name = "KillFeed", Load = __DIST.load('E') },
		{ Category = "Visuals", Name = "Map", Load = __DIST.load('F') },
		{ Category = "Visuals", Name = "Radar", Load = __DIST.load('G') },
		{ Category = "Visuals", Name = "Vehicles", Load = __DIST.load('H') },
	},
}
end function __DIST.J()
local Base = __DIST.load('d')
local Support = __DIST.load('b')
local Modules = __DIST.load('I')
local Window = Base.Window

-- what the sidebar calls each folder of Interface
local Titles = { Combat = "Aimbot", Visuals = "Visuals", Misc = "Miscellaneous" }

return function(self)
	local Category

	for _, Module in Modules.Interface do
		if Module.Category ~= Category then
			Category = Module.Category
			Window:Category(Titles[Category] or Category)
		end
		-- one menu part that fails must not take the Settings tab, Unload and every feature with it
		local Ok, Error = pcall(Module.Load, self)
		if not Ok then
			warn(`[Stratos] menu {Module.Category}/{Module.Name}: {Error}`)
			Base.Notify("Part of the menu failed to load, see the console (F9).", "info")
		end
	end

	Base.AddSettings()

	-- what was left out of the menu because this executor cannot run it goes, and is said once
	Window:Prune()

	local Lacking = {}
	for _, Entry in {
		{ "Hooks", "hookfunction" }, { "Upvalues", "debug upvalue functions" }, { "Readonly", "setreadonly" },
		{ "Modules", "getloadedmodules" }, { "Draws", "drawing functions" },
	} do
		if not Support[Entry[1] ] then
			table.insert(Lacking, Entry[2])
		end
	end
	if #Lacking > 0 then
		Base.Notify({ Text = `Some options are hidden, your executor has no {table.concat(Lacking, ", ")}`, Icon = "info", Duration = 10 })
	end

	-- the rest loads without a part that fails (after a game update, say), and you are told that something is missing
	local function Start(Name, Load)
		local Thread = task.spawn(function()
			local Ok, Error = xpcall(Load, debug.traceback, self)
			if Ok and _P.cfg == "Test" then
				print(`[Stratos test] loaded {Name}`)
			end
			if not Ok then
				warn(`[Stratos] {Name}: {Error}`)
				Base.Notify("Part of the script failed to load, see the console (F9).", "info")
			end
		end)

		Base.OnCleanup(function()
			-- cancelling one that has finished or failed is nothing to report
			pcall(task.cancel, Thread)
		end)
	end

	for _, Module in Modules.Features do
		Start(`{Module.Category}/{Module.Name}`, Module.Load)
	end
end end end
local Players = game:GetService("Players")
local Warning = __DIST.load('a')

-- Load requires the route only when called: requiring it builds the menu, so nothing of it exists until the warning is
-- accepted
local Routes = {
	{
		Name = "Apocalypse Rising 2",
		Load = function()
			return __DIST.load('J')
		end,
		UniverseId = 358276974,
	},
}

for _, Route in Routes do
	if _P.cfg == "Test" or (Route.UniverseId and Route.UniverseId == game.GameId) then
		-- nothing loads until the character is in the world for the first time, past the game's menus
		Warning.WaitForCharacter()

		-- answered Continue with "Remember my answer" ticked before: not asked again. Only that answer is kept, a
		-- remembered Cancel would be a script that never loads
		local Remembered = "Stratos/accepted.txt"

		if not (typeof(isfile) == "function" and isfile(Remembered)) then
			local Accepted, Remember = Warning.Ask({
				Title = "Stratos is detected",
				Text = `{Route.Name}'s anti-cheat can detect this script, and using it can get this account banned. Use an account you are willing to lose.\n\nPress Continue to load it, or Cancel to stop now. Nothing has been changed in the game yet.`,
				Confirm = "Continue",
				Cancel = "Cancel",
				Delay = 3,
				Remember = true,
			})

			if not Accepted then
				return
			end

			if Remember then
				pcall(function()
					if not isfolder("Stratos") then
						makefolder("Stratos")
					end
					writefile(Remembered, "Continue")
				end)
			end
		end

		local Loaded = Route.Load()(Route)

		return Loaded
	end
end

Players.LocalPlayer:Kick("Stratos does not support this game.")

