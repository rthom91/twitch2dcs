local Twitch2DCS = {
	ChangeMode = 40201,
}

return {
	keyCommands = {
		{
			down = Twitch2DCS.ChangeMode,
			name = _('Change Mode'),
			category = {_('General')},
			combos = {
				{ key = '.', reformers = {'LCtrl', 'LShift'} }
			}
		},
	},
	axisCommands = {}
}
