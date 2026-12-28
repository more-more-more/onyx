local Base = require("@core/Base")

-- What can be tried outside AR2 in the full test. The menu shows every tab, and an option that is not listed here is
-- locked with the reason on it, so that nothing looks broken that only has nothing to work on.
local Works = {}

Works.Reason = "Only works in Apocalypse Rising 2"

-- the files under Tabs that run as they are, the rest of what works is in this folder
Works.Features = {
	["Legitbot/Aim"] = true,
	["Weapons/Hitbox"] = true,
	["AimAssist/AimAssist"] = true,
	["Players/Esp"] = true,
	["Zombies/Esp"] = true,
	["World/Lighting"] = true,
	["World/Radar"] = true,
	["World/VehicleEsp"] = true,
	["View/Cosmetics"] = true,
	["Effects/Crosshair"] = true,
	["Extras/Extras"] = true,
	["Movement/WaterWalk"] = true,
	["Utility/Alerts"] = true,
	["Utility/Spectate"] = true,
	["Utility/Privacy"] = true,
}

local WholeTabs = { Extras = true, Settings = true }

-- a flag, or the start of several when it ends in a slash
local Flags = {
	"Aim/",
	"Combat/Aim/",
	"Combat/Trigger/",
	"Combat/Auto/",
	"Combat/Silent/Part",
	"Combat/Silent/HeadChance",
	"Combat/Selection/",
	"Combat/Card/",
	"Combat/Hitbox/",
	"Visuals/Players/",
	"Visuals/Chams/",
	"Visuals/Zombies/",
	"Visuals/Vehicles/",
	"Visuals/Radar/",
	"Visuals/Crosshair/",
	"World/Fullbright",
	"World/Fullbright/",
	"World/NoShadows",
	"World/CustomTime",
	"World/TimeOfDay",
	"World/NoFog",
	"World/Fog/",
	"World/SkyColor",
	"World/NoClouds",
	"World/Clouds/",
	"World/NoSunMoon",
	"World/ColorTint",
	"World/Exposure",
	"World/Brightness",
	"World/Contrast",
	"World/Saturation",
	"World/FOV/",
	"World/Zoom/",
	"World/NoBlur",
	"World/NoBloom",
	"World/NoSunRays",
	"Cosmetics/Body/",
	"Cosmetics/Steve",
	"Cosmetics/Steve/",
	"Misc/ThirdPerson",
	"Misc/FreeCam/",
	"Misc/WaterWalk/",
	"Misc/Fly/",
	"Misc/Spider/",
	"Misc/Spin/",
	"Misc/Actions/BunnyHop",
	"Misc/Actions/AirJump",
	"Misc/Respawn/",
	"Misc/JoinAlerts",
	"Misc/NearbyPlayer",
	"Misc/NearbyPlayer/",
	"Misc/LowHealth",
	"Misc/LowHealth/",
	"Misc/Privacy",
	"Misc/Privacy/",
	"Misc/Spectate/",
}

local Except = {
	"Aim/Prediction",
	"Visuals/Players/AimWarning",
	"Visuals/Players/Flags",
	"Visuals/Players/Killer",
	"Visuals/Players/Map",
	"Visuals/Zombies/Map",
	"Visuals/Zombies/Type",
	"Visuals/Zombies/Chase",
	"Visuals/Zombies/Horde",
	"Visuals/Zombies/HordeSize",
	"Visuals/Zombies/Special",
	"Visuals/Zombies/Only",
	"Visuals/Vehicles/Map",
	"Visuals/Crosshair/HideGame",
	"Visuals/Crosshair/Spread",
	"Visuals/Crosshair/HitMarker",
	"Visuals/Crosshair/HitTime",
	"Visuals/Crosshair/Flash",
	"Misc/Fly/SafeTakeoff",
	"Misc/Fly/TakeoffSpeed",
	"Misc/Fly/TakeoffWait",
	"Misc/Privacy/Server",
}

-- buttons and lists have no flag, they go by their tab and name
local Named = {
	["Targets/Players"] = true,
	["Targets/Clear All Marks"] = true,
	["Players/Elements"] = true,
	["Players/Preview As"] = true,
	["Players/Reset Layout"] = true,
	["Zombies/Elements"] = true,
	["Zombies/Reset Layout"] = true,
	["Teleport/Teleport Players"] = true,
	["Teleport/Vehicle"] = true,
	["Teleport/Kill And Teleport To Vehicle"] = true,
	["Teleport/Force Kill"] = true,
	["Utility/Players"] = true,
	["Utility/Stop Spectating"] = true,
}

local function Listed(List, Flag)
	for _, Entry in List do
		if Flag == Entry or (Entry:sub(-1) == "/" and Flag:sub(1, #Entry) == Entry) then
			return true
		end
	end
	return false
end

local function Usable(Tab, Options)
	if WholeTabs[Tab] then
		return true
	end
	if Options.Flag then
		return Listed(Flags, Options.Flag) and not Listed(Except, Options.Flag)
	end
	return Named[`{Tab}/{Options.Name}`] == true
end

-- once the menu is built
function Works.LockRest()
	for _, Object in Base.Window.MenuOwners do
		local Spec = Object.MenuSpec
		if Spec and Object.SetLocked and not Usable(Spec.Section.Tab.Name, Spec.Options) then
			if Object.Value == true and Object.Set then
				Object:Set(false, true)
			end
			Object:SetLocked(true, Works.Reason)
		end
	end
end

return Works
