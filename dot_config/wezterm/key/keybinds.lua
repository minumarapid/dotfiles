local wezterm = require("wezterm") --[[@as Wezterm]]
local act = wezterm.action

local K = {}

K.keys = require("key.default").bind(wezterm)

function K.key_tables()
	local mode_names = {
		"key.modes.search",
		"key.modes.copy",
		"key.modes.pane",
	}
	local key_tables = {}
	for _, name in ipairs(mode_names) do
		local mode = require(name)
		key_tables[mode.name] = mode.bind(wezterm)
	end
	return key_tables
end

return K
