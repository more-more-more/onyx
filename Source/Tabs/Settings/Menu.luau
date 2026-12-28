local Base = require("@core/Base")

return function()
	local Tab = Base.Window:Tab({ Name = "Settings", Icon = "gear" })
	Base.Window:BuildSettings(Tab)

	local Section = Tab:Section({ Name = "Script", Icon = "gear", Side = 1 })
	Section:Button({ Name = "Unload", Confirm = true, Callback = Base.Unload })
end
