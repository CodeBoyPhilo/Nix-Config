local M = {}

local directions = { h = "left", j = "down", k = "up", l = "right" }

local function focus_window(direction)
    -- These options must not change Shift-direction window moves or other native binds.
    local saved = {
        general = { no_focus_fallback = hl.get_config("general.no_focus_fallback") },
        binds = {
            window_direction_monitor_fallback = hl.get_config("binds.window_direction_monitor_fallback"),
            movefocus_cycles_fullscreen = hl.get_config("binds.movefocus_cycles_fullscreen"),
        },
        scrolling = { wrap_focus = hl.get_config("scrolling.wrap_focus") },
    }
    hl.config({
        general = { no_focus_fallback = true },
        binds = { window_direction_monitor_fallback = false, movefocus_cycles_fullscreen = false },
        scrolling = { wrap_focus = false },
    })
    local ok, result = pcall(hl.dispatch, hl.dsp.focus({ direction = direction }))
    hl.config(saved)
    if not ok then
        error(result)
    end
    return result
end

local function focus_monitor(name)
    local monitor = hl.get_monitor(name)
    if monitor then
        return hl.dispatch(hl.dsp.focus({ monitor = monitor }))
    end
end

function M.navigate(key, workspace_order)
    local direction = assert(directions[key], "unknown navigation key")
    local monitor = hl.get_active_monitor()
    if not monitor then
        return
    end
    local workspace = monitor.active_workspace
    local workspace_id = workspace and workspace.id
    local special = monitor.active_special_workspace
    local window = hl.get_active_window()
    local address = window and window.address

    local result = focus_window(direction)
    if not result.ok and result.code ~= "not_found" then
        return result
    end
    local after = hl.get_active_window()
    local after_monitor = hl.get_active_monitor()
    local after_workspace = after_monitor and after_monitor.active_workspace
    if (after and after.address) ~= address
        or not after_monitor
        or after_monitor.name ~= monitor.name
        or (after_workspace and after_workspace.id) ~= workspace_id
        or special
        or after_monitor.active_special_workspace then
        return
    end

    local ids = workspace_order[monitor.name]
    if not ids then
        return
    end
    local step
    if monitor.name == "HDMI-A-3" then
        if key == "k" and workspace_id == 1 then
            return focus_monitor("DP-6")
        elseif key == "k" then
            step = -1
        elseif key == "j" then
            step = 1
        end
    elseif key == "j" then
        return focus_monitor("HDMI-A-3")
    elseif key == "h" then
        step = -1
    elseif key == "l" then
        step = 1
    end
    if step then
        for index, id in ipairs(ids) do
            if id == workspace_id and ids[index + step] then
                return hl.dispatch(hl.dsp.focus({ workspace = ids[index + step] }))
            end
        end
    end
end

return M
