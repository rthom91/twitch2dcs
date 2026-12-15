local DbOption = require("Options.DbOption")

return {
	isEnabled = DbOption.new():setValue(true):checkbox(),
	lockUIPosition = DbOption.new():setValue(false):checkbox(),
	showUpdates = DbOption.new():setValue(true):checkbox(),
	username = DbOption.new():setValue(""):editbox(),
	oauth = DbOption.new():setValue(""):editbox(),
	clientId = DbOption.new():setValue(""):editbox(),
	showUserTags = DbOption.new():setValue(true):checkbox(),
	showTimestamps = DbOption.new():setValue(true):checkbox(),
	showViewerCount = DbOption.new():setValue(true):checkbox(),
	showRaids = DbOption.new():setValue(true):checkbox(),
	showFollows = DbOption.new():setValue(true):checkbox(),
	showSubscribers = DbOption.new():setValue(true):checkbox(),
	showBits = DbOption.new():setValue(true):checkbox(),
	showCharity = DbOption.new():setValue(true):checkbox(),
	colorSelection = DbOption.new():setValue("twitch"):combo({
		DbOption.Item(_("Twitch")):Value("twitch"),
		DbOption.Item(_("Palette")):Value("palette"),
	}),
	fontSize = DbOption.new():setValue(14):slider(DbOption.Range(10, 18)),
	hideInactiveTimer = DbOption.new():setValue(0):combo({
		DbOption.Item(_("Never")):Value(0),
		DbOption.Item(_("30 seconds")):Value(0.5),
		DbOption.Item(_("1 min")):Value(1),
		DbOption.Item(_("2 min")):Value(2),
		DbOption.Item(_("5 min")):Value(5),
		DbOption.Item(_("10 min")):Value(10),
		DbOption.Item(_("30 min")):Value(30),
		DbOption.Item(_("60 min")):Value(60),
	}),
}
