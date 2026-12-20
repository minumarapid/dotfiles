---@param config Config
return function(config)
	config.keys = require("key.keybinds").keys
	config.key_tables = require("key.keybinds").key_tables()
	config.disable_default_key_bindings = true
end
