-- Core/WhatsNewText.lua
-- Written by tools/make_whatsnew.py from NEWS.md. Never edit it by hand:
-- change NEWS.md and run the tool. UI/WhatsNew.lua shows it.

local _, ns = ...

ns.WHATS_NEW = {
    { version = "0.52.0", lines = {
        "Kills & Loot and the Zone Board have a round See-Through button to turn it off and on.",
        "The Zone Board has no border now. Its buttons show when your mouse is over it.",
        "A new lock gem keeps Kills & Loot or the Zone Board in place.",
        "The Gather Route window has no border now. Its buttons show when your mouse is over it. Its lock gem keeps it in place.",
        "The Rankings tab has a search box. Type a mob, zone, drop or level to find it.",
        "Right-click a mob on Rankings and pick Take Me There to get an arrow to it.",
        "A goal leads with the place that drops the item most.",
        "On a Deutsch client, a mob with a male and a female name counts as one mob.",
    } },
    { version = "0.51.0", lines = {
        "Settings open in one window. All Addons and Farmer are in the left column, with Farmer's pages next to them.",
        "Buttons are dark metal plates with gold words. The main button is bronze.",
        "Windows no longer have the pointed name plate on top. The name sits in the top left corner.",
        "While a see-through panel has no mouse on it, its words get a thin black outline and grey words turn light parchment.",
        "Mob tooltips show how long you take to kill that mob, once you have five fights on it. Rankings has a Kill Time column. Pick Off, Shift or Always in Kill Time: on the Tooltips page of Settings.",
        "Rankings has a My Data Only box that counts only kills you made yourself. It starts off.",
        "Run Recap can show as a card, as one chat line, or not at all. Pick it in Run Recap: on the Kills & Loot page of Settings.",
        "The Kills & Loot panel can keep its bottom edge where you put it and grow up as it fills. Switch on Grow Upward: on the Panels page. It starts off.",
        "The Zone Board starts short. Show More opens the whole board and Show Less folds it back.",
        "The goal arrow shows \"You're there\" for about 3 seconds after you arrive, then puts itself away. On a gathering walk it moves on to the next spot.",
        "Type /farm charts reset to clear the Stats tab. Kill tallies and drop records stay.",
    } },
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
}
