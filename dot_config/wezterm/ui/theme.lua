---@param config Config
---@param wezterm Wezterm
return function(config, wezterm)
	config.color_scheme = "idleToes"
	config.font = wezterm.font_with_fallback({
		"JetBrains Mono",
		"BIZ UDShingo",
		"M PLUS 2",
		"Symbols Nerd Font",
	})
	config.window_background_opacity = 0.5

	config.win32_system_backdrop = "Acrylic"
	config.macos_window_background_blur = 20
	---@diagnostic disable-next-line: inject-field
	config.wayland_window_background_blur = true

	config.window_background_gradient = {
		colors = { "#000000" },
	}

	config.window_frame = {
		inactive_titlebar_bg = "none",
		active_titlebar_bg = "none",
		font = wezterm.font_with_fallback({
			"JetBrains Mono",
			"BIZ UDShingo",
			"M PLUS 2",
			"Symbols Nerd Font",
		}),
		font_size = 10,
	}

	config.window_decorations = "RESIZE"
end
