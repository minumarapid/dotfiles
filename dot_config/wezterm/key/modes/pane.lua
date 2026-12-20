local M = {}

M.name = "pane_mode"

---@param wezterm Wezterm
---@return KeyBinding[]
function M.bind(wezterm)
	local act = wezterm.action
	local bind = require("lib.keybindhelper")
	---@type KeyBinding[]
	return {
		bind("y", nil, act.AdjustPaneSize({ "Left", 2 })),
		bind("u", nil, act.AdjustPaneSize({ "Down", 2 })),
		bind("i", nil, act.AdjustPaneSize({ "Up", 2 })),
		bind("o", nil, act.AdjustPaneSize({ "Right", 2 })),

		bind("h", "SHIFT", act.ActivateTabRelative(-1)),
		bind("j", "SHIFT", act.ActivateTabRelative(-1)),
		bind("k", "SHIFT", act.ActivateTabRelative(1)),
		bind("l", "SHIFT", act.ActivateTabRelative(1)),

		bind("h", nil, act.ActivatePaneDirection("Left")),
		bind("j", nil, act.ActivatePaneDirection("Down")),
		bind("k", nil, act.ActivatePaneDirection("Up")),
		bind("l", nil, act.ActivatePaneDirection("Right")),

		bind("q", nil, act.CloseCurrentPane({ confirm = true })),

		bind("s", nil, act.SplitVertical({ domain = "CurrentPaneDomain" })),
		bind("v", nil, act.SplitHorizontal({ domain = "CurrentPaneDomain" })),

		bind("Escape", nil, "PopKeyTable"),
	}
end

return M
