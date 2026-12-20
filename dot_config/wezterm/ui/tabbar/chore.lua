---@param config Config
return function(config)
	config.tab_bar_at_bottom = true
	config.hide_tab_bar_if_only_one_tab = false
	config.show_new_tab_button_in_tab_bar = false
	config.show_close_tab_button_in_tabs = false
	config.colors = {
		tab_bar = {
			inactive_tab_edge = "none",
		},
	}
end
