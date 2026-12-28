--[[
	Bundles Source into the scripts under dist.

	lune run Pipeline/Build.luau            dist/Onyx.luau and dist/Onyx_test.luau, each with a readable copy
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

local Targets = {
	{ Config = "Release", Output = "dist/Onyx.luau", Rules = Compact },
	{ Config = "Test", Output = "dist/Onyx_test.luau", Rules = Compact },
	{ Config = "Release", Output = "dist/readable/Onyx.luau", Rules = Readable },
	{ Config = "Test", Output = "dist/readable/Onyx_test.luau", Rules = Readable },
}

if Process.args[1] == "Debug" then
	Targets = { { Config = "Debug", Output = "Build/Debug.luau", Rules = Readable } }
end

local function Run(Program, Arguments)
	local Result = Process.exec(Program, Arguments)
	if not Result.ok then
		error(`{Program} failed:\n{Result.stderr}`, 0)
	end
end

-- Tabs follow the route's Order.json. Anything it does not list goes after, alphabetically
local function Sorted(Names, Order)
	local function Rank(Name)
		return table.find(Order, (Name:gsub("%.luau$", ""))) or math.huge
	end

	table.sort(Names, function(A, B)
		if Rank(A) == Rank(B) then
			return A < B
		end
		return Rank(A) < Rank(B)
	end)

	return Names
end

local function ListModules(Root, Kind, Order)
	local Lines = {}

	for _, Category in Sorted(Fs.readDir(`{Root}/{Kind}`), Order) do
		for _, File in Sorted(Fs.readDir(`{Root}/{Kind}/{Category}`), Order) do
			local Name = File:match("^(.+)%.luau$")
			if Name then
				local Path = `./{Kind}/{Category}/{Name}`
				table.insert(Lines, `\t\t\{ Category = "{Category}", Name = "{Name}", Load = require("{Path}") },\n`)
			end
		end
	end

	return table.concat(Lines)
end

-- darklua only bundles literal require paths, so every route gets a list of its modules for the length of the build
local function WriteModuleLists()
	local Written = {}

	for _, Route in Fs.readDir("Source/Routes") do
		local Root = `Source/Routes/{Route}`
		local Order = Serde.decode("json", Fs.readFile(`{Root}/Order.json`))
		local Interface, Features = ListModules(Root, "Interface", Order), ListModules(Root, "Features", Order)

		Fs.writeFile(
			`{Root}/Modules.luau`,
			`return \{\n\tInterface = \{\n{Interface}\t},\n\tFeatures = \{\n{Features}\t},\n}\n`
		)
		table.insert(Written, `{Root}/Modules.luau`)
	end

	return Written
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

	for _, File in Sorted(Fs.readDir("Source/Icons"), {}) do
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

local Lists = WriteModuleLists()
local Ok, Problem = pcall(function()
	local Icons = PackIcons()
	local Built = DateTime.now():formatUniversalTime("%Y-%m-%d %H:%M UTC")

	for _, Target in Targets do
		Build(Target, Icons, Built)
	end
end)

for _, Path in Lists do
	Fs.removeFile(Path)
end

if not Ok then
	print(Problem)
	Process.exit(1)
end
