# Notes for Claude

Read this before working in this repo. It is one of five Blackthornes addons
(Farmer, Tradeskills, Equipment, Pets, Butler), each in its own repo. What one
needs to know about another lives in the repos, in this file and in theirs.
Keep them current: when a change here leans on something new in a sister, or a
standing rule from the owner applies to all of them, add it to each file.

Nothing private goes in this file (no local paths, emails or account names).
It never ships: `.pkgmeta` leaves it out of the zip and
`tools/check_package.py` refuses it.

## This repo is the Retail copy

`Blackthornes/Blackthornes_Farmer_Retail` is Farmer for Retail WoW, copied
from `Blackthornes/Blackthornes_Farmer` (Forever) with its history on
2026-10-15. The owner's rule: Forever comes first, and nothing done here may
ever touch the Forever addon. So:

- Never push to, or open PRs on, the Forever repo from work here. Changes
  come over from Forever on purpose (cherry-pick or copy), never the other
  way.
- The Retail TOC lists none of the Classic or Forever data
  (`env.FOREVER_DATA` in `tools/testenv.lua`); the files stay in the repo
  only so Forever changes merge cleanly. `tools/test_retail.lua` checks it
  and that the addon loads and logs in without them.
- Never put Forever's CurseForge ID (1710618) in the TOC:
  `tools/check_release.py` refuses a tag that does. Retail has its own
  project, **1763183** (made 2026-10-24), in the TOC; uploads need the
  `CF_API_KEY` repository secret, which the owner sets himself.
- Catching up: merge Forever's `main` (read only, from a plain clone) into
  a Retail branch, so the shared history keeps later merges clean. Read
  `docs/retail-differences.md` first: it lists every place Retail differs
  from Forever on purpose and whether a sync keeps Retail's lines or blends
  Forever's change in. Every Retail-only PR adds or updates its entry
  there. Last
  caught up to Forever's `c030826` (2026-12-13, Forever 1.56.1); left
  out that time: Lockboxes (Classic's Lockpicking skill), Grind to 60's
  Skipped window and Polestar's Grind tab and route walks. Before it
  `7135811` (Forever 1.46.0) left out Grind to 60, the Polestar hand-off,
  the trip's learned roads and minimap trail, and Forever's tag-on-merge
  workflow.
- The Retail TOC also leaves out these Forever features
  (`env.RETAIL_LEFT_OUT`, checked by `tools/test_retail.lua`): drop sending
  (`Logic/Contribute.lua`) and Legacy perks (`Logic/Legacy.lua`), both
  Forever only; Guide Me (`Data/Travel*.lua`, `Logic/Travel.lua`,
  `UI/TravelCard.lua`, `UI/TravelMap.lua`), whose routes are the Classic
  world's; and Gather to cap (`Logic/GatherToCap.lua`,
  `UI/GatherToCap.lua`), built on Classic's 1 to 300 skill ladder; and
  the Fishing window (`UI/FishingBar.lua`, Cast and Add Lure), built for
  Classic lures on a main-hand pole, with One Key Fishing
  (`UI/OneKeyFishing.lua`) and
  the Fishing Panel (`UI/FishingPanel.lua`); and Rares and Treasures
  (`Data/Data_Rares.lua`, `Logic/Rares.lua`, `UI/RaresView.lua`,
  `UI/RarePins.lua`) with `Data/Data_KnownDrops.lua`, lists of Forever's
  own mobs, chests and drops. Their
  Settings rows and commands show only where they are loaded. The
  Gather Route came over (Forever 1.39.1 catch-up) without Leveling Mode
  or its train line (`GatherRoute.LevelingAllowed`, false without Gather
  to cap) and without herbs or ore picked off a corpse. `Bindings.xml`
  ships, with the window and Farm HUD keys and no One Key Fishing line. A
  Retail version of any of these is its own job, on the owner's yes.
- Road to max (the owner approved the mockup and its words, 2026-10-24,
  and asked for the whole road "from lvl 1 to endgame"): Retail's Gather
  to cap, `Logic/RoadToMax.lua` and `UI/RoadToMax.lua`, in the Retail TOC
  only (`env.RETAIL_ONLY`, loaded by `env.Load` only with `retail`). The
  Grind tab's Ore, Herbs and Leather views show the twelve expansions in
  order, Classic to Midnight, each with your skill in its own line
  (`C_TradeSkillUI.GetProfessionInfoBySkillLineID` by `EXPANSIONS[].lines`;
  Midnight's ID is learned when a profession window opens, the line newer
  than every known one), lit where you stand (zone name, else the map's
  continent). Classic keeps Forever's ladder; the others are `STEPS` (4)
  steps of the cap in their zones, the one you are on where you gathered
  most. "About N more gathers" is your own rate, gathers against points,
  once `MIN_SAMPLE` (20) are behind it; `Gathering.Record` and
  `GrindGather.NoteSkin` are wrapped, not changed, to count it. Saved
  account wide in `roadToMax` (`[guid] = { lines, pace }`, `newest`; never
  rename it). `UI/Grinding.lua` draws `ns.RoadToMaxUI or ns.GatherToCapUI`.
  Zones are matched by English name, so other languages match fewer.
  The line IDs and continents are not yet seen in game. With every
  profession window shut Retail gives 0 of 0 by line ID (seen in game
  2026-10-24), so skills come from the Professions book
  (`RoadToMax:ReadBook`, `GetProfessionInfo`'s line name). Herbs or ore
  gathered off a mob's corpse (Retail lets you) are not nodes: marked
  `creature = true` in `gathering.nodes` (never rename it), else told by
  the kill tally (`Gathering:FromCreature`), and left out of the Grind
  list, the road and the map pins. Tested in `tools/test_roadtomax.lua`.
- The level cap is the game's (`XP.MaxLevel`), 90 on Retail since
  Midnight (the owner asked 2026-10-24). `XP.CAP` (the fallback when the
  game won't say) is 90 here, not Forever's 60, and the Grind tab's level
  boxes reach it. `XP.Needed` takes a level past Classic's 1 to 60 chart
  as about what the current level needs, so "Level 90 in about X" counts
  every level. Tested in `tools/test_xpbar.lua` and `tools/test_grinding.lua`.
- Map pins with item icons (the owner said build it, 2026-10-24, from a
  mockup): a world map marker (`UI/MapMarkers.lua`) shows the game's icon
  for the item its spot gave most (`MapMarkers.SpotItems`, `SpotIcon`,
  `ItemIcon` through `C_Item.GetItemIconByID`; a spot from before reads its
  node's record, else the plain herb, ore or fish), greyed until your own
  grow-back time (`Logic/Respawn.lua`) says it is back, then in colour
  without its check (`BackAt`, `IsBack`, redrawn by itself at
  `worldNextBack`). The minimap stays the hollow frame. The hover lists
  what the spot gave. Spots keep `items[name] = count` and `also[name]`
  (never rename either). Fishing marks where you stood (`kind = "fish"`,
  named for the school or `Fishing.OPEN_WATER`, from `Fishing:OnLoot`);
  it never teaches a grow-back time and stays grey. A herb or vein within
  `Gathering.NEAR_YARDS` (about 3 meters) of a spot of its kind joins it
  whatever its name (`Gathering.Joins`), teaching nothing about the
  spot's own time; older saves that close draw as one, the newest
  (`Gathering.Joined`; the save is unchanged). Tested in
  `tools/test_mapicons.lua`. Fixed after the owner's screenshots
  (2026-10-24, from a mockup he said build): Retail cuts an icon round
  with a mask texture (`MapMarkers.RoundIcon`, also for the Grind pins);
  through `SetMask` the pin icon showed square and scrambled. World map
  pins of one kind closer than `JOIN_PIXELS` on screen at the zoom shown
  draw as one with a count (`MapMarkers.Group`, `GroupItems`,
  `GroupIcon`, `GroupNode`; drawing only, the save is unchanged), in
  colour once any of its spots is back; its hover says how many spots and
  `Respawn:GroupLines` (how many are back, when the next is). A pin is
  `farmerMarker`, and `Respawn:OnTooltipShown` adds no "Grows back in
  about" line to its card. Not yet seen in game.
- The arrow moves on past empty spots (the owner asked 2026-10-24: a
  node may not be up yet): a node spot you come within
  `Arrow.ARRIVED_NODE` (12 yards) of, gathered or not, is checked for
  `Arrow.CHECKED` (3 minutes) and sorted after the rest, like one just
  picked (`Arrow:NoteArrivals`, `WasChecked`, session only). Passing one
  checks it too; reaching a right-click pick lets the pick go. Grind tab
  and Road to max spots are nodes (`NodeCamp`'s `kind = "node"`). Tested
  in `tools/test_arrow.lua`. Not yet seen in game.
- Beacons on nodes (a player's report, Trent said build it 2026-10-31):
  Retail ships no herb or ore list, so `NodeSparkle:TooltipGathers` calls
  a game object a node when its tooltip names Herbalism or Mining in the
  client's words (`NodeSparkle:SkillWords`, the Professions book too);
  such nodes sparkle gold. Tested in `tools/test_retailsparkle.lua`. Not
  yet seen in game.
  Forever took it over later; Retail keeps them gold with
  `NodeSparkle.TIP_COLORS = false` (Forever colours them by the number on
  the tooltip's line, which Retail's lines don't carry).
- Node Sound's Character voice (from Forever 1.14.0): a race with no
  "Follow me!" line in `FOLLOW_ME` says its side's, the orc's for the
  Horde, else the human's (`NodeSparkle:FallbackRace`). Not yet seen in
  game.
- The rest of this file describes the Forever addon; read it as the
  starting point, not as what Retail has.


## Long notes live in Docs/claude-notes.md

CLAUDE.md is kept short on purpose (a 171 KB one ran every session out of room, here and in every thread of the project, since all the repos' notes load together). Every feature history, call list and sister note was moved word for word, nothing deleted, into `Docs/claude-notes.md`. Grep a heading there and read about 150 lines at a time; never read it whole. Add new feature notes to that file, not here. These describe the Forever addon, so read them as the starting point, not as what Retail has.

Sections there:

- What Tradeskills provides
- What Tradeskills calls here
- Craft or farm (Tradeskills' Your time view)
- Find a material (Tradeskills' Disenchanting tab)
- Farmed (Tradeskills' Profit by method)
- Goblin Gold (Tradeskills' gold bar)
- Kill goal
- What Butler calls here
- Sharing with the player's other account
- Sharing with the guild
- Sending drops to Blackthornes
- Giving data to another player
- Grind: Leather, Ore and Herbs
- Camp worth on the Grind tab
- Grind: Fish
- The Fishing window
- One key fishing
- The fishing panel
- The gold plaque
- Legacy perks (read only)
- Gather to cap
- The session timer
- The panel kept between sessions
- Search finds your own loot
- Quest items in the loot lists
- Classic drops in the search
- Random suffixes count as their item
- Same name, another zone
- Drops only
- The one window
- The shared minimap button
- The settings pages (from Tradeskills)
- The house frame (Titanforged)
- The fold gem
- The Blizzard window style
- The goal arrow, copied to Equipment and Pets
- Our own map marker
- The way there (arrows across zones and the sea)
- Reading the probe
- Discord
- The rank-up pop-up
- Rankings outside dungeons only
- Rankings without Uncommon and better
- Rankings at vendor prices
- Your top 15 after an auction scan
- The trash can when bags are full
- Bags full notice
- The loot feed
- Clams and sacks worth what's inside
- The Open button
- The see-through panel
- Kill heat map (a test feature)
- Kills on the mob tooltip
- Off, Shift or Always on tooltip lines
- Rates are the player's to find
- World drops
- Sparkles on the node you face
- The map gem
- Gathered spots on the maps
- Quest count over quest mobs
- Kill count beside mobs' nameplates
- Damage numbers (taken out)
- The XP bar
- The Stats tab
- Loot inside dungeons
- Area loot counts every corpse (Retail)
- Levels that follow you (Retail)
- Loot icons
- Party loot
- What's New
- The About page and the note
- The sister note
- German and other language clients
- Simplified Chinese, French, Spanish and Russian
- Zone names from the client
- One look across the addons (the house kit)
- One key per character
- Mute All Sounds
- Fold in fresh data at each release
- Window spots
- Standing rules in full
- Where to Farm on the map's edge
- Shelves, dock places and the All Addons page
- Ten Settings pages and the Windows table
- Saved Farms
- The Zone Board
- The swap gem (One Window toggle, 2026-11-19)
- The tooltip block (shared item tooltip lines)
- Panel Style (Borderless)
- Grind to 60 (taken out)
- The Farm HUD
- Restore Defaults (Farmer Settings: Set Default)
- Smoother kills and the hand-drawn scroll bar
- Slim Bar for Kills & Loot (2026-11-26)
- The run graph and a Run Recap that stays (2026-11-26)
- Move Windows (2026-11-26)
- The Home tab (taken out)
- Names as you type (2026-11-26)
- The Rankings board over a few frames (2026-11-26)
- Rares and Treasures (2026-11-27)
- Data from another language's client (2026-11-28)
- Vendor pop-ups on top (2026-11-28)
- Click to target on the Zone Board (2026-11-29)
- Mob faces on the Zone Board (2026-11-29)
- Kill rings on the Zone Board (2026-11-29)
- Zone Board click alert (2026-11-29)
- Every arrow can be put away
- Steady routes (2026-12-01)
- The tram and teleports on a trip (2026-12-01)
- Walking around danger (2026-12-01)
- The corpse run and the minimap trail (2026-12-01)
- Boat and zeppelin waits (2026-12-01)
- Work kept out of one frame (2026-12-01)
- Looting kept light (2026-12-05)
- Grind to 60 on the Zone Board (taken out 2026-12-01)
- Compact Zone Board with Show More (2026-12-01)
- The window stays on screen (2026-12-01)
- Mobs pulled over a zone line (2026-12-01)
- Learned paths (2026-12-01)
- Tags from a merged release PR (2026-12-02)
- Run Recap: Card, Chat Line or Off (2026-12-03)
- My data only on Rankings (2026-12-03)
- Kill Time (2026-12-03)
- Bronze Plate buttons (2026-12-04)
- One Settings window (2026-12-04)
- Screens with less clutter (2026-12-04)
- The Polestar tab (2026-12-05)
- Level Up tab (2026-12-05)
- Lock Panels (2026-12-08)
- Gather Route by the walk (2026-12-08)
- Fishing options (2026-12-09)
- The glass look with Blackthornes UI (2026-12-10)
- Lockboxes on the Grind tab (2026-12-10)
- Round See-Through buttons on the panels (2026-12-10)

## Checking a change

Before every PR, follow `.claude/skills/verify/SKILL.md`: a bug fix starts
with a test that fails the way the game failed; act the steps out in the
fake game; run `python tools/check_house_rules.py` (player words, labels, dots,
dark glass, colors, Settings switches, muted sounds and German lines, on
lines this change adds) and `python tools/checklist_for_change.py`
(the items in `Docs/change-checklist.md` this change touches). Every PR
body ends with `Checked:` and `Not checked:` lines. After three failed
rounds, stop and ask the owner. A miss a diff could have shown gets a
checklist item in the fix's PR. Details under "Checking a change" in
`Docs/claude-notes.md`.

## One key per character

The owner asked (2026-10-11) that a character can never be mistaken for
another again. Old records had sent errands to the character playing:
Butler filled a mail to itself and told a player to mail Medium Leather to,
and log out for, the character they were on (an old "Name-Realm" record of
Tradeskills' beside the GUID one), and a reload wiped alts' saved gear in
Equipment. The rule, in every addon:

- **A character is its GUID** (`UnitGUID("player")`) in saved data and in
  every call between the addons. Never a first name, "Name-Realm" or a
  short name: Forever lets characters share a first name. Names are for
  showing and for a mail's To line only, always first and last.
- **A GUID the client won't read (a dungeon) means "not sure who's
  playing":** write nothing under another key, and offer nothing for an
  alt. Tradeskills remembers each character's GUID in its own file
  (`BlackthornesTSCharDB.guid`) for that case.
- **Old records stay readable and count as the same character; nothing is
  deleted.** Tradeskills folds an old "Name-Realm" record into the GUID one
  at login, once (`Config:AdoptLegacyCharacter`): it is kept whole in
  `formerCharacters[old key]` with `retiredInto` (never rename either), what
  the GUID record lacks is filled from it when it carries that GUID, and
  the queue's references to the old key follow. Farmer reads a goal tagged
  "Name-Realm" as the character's and tags it with the GUID once the
  character gathers toward it or changes it.
- **One test per addon answers "the same character?" and "the one
  playing?"; never compare keys or names by hand.** Tradeskills:
  `Characters:Same`, `:IsPlaying` and `:Canonical` (`Core/Characters.lua`),
  and `playing` on each `Butler:Holdings()` entry. Butler:
  `Errands:IsMe(name)` (full name, first name alone, any old record's name,
  any case, with or without a realm). Farmer: `Goals:IsOwner`. Equipment:
  `Alts.PlayerGUID()`.
- **Every errand that targets a character asks that test right before it
  acts and refuses the character playing:** a mail, a gold top-up, a Log
  out, an alt's upgrade, a learned habit, the disenchanter.
- Tested in Tradeskills' `tools/test_onecharacter.lua`, Butler's
  `tools/test_notme.lua`, Farmer's `tools/test_goals.lua` and Equipment's
  `tools/test_alts.lua`. This rule is in every addon's notes; keep them the
  same.

## Mute All Sounds

`check_house_rules.py` flags a new sound that skips `ns.Muted()`. Saved as `muteSounds` and `muteSoundsAt`
(never rename them). Details under "Mute All Sounds" in
`Docs/claude-notes.md`.

## Writing for players

Every word a player reads is plain, warm and human, at a sixth grade
reading level: short sentences, everyday words, what the player sees or
does. No hype, no filler, no em-dashes, no questions to the reader. deDE
changes with the English, in the "du" voice. Farmer's play cheers keep
their "!", and `About.NOTE` is the owner's own wording. Full wording under
"Standing rules in full" in `Docs/claude-notes.md`.
A hover says only what the player needs: no second sentence that
restates the first or says why (the owner, 2026-12-03).
Cut taglines, helper text and secondary labels. If a screen needs them
to make sense, fix the layout. Keep a one-sentence hover where a control
can't explain itself. This covers new and changed screens only; do not
sweep old ones (the owner, 2026-12-04).

Plain prose everywhere (the owner, 2026-11-21): notes, commits, PRs and
replies too. Say plainly what you mean, no stock figures of speech. Short
words. Cut every word you can, keeping the context the reader needs.
Active voice. Everyday words or the reader's own term, not jargon or words
made up during the work. Defaults, not hard limits. Check all prose against
them before handing it over. Full wording under "Standing rules in full".

## The owner's standing rules (all the addons)

Short forms. The full wording of each, with dates and reasons, is under
"Standing rules in full" in `Docs/claude-notes.md`; read a rule there
before work that leans on it.

- **Every list is dark glass:** rows take `glass` and `glassAlt` in turn
  with a 1 px `border` line under each, `glassHover` and a gold edge under
  the mouse, `glassActive` and a gold left edge when picked. Never
  `row`/`rowAlt`. Gradients fade through `Theme.LightGradient` or are
  hidden, never SetAlpha alone.
- **Bronze Plate buttons** (the owner, 2026-12-04): every button is a dark
  metal face in a 1 px edge with gold words; the main one is bronze. Drawn
  by `Widgets.CreateButton` from Theme keys. See "Bronze Plate buttons
  (2026-12-04)" in Docs/claude-notes.md.
- **Every arrow can be put away** (the owner, 2026-11-29): the red close
  gem cancels what the arrow tracked and takes its map marker off, and
  taking its waypoint off TomTom (or off TomTom's arrow) does the same,
  with or without TomTom. A newer Blackthornes arrow taking over puts an
  arrow that has shown away for good. Never bring back an arrow the player
  put away. By default an arrow that arrives shows "You're there" about
  3 seconds, then puts itself away with its map marker (the owner,
  2026-12-05); a walk list moves on to its next stop instead.
- **No red gems on a rim's ends** (the owner, 2026-11-22): never put red
  circles on the left and right of a window, plaque or pop-up, in any
  addon. The red close gem (the X) and the corner gems stay.
- **No title plate across a window's top** (the owner, 2026-12-02): the
  house frame names a window in plain gold words inside its top left
  corner, never on a pointed plate over the top edge.
- **"Always check that it's clear to post."** Nothing is published or
  uploaded without the owner's go-ahead. He tags releases himself.
- **Changelogs come from git history,** never from asking the owner.
- **A checkout shows the real version number:** `ns.RELEASED_VERSION` in
  `Core/Init.lua` matches the newest `## X.Y.Z` in CHANGELOG.md; the
  release PR changes both.
- **Every reply that ships code says the PR is ready and whether the game
  needs `/reload` or a full restart** (a full restart when a file is added,
  removed or renamed, or the TOC changes). Merging, pulling and tagging go
  through the project's own steps, never by hand on github.com or in
  GitHub Desktop.
- **Grey (poor quality) items are priced at vendor only;** everything else is
  max(auction, vendor).
- **CurseForge descriptions are features only.**
- **Smooth play comes first, but never at the cost of looks:** nothing on
  a timer or OnUpdate rebuilds a whole list, map or set of markers when one
  thing moved; coalesce event bursts; skip work for hidden windows; spread
  work over hundreds of items across frames.
- **Made for Forever** (the owner, 2026-12-02): no badge, tag, note,
  filter or sort sets Forever's content apart as "Forever" or "Forever's
  own". `tools/test_noforeverlabel.lua` guards player text.
- **The client is WoW: Forever, a retail engine** (`## Interface: 16001`),
  not 1.12. Read client values inside a pcall; instances hand out secret
  values that raise when touched.

## Fold in fresh data at each release

Every release of this addon starts with a fold-in of fresh data from the
live game (the owner, 2026-11-07), even when nothing else about the data
changed: the release thread stages the owner's account save and the game's
English caches, read only, from his live Forever folder (the path is in the
project's release steps), runs the tools below, runs the tests and commits
the data in the release PR as "Refresh shipped data". Never announced (no
CHANGELOG, NEWS, What's New or post), never the save or caches committed,
nothing else copied out of them. A release whose only change is new data
does not ship on its own. If his PC can't be reached, the thread asks him
once (Try again or Skip it); it never skips without saying. If the game
patched since the client tables were last pulled, those are refreshed
first.

Farmer goes first, before Equipment or Pets ship, since their boss drops
and beasts read `Data/Data_Harvested.lua`:

- `tools/harvest_import.py --shared --keep-published --sv <Blackthornes_Farmer.lua>`
  (`Data/Data_Harvested.lua`, with the drops players sent in). Read only the
  Forever release save, never the beta backup (the owner, 2026-11-07: the beta
  drops were merged in once and that is not repeated). The shipped file still
  holds them, so it is bigger than the save; `--keep-published` lets each mob
  at each spot keep the larger of the two, so a release never loses drops.
  The "-- N of M corpses" notes under each row live beside the data in
  `tools/Data_Harvested_corpses.txt` (written by the import, never shipped,
  2026-11-14), so the game reads a smaller file; `--keep-published` reads
  them from there, or inline from an older file. Commit both together.
  `tools/harvest_notes.py` moves inline notes out of an older file.
- `tools/forever_npc_names.py <save> <creaturecache.wdb>`
  (`Data/ForeverNpcNames.lua`).

## Rules every job follows

These hold for every job in every addon, so a brief need not repeat them
(the owner, 2026-12-06). Keep this section the same in all five files.

- **These repos are public.** Code, notes, commits and PR titles, bodies
  and comments never name the owner, a player or a data site. Write "the
  owner". A PR has no "Requested by" line. The only other addons named are
  TomTom, TradeSkillMaster and Auctionator.
- **A bug fix ships with a test that fails without the fix,** and the test
  stays as a guard (the owner, 2026-11-27).
- **Fix and build PRs merge once the work is done and every check passes**
  (the owner, 2026-12-01). A PR titled "Changelog for X.Y.Z" is a release:
  never open or merge one before the owner's word.
- **A new screen starts as a mockup,** drawn over a real game screenshot at
  real size, and is built on the owner's yes. New player words need his
  yes too.
- **UI work starts with the `blackthornes-house-look` skill.**
- **All six languages change together:** English, Deutsch, Français,
  Español, Русский and 简体中文.
- **Big features start switched off.** Never change a player's settings,
  overwrite saved data, rename a saved variable or delete an item.
- **Commit and push each step,** so a new session can pick up from the
  branch.

## Big files (read these in pieces)

Reading a huge file whole fills the context and the thread dies. Sizes are
from 2026-11-03 and only grow. Find more with `find . -name '*.lua' | xargs wc -lc | sort -n`.

- Never read a file below whole. Use `grep -n` to find the spot, then read
  about 150 lines at a time (Read with `offset` and `limit`).
- Never read data tables or locale files whole. Grep them for one key.
- CLAUDE.md is big too. Grep it for a heading, then read that part only.
- Generated files (`Data/`) are written by their `tools/` script. Never edit
  them by hand, and never open them to see what they hold.

Data tables (generated, grep only):
- `Data/Data_Harvested.lua` 8214 lines, 475 KB: shipped drop records.
- `Data/Data_ClassicDrops.lua` 4611 lines, 470 KB: Classic drops for the search.
- `Data/NpcNames.lua` 3365 lines, 115 KB and `Data/ForeverNpcNames.lua` 1215 lines, 39 KB: mob names by ID.

Locale (grep one key, never read): `Locale/ruRU.lua` 1785 lines, 150 KB; `frFR`, `esES`, `deDE`, `zhCN` are each about 1780 lines, 115 to 120 KB.

Code over 1500 lines:
- `UI/Tracker.lua` 3557 lines, 137 KB: the Kills & Loot panel.
- `UI/Widgets.lua` 2496 lines, 94 KB: shared widgets.
- `Logic/Harvest.lua` 2345 lines, 92 KB: drop records.
- `UI/Main.lua` 2119 lines, 79 KB: main window and its tabs.
- `UI/Goals.lua` 2100 lines, 79 KB: goals panel.
- `UI/Settings.lua` about 1320 lines: saved keys, Set Default, window sizes, slash commands and Farmer's pages in the one Settings window.
- `Logic/Tracker.lua` 1824 lines, 72 KB: kill tally.
- `UI/TrackerFX.lua` 1830 lines, 68 KB: panel effects.
- `UI/Grinding.lua` 1743 lines, 71 KB: Grind tab.

Over 800 lines or 30 KB, same rule: `UI/Rankings.lua`, `UI/Stats.lua`, `UI/XPBar.lua`, `UI/NodeSparkle.lua`, `UI/WhatsNew.lua`, `UI/MapMarkers.lua`, `UI/SharedWindow.lua`, `UI/LootTable.lua`, `UI/Heat.lua`, `UI/FishingBar.lua`, `Logic/Share.lua`, `Logic/Arrow.lua`, `Logic/Search.lua`, `Logic/Gathering.lua`, `Logic/Stats.lua`, `Logic/Travel.lua`, `Logic/Value.lua`, `Logic/Fishing.lua`, `CHANGELOG.md` (1169 lines).

The same file lives in several addons: `Logic/Polestar.lua` (FILE_VERSION 1, the Blackthornes tab in Polestar; see "The Polestar tab (2026-12-05)" in Docs/claude-notes.md), `UI/SharedWindow.lua`, `UI/OneSettings.lua` (FILE_VERSION 4, see "One Settings window (2026-12-04)"), `UI/WhatsNew.lua`, `Logic/Travel.lua`, `UI/TooltipBlock.lua` (not Pets), `UI/GlassLook.lua` (FILE_VERSION 6, see "The glass look with Blackthornes UI (2026-12-10)"). A fix to one belongs in all.

## Window spots

A player asked, the owner said build it (2026-11-12), in all five
addons: windows remember where they were dragged. `UI/SharedWindow.lua`
(FILE_VERSION 7; `UI/WhatsNew.lua` FILE_VERSION 7 too) keeps the one
window's spot beside each game window it docks to, once the player drags
it there (`SharedWindow.Dropped`, account wide in every save as
`oneWindowDockSpots[place]`), and small windows signed up with
`SharedWindow.KeepSpot(frame, key)` keep their top left in
`windowSpots[key] = { x, y }`, kept on screen when placed again. Never
rename either. Tradeskills' sell list drawer can be dragged too
(`PostPanel:MakeDraggable`, `SaveSpot`, `ns.db.postPanelSpot`). "Window
Spots:" Set Default on the General page (Tradeskills: its look page) and
`windows reset` on each addon's command run `SharedWindow.ResetAllSpots`,
which clears both keys and calls each addon's own reset
(`SharedWindow.AddSpotReset(name, fn)`); sizes, settings and data stay.
Chat says "Every window is back in its first spot." Tested in
`tools/test_sharedwindow.lua` and each addon's settings test
(Tradeskills: `tools/test_resetwindows.lua`).
