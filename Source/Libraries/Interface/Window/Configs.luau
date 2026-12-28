-- Saving and loading configs
local HttpService = game:GetService("HttpService")

local State = require("@libraries/Interface/State")
local Events = require("@libraries/Interface/Events")
local Controls = require("@libraries/Interface/Controls")

local NewListener = Events.NewListener
local Window = Controls.Window

local ConfigMemory = {}
-- Where everything the menu saves is kept: Blossom.new's Folder moves it all, ConfigFolder the configs alone.
State.DataFolder, State.ConfigFolder = "Blossom", "Blossom"
local function ConfigPath(Name)
	return State.ConfigFolder .. "/" .. Name .. ".json"
end
local function DataPath(Name)
	return State.DataFolder .. "/" .. Name
end

-- makes a folder, and the ones above it
local function EnsureFolder(Path)
	if typeof(isfolder) ~= "function" or typeof(makefolder) ~= "function" then
		return
	end
	local Made
	for Part in string.gmatch(Path, "[^/]+") do
		Made = Made and Made .. "/" .. Part or Part
		if not isfolder(Made) then
			makefolder(Made)
		end
	end
end

-- An element's value in the form configs store it.
local function EncodeValue(Object)
	local Value = Object.Value
	if Object.Swatch then
		Value = {
			Color = Object.Value:ToHex(),
			Alpha = Object.Alpha,
			Animation = if Object.Animation ~= "None" then Object.Animation else nil,
		}
	elseif Object.Chip ~= nil then
		Value = { Key = Object.Key and Object.Key.Name or false, Mode = Object.Mode }
	elseif Object.Multi then
		local List = {}
		for Option, Enabled in Object.Value do
			if Enabled then
				table.insert(List, Option)
			end
		end
		Value = List
	end
	return Value
end

-- One bad entry (an old format, a removed key name) shouldn't stop the rest from loading.
local function DecodeInto(Object, Value)
	pcall(function()
		if Object.Swatch then
			-- a color saved with no animation stops the one it has
			Object.Animation = if Value.Animation == "Rainbow" or Value.Animation == "Pulse"
				then Value.Animation
				else "None"
			Object:Set(Color3.fromHex(Value.Color), Value.Alpha)
		elseif Object.Chip ~= nil then
			-- a config cannot leave the menu without a key to open it
			if Object.KeepsKey and not (Value.Key and not string.find(Value.Key, "MouseButton", 1, true)) then
				return
			end
			Object.Mode = Value.Mode or Object.Mode
			local Key = nil
			if Value.Key then
				Key = string.find(Value.Key, "MouseButton", 1, true) and Enum.UserInputType[Value.Key]
					or Enum.KeyCode[Value.Key]
			end
			Object:Set(Key)
		else
			Object:Set(Value)
		end
	end)
end

-- Sets every element there is from values by flag, the rest are put in Missing. The theme goes first: choosing one
-- sets every color, which the saved colors then change.
local function ApplyValues(Flags, Values, Missing)
	for Pass = 1, 2 do
		for Flag, Value in Values do
			local Object = Flags[Flag]
			if Object then
				if (Object.Early == true) == (Pass == 1) then
					DecodeInto(Object, Value)
				end
			elseif Pass == 2 then
				Missing[Flag] = Value
			end
		end
	end
end

function Window:_Serialize()
	local Data = {}
	-- Values for elements that aren't built right now (a plugin that's off) stay in the config.
	for Flag, Value in self.UnclaimedValues do
		Data[Flag] = Value
	end
	for Flag, Object in self.Flags do
		local Value = EncodeValue(Object)
		if Value ~= nil then
			Data[Flag] = Value
		end
	end
	return HttpService:JSONEncode(Data)
end

function Window:_Deserialize(Json)
	local Ok, Data = pcall(HttpService.JSONDecode, HttpService, Json)
	if not Ok or type(Data) ~= "table" then
		return false
	end
	-- values with no element yet are kept for one that appears later, such as one in a plugin that's off for now
	ApplyValues(self.Flags, Data, self.UnclaimedValues)
	return true
end

-- The element registered under a flag, or nil.
function Window:GetFlag(Flag)
	return self.Flags[Flag]
end

-- Like element:OnChanged, by flag name. If nothing owns the flag yet the listener is queued and
-- attached by register/claimFlag when it appears, so load order between files doesn't matter.
function Window:OnFlag(Flag, Handler, FireNow)
	local Object = self.Flags[Flag]
	if Object and Object.OnChanged then
		return Object:OnChanged(Handler, FireNow)
	end
	self.PendingFlags = self.PendingFlags or {}
	local Queue = self.PendingFlags[Flag]
	if not Queue then
		Queue = {}
		self.PendingFlags[Flag] = Queue
	end
	return NewListener(Queue, Handler, FireNow)
end

function Window:ListConfigs()
	local Names = {}
	if typeof(listfiles) == "function" and typeof(isfolder) == "function" and isfolder(State.ConfigFolder) then
		local Shared = State.ConfigFolder == State.DataFolder -- the menu's own files are not configs
		for _, Path in listfiles(State.ConfigFolder) do
			local Name = string.match(Path, "([^/\\]+)%.json$")
			if Name and not (Shared and (Name == "favourites" or Name == "plugins" or Name == "layout")) then
				table.insert(Names, Name)
			end
		end
	else
		for Name in ConfigMemory do
			table.insert(Names, Name)
		end
	end
	table.sort(Names)
	return Names
end

local function WriteConfig(Name, Json)
	if typeof(writefile) == "function" then
		EnsureFolder(State.ConfigFolder)
		writefile(ConfigPath(Name), Json)
	else
		ConfigMemory[Name] = Json
	end
end

function Window:SaveConfig(Name)
	WriteConfig(Name, self:_Serialize())
end

-- A config's text as it is stored, or nil.
function Window:ReadConfig(Name)
	if typeof(readfile) == "function" and typeof(isfile) == "function" and isfile(ConfigPath(Name)) then
		return readfile(ConfigPath(Name))
	end
	return ConfigMemory[Name]
end

function Window:LoadConfig(Name)
	local Json = self:ReadConfig(Name)
	if Json then
		return self:_Deserialize(Json)
	end
	return false
end

function Window:DeleteConfig(Name)
	if typeof(delfile) == "function" and typeof(isfile) == "function" and isfile(ConfigPath(Name)) then
		delfile(ConfigPath(Name))
	end
	ConfigMemory[Name] = nil
end

local AutoloadMemory

local function ReadAutoload()
	if typeof(readfile) == "function" and typeof(isfile) == "function" then
		local Path = DataPath("autoload.txt")
		return isfile(Path) and readfile(Path) or nil
	end
	return AutoloadMemory
end

local function WriteAutoload(Name)
	if typeof(writefile) ~= "function" then
		AutoloadMemory = Name
	elseif Name then
		EnsureFolder(State.DataFolder)
		writefile(DataPath("autoload.txt"), Name)
	elseif typeof(delfile) == "function" and typeof(isfile) == "function" and isfile(DataPath("autoload.txt")) then
		delfile(DataPath("autoload.txt"))
	end
end

return {
	DataPath = DataPath,
	EnsureFolder = EnsureFolder,
	EncodeValue = EncodeValue,
	DecodeInto = DecodeInto,
	ApplyValues = ApplyValues,
	ReadAutoload = ReadAutoload,
	WriteAutoload = WriteAutoload,
}
