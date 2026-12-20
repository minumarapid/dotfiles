local proc_icons = require("ui.icon.process")

---@param vars table<string, string>
---@param tab TabInformation
---@return string
return function(vars, tab)
	local raw_process = vars.remote_proc
	if not raw_process or raw_process == "" then
		raw_process = tab.active_pane.foreground_process_name or ""
	end
	local process_name = raw_process:match("([^/\\]+)$") or ""
	process_name = process_name:gsub("%.exe$", ""):lower()

	local proc_icon = proc_icons[process_name]
	if proc_icon then
		return proc_icon
	end
	return process_name
end
