local State = require("@libraries/Interface/State")
local Theme = require("@libraries/Interface/Theme")
local Controls = require("@libraries/Interface/Controls")
local Configs = require("@libraries/Interface/Window/Configs")

local ThemeOrder, ThemeKeys, Casings, Fonts, FontOrder, WeightOrder =
	Theme.ThemeOrder, Theme.ThemeKeys, Theme.Casings, Theme.Fonts, Theme.FontOrder, Theme.WeightOrder
local Current = Theme.Current
local Window = Controls.Window
local ReadAutoload, WriteAutoload = Configs.ReadAutoload, Configs.WriteAutoload

function Window:BuildSettings(Tab)
	local Selected
	local Saved = ReadAutoload()
	local AutoloadOn, AutoloadName = Saved ~= nil, Saved
	local AutoloadList
	local Profiles = Tab:Section({ Name = "Profiles", Icon = "cube", Side = 1 })
	Profiles:Label({ Name = "Configs" })
	local Listbox = Profiles:Listbox({
		Height = 177,
		Empty = "No configs yet",
		Options = self:ListConfigs(),
		Callback = function(Amount)
			Selected = Amount
		end,
	})
	local NameBox = Profiles:Textbox({ Placeholder = "Config name", NoSave = true })
	local function RefreshList()
		local Names = self:ListConfigs()
		Listbox:SetOptions(Names)
		AutoloadList:SetOptions(Names)
	end
	Profiles:Button({
		Name = "Create",
		Callback = function()
			local Name = NameBox.Instance.Text
			if Name == "" then
				self:Notify({ Text = "Enter a config name first." })
				return
			end
			if table.find(self:ListConfigs(), Name) then
				self:Notify(('"%s" exists, use Overwrite.'):format(Name))
				return
			end
			self:SaveConfig(Name)
			RefreshList()
			self:Notify(('Created "%s".'):format(Name))
		end,
	})
	Profiles:Button({
		Name = "Load",
		Callback = function()
			if Selected and self:LoadConfig(Selected) then
				self:Notify(('Loaded "%s".'):format(Selected))
			end
		end,
	})
	Profiles:Button({
		Name = "Delete",
		Callback = function()
			if Selected then
				self:DeleteConfig(Selected)
				self:Notify(('Deleted "%s".'):format(Selected))
				Selected = nil
				Listbox:Set(nil, true)
				RefreshList()
			end
		end,
	})
	Profiles:Button({
		Name = "Overwrite",
		Callback = function()
			if Selected then
				self:SaveConfig(Selected)
				self:Notify(('Overwrote "%s".'):format(Selected))
			end
		end,
	})

	-- configs as text, to share them or move them to another computer
	Profiles:Divider()
	local ImportBox = Profiles:Textbox({ Placeholder = "Copy a config, press Import", NoSave = true })
	Profiles:Button({
		Name = "Import",
		Callback = function()
			-- what is in the box, else the clipboard where it can be read
			local Text = ImportBox.Instance.Text
			if Text == "" and typeof(getclipboard) == "function" then
				local Ok, Clip = pcall(getclipboard)
				if Ok and type(Clip) == "string" then
					Text = Clip
				end
			end
			local Name = self:ImportConfig(NameBox.Instance.Text, Text)
			if not Name then
				self:Notify({
					Text = Text == "" and "Paste a config into the box first."
						or "That text is not a config for this menu.",
				})
				return
			end
			ImportBox:Set("", true)
			RefreshList()
			self:Notify(('Imported "%s" and loaded it.'):format(Name))
		end,
	})
	Profiles:Button({
		Name = "Export",
		Callback = function()
			-- the selected config, or with none selected the settings as they are now
			local Json = self:ExportConfig(Selected)
			if not Json then
				return
			end
			local What = Selected and ('"%s"'):format(Selected) or "your current settings"
			if typeof(setclipboard) == "function" and pcall(setclipboard, Json) then
				self:Notify(("Copied %s to the clipboard."):format(What))
			else
				ImportBox:Set(Json, true)
				self:Notify({ Text = "No clipboard here. Copy it from the box." })
			end
		end,
	})

	local function StoreAutoload()
		WriteAutoload(AutoloadOn and AutoloadName or nil)
	end
	local Autoload = Tab:Section({ Name = "Autoload", Icon = "cube", Side = 1 })
	Autoload:Toggle({
		Name = "Load on start",
		Default = AutoloadOn,
		NoSave = true,
		Callback = function(Amount)
			AutoloadOn = Amount
			StoreAutoload()
		end,
	})
	AutoloadList = Autoload:Dropdown({
		Name = "Config",
		Options = self:ListConfigs(),
		Default = Saved,
		Empty = "No configs yet",
		NoSave = true,
		Callback = function(Amount)
			AutoloadName = Amount
			StoreAutoload()
		end,
	})

	local Theming = Tab:Section({ Name = "Theming", Icon = "cube", Side = 2 })
	-- Each callback acts only on a change, so loading a config that says what is already so does nothing.
	local ThemeDrop = Theming:Dropdown({
		Name = "Theme",
		Options = ThemeOrder,
		Default = self.ThemeName,
		MaxRows = 11,
		Callback = function(Amount)
			if Amount ~= self.ThemeName then
				self:ApplyTheme(Amount)
			end
		end,
	})
	ThemeDrop.Early, ThemeDrop.Menu = true, true
	self.ThemeDropdown = ThemeDrop
	Theming:Dropdown({
		Name = "Casing",
		Options = Casings,
		Default = "Normal",
		Callback = function(Amount)
			if Amount ~= State.Casing then
				self:SetCasing(Amount)
			end
		end,
	}).Menu =
		true
	Theming:Divider()
	for _, Pair in ThemeKeys do
		local Key = Pair[2]
		local Color = Theming:Colorpicker({
			Name = Pair[1],
			Default = Current[Key],
			Callback = function(Amount)
				self:SetThemeColor(Key, Amount)
			end,
		})
		Color.ThemeKey, Color.Menu = Key, true
		table.insert(self.ThemeRows, { Key = Key, Color = Color })
	end

	local Menu = Tab:Section({ Name = "Menu", Icon = "cube", Side = 2 })
	local MenuBind = Menu:Keybind({ Name = "Menu Key", Default = self.MenuKey })
	MenuBind.OnKeyChanged = function()
		self.MenuKey = MenuBind.Key
	end
	MenuBind.KeepsKey, MenuBind.Menu = true, true
	self.MenuBind = MenuBind
	Menu:Toggle({
		Name = "Watermark",
		Default = true,
		Callback = function(Amount)
			self.Watermark.Visible = Amount
		end,
	}).Menu =
		true
	Menu:Toggle({
		Name = "Hotkey List",
		Default = true,
		Callback = function(Amount)
			self.Hotkeys.Visible = Amount
		end,
	}).Menu =
		true
	self.UnlockMouseToggle = Menu:Toggle({
		Name = "Unlock Mouse",
		Default = self.UnlockMouse,
		Tooltip = "Frees the cursor while the menu is open, even in first person.",
		Callback = function(Amount)
			self:SetUnlockMouse(Amount)
		end,
	})
	self.UnlockMouseToggle.Menu = true
	Menu:Toggle({
		Name = "Instant Menu",
		Default = State.Instant,
		Tooltip = "Opens and closes without a fade and drags without smoothing. Lighter on your frame rate; turn off for the animations.",
		Callback = function(Value)
			self:SetInstant(Value)
		end,
	})
	if self.Version then
		Menu:Paragraph({ Title = "Version", Text = self.Version })
	end
	Menu:Dropdown({
		Name = "Font",
		Options = FontOrder,
		Default = "Inter",
		Callback = function(Amount)
			if (Fonts[Amount] or Amount) ~= State.FontFamily then
				self:SetFont(Amount)
			end
		end,
	}).Menu =
		true
	Menu:Dropdown({
		Name = "Text Weight",
		Options = WeightOrder,
		Default = State.BodyWeight.Name,
		Callback = function(Amount)
			if Amount ~= State.BodyWeight.Name then
				self:SetTextWeight(Amount)
			end
		end,
	}).Menu =
		true

	if self.PluginsOn then
		self:_BuildPluginSection(Tab)
	end

	if Saved then
		task.defer(function()
			if self:LoadConfig(Saved) then
				self:Notify(('Autoloaded "%s".'):format(Saved))
			end
		end)
	end
end

return nil
