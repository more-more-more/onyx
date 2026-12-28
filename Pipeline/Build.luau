--[[
	Bundles Source into the scripts under dist.

	lune run Pipeline/Build.luau            the scripts in dist, each with a readable copy
	lune run Pipeline/Build.luau Debug      Build/Debug.luau, with the debug prints on
]]

local DateTime = require("@lune/datetime")
local Fs = require("@lune/fs")
local Luau = require("@lune/luau")
local Process = require("@lune/process")
local Serde = require("@lune/serde")

local Compact = "Pipeline/.darklua.json"
local Readable = "Pipeline/.darklua_readable.json"
local Version = "v1.0.0"

-- loading a script much past this size has cut it off before
local SizeLimit = 1000000

local Targets = {}
for _, Entry in
	{
		{ "Release", "Onyx" },
		{ "Test", "Onyx_test" }, -- aim assist and extras, in any game
		{ "FullTest", "Onyx_full_test" }, -- every tab, in any game
	}
do
	local Config, Name = Entry[1], Entry[2]
	table.insert(Targets, { Config = Config, Output = `dist/{Name}.luau`, Rules = Compact })
	table.insert(Targets, { Config = Config, Output = `dist/readable/{Name}.luau`, Rules = Readable })
end

if Process.args[1] == "Debug" then
	Targets = { { Config = "Debug", Output = "Build/Debug.luau", Rules = Readable } }
end

local function Run(Program, Arguments)
	local Result = Process.exec(Program, Arguments)
	if not Result.ok then
		error(`{Program} failed:\n{Result.stderr}`, 0)
	end
end

local function LuauNames(Folder)
	local Names = {}
	for _, File in Fs.readDir(Folder) do
		local Name = File:match("^(.+)%.luau$")
		if Name then
			table.insert(Names, Name)
		end
	end
	table.sort(Names)
	return Names
end

-- darklua only bundles literal require paths, so the loader gets a list of every tab for the length of the build. A
-- tab's Menu.luau builds it, the other files in its folder are its features
local ModuleList = "Source/Game/Modules.luau"

local function WriteModuleList(Config)
	local Lines = { "return {", "\tCategories = {" }
	local Left = {}
	for _, Tab in Fs.readDir("Source/Tabs") do
		Left[Tab] = Fs.isDir(`Source/Tabs/{Tab}`) or nil
	end

	for _, Category in Serde.decode("json", Fs.readFile("Source/Tabs/Order.json")) do
		table.insert(Lines, `\t\t\{ Title = "{Category.Title}", Tabs = \{`)

		for _, Tab in Category.Tabs do
			assert(Left[Tab], `Order.json lists {Tab}, which has no folder in Source/Tabs or is listed twice`)
			Left[Tab] = nil
			table.insert(Lines, `\t\t\t\{ Name = "{Tab}", Menu = require("@tabs/{Tab}/Menu"), Features = \{`)

			for _, Name in LuauNames(`Source/Tabs/{Tab}`) do
				if Name ~= "Menu" then
					table.insert(Lines, `\t\t\t\t\{ Name = "{Name}", Load = require("@tabs/{Tab}/{Name}") },`)
				end
			end
			table.insert(Lines, "\t\t\t} },")
		end
		table.insert(Lines, "\t\t} },")
	end
	table.insert(Lines, "\t},")

	local Unlisted = next(Left)
	assert(not Unlisted, `Source/Tabs/{Unlisted} is missing from Order.json`)

	if Config == "FullTest" then
		table.insert(Lines, `\tOutside = \{ Works = require("@outside/Works"), Features = \{`)
		for _, Name in { "Health", "Movement", "Teleport" } do
			table.insert(Lines, `\t\t\{ Name = "{Name}", Load = require("@outside/{Name}") },`)
		end
		table.insert(Lines, "\t} },")
	end

	table.insert(Lines, "}\n")
	Fs.writeFile(ModuleList, table.concat(Lines, "\n"))
end

-- A file's bytes as the inside of a Luau string. An escape is padded to three digits only where a digit follows it
local function EscapeBytes(Bytes)
	local Pieces = table.create(#Bytes)

	for Index = 1, #Bytes do
		local Byte, Next = string.byte(Bytes, Index, Index + 1)

		if Byte >= 32 and Byte <= 126 and Byte ~= 34 and Byte ~= 92 then
			Pieces[Index] = string.char(Byte)
		elseif Next and Next >= 48 and Next <= 57 then
			Pieces[Index] = string.format("\\%03d", Byte)
		else
			Pieces[Index] = "\\" .. Byte
		end
	end

	return table.concat(Pieces)
end

local function PackIcons()
	local Entries = {}

	local Files = Fs.readDir("Source/Icons")
	table.sort(Files)

	for _, File in Files do
		local Name = File:match("^(.+)%.png$")
		if Name then
			table.insert(Entries, `{Name} = "{EscapeBytes(Fs.readFile(`Source/Icons/{File}`))}"`)
		end
	end

	return `\{ {table.concat(Entries, ", ")} }`
end

local function Fill(Text, Marker, Replacement)
	local Start, Stop = Text:find(Marker, 1, true)
	assert(Start, `{Marker} is missing`)
	return Text:sub(1, Start - 1) .. Replacement .. Text:sub(Stop + 1)
end

local function Build(Target, Icons, Built)
	local Bundle = `{Target.Output}.bundle.luau`
	Fs.writeDir(Target.Output:match("^(.+)/"))
	WriteModuleList(Target.Config)
	Run("darklua", { "process", "Source/main.luau", Bundle, "-c", Target.Rules })

	if Target.Rules == Readable then
		-- darklua leaves a module's first comment on the line that opens the module
		Fs.writeFile(Bundle, (Fs.readFile(Bundle):gsub("(function OnyxBundle%.%w+%(%)) ?%-%-", "%1\n--")))
		Run("stylua", { Bundle })
	end

	local Script = Fs.readFile("Pipeline/Frame.luau")
	Script = Fill(Script, "__CONFIG__", Target.Config)
	Script = Fill(Script, "__VERSION__", Version)
	Script = Fill(Script, "__DATE__", Built)
	Script = Fill(Script, "__BUNDLE__", Fs.readFile(Bundle))
	Script = Fill(Script, "__ICONS__", Icons)
	Fs.removeFile(Bundle)

	-- a script can bundle and still not load, a function holds at most 200 locals
	Luau.compile(Script, { optimizationLevel = 1 })

	if Target.Rules == Compact and #Script > SizeLimit then
		error(`{Target.Output} is {#Script} bytes, over the {SizeLimit} limit`, 0)
	end

	Fs.writeFile(Target.Output, Script)
	print(`{Target.Output}  {#Script // 1000} KB`)
end

local Ok, Problem = pcall(function()
	local Icons = PackIcons()
	local Built = DateTime.now():formatUniversalTime("%Y-%m-%d %H:%M UTC")

	for _, Target in Targets do
		Build(Target, Icons, Built)
	end
end)

if Fs.isFile(ModuleList) then
	Fs.removeFile(ModuleList)
end

if not Ok then
	print(Problem)
	Process.exit(1)
end
