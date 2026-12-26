-- Xournal++ pen/eraser toggle: read the real selected tool on every invocation.
-- Keyboard shortcut is a toggle, not a key-down/key-up handler.
local DEBUG = false
local dump = require("var_dump")

local function log_state(info)
    if DEBUG then
        print("[ToggleEraser] " .. dump(info))
    end
end

local function get_current_tool()
    -- The stateful select-tool action is available in recent Xournal++ builds.
    -- Use the version-provided enum constants, not guessed integer IDs.
    assert(type(app.getActionState) == "function", "getActionState is unavailable in this Xournal++ version")
    assert(type(app.C) == "table", "app.C constants are unavailable")
    assert(app.C.Tool_pen ~= nil and app.C.Tool_eraser ~= nil,
        "Tool_pen/Tool_eraser constants are unavailable")
    return app.getActionState("select-tool")
end

local function select_tool(tool)
    -- Keep the established legacy actions for compatibility with older builds.
    if tool == "pen" then
        app.uiAction({ action = "ACTION_TOOL_PEN" })
    else
        app.uiAction({ action = "ACTION_TOOL_ERASER" })
    end
end

function initUi()
    app.registerUi({
        menu = "Toggle Pen / Eraser",
        callback = "toggle_eraser",
        accelerator = "<Primary><Alt>p"
    })
end

function toggle_eraser()
    local ok, current = pcall(get_current_tool)
    if not ok then
        print("[ToggleEraser] Unable to read the actual selected tool: " .. tostring(current))
        return
    end

    local target
    if current == app.C.Tool_pen then
        target = "eraser"
    else
        -- Current tool is eraser or anything else: go to pen.
        target = "pen"
    end
    log_state({ current = current, target = target })
    select_tool(target)
end
