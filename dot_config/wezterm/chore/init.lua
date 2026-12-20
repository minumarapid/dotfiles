---@param config Config
---@param wezterm Wezterm
return function(config, wezterm)
	if string.find(wezterm.target_triple, "windows") ~= nil then
		config.default_prog = { "pwsh", "--NoLogo" }
	end
	config.use_ime = true
	config.ssh_backend = "Ssh2"
	config.mux_enable_ssh_agent = false
end
