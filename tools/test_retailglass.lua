-- Retail keeps the house look (docs/retail-differences.md section 21),
-- outside WoW. Forever made Glass the default Window Style (2026-12-17),
-- with a one-time card and a Glass pick in Settings. Retail does not:
--   1. A new save is Gold Frame and draws no glass.
--   2. No one-time card, for a new save or an old one.
--   3. Glass shows only with Blackthornes UI loaded, as before.

local env = dofile(lfs_cwd .. "/tools/testenv.lua")
local suite = env.NewSuite("retailglass")
local check = suite.check

local function Addons(loaded)
    _G.UnitName = function() return "Tester" end
    _G.IsAddOnLoaded = nil
    _G.GetAddOnEnableState = nil
    _G.C_AddOns = {
        IsAddOnLoaded = function(name) return name == "Blackthornes_UI" and loaded end,
        GetAddOnEnableState = function(name) return (name == "Blackthornes_UI" and loaded) and 2 or 0 end,
        IsAddOnLoadable = function(name) return name == "Blackthornes_UI" and loaded end,
    }
end

local function Load(save, loaded)
    Addons(loaded)
    _G.BlackthornesSharedChoices = nil
    local ns = env.Load({ ui = true })
    _G.BlackthornesFarmerDB = save
    ns.LoadSavedVariables()
    ns.GlassLook.Reset()
    ns.SharedChoices.board.glassCard = nil
    return ns
end

do
    local ns = Load(nil, false)
    check("Retail asks for the house look", ns.GLASS_ONLY_WITH_UI == true)
    check("a new save is Gold Frame", ns.db.windowStyle == "titanforged", ns.db.windowStyle)
    check("no glass for a new save", ns.GlassLook.On() == false)
    check("Gold Frame is drawn", ns.GlassLook.Drawn() == "titanforged")
    check("no card for a new save", ns.GlassLook.CardNeeded() == false)
end

do
    local ns = Load({ windowStyle = "titanforged", welcomeSeen = true }, false)
    check("no card for an old save", ns.GlassLook.CardNeeded() == false)
    check("an old save keeps Gold Frame", ns.GlassLook.On() == false)
end

do
    local ns = Load({ windowStyle = "titanforged", welcomeSeen = true }, true)
    check("glass with Blackthornes UI loaded", ns.GlassLook.Wanted() == "glass")
    check("still no card", ns.GlassLook.CardNeeded() == false)
end

_G.C_AddOns, _G.UnitName = nil, nil
_G.BlackthornesSharedChoices = nil
suite.done()
