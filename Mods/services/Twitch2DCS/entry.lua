declare_plugin("Twitch2DCS",
{
	dirName = current_mod_path,
	developerName = _("Tailhook"),
	developerLink = _("https://github.com/rthom91/twitch2dcs"),
	displayName = _("Twitch2DCS"),
	state = "installed",
	version = "2.3.0",
	Options = {
		{
			name = _("Twitch2DCS"),
			nameId = "Twitch2DCS",
			dir = "Options",
			CLSID = "{Twitch2DCS options}",
			icon = current_mod_path.."/Options/icon.png",
			allow_in_simulation = true;
		},
	},
	InputProfiles = {
		["Twitch2DCS"] = current_mod_path .. '/Input/',
	},
})

plugin_done()
