local State = require("@libraries/Interface/State")
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Shading = require("@libraries/Interface/Shading")
local Events = require("@libraries/Interface/Events")
local Pointer = require("@libraries/Interface/Pointer")
local Fading = require("@libraries/Interface/Fader")
local Controls = require("@libraries/Interface/Controls")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Metrics, Current = Theme.Metrics, Theme.Current
local Jobs, Animate, Place = Animator.Jobs, Animator.Animate, Animator.Place
local Refresh, SetText, New, Label = Render.Refresh, Render.SetText, Render.New, Render.Label
local AddGradient = Shading.AddGradient
local Fire = Events.Fire
local Hoverable = Pointer.Hoverable
local NewGroupFader = Fading.NewGroupFader
local Window = Controls.Window

-- The shorthand form: Confirm / Cancel labels and one Callback(accepted).
local function DialogButtons(Options)
	if Options.Buttons then
		return Options.Buttons
	end
	local Callback = Options.Callback
	local List = {}
	if Options.Cancel ~= false then
		table.insert(List, {
			Text = Options.Cancel or "Cancel",
			Cancel = true,
			Callback = function()
				Fire(Callback, false)
			end,
		})
	end
	table.insert(List, {
		Text = Options.Confirm or "Confirm",
		Primary = true,
		Delay = Options.Delay,
		Callback = function()
			Fire(Callback, true)
		end,
	})
	return List
end

function Window:Dialog(Options)
	Options = Options or {}
	local Handle = { Options = Options, Closed = false }
	function Handle.Close()
		if Handle.Closed then
			return
		end
		Handle.Closed = true
		local Queued = table.find(self.DialogQueue, Handle)
		if Queued then
			table.remove(self.DialogQueue, Queued)
		end
		if Handle.Shut then
			Handle.Shut()
		end
	end
	if self.ActiveDialog then
		table.insert(self.DialogQueue, Handle)
	else
		self:_OpenDialog(Handle)
	end
	return Handle
end

function Window:_OpenDialog(Handle)
	local Options, Pad = Handle.Options, Metrics.Pad
	local Width = Options.Width or 320
	self.ActiveDialog = Handle
	self:CloseSearch()
	self:CloseFloating()
	self:_HideTip()

	local Host = New("Frame", { Name = "DialogHost", Size = Dim2(1, 0, 1, 0), Visible = false, ZIndex = 25 }, self.Root)
	local Overlay = New("TextButton", {
		BackgroundTransparency = 0.45,
		BackgroundColor3 = Color3.new(0, 0, 0),
		Size = Dim2(1, 0, 1, 0),
		Radius = Metrics.WindowRadius,
	}, Host)
	local Modal = New(
		"TextButton",
		{ Bg = "Background", Size = Offset(Width, 120), Radius = Metrics.WindowRadius, Border = "Outline" },
		Overlay
	)
	Label(Modal, {
		Text = Options.Title or "",
		TextSize = 14,
		Weight = Enum.FontWeight.SemiBold,
		X = Pad * 2,
		Y = Pad + 2,
		RowH = 20,
		W = Width - Pad * 4,
		Truncate = Enum.TextTruncate.AtEnd,
	})
	local Body = New("TextLabel", {
		Fg = "InactiveText",
		TextSize = 13,
		TextWrapped = true,
		Text = Options.Text or "",
		Position = Offset(Pad * 2, 42),
		Size = Offset(Width - Pad * 4, 200),
	}, Modal)
	local Fader = NewGroupFader(Host, Overlay, 0)
	local Buttons, Height = {}, 120

	local function Spot(OffsetY)
		return Offset(Floor((self.Width - Width) / 2), Floor((self.Height - Height) / 2) + OffsetY)
	end

	-- Buttons sit right-aligned on the last row; everything is placed from measured text.
	local function Layout()
		local TextH = (Options.Text and Options.Text ~= "") and math.ceil(Body.TextBounds.Y) or 0
		local RowY = 42 + TextH + (TextH > 0 and 18 or 4)
		Height = RowY + 28 + Pad * 2
		Modal.Size = Offset(Width, Height)
		local X = Width - Pad * 2
		for Index = #Buttons, 1, -1 do
			local B = Buttons[Index]
			B.Width = math.max(B.Width or 0, 76, math.ceil(B.Text.TextBounds.X) + 28)
			X -= B.Width
			B.Button.Position = Offset(X + 1, RowY + 1)
			B.Button.Size = Offset(B.Width - 2, 26)
			B.Text.Position = Offset(Floor((B.Width - 2 - math.ceil(B.Text.TextBounds.X)) / 2), B.TextY)
			X -= 6
		end
		if Handle.Shown then
			Place(Modal, "Position", Spot(0), not State.Instant, "Smooth")
		end
	end
	Handle.Place = function()
		Modal.Position = Spot(0)
	end

	local function Press(B)
		if not B.Enabled or Handle.Closed then
			return
		end
		Handle.Close()
		Fire(B.Spec.Callback)
	end
	Handle.Accept = function()
		local Chosen = nil
		for _, B in Buttons do
			if B.Spec.Primary then
				Chosen = B
			end
		end
		Press(Chosen or Buttons[#Buttons])
	end
	Handle.Dismiss = function()
		if Options.Dismissable == false then
			return
		end
		for _, B in Buttons do
			if B.Spec.Cancel then
				Press(B)
				return
			end
		end
		Handle.Close()
	end

	for Index, Spec in DialogButtons(Options) do
		local B = { Spec = Spec, Enabled = true, Hover = false }
		local Primary = Spec.Primary == true
		B.Button = New("TextButton", {
			Bg = function()
				local Base = (Primary and B.Enabled) and Current.Element:Lerp(Current.Accent, 0.25) or Current.Element
				return (B.Hover and B.Enabled) and Base:Lerp(Current.HoveredElement, 0.5) or Base
			end,
			Border = function()
				return (Primary and B.Enabled) and Current.Accent or Current.Outline
			end,
			BackgroundTransparency = 0,
			Radius = Metrics.Radius,
			Size = Offset(74, 26),
		}, Modal)
		AddGradient(B.Button)
		B.Stroke = B.Button:FindFirstChildOfClass("UIStroke")
		B.Fill = New("Frame", {
			Bg = "Accent",
			BackgroundTransparency = 0.75,
			Size = Dim2(0, 0, 1, 0),
			Radius = Metrics.Radius,
			Visible = false,
		}, B.Button)
		B.Text = Label(B.Button, {
			Text = Spec.Text or "OK",
			TextSize = 13,
			RowH = 26,
			Fg = function()
				return B.Enabled and Current.Text or Current.InactiveText
			end,
		})
		B.TextY = B.Text.Position.Y.Offset
		B.Text:GetPropertyChangedSignal("TextBounds"):Connect(Layout)
		local function Paint()
			Refresh(B.Button, "Fast")
			Refresh(B.Stroke, "Fast")
			Refresh(B.Text, "Fast")
		end
		Hoverable(B.Button, function()
			B.Hover = true
			Paint()
		end, function()
			B.Hover = false
			Paint()
		end)
		B.Button.MouseButton1Click:Connect(function()
			Press(B)
		end)

		-- Delay: the button counts down, filling as it goes, before it can be pressed.
		local Delay = tonumber(Spec.Delay)
		if Delay and Delay > 0 then
			B.Enabled, B.Remaining = false, Delay
			B.Fill.Visible = true
			SetText(B.Text, ("%s (%d)"):format(Spec.Text or "OK", math.ceil(Delay)))
			local Shown = math.ceil(Delay)
			local function Tick(Delta)
				if Handle.Closed then
					Jobs[Tick] = nil
					return
				end
				B.Remaining -= Delta
				B.Fill.Size = Dim2(math.clamp(1 - B.Remaining / Delay, 0, 1), 0, 1, 0)
				if B.Remaining <= 0 then
					Jobs[Tick] = nil
					B.Enabled = true
					SetText(B.Text, Spec.Text or "OK")
					Animate(B.Fill, "BackgroundTransparency", 1, "Fast")
					Paint()
				elseif math.ceil(B.Remaining) ~= Shown then
					Shown = math.ceil(B.Remaining)
					SetText(B.Text, ("%s (%d)"):format(Spec.Text or "OK", Shown))
				end
			end
			Jobs[Tick] = true
		end
		Buttons[Index] = B
	end
	Handle.Buttons = Buttons
	Body:GetPropertyChangedSignal("TextBounds"):Connect(Layout)
	Layout()

	Overlay.MouseButton1Click:Connect(function()
		Handle.Dismiss()
	end)

	Handle.Shut = function()
		if self.ActiveDialog == Handle then
			self.ActiveDialog = nil
		end
		Place(Modal, "Position", Spot(7), not State.Instant, "Fast")
		Fader:Hide(function()
			Host:Destroy()
			local NextDialog = table.remove(self.DialogQueue, 1)
			if NextDialog and not self.ActiveDialog then
				self:_OpenDialog(NextDialog)
			end
		end)
	end

	Handle.Shown = true
	Modal.Position = Spot(10)
	Place(Modal, "Position", Spot(0), not State.Instant, "Smooth")
	Fader:Show()
end

return nil
