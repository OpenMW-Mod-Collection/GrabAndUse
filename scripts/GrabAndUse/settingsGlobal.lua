---@omw-context global
local I = require("openmw.interfaces")

I.Settings.registerGroup {
    key = "SettingsGrabAndUse",
    page = "GrabAndUse",
    l10n = "GrabAndUse",
    name = "settings_groupName",
    order = 1,
    permanentStorage = true,
    settings = {
        {
            key = "modifierKey",
            name = "modifierKey_name",
            description = "modifierKey_desc",
            renderer = "select",
            default = "shift",
            argument = {
                l10n = "GrabAndUse",
                items = { "disabled", "shift", "ctrl", "alt" },
            },
        },
        {
            key = "allowedItemTypes",
            name = "allowedItemTypes_name",
            renderer = "multiCheckbox_V1",
            default = {
                Weapon = true,
                Armor = true,
                Clothing = true,
                Potion = true,
                Book = false,
                Ingredient = true,
                Light = true,
                Lockpick = true,
                Probe = true,
                Repair = true,
                Apparatus = false,
                Miscellaneous = true,
            },
            argument = {
                keys = {
                    "Weapon",
                    "Armor",
                    "Clothing",
                    "Potion",
                    "Book",
                    "Ingredient",
                    "Light",
                    "Lockpick",
                    "Probe",
                    "Repair",
                    "Apparatus",
                    "Miscellaneous",
                },
            },
        },
        {
            key = "ignoreMwscriptItems",
            name = "ignoreMwscriptItems_name",
            renderer = "checkbox",
            default = true,
        },
        {
            key = "blacklistedItems",
            name = "blacklistedItems_name",
            description = "blacklistedItems_desc",
            renderer = "textSet_V1",
            default = {},
            argument = {
                lower = true,
            },
        },
    },
}
