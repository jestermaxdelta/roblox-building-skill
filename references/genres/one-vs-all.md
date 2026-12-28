# One-versus-all playbook (asymmetric monster and killer rounds)

Covers rounds where one powerful player hunts everyone else: killer versus survivors, "be the monster" modes, one giant against a crowd. Open it when both sides know who the hunter is and the fun comes from unequal bodies. If the hunter is secret, use `social-deduction.md`; if the monster is an AI, use `horror-coop-escape.md`. Market numbers were read on 28 Dec 2026 `[VS]`; numbers marked `[house]` are starting values to tune, not measurements.

## Start here by level

| Level | Do first | Leave for later |
|---|---|---|
| Beginner | One small looping map; one monster with one move; 6–10 players; 3-minute rounds; one shared job for survivors; spectate after being caught | Perks, several monsters, ranked, trading |
| Intermediate | Three monsters that ask for different routes; fair monster rotation with a visible queue; a second chance for caught players; per-map win rates | Seasonal rosters, progression trees |
| Expert | Win-rate telemetry by map, monster and lobby size; server-side reach checks with latency allowance; bot fill; anti-farming; a pick-and-ban or map rotation | — |

Terms: *asymmetric* = sides with different bodies, goals and numbers; *loop* = a circular route that lets a survivor keep distance; *telegraph* = the visible warning before an attack; *role chance* = the probability of being picked as the monster.

## Snapshot

- Market position (28 Dec 2026, 07:28 UTC): **evergreen at the top, with a new hit most months**. Violence District 64K CCU (Oct 2024; five survivors against a killer; 93% likes), Forsaken 45K (Jul 2024; Roblox Innovation Awards 2025, best survival), THE BLEAK 38K (created 6 Dec 2026; tracker peak 81K; 93%; 2–10 players), Siren: INVASION 23K (4 Dec; one giant against armed squads, 80 per server; 84%). Murder Mystery 2 (535K) is the hidden-role cousin.
- What THE BLEAK adds: the monster does not just touch you, it **picks you up**. Its thumbnails draw the key prompt ("CLICK TO GRAB", "CLICK TO THROW") into a first-person view of a hand around a victim. The gag explains the game in one frame.
- Why it works (inference): two games for the content bill of one; every round has a story with a villain you know; being caught is funny when it is physical.
- Age reach: fear and violence set the maturity label. A comic, bloodless monster can stay Mild and keep the youngest players; realistic killing cannot (`community-moderation-safety.md`).
- IP risk: several leaders lean on a known internet monster. Design your own silhouette.
- Dashboard genre: Survival › 1 vs All `[VS]`.

## Core loop with timings

| Phase | Length `[house]` | Notes |
|---|---|---|
| Lobby | 15–25 s | Queue position for the monster is visible |
| Head start | 8–12 s | The monster is held; survivors spread |
| Hunt | 150–210 s | Survivors finish a job; the monster interrupts it |
| Last stretch | 30 s | Exit opens or time runs out; music changes |
| Results | 8 s | One replay moment, coins, next monster named |

- Caught players need something to do inside 5 seconds: spectate, return as a small nuisance, or be freed by a teammate once.
- Target win rate: monster 45–55% across a week, measured per map and per lobby size.

## First 5 minutes

Genre beats only; script format is in `tutorial-and-onboarding.md`. No offer in this window.

1. 0:00 Spawn in the lobby with the last round visible on a screen; the timer shows under 25 s.
2. 0:25 First round as a survivor, next to another player (in a lobby where everyone is new, a bot plays the monster), with one line: "Fill the van. Don't get grabbed."
3. 0:50 The monster is **seen** before it is dangerous: far away, large, moving.
4. 1:30 First near miss, with a clear telegraph.
5. 3:30 Results, with the real queue position: "You are 3rd in line to be the giant."
6. 5:00 Second round. Within the first four rounds, give each newcomer one practice turn as the monster against bots `[house]`; public rounds rotate one human monster at a time, so ten players need ten rounds for everyone to have a turn.

## Progression and economy shape

- Coins for doing your job, not only for winning: survivors for tasks and rescues, the monster for chases and catches.
- Unlock **different**, not stronger: a new monster is a new problem for both sides.
- Survivor kits are sidegrades with one use per round (a door wedge, a flare).
- Daily quests push variety: "play two maps", "rescue someone".
- Cosmetics carry the long economy: monster skins, hats, victory poses, voice packs.

## Systems to build, in order

Closest sections of `gameplay-systems-cookbook.md`: rounds and match state machine, tools and abilities, spectating, daily quests.

1. Round state machine on the server, with one cleanup owner per round.
2. Monster selection: a rotating queue with a visible position; people who just had a turn go last. Test that turns are equal after one full rotation.
3. One survivor job with progress everyone sees.
4. The monster's move with telegraph, server reach check and recovery time.
5. Grab, carry, throw: the server attaches, moves and releases the body; clients animate.
6. Caught state, one rescue, spectating.
7. Results with win-rate logging by map, monster and lobby size.
8. Second map, second monster, then cosmetics and the shop.

## UI patterns

Screen recipes: `ui-screen-recipes.md`. Genre specifics:

- Survivors: job progress, players left, one item. No minimap of the monster; use sound, light and shaking objects.
- Monster: one move with a cooldown ring, a direction hint after 20 s without contact.
- Prompts live in the world, on the thing you can grab.
- Colour is never the only sign of who is the monster: size, outline and sound carry it too.
- The queue position is a number, always visible in the lobby.

## Monetisation set that fits

Prices seen on 28 Dec 2026: THE BLEAK sells Be Next Monster 19, Revive 19, a taser holster 249, 2× Coins 349, 2× Monster Chance 199 and monster skins at 199 / 349 / 399.

- Keep from the default set: VIP (cosmetic), 2× coins as a timed boost, private servers, gift passes, starter pack as a cosmetic bundle.
- Add: monster skins (seen by the whole lobby, so the strongest product here), catch animations, lobby toys, a season pass with real dates.
- **Fairness recommendation `[house]`:** the genre sells turns as the monster. A turn is what everyone in the lobby is waiting for, and selling it pushes the others back. Do not sell role chance in public rounds; sell **private servers with a host menu** where the group picks the monster.
- Revives: one free rescue by a teammate per round. A paid revive can decide a competitive round, so leave it out `[house]`.
- No tools that only money buys: a paid stun is paid power `[house]`.

## Retention and social hooks

- "One more, I'm next": the visible queue is the retention system.
- Friends in a private lobby are the best version of this game. Make the host menu good.
- Weekly rule twists: low gravity, two small monsters, everyone tiny.
- Clip moments: a 3-second replay of the best throw on the results screen.
- New monster every 3–4 weeks, announced by its shadow on the lobby wall.

## Technical hot spots

- **Reach is checked on the server** against a short history of positions the server recorded itself: allow about 200 ms of rewind and no more `[house]`, never trust a position the client sends, and log rejected grabs.
- **Carrying stays with the server.** Keep control of the carried player on the server and animate a local stand-in on the monster's client so the grab feels instant. Release on death, disconnect and round end, limit throw speed and check that the landing point is inside the map. Test with 150 ms and 250 ms latency.
- Big monsters break cameras and doors. Give the model simple collision, a separate camera distance and doorways sized for it. Test every room.
- Send survivors no hidden markers and no precise coordinates for sounds they cannot see the source of. This limits what a cheat can read; it does not make the position secret, because streaming can still send the monster's body to a client.
- A leaver must not end the round: if the monster quits in the first 20 s, restart; later, the next in the queue takes over.
- Small lobbies: scale the job and head start by player count; below four players run a practice round against a bot.

## The one-new-verb angle

- **Lift the roof:** a giant looks into rooms from outside.
- **Tidy up:** the monster wants everything back in its place, survivors keep moving it.
- **Copy:** the monster can only use the last thing a survivor did.
- **Grow:** the monster starts as small as a cat and eats furniture.
- Pick a verb with a physical result that reads in one thumbnail without weapons or blood.

## Common failure modes

- A monster that wins by speed alone: no loop, no mind game.
- Survivors with nothing to do but hide.
- Caught at 0:20, bored until 3:30.
- One best hiding place on every map.
- Paid monster turns that make a free player wait an hour.
- Balance changed from forum posts instead of win rates per map.
- Total darkness as difficulty; phones in daylight show nothing.

## Level-up checklist for a live game

| # | Check | Fix if failing |
|---|---|---|
| 1 | Weekly monster win rate is 45–55% on every map | Change head start or job length first, speed last |
| 2 | A new player gets a practice monster turn against bots within four rounds, and public turns are equal after a full rotation | Add the bot round; fix the queue order |
| 3 | Median time from caught to doing something is under 5 s | Add rescue, nuisance role or instant spectate |
| 4 | Every attack has a telegraph you can see at 150 px | Bigger wind-up, sound cue |
| 5 | Rejected grabs stay under 3% on normal connections | Tune rewind and reach |
| 6 | Rounds survive the monster leaving | Add takeover |
| 7 | Lobby of 4 and lobby of 10 have similar win rates | Scale job and head start |
| 8 | No public product changes role chance or saves a round | Move it to private servers or cosmetics |
| 9 | Darkest room is readable on a phone at half brightness | Rim light on interactive objects |

## Review gate

- [ ] The monster's verb is physical, original and readable in one frame.
- [ ] Survivors have a job, a loop and one rescue.
- [ ] The monster queue is fair, visible and not for sale in public rounds.
- [ ] Win rate is logged by map, monster and lobby size before the second monster ships.
- [ ] Grab, carry and throw were tested with two real clients under latency.
- [ ] The maturity target was chosen before the monster was drawn.
- [ ] Maps, props and monsters are Blender models with real collision.

## Sources

Accessed 2026-12-28.

- THE BLEAK, Violence District, Forsaken and Siren: INVASION store pages, passes and products through Roblox's public endpoints; thumbnails of the 60 largest games viewed one by one; none was played for this file. Method and dataset: `references/market-scan-2026-12.md`.
- Thumbnail guidance: https://create.roblox.com/docs/production/publishing/thumbnails `[official]`.
- Rounds, role data and information control: `references/genres/social-deduction.md`; fear, chases and maturity: `references/genres/horror-coop-escape.md`; network ownership and validation: `references/networking-and-security.md`.
- Timings, win-rate targets and tolerances marked `[house]` are this repository's starting values, not market measurements.
