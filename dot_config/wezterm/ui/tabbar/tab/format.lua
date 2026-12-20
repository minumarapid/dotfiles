---@param wezterm Wezterm
return function(wezterm)
	local SOLID_LEFT_ARROW = wezterm.nerdfonts.ple_upper_right_triangle
	local SOLID_RIGHT_ARROW = wezterm.nerdfonts.ple_lower_left_triangle

	local proc_name = require("lib.procname")
	local os_name = require("lib.osname")
	wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
		local cwd_uri = tab.active_pane.current_working_dir
		local cwd_str = ""
		if cwd_uri then
			local cwd_path = cwd_uri.file_path
			cwd_path = cwd_path:gsub("[/\\]+$", "")
			cwd_str = cwd_path:match("([^/\\]+)$") or cwd_path
			if cwd_str == "" then
				cwd_str = "/"
			end
		else
			cwd_str = tab.active_pane.title
		end
		local background = "#5c6d74"
		if hover then
			background = "#6d7e85"
		end
		local foreground = "#ffffff"
		local edge_background = "none"
		if tab.is_active then
			background = "#ee8833"
			foreground = "#ffffff"
		end
		local vars = tab.active_pane.user_vars

		local proc_icon = proc_name(vars, tab)
		local os_config = os_name(vars)
		local os_color = os_config.color
		local os_icon = os_config.icon

		local edge_foreground = background
		if (utf8.len(cwd_str) or 0) > 15 then
			cwd_str = wezterm.truncate_right(cwd_str, 15) .. "…"
		end
		local title = "  " .. cwd_str .. "  "
		local format = {
			{ Background = { Color = edge_background } },
			{ Foreground = { Color = os_color } },
			{ Text = SOLID_LEFT_ARROW },
			{ Background = { Color = os_color } },
			{ Foreground = { Color = foreground } },
			{ Text = " " .. os_icon .. " " },
			{ Background = { Color = os_color } },
			{ Foreground = { Color = edge_foreground } },
			{ Text = SOLID_LEFT_ARROW },
			{ Background = { Color = background } },
			{ Foreground = { Color = foreground } },
			{ Text = " " .. proc_icon .. " " },
			{ Background = { Color = background } },
			{ Foreground = { Color = foreground } },
			{ Text = "" },
			{ Background = { Color = background } },
			{ Foreground = { Color = foreground } },
			{ Text = title },
		}
		for _, pane in ipairs(tab.panes) do
			if pane.pane_id ~= tab.active_pane.pane_id then
				local pvars = pane.user_vars
				local pos_config = require("lib.osname")(pvars)

				table.insert(format, { Background = { Color = background } })
				table.insert(format, { Foreground = { Color = foreground } })
				table.insert(format, { Text = "" })
				table.insert(format, { Background = { Color = background } })
				table.insert(format, { Foreground = { Color = pos_config.color } })
				table.insert(format, { Text = " " .. pos_config.icon .. " " })
			end
		end
		table.insert(format, { Background = { Color = "transparent" } })
		table.insert(format, { Foreground = { Color = background } })
		table.insert(format, { Text = SOLID_RIGHT_ARROW })
		return format
	end)
end
