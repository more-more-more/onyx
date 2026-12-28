-- Several elements side by side
local Theme = require("@libraries/Interface/Theme")
local Animator = require("@libraries/Interface/Animator")
local Render = require("@libraries/Interface/Render")
local Controls = require("@libraries/Interface/Controls")

local Dim2 = UDim2.new
local Offset = UDim2.fromOffset
local Floor = math.floor
local Metrics = Theme.Metrics
local Place = Animator.Place
local New = Render.New
local Section = Controls.Section

-- Elements side by side: `local row = Section:Row()`, then `row:Slider{...}; row:Slider{...}`.
-- Each element gets a cell of its own; the cells share the row's width, so a hidden one gives its
-- room to the others. Inside a cell, an element works as it does in a section: it's sized from its
-- cell (see trackWidth), it joins search, configs, DependsOn and tooltips under the section's name.
function Section:Row(Options)
	Options = Options or {}
	local Owner, Menu = self, self.Window
	local Item = self:_Item(Metrics.Row, "Row", nil, false)
	local Row = { Item = Item, Cells = {}, Gap = Options.Gap or Metrics.Gap + 2 }

	-- Gives every shown cell its share of the width and the row the tallest cell's height. Cells
	-- whose width changed are drawn again with their own resize jobs.
	local function Arrange(Animated)
		local Shown = {}
		for _, Cell in Row.Cells do
			if Cell.Item and Cell.Item.Visible then
				table.insert(Shown, Cell)
			end
		end
		local Column = Owner.Tab and Owner.Tab.Wide and Menu.ColumnW * 2 + Metrics.Pad or Menu.ColumnW
		local Total, Gap = Item.CellWidth or Column - Metrics.Pad * 2, Row.Gap
		local Share = (Total - Gap * math.max(#Shown - 1, 0)) / math.max(#Shown, 1)
		local Height = 0
		for _, Cell in Shown do
			Height = math.max(Height, Cell.Item.Height)
		end
		for Index, Cell in Shown do
			local Left = Floor((Index - 1) * (Share + Gap))
			local Right = Index == #Shown and Total or Floor((Index - 1) * (Share + Gap) + Share)
			local Width = Right - Left
			local Resized = Cell.Item.CellWidth ~= Width
			Cell.Item.CellWidth = Width
			Cell.Holder.Size = Offset(Width, Cell.Item.Height)
			-- Shorter cells sit at the bottom, so a textbox lines up with a dropdown's box beside it.
			Place(Cell.Holder, "Position", Offset(Left, Height - Cell.Item.Height), Animated and not Resized)
			if Resized then
				for _, Job in Cell.Jobs do
					Job()
				end
			end
		end
		local Visible = #Shown > 0
		local Changed = Visible ~= Item.Visible or (Visible and Height ~= Item.Height)
		Item.Visible = Visible
		if Visible then
			Item.Height = Height
			Item.Frame.Size = Dim2(1, 0, 0, Height)
		end
		return Changed
	end

	function Row:Layout(Animated)
		Arrange(Animated)
		Owner:Layout(Animated)
	end

	local function NewCell()
		local Cell = { Jobs = {} }
		Cell.Holder = New("Frame", { Size = Offset(0, 0) }, Item.Frame)
		-- The element sees a section whose fields and methods are the real section's, except that
		-- its item goes in this cell and a change of size lays out the row first.
		Cell.Proxy = setmetatable({
			_Item = function(_, Height, Kind, Name, Indexed)
				local Frame = New("Frame", { Size = Dim2(1, 0, 0, Height) }, Cell.Holder)
				local CellItem = setmetatable({
					Frame = Frame,
					Height = Height,
					Kind = Kind,
					Name = Name,
					Section = Cell.Proxy,
					Slots = {},
					Visible = true,
					Row = Row,
				}, {
					__index = function(_, Key)
						if Key == "Y" then
							return Item.Y + Cell.Holder.Position.Y.Offset
						end
						return nil
					end,
				})
				Cell.Item = CellItem
				if Name and Indexed ~= false then
					table.insert(Menu.Index, CellItem)
				end
				Row:Layout(false)
				return CellItem
			end,
			Layout = function(_, Animated)
				Row:Layout(Animated)
			end,
		}, { __index = Owner, __newindex = Owner })
		table.insert(Row.Cells, Cell)
		return Cell
	end

	-- row:Slider{...}, row:Toggle{...} and the rest: any element a section can make.
	setmetatable(Row, {
		__index = function(_, Key)
			local Method = Section[Key]
			if type(Method) ~= "function" or string.sub(Key, 1, 1) == "_" then
				return nil
			end
			return function(_, ...)
				local Cell = NewCell()
				local Before = #Menu.ResizeJobs
				local Object = Method(Cell.Proxy, ...)
				for Index = Before + 1, #Menu.ResizeJobs do
					table.insert(Cell.Jobs, Menu.ResizeJobs[Index])
				end
				if not Cell.Item then
					Cell.Holder:Destroy()
					table.remove(Row.Cells, table.find(Row.Cells, Cell))
				end
				Row:Layout(false)
				return Object
			end
		end,
	})

	-- Registered before any cell's own jobs, so a resize spreads the new width over the cells first.
	table.insert(Menu.ResizeJobs, function()
		Arrange(false)
	end)
	Item.Visible = false
	Owner:Layout(false)
	return Row
end

return nil
