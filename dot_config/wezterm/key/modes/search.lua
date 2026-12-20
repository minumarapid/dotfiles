local M = {}

M.name = "search_mode"

---@param wezterm Wezterm
---@return KeyBinding[]
function M.bind(wezterm)
	local act = wezterm.action
	local copy = act.CopyMode
	local bind = require("lib.keybindhelper")
	---@type KeyBinding[]
	return {
		bind("Enter", nil, copy("PriorMatch")),
		bind("Escape", nil, copy("Close")),
		bind("n", "CTRL", copy("NextMatch")),
		bind("p", "CTRL", copy("PriorMatch")),
		bind("r", "CTRL", copy("CycleMatchType")),
		bind("u", "CTRL", copy("ClearPattern")),
		bind("PageUp", nil, copy("PriorMatch")),
		bind("PageDown", nil, copy("NextMatchPage")),
		bind("UpArrow", nil, copy("PriorMatch")),
		bind("DownArrow", nil, copy("NextMatch")),
	}
end

return M
