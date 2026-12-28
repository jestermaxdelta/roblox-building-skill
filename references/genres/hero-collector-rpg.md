# Hero collector and squad RPG playbook (turn-based, idle and auto-battle)

Covers games where you summon heroes, build a squad of three to six and win fights by choosing the team rather than by aiming: turn-based RPGs, auto-battlers, idle squad RPGs and gacha collectors. Open it when the collection *is* the character, when planning summon odds and duplicate systems, or when auditing a live collector for a content cliff. For real-time combat see `rpg-dungeon.md`; for towers built from the same heroes see `tower-defense.md`. Market numbers were read on 28 Dec 2026 `[VS]`; numbers marked `[house]` are starting values to tune, not measurements.

## Start here by level

| Level | Do first | Leave for later |
|---|---|---|
| Beginner | 8 original heroes in 4 rarities; a squad of 3; 20 stages; automatic fights with one button to press; free summons only; one duplicate rule | Pets, gear, guilds, PvP, trading, paid summons |
| Intermediate | 24 heroes in 3 roles; status effects that combine; a weekly boss the whole server fights; offline rewards with a cap; odds screen generated from the roll table; 2× battle speed | Auction house, live duels |
| Expert | Seeded server battles replayed on clients; a power sheet that prices every stage in days; pity and duplicate sinks; cross-server world boss; pick-rate and stage-wall telemetry; seasonal heroes that return | — |

Terms: *squad* = the heroes you field together; *awaken* = raise a hero's cap by feeding duplicates; *pity* = a stated number of summons that guarantees a rarity; *stage wall* = the stage where most players stop; *synergy* = a bonus for fielding matching heroes.

## Snapshot

- Market position (28 Dec 2026, 07:28 UTC): **number one on the platform, with one leader**. Anime Pixel Legends 1.07M CCU: created 5 Nov 2026, an average of 18K in the week of 30 Nov and 669K the week after (RoWatcher), tracker peak 1.52M, 437M visits, 93% likes, 24-player servers. Behind it: Shinobi Origins 11.6K and RENPŌ, a co-op roguelike deckbuilder, 5.5K (94%). In the first 40 "turn based" search results no other squad battler was above 12K.
- What the leader offers, from its store page: 90+ heroes from Rare to Divine; awakening, gear and crests; story, raids, endless waves and a boss rush; a World Boss every server fights together; guilds with a weekly guild shop; pets from eggs; trading and an auction house; live duels; "auto or manual battles".
- Why now (inference): it asks for no aim and no reaction time, so a phone and a tired player are enough; the fight runs while you talk; the squad is a collection you can show; and pixel sprites made 90 heroes affordable for a small team.
- Timing (inference): test a small original vertical slice now, with one street of stages and eight heroes. Nothing in the data fixes a date when the format closes, and a full version takes 8–12 weeks. This is also the genre with the largest content bill, so a small team should enter with fewer heroes and a new verb, not a race to 90.
- **IP risk.** The leader's heroes are "anime-inspired". Characters that are recognisably someone else's can be removed on request at any size. Draw your own cast.
- Audience: broad on phones, older for guilds and trading. Dashboard genre: RPG › Turn-based RPG `[VS]`.

## Core loop with timings

| Loop | Length `[house]` | What happens |
|---|---|---|
| Fight | 20–40 s | Squad fights; you time one finisher per hero |
| Stage run | 3–5 min | 5–8 fights, a mini-boss, a chest |
| Upgrade break | 30–60 s | Level, equip, swap one hero, summon |
| Session goal | 15–25 min | A new area, an awakening or a boss clear |
| Daily | 5–10 min | Offline chest, three quests, one raid ticket |
| Weekly | 30–60 min | World boss, guild boss, rotating rule set |

- The decision sits **between** fights (who, in what order, against which element), the pleasure sits **inside** them (hits, numbers, a finisher). Keep both.
- One manual input must matter: a finisher pressed on the flash does about 1.5× `[house]`. Automatic play should win ordinary stages and lose bosses.

## First 5 minutes

Genre beats only; script format and funnel steps are in `tutorial-and-onboarding.md`. No offer in this window.

1. 0:00 You already have one hero and stand in front of a fight. Press the button when it glows.
2. 0:25 First win. The enemy drops a summon ticket.
3. 0:40 The ticket brings a **fixed** partner, the same for everyone and labelled as a tutorial gift, not as luck.
4. 1:10 Two heroes, one visible synergy ("Both Lanterns: +20% speed"). It always works because the partner is fixed.
5. 2:00 First mini-boss, weak to that partner. It drops a second ticket: this summon is random, free, and shows its real odds.
6. 3:30 Level up one hero: the same fight now ends in half the time.
7. 5:00 The map opens; the next three areas are visible, one has a silhouette of a hero you want.

## Progression and economy shape

- **Price every stage in days.** Build the sheet before the heroes: stage power = base × 1.12^stage `[house]`; squad power from level (soft currency), gear (drops) and awakening (duplicates). Find where a free player stops on day 1, 3, 7, 14 and 30.
- **Three separate walls.** Level, gear and awakening should each be the bottleneck in turn, so there is always something cheap to do.
- **Duplicates must always be good news.** Awaken at 1, 2, 4 and 8 copies `[house]`; after the cap, duplicates turn into dust that buys a chosen hero.
- **Roles over rarity.** Give every rarity at least one hero that top squads use (a common healer, a rare armour-breaker). It keeps new players useful to guilds and lowers the pressure to pay.
- **Elements as a small rule:** three elements in a triangle at ±25% `[house]` is enough. Six elements need a chart on screen.
- Pity is stated on the summon screen, saved per banner and never reset by a purchase.
- Offline rewards: up to 8 hours, stated, at 50% of the last cleared stage's rate `[house]`.

## Systems to build, in order

Closest sections of `gameplay-systems-cookbook.md`: inventory and equip, quests, daily rewards, trading; `data-and-purchases.md` for saves and receipts.

1. Hero data table (id, role, element, base stats, two skills, rarity) and a save that stores ids, levels and copies.
2. Battle simulator on the server, one beat at a time: a pure function of two squads, a seed and the finisher inputs it accepted.
3. Client playback of each resolved beat, with 1× and 2× animation speed.
4. Stage map, rewards and the upgrade screen.
5. Summon with odds generated from the roll table, pity and duplicate dust.
6. Offline rewards and three daily quests.
7. World boss: every server adds damage to one shared total.
8. Guild, then raids. Trading last, and only on a duplication-proof inventory.

## UI patterns

Screen recipes and HUD zones: `ui-screen-recipes.md`. Genre specifics:

- Fight: squad low left, enemies upper right, one large finisher button under the right thumb, speed toggle in a corner. Damage numbers only for the squad.
- Hero card: portrait, role icon, element colour **and** shape, level, copies toward the next awakening.
- Summon: the odds button sits next to the summon button, never in a menu. Skip is always available after the first view of a hero.
- Squad screen: a recommended squad button for new players, saved squads for old ones, and a plain sentence for each synergy.
- Never cover a fight with an offer.

## Monetisation set that fits

Prices seen on the leader, 28 Dec 2026: 2× Speed 149, Skip Summon Animation 99, Bigger Bag 149, More Pet Storage 149, VIP 199, 2× Drops 399; gem packs 79 / 199 / 399 / 999; a starter bundle at 99; extra slots 99–499; hero skins 399–599; Revive 49.

- Keep from the default set: starter pack, VIP, 2× drops as a timed boost, storage, private servers, gift passes.
- Add: hero skins (the honest top of the ladder), extra saved squads, a season pass with real dates, a chosen-hero shop for dust.
- Selling 2× battle speed is common. **House answer `[house]`:** give 2× free after the tutorial, because waiting should not be the product. A paid 3× or skip-to-result does save time and so speeds up farming: say so on the product, and keep it out of ranked fights and boss races.
- Gems that buy summons are Robux-bought currency, so every summon they buy is a **paid random item**: all odds shown before purchase, `PolicyService` checked, a direct-purchase path where random items are not allowed (`monetization-and-policy.md`).
- **Fairness recommendation `[house]`:** the market sells power in modes with live duels. Keep ranked duels on normalised stats, or leave duels out.

## Retention and social hooks

- A world boss at fixed UTC hours: everyone's squad matters, whatever its level.
- Guild goals that count participation, not damage.
- An index with rewards per set, not only for completion.
- Seasonal heroes that return the next year; say so when they leave.
- Squad codes: share a squad as a short code, and the receiver sees which heroes they are missing.

## Technical hot spots

- **The server decides the fight.** Same squads, same seed, same accepted inputs, same result. For a finisher the server opens a window, accepts at most one press inside it (plus a small latency allowance), rejects anything later, then sends the resolved beat. Never move a late press into the window: that accepts it.
- **Speed changes the animation of beats already resolved**, never the odds, the damage or the length of the finisher window. The server grants the reward after the last beat is resolved.
- One `Random` per fight with a logged seed: support can replay a disputed result.
- 24 players × 8 fighters is 192 animated models. Render only fights within one screen of the local player, pool the models, and use plain `AnimationController` rigs, not Humanoids.
- Save copies as counts, not one entry per summon.
- The leader uses flat pixel sprites. Under house rule 2 yours are solid Blender rigs in the world and Blender renders of the same models on cards and summon screens. Budget the card renders as texture memory and test a full plaza on a 3 GB phone.
- Odds text is generated from the same table the roll uses. Log every paid summon with banner, pity count and result.

## The one-new-verb angle

- **Time it:** a rhythm finisher shared by the squad.
- **Place it:** drag heroes on a 3 × 3 board before the fight; adjacency is the synergy.
- **Raise it:** heroes are shop signs, plants or toys that change shape as you use them, not as you feed them.
- **Lend it:** field one hero from a friend; both are paid. The best growth loop in the genre and rarely built on Roblox.
- An original cast is itself a position: the leader cannot follow you there.

## Common failure modes

- Ninety heroes with the same three skills in different colours.
- A stage wall on day 2 whose only fix is a purchase.
- Duplicates that feel like a loss.
- Automatic fights with nothing to press: sessions turn into idle tabs and the first-minutes bounce rises.
- Odds typed by hand that drift from the table after a balance patch.
- A power creep banner every week, so last month's paid hero is worthless.
- Trading opened before duplication is impossible.

## Level-up checklist for a live game

| # | Check | Fix if failing |
|---|---|---|
| 1 | 80% of new players win a fight in the first 60 s | Start in front of the fight |
| 2 | The tutorial partner is fixed and labelled; the first random summon is free, inside the first 3 minutes, with odds one tap away | Split the two; generate the odds screen |
| 3 | You can name the stage where most day-1 players stop | Log stage attempts; smooth it or reward it |
| 4 | Pick rate of the most used hero is under 40% in top squads | Buff alternatives before nerfing what people bought |
| 5 | Every duplicate has a use at every level | Add dust and a chosen-hero shop |
| 6 | Same seed gives the same result on a second run | Move the fight into one pure function |
| 7 | Busiest plaza holds 30 fps on a 3 GB phone | Cull distant fights, pool rigs |
| 8 | Paid summons stop where `PolicyService` says so | Add the gate and the direct-purchase path |
| 9 | One new hero or rule every week, dated | Plan eight weeks before launch |

## Review gate

- [ ] The cast, names and art are original; no hero is recognisable as someone else's character.
- [ ] The power sheet shows days to clear for a free player, and no wall needs a purchase.
- [ ] Fights are simulated on the server from a seed and replayed on clients.
- [ ] Odds are generated, pity is stated, duplicates always help, and paid random items pass the policy gate.
- [ ] One manual input changes the outcome of a boss fight.
- [ ] Ranked play, if any, sells no power.
- [ ] Eight weeks of heroes and events are ready before launch.

## Sources

Accessed 2026-12-28.

- Anime Pixel Legends, https://www.roblox.com/games/127888232241302 (store page, passes and products through Roblox's public endpoints; not played). Method and dataset: `references/market-scan-2026-12.md`.
- RoWatcher weekly reports, https://rowatcher.com/news/roblox-week-in-numbers-2026-w50 and https://rowatcher.com/news/roblox-week-in-numbers-2026-w51 (weekly averages; third-party).
- Paid random items: https://create.roblox.com/docs/production/monetization/paid-random-items `[official]`; details in `references/monetization-and-policy.md`.
- Loops, timings, curves and thresholds marked `[house]` are this repository's starting values, not market measurements.
