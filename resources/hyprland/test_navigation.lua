-- Run: Hyprland --verify-config -c resources/hyprland/test_navigation.lua
-- All compositor interactions are mocked; no real input, focus, or config changes.
local native_hl = hl
local navigation = require("navigation")
local workspace_order = {
    ["HDMI-A-3"] = { 1, 2, 3, 4, 8, 9, 10 },
    ["DP-6"] = { 5, 6, 7 },
}
local count = 0
local directions = { h = "left", j = "down", k = "up", l = "right" }

local function check(name, id, key, expected, scenario)
    scenario = scenario or {}
    local saved = {
        ["general.no_focus_fallback"] = false,
        ["binds.window_direction_monitor_fallback"] = true,
        ["binds.movefocus_cycles_fullscreen"] = true,
        ["scrolling.wrap_focus"] = true,
    }
    local config = {}
    for k, value in pairs(saved) do config[k] = value end
    local monitor = { name = name, active_workspace = { id = id } }
    if scenario.special then monitor.active_special_workspace = { id = -99 } end
    local window = not scenario.empty and { address = "0x1" } or nil
    local actions = {}
    hl = {
        get_active_monitor = function() return monitor end,
        get_active_window = function() return window end,
        get_monitor = function(target)
            if not scenario.unplugged then return { name = target } end
        end,
        get_config = function(k) return config[k] end,
        config = function(values)
            for section, options in pairs(values) do
                for k, value in pairs(options) do config[section .. "." .. k] = value end
            end
        end,
        dsp = { focus = function(action) return action end },
        dispatch = function(action)
            if action.direction then
                assert(action.direction == directions[key])
                assert(config["general.no_focus_fallback"])
                assert(not config["binds.window_direction_monitor_fallback"])
                assert(not config["binds.movefocus_cycles_fullscreen"])
                assert(not config["scrolling.wrap_focus"])
                if scenario.throw then error("dispatch failed") end
                if scenario.failure then return { ok = false, code = "invalid_state", error = "dispatch rejected" } end
                if scenario.neighbor then window = { address = "0x2" } end
                if scenario.changed then monitor.active_workspace = { id = 99 } end
                return { ok = scenario.neighbor or scenario.empty or false, code = "not_found" }
            end
            actions[#actions + 1] = action.monitor and "monitor:" .. action.monitor.name or "workspace:" .. action.workspace
            return { ok = true }
        end,
    }
    local ok, result = pcall(navigation.navigate, key, workspace_order)
    assert(ok == (not scenario.throw), tostring(result))
    if scenario.failure then assert(not result.ok) end
    assert(table.concat(actions, ",") == expected, name .. ":" .. id .. ":" .. key .. " got " .. table.concat(actions, ",") .. " expected " .. expected)
    for k, value in pairs(saved) do assert(config[k] == value, "setting leaked: " .. k) end
    count = count + 1
end

for name, ids in pairs(workspace_order) do
    for index, id in ipairs(ids) do
        for key in pairs(directions) do
            local expected = ""
            if name == "HDMI-A-3" then
                if key == "k" then
                    expected = index == 1 and "monitor:DP-6" or "workspace:" .. ids[index - 1]
                elseif key == "j" and ids[index + 1] then
                    expected = "workspace:" .. ids[index + 1]
                end
            elseif key == "j" then
                expected = "monitor:HDMI-A-3"
            elseif key == "h" and ids[index - 1] then
                expected = "workspace:" .. ids[index - 1]
            elseif key == "l" and ids[index + 1] then
                expected = "workspace:" .. ids[index + 1]
            end
            check(name, id, key, expected)
            check(name, id, key, expected, { empty = true })
            check(name, id, key, "", { neighbor = true })
            check(name, id, key, "", { special = true })
        end
    end
end
for _, scenario in ipairs({ { failure = true }, { throw = true }, { changed = true }, { unplugged = true } }) do
    check("HDMI-A-3", 1, "k", "", scenario)
end
check("unknown", 1, "j", "")
hl = native_hl
print("PASS: " .. count .. " navigation cases; settings restored, including on errors")
