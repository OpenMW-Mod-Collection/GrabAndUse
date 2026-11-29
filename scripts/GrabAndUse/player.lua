---@diagnostic disable: undefined-field
---@omw-context player
local async = require("openmw.async")
local core = require("openmw.core")
local input = require("openmw.input")
local self = require("openmw.self")
local storage = require("openmw.storage")
local I = require("openmw.interfaces")

local settingsCache = require("scripts.GrabAndUse.utils.settingsCache")

local section = storage.globalSection("SettingsGrabAndUse")
local settings = settingsCache.new(section, async)
local compatMode = (I.AnimatedPickup or I.PickupAnimPlayer) ~= nil
local compatDelay = 0.25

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

local function findItem(recordId)
    local item = inv:find(recordId)
    if item then
        core.sendGlobalEvent("UseItem", { object = item, actor = self })
    end
end

local function onItemPickedUp(data)
    if not MODIFIERS[settings.modifierKey]() then
        return
    end

    if compatMode then
        async:newUnsavableSimulationTimer(compatDelay, function()
            findItem(data.recordId)
        end)
    else
        findItem(data.recordId)
    end
end

return {
    eventHandlers = {
        GrabAndUse_itemPickedUp = onItemPickedUp,
    },
}
