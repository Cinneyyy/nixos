local hl = hl

local state = {}

local function update_monitor(monitor --[[@type HL.Monitor]])
    local name = monitor.name
    local isEmpty = #monitor.active_workspace:get_windows() == 0

    if state[name] == nil or state[name] ~= isEmpty then
        state[name] = isEmpty

        local scriptName = isEmpty and "select_random" or "clear"
        hl.exec_cmd("~/.theme/wallpapers/" .. scriptName .. ".sh " .. monitor.name)
    end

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
