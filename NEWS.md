# News

What each release says in the Discord server's #general channel: a few
short bullets per version, in plain words for players, saying what they'll
notice, then one line thanking, by their Discord name, everyone whose
feedback or report led to the changes (each name once; no line when nobody
asked). Each release PR writes the new version's section here next to its
CHANGELOG.md section, and after the upload `tools/post_general.py` posts it
under a line with the addon's name and version that points players to
#announcements for the full list. No link or addon card goes with it. This
is the only report that names players. A version with no section here posts
nothing in #general.
This file does not ship in the addon, but its newest sections do, without
the thanks line: `python tools/make_whatsnew.py` writes them into
Core/WhatsNewText.lua for the in-game What's New window. Run it after
writing a section; the release check refuses a tag while it is behind.

The window shows new features only. Write a section's features first, then
a "Fixes and changes:" line with the fixes and other changes under it: those
go to Discord but stay out of the window, and a section of only fixes puts
nothing in it. Say what each feature does in a few plain words, the way you'd
tell a friend: no hype, no questions to the reader, no exclamation marks
outside the thanks line, no dashes as punctuation, no "now you can". The
tool prints a note for a shipped line that reads like an advert.

## 0.54.0

Fixes and changes:
- Various bug fixes.

## 0.53.0

Fixes and changes:
- Various bug fixes.

## 0.52.0

- Kills & Loot and the Zone Board have a round See-Through button to turn it off and on.
- The Zone Board has no border now. Its buttons show when your mouse is over it.
- A new lock gem keeps Kills & Loot or the Zone Board in place.
- The Gather Route window has no border now. Its buttons show when your mouse is over it. Its lock gem keeps it in place.
- The Rankings tab has a search box. Type a mob, zone, drop or level to find it.
- Right-click a mob on Rankings and pick Take Me There to get an arrow to it.
- A goal leads with the place that drops the item most.
- On a Deutsch client, a mob with a male and a female name counts as one mob.

Fixes and changes:
- Various bug fixes.

## 0.51.0

- Settings open in one window. All Addons and Farmer are in the left column, with Farmer's pages next to them.
- Buttons are dark metal plates with gold words. The main button is bronze.
- Windows no longer have the pointed name plate on top. The name sits in the top left corner.
- While a see-through panel has no mouse on it, its words get a thin black outline and grey words turn light parchment.
- Mob tooltips show how long you take to kill that mob, once you have five fights on it. Rankings has a Kill Time column. Pick Off, Shift or Always in Kill Time: on the Tooltips page of Settings.
- Rankings has a My Data Only box that counts only kills you made yourself. It starts off.
- Run Recap can show as a card, as one chat line, or not at all. Pick it in Run Recap: on the Kills & Loot page of Settings.
- The Kills & Loot panel can keep its bottom edge where you put it and grow up as it fills. Switch on Grow Upward: on the Panels page. It starts off.
- The Zone Board starts short. Show More opens the whole board and Show Less folds it back.
- The goal arrow shows "You're there" for about 3 seconds after you arrive, then puts itself away. On a gathering walk it moves on to the next spot.
- Type /farm charts reset to clear the Stats tab. Kill tallies and drop records stay.

Fixes and changes:
- Various bug fixes.

## 0.50.0

- Gather Route plans a short loop through the herb and ore spots you have mapped in your zone. The arrow leads you from stop to stop. To turn it on: 1. Open Farmer. 2. Click Settings. 3. Open the Map & goals page and find Gather Route. 4. Switch on Gather Route:. It starts off. With it on, the Grind tab's Herbs and Ore pages get a Route Mode: tick that swaps the list for your route.
- Route Window puts a small window on screen while a route runs, with your next stops, Skip Stop and Stop. Switch on Route Window: under Gather Route. It starts off.
- Farm HUD is a see-through ring that shows your saved herb and ore spots near you, with a line to the next stop on your route. To turn it on: 1. Open Farmer. 2. Click Settings. 3. Open the Map page. 4. Switch on Farm HUD:. You can also type /farm hud. It starts off.
- Click a mob on the Zone Board to target it and put a skull on it. It plays a short sound and writes "Next target:" and the mob's name in chat. To change it: 1. Open Farmer. 2. Click Settings. 3. Open the Map page and find Zone Board. 4. Use Click to Target:, Mark With a Skull:, Alert Sound: and Alert in Chat:.
- Each Zone Board row shows a ring of kills and a small moving face of the mob. To turn the faces off: 1. Open Farmer. 2. Click Settings. 3. Open the Map page. 4. Switch off Mob Faces:.
- Right-click a mob on the Zone Board to hide it in that zone. Show Again at the bottom of the board brings it back.
- A new Farms tab saves a farm so you can run it again with one click. To turn it off: 1. Open Farmer. 2. Click Settings. 3. Open the Goals page. 4. Switch off Saved Farms:.
- Where to Farm can sit on the right edge of the world map while the map is open. Switch on Dock to the Map: on the Goals page of Settings. It starts off.
- Slim Bar folds Kills & Loot to one line with gold an hour, this run, kills and the clock. Pick it with Kills and Loot Size: on the Windows page.
- Kills & Loot shows a small graph of your run next to your usual pace. Run Recap shows what you made, your best drops and your kills. Both have a switch on the Kills page.
- Move Windows lets you drag every Farmer window into place on one screen. Open it from the Windows page or type /farm move.
- Names show under the search box as you type, tagged Item, Mob or Zone. Names As You Type: on the Panels page turns it off.
- The gold gem on a window's title bar folds it into a round button with the Farmer badge. Click the button to open the window again.
- Colors has two new picks, Warm and Blue, on the All Addons page. Fonts and Fold Gem have their own rows there too.
- Panel Style: on the Windows page can show Kills & Loot and Goals like the game's quest list. It starts on Boxed.
- Marker Size: on the Map page makes the marks on the world map and the minimap smaller or bigger.
- Near My Level lists only mobs from 3 levels below you to 2 above. It's a box on the Windows page and on the Rankings board. It starts off.
- Exclude Rarity on the Rankings tab picks which rarities to leave out of worth per kill.
- A mob's card in Kills & Loot shows what you picked from it.
- Settings have new pages, and every check box is now a switch. Click anywhere on a row to flip it. Restore Defaults on the All Addons page puts this addon's settings back to how they started.
- Key Bindings has an "Open or close the window" line for Farmer.
- Pasting another player's data no longer freezes the game, and data from a game in another language joins your own zones, herbs, ore and mobs.
- Shift-click an item row to link it in chat. Ctrl-click tries gear on.
- Group roll loot shows in the loot feed and counts toward a kill goal only when you get the item.

Fixes and changes:
- Various bug fixes.

## 0.49.0

- Loot Beacons put a beam over the body in front of you while it still has loot. You can pick the color and size. Turn it on in Settings, on the Loot page.
- Pick a sound for when you find a node. Your character can call out, a peon can say he is ready to work, or you can get a little ping. It starts off.
- A new little gold gem on the world map hides all of Farmer's marks with one click, and another click brings them back. Right-click it to choose which marks to hide. Camp swords now only show while the Grind tab is open.
- Pick where the quest count sits next to a mob's name: above, below, left or right. It is bigger and brighter too, and it still starts on the right.
- In a group, the quest count can show only your own quests. It's a box on the Map & goals page.
- A new box in Settings, on the Map & goals page, called My Professions Only under Sparkles. Ticked, only the herbs, ore and fish your character can gather light up. It starts off.
- You can pick which TSM price to use, on the Loot page. Gear that binds when worn can have its own TSM price. It starts on the recent price.
- There's a session timer for your Kills & Loot panel, with Start, Pause and Stop. You turn it on in the Kills page of Settings.
- Rankings can price every drop at what a vendor pays. It's a box on the Rankings tab.
- Windows remember where you drag them. A button on the General page puts every window back where it started.
- There's a new box that mutes every sound from the Blackthornes add-ons at once. It starts off.
- Hover a row in the loot feed to see the item's tooltip.

Fixes and changes:

- Various bug fixes.

## 0.48.0

- The Grind tab shows what each camp earns you an hour. A new Best Worth sort puts the best camps on top.
- Map markers show only the herbs, ore and fish spots your character can gather. You can turn this off under Markers in Settings.
- Item icons have quality rings and counts in the corner.
- You can drag the Top 15 window where you want it. Set Default in Settings, on the Kills page, puts it back.
- Drop rates on a mob's loot table count your guild's kills too, once you've killed that mob 20 times yourself. Guild sharing has to be on.
- You can turn off the beam over your fishing bobber if it hides the bob. It is in Settings, on the Map & goals page, under Sparkles.

Fixes and changes:

- Various bug fixes.

## 0.47.3

Fixes and changes:

- Various bug fixes.

## 0.47.2

- This is an early build, so you may run into bugs. Please report them on our Discord, in the bug channel, with the Retail and Farmer tags.

Fixes and changes:

- Various bug fixes.

## 0.47.1

- This is an early build, so you may run into bugs. Please report them on our Discord, in the bug channel, with the Retail and Farmer tags.

Fixes and changes:

- Various bug fixes.

## 0.47.0

- This is an early build, so you may run into bugs. Please report them on our Discord, in the bug channel, with the Retail and Farmer tags.
- The Ore, Herbs and Leather views on the Grind tab show your whole road from level 1 to the max, one expansion at a time, from Classic to Midnight. Your skill shows in each one, and Farmer tells you about how many more gathers you need.
- Map pins show the icon of the item that spot gave you most. A pin stays grey until the spot has grown back.
- Fishing spots are marked on your map too.
- Nodes that are close together join into one pin. On the world map, pins that sit on top of each other join into one pin with a count.
- The gold arrow moves on to the next spot when you reach a node that isn't up yet.

Fixes and changes:

- Various bug fixes.

## 0.46.0

- This is an early build, so you may run into bugs. Please report them on our Discord, in the bug channel, with the Retail and Farmer tags.
- Farmer counts every kill and drop you loot, so a mob's worth comes from your own play. Looting a whole pack at once counts every corpse.
- Rankings lists mobs by what a kill is worth. If you use TradeSkillMaster or Auctionator, drops are priced from their auction prices.
- Search any item, zone or mob to see where you found it. Set a goal and a gold arrow leads you there.
- The Stats tab turns your farming into charts: gold an hour, where your gold came from and your best mobs.
- The Open button opens clams, sacks and lockboxes, and Farmer counts what comes out.
- Herbs, ore and fishing spots are marked on your map and minimap.

## 0.45.0

- You can set a kill goal, for any mob or one mob. It shows first in your Goals panel, and a summary opens when you finish. Start one with Set another in the Goals panel.
- The Ore, Herbs and Leather views on the Grind tab show your way from your skill to 300.
- With Tradeskills, Goblin Gold's hover card shows this week's kills and what their loot was worth.

Fixes and changes:

- Several bug fixes for the Grind tab, Open After Loot, guild sharing and the Settings page.

## 0.44.0

- Loot Feed shows what you loot in a small list, with the coin and what it's all worth. It's off until you tick it on the Loot page of Settings.
- The trash can in your bags now puts a red glow round the item it picked. It's on the Loot page, under Trash Can When Full.

Fixes and changes:

- Several bug fixes for the XP bar and for looting with fast-loot addons.

## 0.43.0

- Each tooltip line Farmer adds can be Off, Shift or Always. You pick under Tooltips on the Map & goals page of Settings.
- Kill count on nameplates has a Counter Position choice. It can sit above, below, left or right of the name.

Fixes and changes:

- Coin and items from Pick Pocket count toward your session loot and gold.
- The words around the XP bar don't run into each other now.

## 0.42.0

- Farmer speaks Simplified Chinese, French, Spanish and Russian now if your game is in one of those.

## 0.41.0

- A heat map shows where you have killed on the world map and the minimap. It's off until you turn it on under Kill Heat on the Map & goals page of Settings. Then press Map beside a mob or item in the search, or on a mob's loot card.
- Rankings can leave Uncommon, Rare and Epic drops out of worth per kill. The tick box is on the Rankings tab.
- Quest items are marked Quest in the loot lists.

Fixes and changes:

- Item names use their rarity color in goals, loot tables, rankings and tooltips.
- Various fixes to Where to farm and the search.

## 0.40.2

Fixes and changes:

- Various fixes to Farmer.

## 0.40.0

- The World Drops view on Rankings shows how often Uncommon, Rare, Epic and Legendary gear drops at each mob level. You can sort it, and it points out the best level and yours.

Fixes and changes:

- The main window keeps the same size on every tab.

## 0.39.0

- The settings for making each panel transparent now sit together in one place on the UI page.

Fixes and changes:

- The XP bar fades all the way when it's transparent.
- Various fixes to Farmer.

## 0.38.0

- The goals panel, Where to farm, your top 15, the run recap and the XP bar can be transparent. Each is off until you turn it on, and you pick how clear.

## 0.37.0

- The Kills & Loot panel can be see-through. It's off until you turn it on, and you pick how clear.
- Tradeskills can tell which items you looted, gathered or fished yourself.
- When your bags are full, the trash can points at two short stacks you can join first, so nothing gets thrown away.

Fixes and changes:

- Various fixes to Farmer.

## 0.36.0

- A mob with the same name in another zone gets its own line.
- Tradeskills can show which of your kills drop items that break into an enchanting material.

Fixes and changes:

- Rankings show the levels you met a mob at when the data has none.
- The minimap button is always on.
- Various fixes to Farmer.

## 0.35.0

- Thanks Manthieus, seancool_com and their communities for the ideas and feedback! Catch their streams at twitch.tv/Manthieus and twitch.tv/seancool_com.
- An Open button on the kills panel opens your clams, sacks and lockboxes. Turn on Open after loot in Settings to open them as you go.
- Clams and sacks count for what's inside them, and a small note shows each one you open.
- A notice shows when your bags are full.
- Search finds items you looted, gathered or fished yourself, and plurals like "crates" work.
- Mobs show your kill count beside their nameplate.
- Material tooltips say when crafting pays more than selling.
- Tooltips and Settings descriptions are shorter and easier to read.

Fixes and changes:

- The XP bar is off until you turn it on in Settings.
- Various fixes to Farmer.

Thanks Manthieus, seancool_com and their communities for the ideas and feedback! Catch their streams at twitch.tv/Manthieus and twitch.tv/seancool_com.

## 0.34.0

- After an auction house scan, your top 15 farms pop up and show how they moved. A new best farm gets its own sound.
- Mobs in Forever's new dungeons get their names, and you can name any that are still numbers.
- The Rankings tab has a box that hides mobs found only in dungeons.

Fixes and changes:

- Several bug fixes for the Grind window.

## 0.33.0

- The Grind tab now shows Leather, Ore and Herbs too, with what each is worth and which nodes you can gather.
- A mob's tooltip lists the three drops that add the most to a kill.

Fixes and changes:

- Several bug fixes for the Grind arrow, trash can, Stats tab, XP bar and sharing.

## 0.32.2

Fixes and changes:

- NPCs show their full name over their head again while sparkles are on.

## 0.32.1

Fixes and changes:

- The beam of light now shows on quest pickups that are named differently from the quest goal.
- The level-up cheer floats over the screen with no box behind it.
- Sparkles no longer put names and health bars over vendors and objects.

## 0.32.0

- This is the largest AddOn update so far across the whole suite of Blackthornes addons.
- A new XP bar shows how long until your next level, which quests would finish it, and cheers when you level up.
- A new Stats tab draws your farming as charts: gold an hour, where the gold came from, your best mobs and your luck.
- The herb, vein, chest or fishing spot you face gets sparkles or a beam of light, and mobs a quest needs show how many are left.
- A mob's tooltip shows how many you've killed, and the kills panel shows how often green, blue and purple gear drops from it.
- When your bags are full, a little trash can sits on the item worth the least.

Fixes and changes:

- Middle-click the minimap button to show or hide your goals.
- The goal arrow now lies flat like a compass.
- Sharing kills and drop rates with guildmates is there, and off until you turn it on.
- Pearls and clams show where they really drop, and what you find inside them is counted.
- A corpse you open twice is counted once.

## 0.31.0

- When a kill moves a mob into or up your top 15, the list pops up beside the Kills & Loot panel and shows it climbing.

Fixes and changes:

- The Kills & Loot panel starts empty each time you log in, like it used to. All your data is kept, and Settings can keep the panel between sessions.
- No more ADDON BLOCKED error on your 20th catch.

Thanks Mimaco for the report!

## 0.30.1

Fixes and changes:

- The Kills & Loot panel scrolls smoothly.
- Gold per hour keeps counting after a reload.
- Grey items are always priced at what a vendor pays.
- Fixes for sharing, importing, map clicks and Deutsch clients.

## 0.30.0

- Zones show their German names on a Deutsch client, and Forever's new zones are known.
- Blue drops and finished goals play a voice line.
- Export your loot, kills, gathering and fishing to a spreadsheet.

Fixes and changes:

- The Kills & Loot and Goals panels use the dark list look.

Thanks manthieus for the spreadsheet idea!

## 0.29.0

- Without Tradeskills, Farmer prices your loot from TradeSkillMaster or Auctionator.

## 0.28.0

- Farmer speaks Deutsch now if your game is in German.

## 0.27.1

- Right-click to hide something and the menu now pops up right where your mouse is.
- With skinning hidden, skins no longer count in your loot or gold per hour.

## 0.27.0

- Skinning is now hidden by default, so you see just the drops. You can turn it back on in Settings.
- Right-click anything in a list to hide it.
- Your kills and loot panel stays put after a reload. There's a Clear button when you want a fresh start.
- Share your counts with your other account, or swap them with a friend.
- Every window has a size grip now.
- Works on German game clients too.

## 0.26.0

- You can now click any column title in the loot table and on Rankings to sort it. Click again to flip it.
- Farmer remembers how you like each list sorted.

## 0.25.1

- Fixed characters with the same first name sharing goals.

## 0.25.0

- Farmer won't send you to ore or herbs your skill can't gather yet.
- Set a new goal and the arrow pops up to lead you there.

## 0.24.1

- Pick Pocket doesn't count as a kill anymore, so your drop rates stay right.
- The arrow points right at the spot where you found a mob.
- Goals keep counting after you leave the mailbox or bank.

## 0.24.0

- Farmer now keeps track of loot in dungeons and raids, so you'll see drop rates for dungeon mobs too.
- The Grind tab's Sort menu doesn't get covered up anymore.

## 0.23.1

- Dragging the goal arrow won't count as a click anymore.
- The Grind tab stops counting mob groups like "spiders" as unknown mobs.
- Farmer does less work while you kill, loot and search, so play feels smoother.

## 0.23.0

- You can pick a new window look that matches the game's own windows. The gold look is still the default.
- Lists are calmer now. The gold glow only shows on the row under your mouse.
- The arrow moves on after you pick a herb or vein, and it comes back if TomTom drops your waypoint.
- Walking around with the arrow on is lighter on your game.

## 0.22.0

Hey everyone! A small Farmer update just went up.

The buttons on the Grind tab don't pile on top of each other anymore. There's also a new Sort menu, so you can sort camps by how busy they are, how close they are or their level, and you can click the column names to sort the mobs too. Thanks Ezmode for both!

A quick /reload after you update is all you need. Have fun!

## 0.21.0

Hey everyone! A new Farmer update just went up.

There's a new Grind tab. Pick a level, a kind of mob and whether you want cloth or skins, and it shows you where those mobs hang out. Click a spot and the arrow takes you there. You can also see which version you have in the corner of the window. Thanks Ezmode for both ideas!

Hovering over things is lighter on your game now. Thanks Lottus27 for telling us about the lag!

Settings got a makeover too. It has pages, a search box and bigger text if you want it. The minimap markers don't make the game stutter anymore, and everything runs lighter.

Restart the game fully after you update. Have fun!

## 0.20.0

Hey everyone! Farmer just got an update.

Farmer now learns how long herbs and veins take to grow back, just from your own gathering. After you've come back to a spot a few times, the map tells you when it'll be ready again. Thanks Lottus27 for the idea!

If you use TomTom, the goal arrow now hands its spot to TomTom so you only see one arrow. Thanks Ezmode for asking!

Restart the game fully after you update. Happy farming!
