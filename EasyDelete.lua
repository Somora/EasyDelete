-- Protection only suppresses EasyDelete's autofill. Blizzard's normal
-- confirmation and its buttons are always responsible for actual deletion.
local function Database()
    if type(EasyDeleteDB) ~= "table" then EasyDeleteDB = {} end
    if type(EasyDeleteDB.items) ~= "table" then EasyDeleteDB.items = {} end
    if type(EasyDeleteDB.types) ~= "table" then EasyDeleteDB.types = {} end
    return EasyDeleteDB
end

local function readable(value)
    return not issecretvalue or not issecretvalue(value)
end

local function integer(value, minimum, maximum)
    if readable(value) and type(value) == "number" and value >= minimum
        and value <= maximum and value == math.floor(value) then
        return value
    end
end

local function cursorItemID()
    -- Modern clients expose the actual cursor item location.
    if C_Cursor and C_Cursor.GetCursorItem and C_Item and C_Item.GetItemID then
        local ok, location = pcall(C_Cursor.GetCursorItem)
        if not ok or not readable(location) then return nil end
        if location then
            local success, id = pcall(C_Item.GetItemID, location)
            return success and integer(id, 1, 2147483647) or nil
        end
    end
    -- Older clients provide item IDs in the cursor tuple.
    if type(GetCursorInfo) == "function" then
        local ok, kind, id = pcall(GetCursorInfo)
        if ok and readable(kind) and kind == "item" then
            return integer(id, 1, 2147483647)
        end
    end
end

local function popupItemID(data, dialogData)
    -- Modern gamepad/GUID-based deletion can be unrelated to the cursor.
    -- Never use a cursor item as a fallback for an unresolved explicit GUID.
    local guid
    for _, payload in ipairs({data or false, dialogData or false}) do
        if not readable(payload) then return nil end
        if type(payload) == "table" then
            local candidate = payload.itemGUID
            if not readable(candidate) then return nil end
            if candidate ~= nil then
                if type(candidate) ~= "string" or candidate == "" then return nil end
                if guid and guid ~= candidate then return nil end
                guid = candidate
            end
        end
    end
    if guid then
        if not (C_Item and C_Item.GetItemIDByGUID) then return nil end
        local ok, id = pcall(C_Item.GetItemIDByGUID, guid)
        return ok and integer(id, 1, 2147483647) or nil
    end
    return cursorItemID()
end

local function mustTypeManually(data, dialogData)
    local db = Database()
    if next(db.items) == nil and next(db.types) == nil then
        return false
    end
    local ok, id = pcall(popupItemID, data, dialogData)
    -- If a protection is configured, unresolved item identity is not safe.
    if not ok or not id then return true end
    if db.items[id] then return true end
    if next(db.types) ~= nil then
        local getter = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
        if type(getter) ~= "function" then return true end
        local success, returnedID, _, _, _, _, classID = pcall(getter, id)
        if not success or integer(returnedID, 1, 2147483647) ~= id
            or not integer(classID, 0, 255) then return true end
        if db.types[classID] then return true end
    end
    return false
end

local deleteDialog = StaticPopupDialogs and StaticPopupDialogs.DELETE_GOOD_ITEM
if deleteDialog and type(deleteDialog.OnShow) == "function" then
    hooksecurefunc(deleteDialog, "OnShow", function(dialog, data)
        if IsShiftKeyDown and IsShiftKeyDown() then return end
        if not dialog or (dialog.IsForbidden and dialog:IsForbidden()) then return end
        if deleteDialog.editBoxSecureText then return end

        local editBox
        if dialog.GetEditBox then editBox = dialog:GetEditBox() end
        editBox = editBox or dialog.EditBox or dialog.editBox
        if not editBox and dialog.GetName then
            local name = dialog:GetName()
            if name then editBox = _G[name .. "EditBox"] end
        end
        -- Never fall back to another popup's edit box.
        if not editBox or (editBox.IsForbidden and editBox:IsForbidden()) then return end
        if not readable(data) or not readable(dialog.data) then return end
        if mustTypeManually(data, dialog.data) then return end

        -- Some delete popups require item-specific text instead of DELETE.
        local confirmText
        if type(data) == "string" and data ~= "" then
            confirmText = data
        elseif type(dialog.data) == "string" and dialog.data ~= "" then
            confirmText = dialog.data
        else
            confirmText = DELETE_ITEM_CONFIRM_STRING
        end
        if not readable(confirmText) or type(confirmText) ~= "string" or confirmText == "" then return end
        editBox:SetText(confirmText)
        editBox:HighlightText(0, 0)
    end)
end

local types = {
    consumables={0}, containers={1}, weapons={2}, gems={3}, armor={4},
    equipment={2,4}, reagents={5}, projectiles={6}, tradegoods={7},
    enhancements={8}, recipes={9}, quivers={11}, quest={12}, keys={13},
    miscellaneous={15}, glyphs={16}, battlepets={17},
}

local function output(message)
    print("EasyDelete: " .. message)
end

local function trim(value)
    return (value:match("^%s*(.-)%s*$"))
end

local function list(map)
    local keys = {}
    for key, enabled in pairs(map) do
        if enabled and type(key) == "number" then keys[#keys+1] = key end
    end
    table.sort(keys)
    return #keys == 0 and "none" or table.concat(keys, ", ")
end

SLASH_EASYDELETE1 = "/easydelete"
SLASH_EASYDELETE2 = "/ed"
SlashCmdList["EASYDELETE"] = function(message)
    local db = Database()
    local command, arg = trim(message or ""):match("^(%S*)%s*(.-)$")
    command = command:lower()
    if command == "protect" or command == "unprotect" then
        local id = integer(tonumber(arg:match("item:(%d+)") or arg), 1, 2147483647)
        if not id then output("Use an item link or item ID."); return end
        db.items[id] = command == "protect" and true or nil
        output("Manual confirmation for item " .. id .. (db.items[id] and " enabled." or " removed."))
    elseif command == "type" then
        local key, state = arg:lower():match("^(%S+)%s+(%S+)$")
        local ids = key and types[key]
        local classID = integer(tonumber(key), 0, 255)
        if not ids and classID then ids = {classID} end
        if not ids or (state ~= "on" and state ~= "off") then
            output("Use /ed type <equipment|weapons|armor|consumables|containers|gems|reagents|projectiles|tradegoods|enhancements|recipes|quivers|quest|keys|miscellaneous|glyphs|battlepets|classID> on/off.")
            return
        end
        for _, id in ipairs(ids) do db.types[id] = state == "on" and true or nil end
        output("Manual confirmation for item type " .. key .. ": " .. state .. ".")
    elseif command == "status" or command == "list" then
        output("Protected item IDs: " .. list(db.items) .. "; protected item class IDs: " .. list(db.types) .. ".")
    else
        output("/ed protect <item link or ID>, /ed unprotect <item link or ID>, /ed type <type name or classID> on/off, /ed status. Hold Shift to bypass autofill.")
    end
end
