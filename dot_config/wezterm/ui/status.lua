---@param wezterm Wezterm
return function(wezterm)
	local SOLID_LEFT_ARROW = wezterm.nerdfonts.ple_upper_right_triangle
	local modes = {
		copy_mode = { color = "#cc99dd", label = "  COPY  " },
		search_mode = { color = "#ddcc99", label = "  SEARCH  " },
		pane_mode = { color = "#99ccdd", label = "  PANE  " },
	}

	wezterm.on("update-status", function(window, pane)
		local mode = modes[window:active_key_table()]
		local time = wezterm.strftime("%H:%M:%S")
		local items = {}
		local clock_edge_bg = "transparent"

		if mode then
			table.insert(items, { Foreground = { Color = mode.color } })
			table.insert(items, { Background = { Color = "transparent" } })
			table.insert(items, { Text = SOLID_LEFT_ARROW })
			table.insert(items, { Background = { Color = mode.color } })
			table.insert(items, { Foreground = { Color = "#000000" } })
			table.insert(items, { Text = mode.label })
			clock_edge_bg = mode.color
		end

		table.insert(items, { Foreground = { Color = "#aaccbb" } })
		table.insert(items, { Background = { Color = clock_edge_bg } })
		table.insert(items, { Text = SOLID_LEFT_ARROW })
		table.insert(items, { Background = { Color = "#aaccbb" } })
		table.insert(items, { Foreground = { Color = "#000000" } })
		table.insert(items, { Text = "  " .. time .. " " })

		window:set_right_status(wezterm.format(items))
	end)
end
