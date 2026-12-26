-- Safe, reusable Lua value-to-string dumper with cycle detection.
local function dump(value)
    local seen = {}
    local function recurse(v, indent)
        if type(v) ~= "table" then
            return type(v) == "string" and string.format("%q", v) or tostring(v)
        end
        if seen[v] then return "<circular reference>" end
        seen[v] = true
        local parts = {"{"}
        for k, item in pairs(v) do
            parts[#parts + 1] = indent .. "  [" .. recurse(k, indent .. "  ") .. "] = " .. recurse(item, indent .. "  ") .. ","
        end
        parts[#parts + 1] = indent .. "}"
        seen[v] = nil
        return table.concat(parts, "\n")
    end
    return recurse(value, "")
end
return dump
