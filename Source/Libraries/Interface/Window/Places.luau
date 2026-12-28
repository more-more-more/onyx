-- Where the overlays were left, and the favourites file
local HttpService = game:GetService("HttpService")

local State = require("@libraries/Interface/State")
local Controls = require("@libraries/Interface/Controls")
local Configs = require("@libraries/Interface/Window/Configs")

local Window = Controls.Window
local EnsureFolder = Configs.EnsureFolder

-- Where the window and the panels on screen were put, kept between runs on its own, not as part of a config:
-- { Window = { x, y, width, height }, Watermark = { x, y }, ... }
local LayoutStore = { Path = "Blossom/layout.json", Memory = {} }

function LayoutStore.read()
	local Data = LayoutStore.Memory
	if typeof(readfile) == "function" and typeof(isfile) == "function" and isfile(LayoutStore.Path) then
		local Ok, Decoded = pcall(function()
			return HttpService:JSONDecode(readfile(LayoutStore.Path))
		end)
		Data = Ok and type(Decoded) == "table" and Decoded or {}
	end
	local Places = {}
	for Name, At in Data do
		if type(At) == "table" and type(At[1]) == "number" and type(At[2]) == "number" then
			Places[Name] = table.clone(At)
		end
	end
	return Places
end

function LayoutStore.write(Places)
	if typeof(writefile) ~= "function" then
		LayoutStore.Memory = table.clone(Places)
		return
	end
	pcall(function()
		EnsureFolder(State.DataFolder)
		writefile(LayoutStore.Path, HttpService:JSONEncode(Places))
	end)
end

-- Notes where something with a place name has been put; _SavePlaces writes it down.
function Window:_NotePlace(Target, Position)
	local Name = self.PlaceNames[Target]
	if not Name then
		return
	end
	Position = Position or Target.Position
	local At = { Position.X.Offset, Position.Y.Offset }
	if Target == self.Holder then
		At[3], At[4] = self.Width, self.Height
	end
	self.Places[Name] = At
end

function Window:_SavePlaces()
	LayoutStore.write(self.Places)
end

local FavouritesStore = { Path = "Blossom/favourites.json", Memory = {} }

function FavouritesStore.read()
	if typeof(readfile) == "function" and typeof(isfile) == "function" then
		if not isfile(FavouritesStore.Path) then
			return {}
		end
		local Ok, Data = pcall(function()
			return HttpService:JSONDecode(readfile(FavouritesStore.Path))
		end)
		local List = {}
		if Ok and type(Data) == "table" then
			for _, Flag in Data do
				if type(Flag) == "string" then
					table.insert(List, Flag)
				end
			end
		end
		return List
	end
	return table.clone(FavouritesStore.Memory)
end

function FavouritesStore.write(List)
	if typeof(writefile) ~= "function" then
		FavouritesStore.Memory = table.clone(List)
		return
	end
	EnsureFolder(State.DataFolder)
	writefile(FavouritesStore.Path, HttpService:JSONEncode(List))
end

return {
	LayoutStore = LayoutStore,
	FavouritesStore = FavouritesStore,
}
