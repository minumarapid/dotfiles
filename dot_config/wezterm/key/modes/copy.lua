local M = {}

M.name = "copy_mode"

---@param wezterm Wezterm
---@return KeyBinding[]
function M.bind(wezterm)
	local act = wezterm.action
	local copy = act.CopyMode
	local bind = require("lib.keybindhelper")
	---@type KeyBinding[]
	return {
		bind("Tab", nil, copy("MoveForwardWord")),
		bind("Tab", "SHIFT", copy("MoveBackwardWord")),
		bind("Enter", nil, copy("MoveToStartOfNextLine")),
		bind("Escape", nil, act.Multiple({ "ScrollToBottom", { CopyMode = "Close" } })),
		bind("Space", nil, copy({ SetSelectionMode = "Cell" })),
		bind("$", nil, copy("MoveToEndOfLineContent")),
		bind("$", "SHIFT", copy("MoveToEndOfLineContent")),
		bind(",", nil, copy("JumpReverse")),
		bind("0", nil, copy("MoveToStartOfLine")),
		bind(";", nil, copy("JumpAgain")),
		bind("F", nil, copy({ JumpBackward = { prev_char = false } })),
		bind("F", "SHIFT", copy({ JumpBackward = { prev_char = false } })),
		bind("G", nil, copy("MoveToScrollbackBottom")),
		bind("G", "SHIFT", copy("MoveToScrollbackBottom")),
		bind("H", nil, copy("MoveToViewportTop")),
		bind("H", "SHIFT", copy("MoveToViewportTop")),
		bind("L", nil, copy("MoveToViewportBottom")),
		bind("L", "SHIFT", copy("MoveToViewportBottom")),
		bind("M", nil, copy("MoveToViewportMiddle")),
		bind("M", "SHIFT", copy("MoveToViewportMiddle")),
		bind("O", nil, copy("MoveToSelectionOtherEndHoriz")),
		bind("O", "SHIFT", copy("MoveToSelectionOtherEndHoriz")),
		bind("T", nil, copy({ JumpBackward = { prev_char = true } })),
		bind("T", "SHIFT", copy({ JumpBackward = { prev_char = true } })),
		bind("V", nil, copy({ SetSelectionMode = "Line" })),
		bind("V", "SHIFT", copy({ SetSelectionMode = "Line" })),
		bind("^", nil, copy("MoveToStartOfLineContent")),
		bind("^", "SHIFT", copy("MoveToStartOfLineContent")),
		bind("b", nil, copy("MoveBackwardWord")),
		bind("b", "ALT", copy("MoveBackwardWord")),
		bind("b", "CTRL", copy("PageUp")),
		bind("c", "CTRL", act.Multiple({ "ScrollToBottom", { CopyMode = "Close" } })),
		bind("d", "CTRL", copy({ MoveByPage = 0.5 })),
		bind("e", nil, copy("MoveForwardWordEnd")),
		bind("f", nil, copy({ JumpForward = { prev_char = false } })),
		bind("f", "ALT", copy("MoveForwardWord")),
		bind("f", "CTRL", copy("PageDown")),
		bind("g", nil, copy("MoveToScrollbackTop")),
		bind("g", "CTRL", act.Multiple({ "ScrollToBottom", { CopyMode = "Close" } })),
		bind("h", nil, copy("MoveLeft")),
		bind("j", nil, copy("MoveDown")),
		bind("k", nil, copy("MoveUp")),
		bind("l", nil, copy("MoveRight")),
		bind("m", "ALT", copy("MoveToStartOfLineContent")),
		bind("o", nil, copy("MoveToSelectionOtherEnd")),
		bind("q", nil, act.Multiple({ "ScrollToBottom", { CopyMode = "Close" } })),
		bind("t", nil, copy({ JumpForward = { prev_char = true } })),
		bind("u", "CTRL", copy({ MoveByPage = -0.5 })),
		bind("v", nil, copy({ SetSelectionMode = "Cell" })),
		bind("v", "CTRL", copy({ SetSelectionMode = "Block" })),
		bind("w", nil, copy("MoveForwardWord")),
		bind(
			"y",
			nil,
			act.Multiple({
				{ CopyTo = "ClipboardAndPrimarySelection" },
				{ Multiple = { "ScrollToBottom", { CopyMode = "Close" } } },
			})
		),
		bind("PageUp", nil, copy("PageUp")),
		bind("PageDown", nil, copy("PageDown")),
		bind("End", nil, copy("MoveToEndOfLineContent")),
		bind("Home", nil, copy("MoveToStartOfLine")),
		bind("LeftArrow", nil, copy("MoveLeft")),
		bind("LeftArrow", "ALT", copy("MoveBackwardWord")),
		bind("RightArrow", nil, copy("MoveRight")),
		bind("RightArrow", "ALT", copy("MoveForwardWord")),
		bind("UpArrow", nil, copy("MoveUp")),
		bind("DownArrow", nil, copy("MoveDown")),
	}
end

return M
