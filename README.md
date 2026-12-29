# BubbleHop

A free auto farm for Bee Swarm Simulator. It hops servers for sprouts and other events, collects the loot, and shows all your accounts on one web dashboard.

**Version 3 is a complete rewrite.** It is new and still being tested, so expect a few rough edges.

## Start

Use this on every account:

```lua
getgenv().RoomKey = ""
getgenv().Webhook = ""
getgenv().Mode = "Main"
loadstring(game:HttpGet("https://raw.githubusercontent.com/BubbleHop/BubbleHop/refs/heads/main/v3/bubblehop.lua"))()
```

- **RoomKey:** leave it empty for one account. To link accounts or use the dashboard, make a key on your first Main: Settings > Room & dashboard > Make a room key. It is copied for you. Put it in this line on every account.
- **Webhook:** your Discord webhook, if you want reports. It can stay empty.
- **Mode:** `"Main"` farms. `"Searcher"` looks for sprouts and events on a spare account and tells your Mains.

Your room key opens your dashboard and controls your accounts. Do not share it or your webhook.

## Main

- **Sprouts:** choose from eight kinds and 17 fields. The best drops are collected first, with others picked up on the way.
- **Haste:** Haste and Token Link tokens are picked up first. If you turn it on, it collects Haste in a field near the sprout before farming it: you choose how much, how long, and for which kinds. This needs a bee that makes Haste.
- **Events:** Windy Bee, Mondo Chick and fireflies.
- **Bosses:** King Beetle, Tunnel Bear and Coconut Crab.
- **Planters:** planted and harvested by the nectar you want most.
- **Extras:** honey conversion, dispensers, Wind Shrine and more, each with its own switch.
- **Vicious Bee:** fights one that appears while you are in the server. It no longer hops for them, because the game changed: a Vicious Bee that was there before you joined cannot be hurt.
- **Movement:** walks routes across the map, using cannons and other shortcuts. There is no walk speed or tween option.
- **Hop time:** hops as soon as it is done, or stays 1 to 15 seconds in each server if you turn that on.
- **Settings:** saved automatically, with presets, saved configs, import and export.

## Searcher

Searchers are optional. They go from server to server and report what they find to every Main with the same room key.

## Dashboard

Open [the dashboard](https://rooms.bubblevichop.party/dashboard) with your room key.

- See your accounts, sprouts, loot and a live feed, with history from the last 24 hours to all time.
- Control your accounts and copy settings from one Main to the others.
- Get a Discord alert when an account goes offline or gets stuck.

## Credits

Window and walking map from Atlas by chris12089, used with permission.

Help and updates: [Discord](https://discord.gg/ybCcve5h26)
