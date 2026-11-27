---@diagnostic disable: undefined-field
---@omw-context player
local async = require("openmw.async")
local core = require("openmw.core")
local input = require("openmw.input")
local self = require("openmw.self")
local storage = require("openmw.storage")

local settingsCache = require("scripts.GrabAndUse.utils.settingsCache")

local section = storage.globalSection("SettingsGrabAndUse")
local settings = settingsCache.new(section, async)

local MODIFIERS = {
    shift = function()
        return input.isShiftPressed()
    end,
    ctrl = function()
        return input.isCtrlPressed()
    end,
    alt = function()
        return input.isAltPressed()
    end,
    disabled = function()
        return false
    end,
}
local inv = self.type.inventory(self)

local function onItemPickedUp(data)
    if not MODIFIERS[settings.modifierKey]() then
        return
    end

    local item = inv:find(data.recordId)
    if not item then
        return
    end

    core.sendGlobalEvent(
        "UseItem",
        { object = item, actor = self, force = true }
    )
end

return {
    eventHandlers = {
        GrabAndUse_itemPickedUp = onItemPickedUp,
    },
}
