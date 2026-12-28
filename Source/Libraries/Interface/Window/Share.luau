-- Configs as text that can be pasted
local HttpService = game:GetService("HttpService")

local ThemeModule = require("@libraries/Interface/Theme")
local Controls = require("@libraries/Interface/Controls")
local Configs = require("@libraries/Interface/Window/Configs")

local Themes = ThemeModule.Themes
local Window = Controls.Window
local ApplyValues = Configs.ApplyValues

-- Values are flat lists and maps, so a shallow copy is a full one.
local function CopyValue(Value)
	if type(Value) == "table" then
		return table.clone(Value)
	end
	return Value
end

local function SnapshotOf(Object)
	if Object.Swatch then
		return { Value = Object.Value, Alpha = Object.Alpha, Animation = Object.Animation }
	end
	if Object.Chip ~= nil then
		return { Key = Object.Key, Mode = Object.Mode }
	end
	return { Value = CopyValue(Object.Value) }
end

local function RestoreFrom(Object, Snapshot, Silent)
	if Object.Swatch then
		Object.Animation = Snapshot.Animation
		Object:Set(Snapshot.Value, Snapshot.Alpha, Silent)
	elseif Object.Chip ~= nil then
		Object.Mode = Snapshot.Mode
		Object:Set(Snapshot.Key)
	else
		Object:Set(CopyValue(Snapshot.Value), Silent)
	end
end

-- Shared configs hold only what differs from how the menu starts: the whole of it is too long to paste into a text box.
-- the value a config would store for an element nobody has touched
local function EncodeDefault(Object)
	local Snapshot = Object.ResetTo
	if Object.Swatch then
		return { Color = Snapshot.Value:ToHex(), Alpha = Snapshot.Alpha }
	end
	if Object.Chip ~= nil then
		return { Key = Snapshot.Key and Snapshot.Key.Name or false, Mode = Snapshot.Mode }
	end
	if Object.Multi then
		local List = {}
		for Option, Enabled in Snapshot.Value do
			if Enabled then
				table.insert(List, Option)
			end
		end
		return List
	end
	return Snapshot.Value
end

local function SameValue(A, B)
	if type(A) ~= "table" or type(B) ~= "table" then
		return A == B
	end
	if #A > 0 or #B > 0 then
		-- the options of a multi select come in no particular order
		A, B = table.clone(A), table.clone(B)
		table.sort(A, function(X, Y)
			return tostring(X) < tostring(Y)
		end)
		table.sort(B, function(X, Y)
			return tostring(X) < tostring(Y)
		end)
	end
	for Key, Value in A do
		if not SameValue(Value, B[Key]) then
			return false
		end
	end
	for Key in B do
		if A[Key] == nil then
			return false
		end
	end
	return true
end

-- A shared config is a short code, CT2:<toggles on>:<toggles off>:<the other values as JSON>. Only what differs
-- from how the menu starts is in it, and each setting is named by four characters worked out from its flag.
local SHARE_PREFIX = "CT2:"
local SHARE_DIGITS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"

local function ShortName(Flag)
	local Hash = 7
	for Index = 1, #Flag do
		Hash = (Hash * 131 + string.byte(Flag, Index)) % 16777213
	end

	local Out = ""
	for _ = 1, 4 do
		local Digit = Hash % 64
		Out ..= string.sub(SHARE_DIGITS, Digit + 1, Digit + 1)
		Hash = math.floor(Hash / 64)
	end
	return Out
end

-- four characters -> the flag, false when two flags come to the same ones: those are written out in full
local function ShortNames(Flags)
	local Map = {}
	for Flag in Flags do
		local Short = ShortName(Flag)
		if Map[Short] == nil then
			Map[Short] = Flag
		else
			Map[Short] = false
		end
	end
	return Map
end

-- how a value is written in the code: colors and keys as one string
local function PackValue(Object, Value)
	if Object.Swatch then
		if Value.Animation then
			return `{Value.Color}:{Value.Alpha or 0}:{Value.Animation}`
		end
		return if (Value.Alpha or 0) == 0 then Value.Color else `{Value.Color}:{Value.Alpha}`
	end
	if Object.Chip ~= nil then
		return `{Value.Key or ""}:{Value.Mode or ""}`
	end
	if type(Value) == "number" then
		return math.round(Value * 10000) / 10000
	end
	return Value
end

local function UnpackValue(Object, Value)
	if Object.Swatch then
		local Color, Alpha, Animation = string.match(Value, "^(%x+):?([^:]*):?(.*)$")
		return { Color = Color, Alpha = tonumber(Alpha) or 0, Animation = Animation }
	end
	if Object.Chip ~= nil then
		local Key, Mode = string.match(Value, "^([^:]*):(.*)$")
		return { Key = Key ~= "" and Key or false, Mode = Mode ~= "" and Mode or nil }
	end
	return Value
end

-- The code to share for a config, or for the settings as they are when no name is given.
function Window:ExportConfig(Name)
	local Json = Name and self:ReadConfig(Name) or self:_Serialize()
	local Ok, Data = pcall(HttpService.JSONDecode, HttpService, Json)
	if not Ok or type(Data) ~= "table" then
		return nil
	end

	local Names = ShortNames(self.Flags)
	local On, Off, Rest = {}, {}, {}

	for Flag, Value in Data do
		-- which sections are folded is how your menu looks, not a setting
		if string.find(Flag, "/Collapsed$") then
			continue
		end

		-- a config keeps the values of settings this menu no longer has, the code leaves those behind
		local Object = self.Flags[Flag]
		if not Object then
			continue
		end
		if Object.ThemeKey then
			-- a color is left out when it is the one the config's theme gives
			local Drop = self.ThemeDropdown
			local Theme = Themes[Drop and Data[Drop.Flag] or self.ThemeName]
			local Given = Theme and Theme[Object.ThemeKey]
			if Given and (Value.Alpha or 0) == 0 and not Value.Animation and Value.Color == Given:ToHex() then
				continue
			end
		elseif Object.ResetTo then
			if SameValue(Value, EncodeDefault(Object)) then
				continue
			end
		elseif type(Value) == "table" and next(Value) == nil then
			continue
		end

		local Short = ShortName(Flag)
		local Key = if Names[Short] == Flag then Short else "=" .. Flag
		if type(Value) == "boolean" and Key == Short then
			table.insert(Value and On or Off, Key)
		else
			Rest[Key] = PackValue(Object, Value)
		end
	end

	table.sort(On)
	table.sort(Off)
	local Tail = next(Rest) and HttpService:JSONEncode(Rest) or ""
	return `{SHARE_PREFIX}{table.concat(On)}:{table.concat(Off)}:{Tail}`
end

-- the values in a code, by flag, or nil when it is not one
local function ReadCode(Flags, Text)
	local On, Off, Tail = string.match(Text, "CT2:([%w%-_]*):([%w%-_]*):(.*)")
	if not On or #On % 4 ~= 0 or #Off % 4 ~= 0 then
		return nil
	end

	-- anything typed or quoted around a pasted code is left out
	local Rest = {}
	local Open = string.find(Tail, "^%s*{")
	if Open then
		local Body = string.match(Tail, "^%s*(%b{})")
		if not Body then
			return nil
		end
		local Ok, Data = pcall(HttpService.JSONDecode, HttpService, Body)
		if not Ok or type(Data) ~= "table" then
			return nil
		end
		Rest = Data
	elseif Tail ~= "" and not string.find(Tail, "^[%s`\"']") then
		-- not the end of a code, and not something said after one
		return nil
	end

	local Names = ShortNames(Flags)
	local Values = {}
	local Named = On ~= "" or Off ~= "" or next(Rest) ~= nil
	for Short in string.gmatch(On, "....") do
		if Names[Short] then
			Values[Names[Short]] = true
		end
	end
	for Short in string.gmatch(Off, "....") do
		if Names[Short] then
			Values[Names[Short]] = false
		end
	end
	for Key, Value in Rest do
		if string.sub(Key, 1, 1) == "=" then
			local Flag = string.sub(Key, 2)
			local Object = Flags[Flag]
			Values[Flag] = if Object and type(Value) == "string" then UnpackValue(Object, Value) else Value
		elseif Names[Key] then
			local Object = Flags[Names[Key]]
			local Ok, Unpacked = pcall(UnpackValue, Object, Value)
			if Ok then
				Values[Names[Key]] = Unpacked
			end
		end
	end
	-- an empty code means "all at default"; one full of names none of which are known here is not for this menu
	if Named and next(Values) == nil then
		return nil
	end
	return Values
end

-- Loads text from somewhere else and saves it as a config: a code, an older export, or a whole config file. Returns
-- the name it was given, or nil when the text is none of these. A config that is already there is never written over.
function Window:ImportConfig(Name, Text)
	if type(Text) ~= "string" then
		return nil
	end

	-- older: an export made before the menu's own settings were saved, which says nothing about them
	local Changes, Values, Older
	if string.find(Text, SHARE_PREFIX, 1, true) then
		Changes, Values = true, ReadCode(self.Flags, Text)
	else
		local Ok, Data = pcall(HttpService.JSONDecode, HttpService, Text)
		if not Ok or type(Data) ~= "table" then
			return nil
		end
		Changes = Data.Format == "Changes"
		Older = true
		Values = Data
		if Changes then
			Values = Data.Values
		end
	end
	if type(Values) ~= "table" then
		return nil
	end

	local Known = false
	for Flag in Values do
		if self.Flags[Flag] then
			Known = true
			break
		end
	end
	-- an export with nothing changed is still one
	if not Known and not (Changes and next(Values) == nil) then
		return nil
	end

	-- it becomes a file name, so nothing that means something in a path
	Name = string.gsub(Name or "", '[\\/:*?"<>|%.%c]', "")
	Name = string.match(Name, "^%s*(.-)%s*$")
	if Name == "" then
		Name = "Imported"
	end

	local Taken = {}
	for _, Other in self:ListConfigs() do
		Taken[string.lower(Other)] = true
	end
	local Free, N = Name, 1
	while Taken[string.lower(Free)] do
		N += 1
		Free = Name .. " " .. N
	end

	-- what an export leaves out was at its default there, so it goes back to it here
	if Changes then
		local Drop = self.ThemeDropdown
		if Drop and not Older then
			-- every color goes to the theme's, the code then changes the ones it names
			local Theme = Values[Drop.Flag] or Drop.ResetTo.Value
			self:ApplyTheme(Theme, true)
			Drop:Set(Theme, true)
			for _, Object in self.Flags do
				if Object.ThemeKey then
					Object.Animation = "None"
				end
			end
		end

		for Flag, Object in self.Flags do
			if Values[Flag] ~= nil or not Object.ResetTo or Object.ThemeKey or Object == Drop then
				continue
			end
			if Older and Object.Menu then
				continue
			end
			pcall(RestoreFrom, Object, Object.ResetTo)
		end
		table.clear(self.UnclaimedValues)
	end
	ApplyValues(self.Flags, Values, self.UnclaimedValues)

	self:SaveConfig(Free)
	return Free
end

return {
	SnapshotOf = SnapshotOf,
	RestoreFrom = RestoreFrom,
}
