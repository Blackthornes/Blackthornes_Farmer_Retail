-- The Retail copy.
--
-- This repo is Farmer for Retail WoW. The Classic and Forever data does not
-- fit Retail, so the TOC leaves it out, and the TOC must never point a tag at
-- the Forever project on CurseForge. Then the addon has to load, log in and
-- answer a search with no shipped data behind it.

local env = dofile(lfs_cwd .. "/tools/testenv.lua")
local suite = env.NewSuite("retail")

local handle = assert(io.open(lfs_cwd .. "/Blackthornes_Farmer.toc", "r"))
local toc = handle:read("*a")
handle:close()

suite.check("the TOC is not Forever's", not toc:find("## Interface: 16001", 1, true))
suite.check("the TOC names a Retail interface", toc:find("## Interface: 12", 1, true) ~= nil)
suite.check("the TOC never names Forever's CurseForge project",
    not toc:find("^## X%-Curse%-Project%-ID:%s*1710618") and not toc:find("\n## X%-Curse%-Project%-ID:%s*1710618"))

-- Data_Harvested.lua is the exception: tools/harvest_import.py writes it
-- from a save and adds it to the TOC, so once it is made from Retail play it
-- belongs there. The copy in the repo now is Forever's and is left out.
for file in pairs(env.FOREVER_DATA) do
    if file ~= "Data/Data_Harvested.lua" then
        local line = file:gsub("/", "\\")
        suite.check("the TOC leaves out " .. file, not toc:find("\n" .. line, 1, true))
    end
end

for file in pairs(env.RETAIL_LEFT_OUT) do
    local line = file:gsub("/", "\\")
    suite.check("the TOC leaves out " .. file, not toc:find("\n" .. line, 1, true))
end

-- Loading as Retail does: no shipped data.
local ns = env.Load({ ui = true, retail = true })
suite.check("no Classic mob names", ns.NPC_NAMES == nil)
suite.check("no Forever mob names", ns.FOREVER_NPC_NAMES == nil)
suite.check("no drop sending", ns.Contribute == nil)
suite.check("no Legacy perks", ns.Legacy == nil)
suite.check("no Guide Me", ns.Travel == nil)
suite.check("no Gather to cap", ns.GatherToCap == nil)

local boot = ns.modules.Bootstrap
local ok, err = pcall(function()
    boot:ADDON_LOADED("ADDON_LOADED", "Blackthornes_Farmer")
    boot:PLAYER_LOGIN()
end)
suite.check("it loads and logs in", ok, err)

local found, results = pcall(function() return ns.Search:Run("copper ore") end)
suite.check("a search answers without shipped data", found, results)

-- What the Retail TOC leaves out must not be missed: Settings opens, every
-- Grind view draws, the arrow check and "/farm share drops" answer.
local opened, why = pcall(function()
    ns.SettingsUI:Show()
    ns.SettingsUI:Refresh()
    ns.SettingsUI:Hide()
end)
suite.check("Settings opens without the left out files", opened, why)

local drew, whyNot = pcall(function()
    ns.UI:ShowTab("grind")
    for _, word in ipairs({ "cloth", "leather", "ore", "herbs", "fish" }) do
        ns.HandleSlash("grind " .. word)
    end
end)
suite.check("every Grind view draws without Gather to cap", drew, whyNot)

local typed, whyTyped = pcall(function()
    ns.HandleSlash("share drops")
    ns.HandleSlash("arrow check")
end)
suite.check("share drops and the arrow check still answer", typed, whyTyped)

-- Guide Me is left out: `/farm arrow route` is no error, and the help names
-- no route.
local routed, whyRoute = pcall(function()
    ns.HandleSlash("arrow route")
    ns.HandleSlash("arrow route on")
end)
suite.check("/farm arrow route answers without Guide Me", routed, whyRoute)
suite.check("the arrow's help names no route", not ns.commands.arrow.usage:find("route"),
    ns.commands.arrow.usage)

-- Forever's catch-up to 1.39.1 (2026-11-30): Rares and Treasures stay out,
-- and the Gather Route runs without Gather to cap or Guide Me.
suite.check("no Rares and Treasures", ns.Rares == nil and ns.RaresView == nil and ns.RarePins == nil)
local chips = {}
for _, entry in ipairs(ns.Grinding.GIVES) do chips[entry.key] = true end
suite.check("the Grind tab has no Rares or Treasures chip", not chips.rares and not chips.treasures)
local kinds = {}
for _, kind in ipairs(ns.MapToggle.Kinds()) do kinds[kind.key] = true end
suite.check("the map gem names no rares or treasures", not kinds.rarePins and not kinds.treasurePins
    and kinds.markersWorld)

local GatherRoute = ns.GatherRoute
suite.check("Leveling Mode hides without Gather to cap", GatherRoute.LevelingAllowed() == false)
GatherRoute.page = "herb"
ns.db.grindRouteLeveling = { herbs = true }
suite.check("and is never on", GatherRoute.LevelingOn() == false)
local trained, train = pcall(GatherRoute.TrainText)
suite.check("no train line, and no error", trained and train == nil, train)
local footed, foot = pcall(GatherRoute.FootText,
    { nextStop = { n = 1 }, stops = { {} }, leveling = true, loopSeconds = 60 })
suite.check("the foot line counts stops", footed and foot:find("Stop 1 of 1", 1, true) ~= nil, foot)
suite.check("a spot's colour needs no skill ladder", GatherRoute.Tier({ node = "Peacebloom" }, 100) == 3)

local realSpots = ns.Gathering.Spots
local realName = ns.Gathering.IsCreatureName
ns.Gathering.IsCreatureName = function(_, node) return node == "Mossy Hulk" end
ns.Gathering.Spots = function()
    return { { map = 1, x = 0.5, y = 0.5, kind = "herb", node = "Peacebloom" },
        { map = 1, x = 0.6, y = 0.6, kind = "herb", node = "Mossy Hulk" } }
end
local byMap = GatherRoute:SpotsByMap({ herb = true })
suite.check("the route leaves out herbs off a corpse", byMap[1] and #byMap[1] == 1, byMap[1] and #byMap[1])
ns.Gathering.Spots, ns.Gathering.IsCreatureName = realSpots, realName

ns.RouteWindow:SetOn(true)
local realRunning = GatherRoute.Running
GatherRoute.Running = function() return true end
local shown, whyShown = pcall(function() ns.RouteWindow:Refresh() end)
suite.check("the Route Window draws without Leveling Mode", shown, whyShown)
suite.check("its Leveling Mode tick is hidden",
    not (ns.RouteWindow.leveling and ns.RouteWindow.leveling:IsShown()))
GatherRoute.Running = realRunning
GatherRoute.page = nil
ns.db.grindRouteLeveling = nil

suite.done()
