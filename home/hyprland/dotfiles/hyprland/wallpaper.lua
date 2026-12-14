local hl = hl

local function update_monitor(monitor --[[@type HL.Monitor]])
    local numWindows = #monitor.active_workspace:get_windows()
    local scriptName = numWindows == 0 and "select_random" or "clear"

    hl.exec_cmd("~/.theme/wallpapers/" .. scriptName .. ".sh " .. monitor.name)
end

local function state_changed()
    local monitors = hl.get_monitors({ all = true, })

    for _, mon in ipairs(monitors) do
        update_monitor(mon)
    end
end

hl.on("window.open", state_changed)
hl.on("window.destroy", state_changed)
hl.on("window.move_to_workspace", state_changed)
hl.on("workspace.active", state_changed)
