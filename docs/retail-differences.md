# Retail differences

Every place this repo (Farmer for Retail) differs from Forever Farmer on
purpose, and what a catch-up with Forever does when Forever changes the same
code. A developer note: it never ships (`.pkgmeta` ignores `docs`).

**Read this before every catch-up.** For each Forever commit, check its files
against the list below. A file not listed here is the same as Forever's and
takes Forever's change as it is. A file listed here is a clash only where
Forever's change touches the lines named; then follow that entry's rule and
show the owner both versions.

The rules:

- **Keep Retail:** skip Forever's change to these lines.
- **Blend:** bring Forever's idea over on top of Retail's version (the usual
  pick). Retail's lines stay; Forever's fix or feature is added to them.
- **Forever only:** the file stays in the repo, untouched, so merges stay
  clean, but Retail never loads it. Take Forever's changes to it as they are;
  they do nothing on Retail. A new Forever feature that needs one of these
  is a question for the owner.

Baseline: Forever `main` at `ccc17e2` (2026-12-26, Forever 1.64.2),
merged in the ninth catch-up; before it `19ffd08` (2026-12-19, Forever
1.60.2, the eighth catch-up), `c030826` (2026-12-13, Forever
1.56.1, the seventh catch-up) and `7135811` (2026-12-06, Forever
1.46.0, the sixth catch-up) and `113fb25` (Forever 1.39.1,
PR #33) and `eb3d82d` (2026-11-15, Forever 1.18.0: loot
beacons, node sound, the map gem, quest count position, TSM price sources,
Mute All Sounds, Window Spots, session timer, vendor-only rankings),
merged in the fourth catch-up (before it `fb9c791`, PR #27, `e8bbd19`,
PR #25, and `16167e1`, PR #3). `git diff 16167e1 HEAD` on Retail's `main` shows every line below.

**Keep it current:** every Retail-only PR adds or updates its entry here in
the same PR, and every catch-up PR moves the baseline line.

---

## 1. The TOC and what Retail loads

`Blackthornes_Farmer.toc`, `.pkgmeta`, `tools/testenv.lua`
(`env.FOREVER_DATA`, `env.RETAIL_LEFT_OUT`, `env.RETAIL_ONLY`, `env.Load`'s
`opts.retail`), `tools/test_retail.lua`. PRs: the copy commits
(`905053a`, `613fcd5`), #8, #9.

- `## Interface: 120105`, the number the Retail game reports (Forever: 16001).
- `## X-Curse-Project-ID: 1763183`, Retail's own CurseForge project. Never
  Forever's 1710618.
- Not listed in the TOC, and in `.pkgmeta`'s ignore list:
  - Classic and Forever data: `Data/NpcNames.lua`, `Data/ForeverNpcNames.lua`,
    `Data/Data_Mining.lua`, `Data_Herbalism`, `Data_Cloth`, `Data_Leather`,
    `Data_Misc`, `Data_MobDrops`, `Data_ClassicDrops`, `Data_Harvested`, and
    the `Harvest_Carryover` lines with their `#@do-not-package@` fence.
  - Forever-only features: `Logic/Contribute.lua` (sending drops to
    Blackthornes) and `Logic/Legacy.lua` (Legacy perks). `Contribute.RECIPIENTS`
    is unchanged from Forever's; Retail never sends because the file never
    loads, so never add it to the TOC.
  - Built on the Classic world: Guide Me (`Data/Travel.lua`,
    `Data/TravelZones.lua`, `Logic/Travel.lua`, `UI/TravelCard.lua`,
    `UI/TravelMap.lua`), Gather to cap (`Logic/GatherToCap.lua`,
    `UI/GatherToCap.lua`) and the Fishing window (`UI/FishingBar.lua`:
    Classic lures on a main-hand pole; Retail fishing differs), with One
    Key Fishing (`UI/OneKeyFishing.lua`) and the Fishing Panel
    (`UI/FishingPanel.lua`), both built on it.
  - Forever's own world (fifth catch-up, Forever 1.39.1): Rares and
    Treasures (`Data/Data_Rares.lua`, `Logic/Rares.lua`, `UI/RaresView.lua`,
    `UI/RarePins.lua`; Forever's rare mobs and chests) and
    `Data/Data_KnownDrops.lua` (Forever's extra drops for the search).
  - Sixth catch-up (Forever 1.46.0, the owner said yes 2026-12-06): the
    trip's learned roads and minimap trail (`Data/TravelPaths.lua`,
    `UI/TravelTrail.lua`, Guide Me), the Polestar hand-off
    (`Logic/Polestar.lua`, `Logic/PolestarGoals.lua`; another addon, not
    named on Retail) and Grind to 60 (`Logic/LevelUp.lua`,
    `UI/LevelUpView.lua`, `UI/LevelUpMini.lua`: Retail mobs scale to your
    level, and its Go To uses Classic routes). A Retail Grind to 60 is its
    own job on the owner's yes.
  - Seventh catch-up (Forever 1.56.1, the owner said bring over all that
    works on Retail, 2026-12-13): Grind to 60's Skipped window
    (`UI/LevelUpSkipped.lua`), Polestar's Grind tab and route walks
    (`Logic/PolestarGrind.lua`, `Logic/PolestarRoute.lua`), with the two
    above; and Lockboxes on the Grind tab (`Logic/Lockboxes.lua`,
    `UI/LockboxView.lua`): it reads Classic's Lockpicking skill and box
    list, and Retail rogues have no Lockpicking skill. Its chest pins need
    it, so none are made on Retail. `tools/test_lockboxes.lua` (run in
    Forever mode) skips its chest icon check where `MapMarkers.IconFor` is
    missing (Retail's markers draw icons their own way).
- `Bindings.xml` ships (the game reads it by itself, not through the TOC):
  the window key and the Farm HUD key. Retail's copy has no One Key
  Fishing line (`CLICK BlackthornesFarmerFishKey`). **Keep Retail** for
  that line; take Forever's new keys.
- Listed in the Retail TOC only: `Logic/RoadToMax.lua`, `UI/RoadToMax.lua`
  (section 6), where Forever lists Gather to cap.

**Sync rule: Keep Retail.** Never take Forever's `## Interface` or
`X-Curse-Project-ID` lines. A Forever commit that adds a file to its TOC:
add it to Retail's TOC in the same place, unless it is Forever or Classic
data or built on one of the left-out features; then leave it out, add it to
`.pkgmeta`, `env.FOREVER_DATA` or `env.RETAIL_LEFT_OUT`, and ask the owner.
The left-out files themselves are **Forever only** (take Forever's changes,
they never load).

## 2. Code that runs without the left-out files

So the addon loads and logs in without them (checked by
`tools/test_retail.lua`).

- `UI/Settings.lua`: the "Guide Me:" row and its `Refresh` line only
  `if ns.Travel`; the About page's drop-sending box only
  `if ns.Contribute`.
- `Logic/Share.lua`: `/farm share drops` only `and ns.Contribute`.
- `UI/Grinding.lua`: draws `ns.RoadToMaxUI or ns.GatherToCapUI` in `Build`
  and `Render`.
- `UI/Settings.lua`: the FISHING section only when one of the fishing
  files is loaded; its "Fishing Buttons:", "One Key Fishing:" and "Fishing
  Panel:" rows and their `Refresh` lines only `if ns.FishingBar`,
  `ns.OneKeyFishing`, `ns.FishingPanel`.

- Rares (fifth catch-up): `UI/Settings.lua`'s three Rares rows only
  `if ns.Rares`; `UI/MapToggle.lua`'s two Rares kinds only `ns.Rares and`;
  `Logic/RoadToMax.lua` (Retail only) takes the "rares" and "treasures"
  chips out of `Grinding.GIVES`.
- Gather Route (fifth catch-up): `GatherRoute.LevelingAllowed()` is
  `ns.GatherToCap ~= nil`, so Leveling Mode, the train line and the
  skill foot line hide on Retail (`Leveling`, `Tier`, `TrainInfo`,
  `FootText` guard it; the Grind page tick and `RouteWindow`'s tick hide).
  `UI/RouteMap.lua` falls back to `MapMarkers:WorldView()` and
  `MapMarkers.BaseLevel` without `ns.TravelMap`, so the route still draws
  on the world map. `UI/Settings.lua`'s Windows table "Fishing Panel:" line
  only `if ns.FishingPanel`.

- One Settings window (sixth catch-up): `UI/OneSettings.lua` `BuildArrows`
  shows the trip rows (`ARROW_ROWS`: Lead Me There, Use Teleports, Walk
  Around Danger, Trail on Minimap, Lead Me to My Body) only
  `rawget(ns, "Travel")`; `UI/Settings.lua`'s "Rare Seen:" sound row only
  `if ns.Rares`, and the Loot page's FISHING section and its two rows only
  `if ns.FishingBar` / `ns.OneKeyFishing`. The Grind to 60 rows were
  already `if ns.LevelUp` in Forever.
- Seventh catch-up: `UI/Grinding.lua` builds the Grind to 60 "Grind
  Style:" menu and "All Zones:" switch only `if ns.LevelUpView`; the
  FISHING rows "See-Through Window:" and "Key Skips Lures:" sit under the
  `ns.FishingBar` / `ns.OneKeyFishing` guards. `Logic/Harvest.lua`'s new
  `Harvest:MoveRecord` (Forever) keeps Retail's `scales` join (section 4).
- `UI/Arrow.lua`: `ArrowLink()` is `ns.Polestar or ns.TomTom`, used where
  Forever calls `ns.Polestar:Take` and `:Clear` (Polestar's own fall back
  to TomTom's).
- `tools/test_retail.lua` checks that no left-out row shows on any page of
  the one Settings window.
- `.github/workflows/tag-release.yml` (Forever tags a release when its
  "Changelog for X.Y.Z" PR merges), with `tools/release_tag.py`, its test
  and its step in `tests.yml`, is deleted here: Retail tags only on
  the owner's "go". **Keep Retail**: take a Forever change to it as a
  delete.

- Ninth catch-up (Forever 1.64.2): Forever's code cleanup took out guards
  it never needs, and these came back: `UI/Settings.lua`'s Rares rows and
  Windows table "Fishing Panel" line, and the Guide Me choices
  (`ns.Travel and`); `UI/Grinding.lua`'s `ShowOver` calls for the Rares,
  Lockboxes and Level Up views (`ns.RaresView and ...Update`);
  `UI/Arrow.lua` `PutAside` clears `ArrowLink()`, and asks each Polestar
  part `Take` only where it is loaded; `UI/RouteMap.lua`
  `PolestarGuides` is false without `ns.TravelTrail`. Forever moved the
  map math (`WorldPos`, `MapPos`, `ContinentOf`) into `Logic/Travel.lua`;
  `Logic/Arrow.lua` keeps its own copy for Retail (`Arrow.WorldPos`,
  `Arrow.MapPos`, `Arrow.ContinentOf` ask Travel only where it is
  loaded), and `Logic/GatherRoute.lua` calls `ns.Arrow.WorldPos`.
  `Logic/Fishing.lua` keeps `Fishing.OPEN_WATER` (Retail's fishing pins).
- `tools/testenv.lua` keeps Retail's file lists (`FILES`, `UI_FILES`), not
  Forever's TOC reader: the Retail TOC is not Forever's. A new Forever
  file goes into those lists in Forever's TOC order.

**Sync rule: Blend.** Take Forever's change, and keep each guard. A new
Forever row, command or call into Contribute, Legacy, Travel, TravelMap,
GatherToCap, Rares or the fishing files gets the same `if ns.X` guard
here.

## 3. Area loot counts every corpse (PR #4)

`Logic/Harvest.lua`: `Harvest:OtherCorpses`, `Harvest:SlotShare`,
`Harvest:RecordOther`, the local `AddSlot` (pulled out of `RecordCorpse` so
both use it), and the loop at the top of `Harvest:RecordCorpse`.
`Logic/Tracker.lua`: `Tracker:OtherShare` and, in `Tracker:OnLoot`, the
`others` list and its `Record` loop (and `place` moved above it). Test
`tools/test_aoeloot.lua`.

Retail loots every corpse in reach in one window. Each other corpse the
window names is a kill and a drop-rate corpse of its own, with only its own
share of each slot and its own coin; the one clicked is recorded last.

**Sync rule: Blend.** This is the most likely clash: any Forever fix to loot
counting, `RecordCorpse` or `Tracker:OnLoot` goes on top of Retail's
version, and must reach the other corpses too (through `AddSlot`,
`RecordOther` or `OtherShare`). Never take Forever's `RecordCorpse` or
`OnLoot` whole.

## 4. Levels that follow you (PR #6)

`Logic/Harvest.lua`: `Harvest.SCALE_SLACK`, `Harvest.PlayerLevel`,
`Harvest.ZoneScales`, `Harvest:NoteScaling` (called from `GetRecord`),
`Harvest.Levels`, and `scales` merged in `Harvest:MoveRecord` (called by `NameUnnamed`). Readers:
`Logic/Grinding.lua` (`Grinding:Mobs`), `Logic/Rankings.lua`
(`Rankings:OwnLevels`), `Logic/Search.lua` (`LowLevel`, `HighLevel`,
`Scales`, `FoundItems`, `Here`), `Logic/Spots.lua` (the same helpers,
`Spots:Player`, `Spots:Candidates`), `Logic/Goals.lua` (`Goals:BestSpot`),
`UI/Main.lua` (`UI.ColorLevel`, `DifficultyColor`, `ShowEmpty`,
`UpdateRow`), `UI/Goals.lua` (`OpenSpots`), `UI/Rankings.lua`
(`PlayerBand`). Test `tools/test_scaledlevels.lua`.

Retail scales open world mobs to you, so a record keeps the zone's range in
`record.scales` (never rename it) and the lists show that range. Your level
is `Harvest.PlayerLevel()` (`UnitEffectiveLevel` first, for Party Sync and
Timewalking) in place of the old `pcall(UnitLevel, "player")` blocks.

**Sync rule: Blend.** A Forever change that reads `record.minLevel` /
`maxLevel` for showing or sorting reads `Harvest.Levels(record)` here; one
that reads `UnitLevel("player")` for the player's level uses
`Harvest.PlayerLevel()`. World drops and the export keep the level at the
kill, as Forever does.

## 5. Level 90 cap (PR #5)

`Logic/XP.lua`: `XP.CAP = 90` (Forever 60), its comments, and
`XP.Needed`, which takes a level past Classic's 1 to 60 chart as about what
the current level needs. `Logic/Grinding.lua`: the comment on
`Grinding.MAX_LEVEL` (the steppers reach the game's cap). Tests
`tools/test_xpbar.lua`, `tools/test_grinding.lua`.

**Sync rule: Keep Retail** for `XP.CAP` and the levels past 60 in
`XP.Needed`; **Blend** any other Forever XP bar change.

## 6. Road to max (PR #9)

`Logic/RoadToMax.lua`, `UI/RoadToMax.lua` (Retail only), the TOC lines,
`UI/Grinding.lua` (section 2), the strings in every `Locale/*.lua`. Saved
as `roadToMax` (never rename it). Test `tools/test_roadtomax.lua`.

Retail's Gather to cap: the twelve expansions in order, Classic to Midnight.
Its Classic stops are its own copy of Forever's ladder (`RoadToMax.CLASSIC`),
not a call into `GatherToCap`. It wraps `Gathering.Record` and
`GrindGather.NoteSkin` at load rather than changing them.

**Sync rule: Keep Retail.** A Forever change to Gather to cap does not come
over by itself. If it fixes something Road to max shares (Classic's
ladder, the Show the Way or Set Goal buttons, how `PlacePath` makes room),
**Blend** it into the RoadToMax files and say so. Keep the wraps working if
Forever changes `Gathering:Record` or `GrindGather:NoteSkin`'s arguments.

Skills (fixed after the first look in game, 2026-10-24): with every
profession window shut, Retail gives 0 of 0 for each line by its ID, so the
road reads the game's Professions book (`GetProfessionInfo`, its line name
such as "Classic Herbalism") through `RoadToMax:ReadBook`, matched to an
expansion by the client's own line names (`LineExpansion`), else the English
word (`LINE_WORDS`). A window open adds `GetChildProfessionInfos`.
Midnight's line before a window names it is kept as `"Herbalism|midnight"`
in `roadToMax[guid].lines`.

## 6b. Herbs and ore off a mob's corpse (Retail)

Retail lets herbalists and miners gather some mobs (Timberlings,
elementals). `Logic/Gathering.lua`: `Gathering.CorpseWindow`,
`Gathering:IsCreatureName`, `Gathering:FromCreature` and the lines in
`Gathering:OnLoot` that mark such a record `creature = true` (never rename
it) and put no map spot down. `Logic/GrindGather.lua`'s `Zones` and
`RoadToMax`'s `OwnGathering` and `Logic/CampWorth.lua`'s `Index` (the
Grind tab's "This camp: X an hour") leave them out; `UI/MapMarkers.lua`'s
`SpotsOn` draws no pin for a spot named for a mob you killed, and there
also keeps Forever's My Professions Only filter (`KindShows`) before
`Gathering.Joined`. Records are
never rewritten. Tested in `tools/test_roadtomax.lua`.

**Sync rule: Blend.** Keep these lines if Forever changes `OnLoot`,
`GrindGather:Zones`, `CampWorth:Index` or `SpotsOn`.

## 7. Item icons on map pins, fishing pins, nearby nodes join (PR #10, the pin fix)

`UI/MapMarkers.lua`: `ItemIcon`, `NodeItems`, `SpotItems`, `SpotIcon`,
`BackAt`, `IsBack`, `CreatePin`, `DrawWorld` (redrawn at `worldNextBack`),
`PlaceWorld`, `SpotsOn`. `Logic/Gathering.lua`: `Gathering.NEAR_YARDS`,
`NearSpot`, `Gathering.Joins`, `Gathering.Joined`, `NoteItems`,
`Gathering:AddSpot(mapID, x, y, node, kind, items, quantities)` and its call
in `Gathering:OnLoot`. `Logic/Fishing.lua`: `Fishing:OnLoot` adds a
`kind = "fish"` spot. `Logic/Respawn.lua`: `Respawn:Gathered` skips fish
spots and reads `spot.also`. Saved: spots' `items` and `also` (never rename
them). Test `tools/test_mapicons.lua`.

Since the pin fix: `MapMarkers.RoundIcon` (a mask texture, used by
`CreatePin` and `UI/GrindPins.lua`'s pin), `WORLD_SIZE` 22, `JOIN_PIXELS`,
`Group`, `GroupItems`, `GroupIcon`, `GroupNode`, `Single`,
`ShowGroupTooltip`, the count on `CreatePin`, `Dress` taking a group, and
`PlaceWorld` drawing groups. `Logic/Respawn.lua`: `Respawn:GroupLines` and
the `farmerMarker` owner check in `OnTooltipShown`. Locale lines for the
group hover.

**Sync rule: Blend.** Forever changes to map markers, spots or grow-back
times go on top of Retail's version, keeping the item icons, the round mask, joined pins, the fish
spots (never teaching a grow-back time) and the 3 m join. Never take
Forever's `AddSpot` or `DrawWorld` whole.

Forever built its own, simpler version of these pins (its `3e278ad`,
`4b444e5`, 2026-10-24 to 26). The second catch-up kept Retail's
`UI/MapMarkers.lua`, `UI/GrindPins.lua`, `Logic/Gathering.lua`,
`Logic/Respawn.lua`, `Logic/Fishing.lua`, `tools/test_mapicons.lua` and
`tools/test_markers.lua` whole; Forever's extra Locale lines for its hover
stay, unused.

## 8. Releases and versions (PRs #7, #8)

- `tools/check_release.py`: `FOREVER_PROJECT` refuses a tag whose TOC names
  1710618 (and `tools/test_check_release.py`).
- `README.md`: the Releasing table names 1763183.
- Versions are Retail's own: 0.46.0 was the first. `Core/Init.lua`'s
  `ns.RELEASED_VERSION`, `CHANGELOG.md`, `NEWS.md` and
  `Core/WhatsNewText.lua` carry Retail's sections.
- No Discord posts for Retail for now: the Discord secrets stay unset.

**Sync rule: Keep Retail.** Never take Forever's `RELEASED_VERSION`,
CHANGELOG, NEWS or What's New sections; a Forever feature that comes over
gets its own Retail CHANGELOG line at the next Retail release. Blend any
other fix to `check_release.py`.

## 9. Notes

`CLAUDE.md`: the "This repo is the Retail copy" section, "Area loot counts
every corpse (Retail)" and "Levels that follow you (Retail)".

**Sync rule: Blend.** Take Forever's new and changed sections, keep the
Retail ones, and move "Last caught up to" to the new Forever commit.

## 10. The arrow moves on past empty spots

`Logic/Arrow.lua`: `Arrow.CHECKED`, `Arrow.SWEEP`, `Arrow.checked`,
`Arrow:WasChecked`, `Arrow:NoteArrivals` (called from `Arrow:State` every
`SWEEP` seconds), `target.checked` in `Arrow:Targets` and
`Arrow:GrindTargets` (sorted after the rest, like a resting spot), and
`GrindTargets` taking `mob.kind`. `Logic/GrindGather.lua`: `NodeCamp`'s
spots carry `kind = "node"`. Nothing saved. Tests in `tools/test_arrow.lua`.

A node spot you come within `ARRIVED_NODE` (12 yards) of counts as checked
for `CHECKED` (3 minutes), gathered or not, so the arrow goes on to the next
spot and not back (the owner, 2026-10-24: sometimes the node isn't there
yet). Passing one on the way to another checks it too, and reaching a spot
picked with a right-click lets the pick go. Grind tab and Road to max node
spots now arrive at a node's 12 yards, not a mob's 35.

**Sync rule: Blend.** Forever changes to how the arrow lists or sorts places
go on top of this; keep the checked spots.

## 11. A hidden item hides its random suffixes

`Data/Database.lua`: `DB:IsHiddenItem` also answers true for a suffix
("Primal Leggings of the Monkey") whose item ("Primal Leggings") is on the
hide list, through `Harvest.RollBase`. The lists name the item once, so
that is the name a right-click hides, but the kill tally keeps each suffix
under its own name, so `Value:FromTally` still counted a hidden green in
worth per kill and the best drop (the owner, 2026-10-24: Webwood Lurker at
88g a kill off one Primal Leggings he had hidden). Every reader goes
through `DB:IsHiddenItem` or `DB:HidesItem`, so all of them follow.
Nothing saved changes. Tests in `tools/test_suffixdrops.lua`. Forever has
the same bug as of `16167e1`; not fixed there from here. Forever fixed it the
same way (`e2b1864`), so since the second catch-up the code is Forever's
and only `PROVENANCE.forever` (section 13) differs.

## 12. The loot table comes to the front for each mob

`UI/LootTable.lua`: `LootTableUI:Show` calls `self.frame:Raise()` every
time, not only when the window opens. The main window and the loot table
are both `DIALOG` and top level, so a click on a Rankings row lifts the
main window, and a second mob picked while the loot table was open drew
behind it (the owner, 2026-10-24). Nothing saved changes. Test in
`tools/test_loottable.lua`. Forever fixed it the same way (`5364144`), so
since the second catch-up this is Forever's code and no longer differs.

## 13. No Forever or sister-addon words on Retail

Retail players never read about Forever, Classic or the sister addons,
which have no Retail version yet (the owner approved the words,
2026-10-27).

- `Core/SisterNote.lua`: `Note.ON_RETAIL` and `Note:Listed()`; `ToName`
  reads `Listed`, so the login chat line names no sister without a Retail
  version. Add a folder to `ON_RETAIL` when one ships for Retail.
  `tools/test_sisternote.lua` sets it to nil for Forever's checks and adds
  a Retail check.
- `UI/About.lua`: the BLACKTHORNES ADDONS list reads `Sisters:Listed()`
  and shows only with more than Farmer in it; the third `THANKS` paragraph
  is Retail's ("Farmer is new on Retail...").
- `UI/Settings.lua`: no "Craft or Sell:" row (it needs Tradeskills;
  `/farm tooltip craft` still answers); the TSM and Auctionator hover no
  longer names Tradeskills; "Price Order:" has no hover (Forever's names
  Tradeskills; the fourth catch-up).
- `UI/LootTable.lua` and `UI/Rankings.lua` name TSM or Auctionator when no
  price addon is loaded; `Logic/Value.lua` `/farm value` help says
  "at auction prices"; `Data/Database.lua` `PROVENANCE.forever` is "from
  your own play"; `Logic/Search.lua` `/farm data` drops the "Classic spots"
  line. The same keys in every `Locale/*.lua`.

- `UI/Main.lua` `UI.SHOW_BADGE` and `UI/Grinding.lua`
  `GrindingUI.SHOW_BADGE` are false: no green [Forever] badge on search or
  Grind rows (every Retail row is your own play). `tools/test_textfit.lua`
  checks Forever's badge slot with it turned on.

`SisterNote.lua` and `About.lua` are otherwise the shared files.

**Sync rule: Blend.** Take Forever's changes to these files and keep these
lines. A new Forever string that names Forever, Classic or a sister addon
gets Retail words, shown to the owner first.

## 14. No Skinning by level

Retail lets any mob in an expansion's zones be skinned with that
expansion's Skinning, so Classic's rule (`Grinding.SkinSkill`, five points
a level) read "400, you have 25" on a level 80 mob and turned skinnable
corpses grey (the owner said fix it, 2026-10-27).

- `UI/Grinding.lua`: the `leather` layout has no `skill` column;
  `GrindingUI.RowHint` gives Leather the Cloth view's hover line;
  `GrindingUI.SkinNeed` gives only the data's `skinSkill`; the Leather
  footer uses the Cloth view's words (the "comes from its level" key is
  gone from every `Locale/*.lua`).
- `UI/NodeSparkle.lua` `ColorFor`: a corpse is always `GOLD`.
- Tests: `tools/test_grindgather.lua`, `tools/test_nodesparkle.lua`.
  `Grinding.SkinSkill` itself stays (Gather to cap, Forever only, reads it).

**Sync rule: Keep Retail** for these lines; Blend any other Forever change
to the Leather view or the sparkles.

## 15. Dungeons learned as you kill

The lists in `Logic/Spots.lua` and `Data/Zones.lua` know only Classic's
dungeons, so Retail's counted as open world for "Outside dungeons only"
and World drops (the owner said fix it, 2026-10-27).

- `Logic/Spots.lua`: `Spots.INSTANCE_TYPES` (party, raid),
  `Spots.LearnedInstance`, `Spots:NoteInstance` (keeps the zone in
  `instanceZones[English name] = true`, account wide, never rename it;
  moves `Rankings.outsideVersion`); `Spots.IsInstance` reads it.
- `Logic/Tracker.lua` `Tracker:Record`: each new kill calls
  `Spots:NoteInstance` in a pcall.
- `Logic/WorldDrops.lua` `WorldDrops.Inside`: reads it too.
- Test in `tools/test_rankingsoutside.lua`.

**Sync rule: Keep Retail** for these lines; Blend Forever's changes around
them.

## 16. Bug pass of 2026-10-28

- `Logic/Spots.lua`: `Spots.MapZone(mapID)` and `Spots.mapNames`: a map's
  zone by `Spots.MAP_ZONES`, else the client's own map name (kept per map).
  `MAP_ZONES` holds Classic's map numbers, so on Retail
  `GrindGather:Zones` named no spot's zone, and the Grind tab's Ore and
  Herbs views showed no spots, no grow-back time and pointed the arrow at
  the zone only. `Logic/GrindGather.lua` `Zones` reads `Spots.MapZone`.
  Test in `tools/test_grindgather.lua`.
- `Logic/Arrow.lua`: the `arrow` command's `route` words only `and
  ns.Travel` (it raised a Lua error without Guide Me), and `Arrow:OnEnable`
  gives the command a help line without "route" when Travel is not loaded
  (a new key in every `Locale/*.lua`). Test in `tools/test_retail.lua`.
- `Logic/RoadToMax.lua` `ReadWindow` moves `RoadToMax.version` when a line
  changes, so a road already drawn shows a skill a profession window read.
  Test in `tools/test_roadtomax.lua`.

**Sync rule: Keep Retail** for these lines; Blend Forever's changes around
them. If Forever brings its own map-name fallback to `GrindGather:Zones`,
take Forever's.

## 17. Reagents with quality ranks

Since Dragonflight a gathered reagent comes in quality ranks that share one
name but each have their own item ID and price. Farmer keeps items by name,
so it priced every rank at the first one it saw, and a goal counted only
that rank in the bags (Trent said fix it, 2026-10-28).

- `Logic/Tracker.lua`: `Tracker:NoteLook` reads the loot link every time and
  calls `Tracker:NoteRank`, which keeps each rank's ID with its loot count
  in `tracker.looks[name].ranks[id]` (account wide, never rename it), only
  for an ID `Tracker.RankOf` (`C_TradeSkillUI.GetItemReagentQualityByItemInfo`)
  gives a rank; `Tracker.unranked` asks once per other ID; `Tracker:RanksOf`.
- `Logic/Value.lua`: `Value:UnitPrice(itemID, exact)` prices a ranked ID by
  its ranks together, weighted by loot (`RankGroup`, `RankedPrice`); the old
  body is `Value:OnePrice`. `UI/Trash.lua` passes `exact` for a bag stack.
- `Logic/Goals.lua` `Goals:Have` counts every rank.
- Test `tools/test_reagentranks.lua`.

**Sync rule: Keep Retail** for these lines; Blend Forever's changes around
them. A Forever caller of `Value:UnitPrice` that prices one bag stack
passes `exact`.

## 18. Beacons on nodes told by the tooltip

Retail ships none of Classic's herb and ore lists, so the sparkles and
beacons knew only nodes the player had gathered, and a new player saw none
(a player's report; Trent said build it, 2026-10-31).

- `UI/NodeSparkle.lua`: `NodeSparkle:TooltipGathers(guid)` calls a game
  object a node when a line of its tooltip (`C_TooltipInfo.GetUnit`, after
  the name) names Herbalism or Mining in the client's words
  (`NodeSparkle:SkillWords`: the English names, `Gathering.ClientNames`,
  and the Professions book's names for skill lines 182 and 186).
  `Kind(name, guid)` asks it after `IsNode`; `Refresh` and the check pass
  the guid, and the check prints what the tooltip gave. These nodes sparkle
  gold, since Retail has no skill numbers for them.
- Test `tools/test_retailsparkle.lua`.

Forever took this over in 1.15.0 (veins on other-language clients) and
added a colour from the number on the tooltip's line (`tipSkill`,
`tipNeed`). Retail took Forever's version in the fourth catch-up, with
`NodeSparkle.TIP_COLORS = false`, so a node told by its tooltip stays gold
here (Retail's lines name an expansion's skill, "Khaz Algar Herbalism",
with no number to weigh). `tools/test_germanveins.lua` checks gold, then
Forever's colours with the switch on. `BOOK_LINES` is Forever's.

**Sync rule: Blend.** Take Forever's changes to the tooltip check; keep
`TIP_COLORS` false and its guard in `ColorFor`.

## 19. Node Sound for Retail's races

`UI/NodeSparkle.lua` `NodeSparkle:FallbackRace()` (fourth catch-up): the
Character voice ("Follow me!") knows only Classic's eight races
(`FOLLOW_ME`). A race not in it says its side's line, the orc's for the
Horde and the human's otherwise, where Forever always says the human's.
Tested in `tools/test_nodesound.lua`. The real lines for Retail's races
can be added to `FOLLOW_ME` once their sound IDs are seen in game.

**Sync rule: Keep Retail** for `FallbackRace` and its call; take Forever's
other changes.

## 20. Gather Route on Retail (fifth catch-up)

`Logic/GatherRoute.lua` `GatherRoute:SpotsByMap`: a spot whose node is a
mob's name (`Gathering:IsCreatureName`, herbs or ore off a corpse, section
6b) is left out of the route, as the map pins leave it out.
`UI/MapMarkers.lua` `MapMarkers:SpotItem(spot)`: Forever's call for the
route rows' icon, written for Retail's spots (items by name, so the ID
comes from `Value:ItemID`). Tested in `tools/test_retail.lua`.

**Sync rule: Keep Retail** for both; take Forever's other changes.

## 21. The house look stays; Heat map and World Drops as before (eighth catch-up)

Forever 1.57 to 1.60 made Glass the default Window Style for every save,
with a one-time "A New Look" card and a Glass pick in Settings. Retail keeps
the house look (Gold Frame): `ns.GLASS_ONLY_WITH_UI = true` in
`Core/Init.lua`, the default `windowStyle = "titanforged"` there, and three
guards on it: `Glass.Wanted` and `Glass.CardNeeded` in `UI/GlassLook.lua`
(glass only with Blackthornes UI, never a card) and the Window Style row in
`UI/OneSettings.lua` (no Glass pick). The glass code and `Media/Glass` come
over as they are. Forever's glass suites load with `{ foreverGlass = true }`
(`tools/testenv.lua`) to test the shared file as Forever runs it;
`tools/test_retailglass.lua` tests Retail.

Also kept at Retail's version (look changes the owner has not seen for
Retail): `UI/Heat.lua`, `tools/test_heat.lua`, `tools/make_heat_art.py` and
`Media/Frame/HeatDot.tga` (Forever's Painted Wash heat map; its new
`Heat*.tga` files sit unused), and `UI/Rankings.lua`, `Logic/WorldDrops.lua`
and `tools/test_worlddrops.lua` (Forever's World Drops colour pick,
`rankingsWorldQuality`).

Left out of the TOC: `Data/Data_Footlockers.lua` (Lockboxes' chests). The
Lockpicking Route lines in `Logic/GatherRoute.lua` keep Retail's skill and
foot lines (no Lockpicking), and `UI/GatherRoute.lua` asks
`MapMarkers.IconFor` only where it exists.

**Sync rule: Keep Retail** for all of these until the owner says yes to
Glass, the new heat map or the colour pick on Retail; then take Forever's
files whole.

## 22. Ninth catch-up (Forever 1.64.2)

Came over: Forever's fixes and speed work, the Kills & Loot key in
`Bindings.xml` (no One Key Fishing line), and Gather Route's spots from
another gathering addon (`Logic/SavedSpots.lua`, in the Retail TOC; on
unless switched off, as Forever; its row shows only while that addon
runs). On Retail Farmer ships no node skill list, so a saved spot counts
only for a node you gathered yourself. `Logic/DropPack.lua` is in the
Retail TOC too: guild sharing (`Logic/Share.lua`) reads it.

Kept at Retail's version: `CHANGELOG.md`, `NEWS.md`,
`Core/WhatsNewText.lua`, `Core/Init.lua`'s version and glass lines, and
section 21's heat map and World Drops files (Forever's cleanup of them
stays out with them; `tools/test_hitches.lua` checks Retail's
`WorldDrops` `value`). `tools/test_mapicons.lua` is Retail's (section 7);
Forever's marker icon checks in `tools/test_markers.lua` are left out
(Retail spots keep `items`, not one `item`, and `tools/test_lostcast.lua`
checks `items`). `UI/About.lua` lists Retail's sisters
(`SisterNote:Listed`) with Forever's new `Words`; `tools/test_about.lua`
expects no Blackthornes Addons heading while Farmer is Retail's only one.
`tools/test_onesettings.lua` runs the shared `tools/findsetting.lua` on
a load with `foreverGlass`, since it picks Glass.

Small look fixes Forever already made in shared files came over as they
are (mob faces fit their round ring, run graph loot squares by quality,
the gem marks drawn as one family, the kill count stepping under a
casting nameplate), so the shared files stay the same. Rankings' coin by
level reads Grind to 60, which Retail leaves out, so it shows nothing
here (`Rankings.CoinNear` gives nil without `ns.LevelUp`).

**Sync rule: Blend**, as section 2.
