---@omw-context global
local async = require("openmw.async")
local storage = require("openmw.storage")
local types = require("openmw.types")

local settingsCache = require("scripts.GrabAndUse.utils.settingsCache")

local section = storage.globalSection("SettingsGrabAndUse")
local settings = settingsCache.new(section, async)

local TYPE_TO_SETTING = {
    [types.Weapon] = "Weapon",
    [types.Armor] = "Armor",
    [types.Clothing] = "Clothing",
    [types.Potion] = "Potion",
    [types.Book] = "Book",
    [types.Ingredient] = "Ingredient",
    [types.Light] = "Light",
    [types.Lockpick] = "Lockpick",
    [types.Probe] = "Probe",
    [types.Repair] = "Repair",
    [types.Apparatus] = "Apparatus",
    [types.Miscellaneous] = "Miscellaneous",
}

local function isTypeAllowed(object)
    local key = TYPE_TO_SETTING[object.type]
    return key ~= nil and settings.allowedItemTypes[key] == true
end

local function onActivate(object, actor)
    if
        not types.Item.objectIsInstance(object)
        or settings.blacklistedItems[object.recordId]
        or not isTypeAllowed(object)
        or not types.Player.objectIsInstance(actor)
    then
        return
    end

    local mwscript = object.type.records[object.recordId].mwscript
    if mwscript and settings.ignoreMwscriptItems then
        return
    end

    actor:sendEvent("GrabAndUse_itemPickedUp", {
        recordId = object.recordId,
        count = object.count,
    })
end

return {
    engineHandlers = {
        onActivate = onActivate,
    },
}
