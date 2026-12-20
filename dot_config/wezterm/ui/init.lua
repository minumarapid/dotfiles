---@param config Config
---@param wezterm Wezterm
return function(config, wezterm)
	require("ui.status")(wezterm)
	require("ui.tabbar.tab.format")(wezterm)
	require("ui.tabbar.chore")(config)
	require("ui.theme")(config, wezterm)
end
