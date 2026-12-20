---@param vars table<string, string>
return function(vars)
	local os_themes = require("ui.icon.os")
	local id = vars.distro_id or ""
	local like = vars.distro_like or ""
	local os_config = {
		icon = "",
		color = "#aaaaaa",
	}
	if os_themes[id] then
		os_config = os_themes[id]
	elseif like ~= "" then
		for like_id in like:gmatch("%S+") do
			if os_themes[like_id] then
				os_config = os_themes[like_id]
				break
			end
		end
	end
	return os_config
end
