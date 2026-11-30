-- Core/WhatsNewText.lua
-- Written by tools/make_whatsnew.py from NEWS.md. Never edit it by hand:
-- change NEWS.md and run the tool. UI/WhatsNew.lua shows it.

local _, ns = ...

ns.WHATS_NEW = {
    { version = "0.50.0", lines = {
        "Gather Route plans a short loop through the herb and ore spots you have mapped in your zone. The arrow leads you from stop to stop. To turn it on: 1. Open Farmer. 2. Click Settings. 3. Open the Map & goals page and find Gather Route. 4. Switch on Gather Route:. It starts off. With it on, the Grind tab's Herbs and Ore pages get a Route Mode: tick that swaps the list for your route.",
        "Route Window puts a small window on screen while a route runs, with your next stops, Skip Stop and Stop. Switch on Route Window: under Gather Route. It starts off.",
        "Farm HUD is a see-through ring that shows your saved herb and ore spots near you, with a line to the next stop on your route. To turn it on: 1. Open Farmer. 2. Click Settings. 3. Open the Map page. 4. Switch on Farm HUD:. You can also type /farm hud. It starts off.",
        "Click a mob on the Zone Board to target it and put a skull on it. It plays a short sound and writes \"Next target:\" and the mob's name in chat. To change it: 1. Open Farmer. 2. Click Settings. 3. Open the Map page and find Zone Board. 4. Use Click to Target:, Mark With a Skull:, Alert Sound: and Alert in Chat:.",
        "Each Zone Board row shows a ring of kills and a small moving face of the mob. To turn the faces off: 1. Open Farmer. 2. Click Settings. 3. Open the Map page. 4. Switch off Mob Faces:.",
        "Right-click a mob on the Zone Board to hide it in that zone. Show Again at the bottom of the board brings it back.",
        "A new Farms tab saves a farm so you can run it again with one click. To turn it off: 1. Open Farmer. 2. Click Settings. 3. Open the Goals page. 4. Switch off Saved Farms:.",
        "Where to Farm can sit on the right edge of the world map while the map is open. Switch on Dock to the Map: on the Goals page of Settings. It starts off.",
        "Slim Bar folds Kills & Loot to one line with gold an hour, this run, kills and the clock. Pick it with Kills and Loot Size: on the Windows page.",
        "Kills & Loot shows a small graph of your run next to your usual pace. Run Recap shows what you made, your best drops and your kills. Both have a switch on the Kills page.",
        "Move Windows lets you drag every Farmer window into place on one screen. Open it from the Windows page or type /farm move.",
        "Names show under the search box as you type, tagged Item, Mob or Zone. Names As You Type: on the Panels page turns it off.",
        "The gold gem on a window's title bar folds it into a round button with the Farmer badge. Click the button to open the window again.",
        "Colors has two new picks, Warm and Blue, on the All Addons page. Fonts and Fold Gem have their own rows there too.",
        "Panel Style: on the Windows page can show Kills & Loot and Goals like the game's quest list. It starts on Boxed.",
        "Marker Size: on the Map page makes the marks on the world map and the minimap smaller or bigger.",
        "Near My Level lists only mobs from 3 levels below you to 2 above. It's a box on the Windows page and on the Rankings board. It starts off.",
        "Exclude Rarity on the Rankings tab picks which rarities to leave out of worth per kill.",
        "A mob's card in Kills & Loot shows what you picked from it.",
        "Settings have new pages, and every check box is now a switch. Click anywhere on a row to flip it. Restore Defaults on the All Addons page puts this addon's settings back to how they started.",
        "Key Bindings has an \"Open or close the window\" line for Farmer.",
        "Pasting another player's data no longer freezes the game, and data from a game in another language joins your own zones, herbs, ore and mobs.",
        "Shift-click an item row to link it in chat. Ctrl-click tries gear on.",
        "Group roll loot shows in the loot feed and counts toward a kill goal only when you get the item.",
    } },
    { version = "0.49.0", lines = {
        "Loot Beacons put a beam over the body in front of you while it still has loot. You can pick the color and size. Turn it on in Settings, on the Loot page.",
        "Pick a sound for when you find a node. Your character can call out, a peon can say he is ready to work, or you can get a little ping. It starts off.",
        "A new little gold gem on the world map hides all of Farmer's marks with one click, and another click brings them back. Right-click it to choose which marks to hide. Camp swords now only show while the Grind tab is open.",
        "Pick where the quest count sits next to a mob's name: above, below, left or right. It is bigger and brighter too, and it still starts on the right.",
        "In a group, the quest count can show only your own quests. It's a box on the Map & goals page.",
        "A new box in Settings, on the Map & goals page, called My Professions Only under Sparkles. Ticked, only the herbs, ore and fish your character can gather light up. It starts off.",
        "You can pick which TSM price to use, on the Loot page. Gear that binds when worn can have its own TSM price. It starts on the recent price.",
        "There's a session timer for your Kills & Loot panel, with Start, Pause and Stop. You turn it on in the Kills page of Settings.",
        "Rankings can price every drop at what a vendor pays. It's a box on the Rankings tab.",
        "Windows remember where you drag them. A button on the General page puts every window back where it started.",
        "There's a new box that mutes every sound from the Blackthornes add-ons at once. It starts off.",
        "Hover a row in the loot feed to see the item's tooltip.",
    } },
    { version = "0.48.0", lines = {
        "The Grind tab shows what each camp earns you an hour. A new Best Worth sort puts the best camps on top.",
        "Map markers show only the herbs, ore and fish spots your character can gather. You can turn this off under Markers in Settings.",
        "Item icons have quality rings and counts in the corner.",
        "You can drag the Top 15 window where you want it. Set Default in Settings, on the Kills page, puts it back.",
        "Drop rates on a mob's loot table count your guild's kills too, once you've killed that mob 20 times yourself. Guild sharing has to be on.",
        "You can turn off the beam over your fishing bobber if it hides the bob. It is in Settings, on the Map & goals page, under Sparkles.",
    } },
}
