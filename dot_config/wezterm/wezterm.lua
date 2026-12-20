local wezterm = require("wezterm") ---@as Wezterm

local config = {} ---@as Config

if wezterm.config_builder then
	config = wezterm.config_builder() ---@as Config
end
if wezterm.add_to_config_reload_watch_list and wezterm.glob then
	for _, file in ipairs(wezterm.glob("**/*.lua", wezterm.config_dir)) do
		if file ~= "wezterm.lua" then
			wezterm.add_to_config_reload_watch_list(wezterm.config_dir .. "/" .. file)
		end
	end
end
require("chore")(config, wezterm)
require("key")(config)
require("ui")(config, wezterm)
return config
