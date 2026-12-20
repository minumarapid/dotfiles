---@param key string
---@param mods? string
---@param action Action
---@return KeyBinding
local function bind(key, mods, action)
	if mods == nil then
		mods = "NONE"
	end
	return {
		key = key,
		mods = mods,
		action = action,
	}
end

return bind
