# BubbleHop

Free Bee Swarm Simulator automation for farming, server hopping, and managing multiple accounts from a web dashboard.

## Main script

- Choose which targets to farm. Enable Vicious Bee, Windy Bee, Mondo Chick, and sprouts independently. Pick from eight sprout rarities. Sprout loot uses a built-in item priority order and groups nearby drops.
- Fight King Beetle, Tunnel Bear, and Coconut Crab with optional Baby Love preparation. Finish active loot collection before hopping. Main prioritizes fresh Vicious Bee, Windy Bee, and Mondo Chick reports over routine chores, while still giving those chores a turn during a long run.
- Manage planters by nectar priority and field degradation. Refresh Balloon Blessing automatically if enabled.
- Walk mode routes across the map on Atlas pathfinding, taking the Red, Blue and Yellow Cannons, portals, Slingshot and glider shortcuts whenever they are faster. It walks around mobs to reach loot.
- Sprouts are farmed and looted Atlas style. Windy Bee, Coconut Crab and planter harvests follow Atlas methods too.
- Tune walking speed, rare loot movement, and performance. Settings save automatically and support presets and text import and export.

## Searcher

- A lightweight script for spare accounts that scans servers and shares sightings with your main account using its room key. Session reports reset after an hour of inactivity, and changing rooms starts fresh reporting. It also reports sleeping Vicious Bees from their Waiting Thorn, sprout pollen, player counts and night, skips servers other searchers just checked, and holds its slot in a full server until the main arrives.
- Discord alerts show what was found, levels when available, and a server join link. The alert labels a Vicious Bee as gifted when applicable.

## Dashboard and reports

- See linked accounts, farming totals, and loot in one place. Start, stop, hop, update or push a config to accounts from the dashboard.
- See when an account last made progress. Optional Discord alerts distinguish a stalled account from one that stopped checking in. A main waiting for searcher reports can stay idle without triggering a stall alert.
- Get hourly Discord reports with cumulative session totals, or send one manually.
