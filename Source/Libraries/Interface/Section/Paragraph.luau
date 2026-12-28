local Theme = require("@libraries/Interface/Theme")
local Render = require("@libraries/Interface/Render")
local Controls = require("@libraries/Interface/Controls")
local Inline = require("@libraries/Interface/Section/Inline")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Metrics = Theme.Metrics
local New, Label = Render.New, Render.Label
local Section = Controls.Section
local WrapMeter, SetWrapped = Inline.WrapMeter, Inline.SetWrapped

-- Text that wraps onto as many lines as it needs, with an optional title. Its height follows the
-- text's own TextBounds, so a late layout, a new font or a resize just measures it again.
function Section:Paragraph(Options)
	if type(Options) == "string" then
		Options = { Text = Options }
	end
	local Owner, Title = self, Options.Title
	local Item = self:_Item(Metrics.Row, "Paragraph", Title, false)
	local Top = Title and Metrics.Row + 3 or 0
	if Title then
		Label(Item.Frame, { Text = Title, Truncate = Enum.TextTruncate.AtEnd })
	end
	local Body = New("TextLabel", {
		Fg = Options.Color and function()
			return Options.Color
		end or "InactiveText",
		TextSize = 12,
		TextWrapped = true,
		Text = Options.Text or "",
		Position = Offset(0, Top),
		Size = Dim2(1, 0, 0, 14),
	}, Item.Frame)
	local Meter = WrapMeter(Body)
	local Object = { Item = Item, Instance = Body }

	local function Fit()
		local TextH = math.ceil(Meter.TextBounds.Y)
		local Height = math.max(Top + TextH, Metrics.Row)
		Body.Size = Dim2(1, 0, 0, math.max(TextH, 14))
		if Height ~= Item.Height then
			Item.Height = Height
			Item.Frame.Size = Dim2(1, 0, 0, Height)
			Owner:Layout(false)
		end
	end
	Meter:GetPropertyChangedSignal("TextBounds"):Connect(Fit)
	-- A narrower column wraps onto more lines; measure again whenever the window is resized too.
	table.insert(self.Window.ResizeJobs, Fit)
	Fit()

	function Object:Set(Text)
		SetWrapped(Body, Meter, Text)
		Fit()
	end
	return Object
end

return nil
