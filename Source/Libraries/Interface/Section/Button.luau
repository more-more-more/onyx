local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Controls = require("@libraries/Interface/Controls")
local Slider = require("@libraries/Interface/Section/Slider")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Metrics, Current = Theme.Metrics, Theme.Current
local Jobs, EnsureLoop = Animator.Jobs, Animator.EnsureLoop
local NoFade, Bind, Refresh, SetText, New, Label =
	Render.NoFade, Render.Bind, Render.Refresh, Render.SetText, Render.New, Render.Label
local CenteredLabel = Render.CenteredLabel
local AddGradient = Shading.AddGradient
local Fire = Events.Fire
local Interactive, Section = Controls.Interactive, Controls.Section
local TrackWidth = Slider.TrackWidth

function Section:Button(Options)
	local Item = self:_Item(Metrics.ButtonH, "Button", Options.Name)
	local Menu = self.Window
	local Button = New("TextButton", {
		Position = Offset(1, 1),
		Size = Dim2(1, -2, 0, Metrics.ButtonH - 2),
		Radius = Metrics.Radius,
		Border = "Outline",
		BackgroundTransparency = 0,
	}, Item.Frame)
	Interactive(Button, "Element", "HoveredElement", "Inline")
	AddGradient(Button)
	local Object = { Item = Item, Instance = Button, Callback = Options.Callback, Armed = false }
	local Text, SetWidth = CenteredLabel(Button, TrackWidth(Menu, Item), {
		Text = Options.Name,
		TextSize = 13,
		RowH = Metrics.ButtonH - 2,
		Fg = function()
			return Object.Armed and Current.Accent or Current.Text
		end,
	})

	-- Confirm = true (or a custom prompt): the first click asks, a second click within
	-- ConfirmTime seconds runs it, and otherwise it quietly resets. While armed the button counts
	-- down: "Confirm? (2.5s)".
	local Prompt = Options.Confirm == true and "Confirm?" or Options.Confirm
	local ConfirmTime = Options.ConfirmTime or 3
	local Stroke = Button:FindFirstChildOfClass("UIStroke")
	Bind(Stroke, "Color", function()
		return Object.Armed and Current.Accent or Current.Outline
	end)

	-- The countdown is its own label, centred from a twin whose digits are all "0". Digits differ in
	-- width, so centring on the live text would nudge it sideways every tenth of a second.
	local Countdown, Meter
	local Width = TrackWidth(Menu, Item)
	local function PlaceCountdown()
		if not Countdown then
			return
		end
		local Inner = Width - 12
		Countdown.Size = Offset(Inner, Metrics.ButtonH - 2)
		Meter.Size = Countdown.Size
		local Shown = math.min(math.ceil(Meter.TextBounds.X), Inner)
		Countdown.Position = Offset(Floor((Width - Shown) / 2), Countdown.Position.Y.Offset)
	end
	local function ShowCountdown(Caption)
		if not Countdown then
			Countdown = Label(Button, { Text = "", TextSize = 13, RowH = Metrics.ButtonH - 2, Fg = "Accent" })
			Meter = Label(Button, { Text = "", TextSize = 13, RowH = Metrics.ButtonH - 2, TextTransparency = 1 })
			NoFade[Meter] = true
			Meter:GetPropertyChangedSignal("TextBounds"):Connect(PlaceCountdown)
		end
		SetText(Countdown, Caption)
		SetText(Meter, (string.gsub(Caption, "%d", "0")))
		PlaceCountdown()
	end

	table.insert(Menu.ResizeJobs, function()
		Width = TrackWidth(Menu, Item)
		SetWidth(Width)
		PlaceCountdown()
	end)

	local Tick
	local function Arm(Armed)
		if Object.Armed == Armed then
			return
		end
		Object.Armed = Armed
		if Tick then
			Jobs[Tick] = nil
			Tick = nil
		end
		Text.Visible = not Armed
		if Countdown then
			Countdown.Visible = Armed
		end
		Refresh(Stroke, "Fast")
		Refresh(Text, "Fast")
		if not Armed then
			return
		end
		local Left, Caption = ConfirmTime, nil
		local function Update()
			-- Rounded up to a tenth, so it reads "3.0s" when armed and "0.1s" just before it resets.
			local NextCaption = ("%s (%.1fs)"):format(Prompt, math.ceil(math.max(Left, 0) * 10 - 1e-6) / 10)
			if NextCaption ~= Caption then
				Caption = NextCaption
				ShowCountdown(Caption)
			end
		end
		Update()
		Tick = function(Delta)
			Left -= Delta
			if Left <= 0 then
				Arm(false)
			else
				Update()
			end
		end
		Jobs[Tick] = true
		EnsureLoop()
	end
	Object.Disarm = function()
		Arm(false)
	end
	Button.Destroying:Once(function()
		if Tick then
			Jobs[Tick] = nil
			Tick = nil
		end
	end)

	Button.MouseButton1Click:Connect(function()
		if Prompt and not Object.Armed then
			Arm(true)
			return
		end
		Arm(false)
		Fire(Object.Callback)
	end)
	return Object
end

return nil
