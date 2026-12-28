# Roblox market scan, December 2026 (what is trending, what to build, how to get seen)

The most played Roblox games, the formats rising and fading, what the new hits charge, and where the gaps are, measured on **Monday 28 December 2026 at 07:28 UTC** from Roblox's public chart, games, search, game-pass and thumbnail endpoints: 26 game charts, 902 games. This is the current snapshot; the 7 and 26 November readings are archived in `market-scan-2026-11.md`, and the full top 100 is a table in `assets/data/roblox-top-100-2026-12-28.csv`.

How to read it. *CCU* = players online at that moment. Monday 07:00 UTC is one of the quietest hours of the week (about 5.7M on the platform in November, against 6.1M for the Thursday 10:00 UTC slot of the 26 Nov pull, Bloxodes), but this is a holiday week, so compare ranks and ratios before totals. *Tracker peak* = the highest reading in RoWatcher's data since it began following that game: a floor, not an all-time record. `fact` = measured or sourced, `inference` = our reading. All figures `[VS]`.

## Start here by level

| Level | Do this | Ignore for now |
|---|---|---|
| Beginner | Read "The shape of the market" and "Formats on 28 December"; pick a format marked rising or open, then name your one new action. Follow thumbnail rules 1–5 | Gap scores, feed statistics, the 100-play gate detail |
| Intermediate | Check the design against all 14 patterns and "What the new hits sell"; open the matching file in `genres/`; fill all thumbnail slots (rules 6–14); plan the 16+ first launch and a Saturday or seasonal date | — |
| Expert | Read the discovery facts as signals to instrument (analytics-and-discovery.md); time an entry against the parent's wave (2–8 weeks into its rise); judge a game by its daily average and its peak at a fixed UTC hour, never by one snapshot | — |

Related: genre-playbooks.md and `genres/` turn these norms into build plans; case-studies-teardowns.md explains why the hits work; analytics-and-discovery.md and growth-and-marketing.md own discovery mechanics and launch marketing; monetization-and-policy.md owns prices; liveops-quests-retention.md owns events and the 2027 calendar.

## The shape of the market

- **Who leads (28 Dec, 07:28 UTC):** Anime Pixel Legends 1.07M, Blox Fruits 770K, Steal An Egg 631K, Murder Mystery 2 535K, Adopt Me! 386K, Brookhaven 299K, Fisch 207K, Bee Swarm Simulator 203K, Chop a Tree and Grow an Egg 199K, 99 Nights in the Forest 178K, RIVALS 153K, Roburbia 113K, Snipe For Animals 101K. The top 100 held 7.91M, against 3.86M on 26 Nov. `fact`
- **A turn-based RPG is number one.** Anime Pixel Legends (created 5 Nov) averaged 18K in the week of 30 Nov and 669K the week after, then passed 1M on average in the week of 14 Dec (RoWatcher). You summon a squad of pixel heroes and watch or steer automatic fights. It pushed Steal An Egg, the autumn's leader, off the top, and it breaks the old rule that turn-based does not fit Roblox. `fact`
- **The holiday belongs to established games.** 30 established games (created 2014–2025) stood at a median **1.6×** their 26 Nov level: Murder Mystery 2 8.1×, Bee Swarm Simulator 4.5×, Blox Fruits, Fisch and Steal a Brainrot 3.6–3.7×, Adopt Me! 3.1×. The 47 format games named in the November scan stood at a median **0.37×** over the same 32 days; 19 of them kept less than a quarter. `fact`
- **Churn is still the norm:** 33 of the top 100 were created in November or December and 43 since 1 October; 49 are from before 2026. `fact`
- **The spine is unchanged:** a stat or income per second → multipliers from a collection → rebirth, plus one new action. What changed is the action. The December hits put it **in your hands, up close**: swing the axe, hold the scope, pull a dress off the rail, squeeze a pore. `inference`
- **Waves got shorter.** Throw Food For Animals went from 168K to 9.5K in 32 days, and its fastest follower, Throw a Seed, from 35.5K to 0.5K. Draw Me! averaged 33.9K on Saturday 12 Dec and 3.2K a week later. Snipe For Animals peaked above 1.1M around 5 Dec and holds 101K. Plan for a two-to-four-week peak and have the second verb ready. `fact` for the numbers, `inference` for the rule.
- **The platform is smaller than a year ago and older:** 138M daily users in Q3 2026, down 9% on the year, up 12% on the quarter; 29% of age-checked daily users are 18 or older (37% in the US) and they are the fastest-growing group `[official]`. In Roblox's 2026 Replay the average player tried about 18 new games a month and played about 26, and the fastest-growing genres by playtime were action, shooter and RPG `[official]`.
- **Not every number is real.** One game in the top 100 is called "this game is botted" and shows 23K CCU on 127K lifetime visits. Before you copy a hit, divide lifetime visits by CCU: 98 of the top 100 are above 100 (the two below are ranks 61 at 5 and 31 at 34). `fact` A ratio below 100 is a reason to read the numbers again an hour later. It does not prove bots or poor retention: a game in its first hours looks the same.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/charts/top-games-2026-12-28-dark.svg">
  <img src="../assets/charts/top-games-2026-12-28-light.svg" alt="Bar chart of the 15 most played Roblox games on 28 December 2026, led by Anime Pixel Legends with 1.07 million players online" width="100%">
</picture>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../assets/charts/kept-2026-12-28-dark.svg">
  <img src="../assets/charts/kept-2026-12-28-light.svg" alt="Bar chart of players on 28 December 2026 as a multiple of 26 November: established games at a median 1.6 times, November format games at 0.37 times" width="100%">
</picture>

The same story as one sheet, with the decisions that follow: `assets/reference/23-format-wave-lifecycle.png`.

## Formats on 28 December 2026

CCU is 28 Dec 07:28 UTC. Competition counts are the first 40 Roblox search results for the format's words: search returns some unrelated games and stops at 40, so a count can be too high or too low. The leaders and competition columns are `fact`; the **Status column is our reading** (`inference`).

| Format | Leaders (created; now; tracker peak) | Competition | Status |
|---|---|---|---|
| Squad-collecting RPG with automatic or turn-based fights | Anime Pixel Legends (5 Nov) 1.07M, 1.5M; Shinobi Origins (28 Oct) 11.6K, 52K; RENPŌ 5.5K | "pixel heroes": the leader, then one tower defence at 10.9K; "turn based": no other squad battler above 12K | **Rising, one leader.** Test a small original slice now; nothing in the data fixes an end date. Build plan: `genres/hero-collector-rpg.md` |
| Do it by hand, then carry it home | Chop a Tree and Grow an Egg (4 Nov) 199K, 612K | "chop a tree": 1 above 10K, 36 of 40 under 1K | **Rising, almost no followers.** Chop → carry under threat → plant → earn |
| Shoot or throw for distance, collect animals | Snipe For Animals (14 Nov) 101K, 1.14M; Throw An Egg Into Space (10 Nov) 56K, 478K; Knife For Animals (6 Dec) 9.4K, 47K | "for animals": 5 above 10K, 17 at 1–10K, 7 created since 26 Nov | **Past its peak.** The November parents are gone (Throw Food 168K → 9.5K). `genres/throw-for-distance.md` |
| Co-op vehicle journey with monsters | Road to Area 51 (15 Nov) 54K, 141K; The Last Train (23 Nov) 30K, 50K; Cross Country (20 Nov) 16K; Dead Road: RV Escape (30 Oct) 13K; Hideout (4 Nov) 21K, 39K | "road trip": 6 above 10K | **Rising and filling.** One vehicle you all maintain, one road, one destination in the title |
| One monster against everyone | Murder Mystery 2 535K; Violence District 64K; Forsaken 45K; THE BLEAK (6 Dec) 38K, 81K; 100% MURDERER (13 Nov) 15K | Evergreen top; two entries created in December are above 20K (THE BLEAK, Siren: INVASION) | **Rising.** THE BLEAK's monster grabs and throws people. Build plan: `genres/one-vs-all.md` |
| "It sounds like your friend" horror | Horror Stories (6 Nov) 52K, 94K (tracker reading, not on any chart); DON'T TRUST YOUR FRIENDS (30 Oct) 35K, 61K; GOOF (28 Nov) 28K, 73K; THATS NOT AUNTIE (15 Dec) 27K, 51K; Siren: INVASION (4 Dec) 23K, 67K | "horror": 7 above 10K; "skinwalker": 5 above 10K | **Rising.** Story chapters for a small group, updated part by part |
| Physics combat and crashes | Hyper Realistic Ragdoll 77K; Half Ragdoll (13 Dec) 35K, 57K; Crash Down a Hill (25 Nov) 28K, 60K; Ragdoll Prison (2 Dec) 20K, 55K (64% likes); Real Plane Damage 13K | "ragdoll physics": 3 above 10K; "crash physics": 5 above 10K, 30 of 40 created since 1 Oct | **Holding, crowded.** The leader grew 1.4× since 26 Nov; most followers fell |
| Draft an outfit against the clock | Thrift Off! (29 Nov) 87K, 125K; Slay or Nay (22 Oct) 18K | "thrift": 1 real rival above 10K, 31 of 40 under 1K | **Rising, one leader.** Assemble a board, win the round, keep the clothes |
| Family life with a child who grows up | Roburbia (14 Jun) 113K, 155K; Raise a Baby (1 Nov) 21K, 42K | "baby": 7 above 10K, most of them old role-play towns | **Rising.** Roburbia's monthly average went from 7.7K to 67K (RoStats) |
| One block survival | Horror One Block (30 Nov) 22K, 50K; In This World 7.8K; One Block Horrors But Gun 6.0K | "one block": 2 above 10K, 18 of 40 created since 26 Nov | **Rising and crowding fast** |
| Role reversal | Reverse Tower Defense (1 Dec) 24K, 54K; Sneaky Thief (5 Nov) 33K, 50K | No other reverse TD above 1K | **Open.** Play the side the genre usually fights |
| Hands-on job sims | Build a Bakery (Dec 2025) 40K, 68K; Build an AI (14 Nov) 25K, 110K; Patrol Sim 19K; Flip for Profit 14K; Truck Driver 12K; Drive An Uber 11K; Be a teacher! 10K, 71K | "build a": 7 above 10K; "sell a million": none above 10K, median 4 CCU | **Rotating.** Every November leader is under 7K; Build a Bakery is the exception at 4× |
| Close-up care and ASMR | PorePop! (15 Dec) 24K, 38K; Mukbang Game 21K; Clean a Pool! 16K, 42K; Stack A Butter Squishy 11K | "asmr": 3 above 10K; "clean": 1 above 10K | **Rising in close-up form,** cleaning maps are short waves |
| Free building sandboxes | Block Building Sandbox 17K, 44K; OpenCraft 17K; Voxel Building Sandbox 15K; Build Your House! 13K; Build Your Pixel Island! 12K | All five created since 13 Nov, 63–82% likes | **Rising, weak ratings.** Goals are the gap |
| Gate-runner shooter from mobile ads | Last Warzone (14 Dec) 30K, 52K | "gate runner": none above 10K | **Forming.** 1 thumbnail, 3 passes, #1 on Up-and-Coming |
| Chess and word duels | RoChess! 13K; Chess Battle 6.4K; Word Battle! 8.0K; Phonk Chess 5.4K | "word game": none above 10K, 8 at 1–10K | **Steady and cheap to build** |
| +1 and evolution | +1 Animal Rampage (4 Dec) 23K; +1 Speed Keyboard Escape 9.3K | "+1": 1 above 10K, 24 at 1–10K; "evolution": none above 10K | **Long tail only** |
| Steal a ___ | Steal An Egg 631K; Steal an Anime Pack 94K, 142K; Steal a Brainrot 88K | "steal a": 2 above 10K, 28 of 40 under 1K | **Saturated.** Lives on the leaders' events |
| Winter and Christmas as a theme | Deep Ice Fishing (12 Dec) 7.6K; Clean The Ice 3.1K; Santa's Little Helper 2.5K | "christmas": best purpose-built game 2.3K; "sled": none above 1K by name | **Never got a leader.** See the next section |

**Local-language games now chart.** Native Southerner, a Thai fishing and farming village, holds 47K (peak 104K); word games in Indonesian, Spanish, Russian and Arabic hold 1–5K each; PorePop! runs Portuguese thumbnails. Juragan Kost Simulator, an Indonesian boarding-house sim, showed 54K one day after its spike began, on only 1.8M visits and 5.5K favourites, so treat that number as unproven. `fact`; `inference`: a small team that speaks a language Roblox serves badly has a real edge.

## What winter actually did

- **Events beat themes.** 38 of the top 100 had a winter tag, 39% of the top-100 CCU. They were existing games with a winter update. No game built around Christmas passed 10K. The advice of 26 Nov (choose a winter theme that lasts into February, not a Christmas one) held up. `fact` for the counts, `inference` for the reading: we saw few Christmas games and few players in them, and cannot tell thin supply from thin demand.
- **Fisch opened a new winter place, Merrylight,** and rose from 56K to 207K between our two reads, with a December peak of 1.27M (RoStats). `fact` The comparison cannot separate the update from the holiday: the median established game rose 1.6× anyway.
- **Clean up on time.** No Halloween or Thanksgiving tag was left in Top Playing Now. Two top games still showed Thanksgiving art in their third thumbnail slot on 28 Dec. `fact`
- **Roblox's own event was a hub:** Giftsplosion (Roblox Presents, 14 Dec) reached a 233K tracker peak and held 4.7K two weeks later. `fact`
- **What comes next:** plan for many schools in the US and Europe to return between 4 and 11 January and for the holiday lift to go with them (`inference` from last winter; dates differ by region, so check your own players' countries). Dated events and platform deadlines for January to March 2027: `liveops-quests-retention.md` §Holiday season 2026–27 calendar.

## What the new hits sell

Public passes and products of 28 breakout games, read 28 Dec 2026. Prices are what this reader was shown; Roblox prices by region and tests prices. `fact`

| Pattern | Examples (R$) |
|---|---|
| **Speed up what I already do**, 99–199 | Anime Pixel Legends: Skip Summon Animation 99, 2× Speed 149; Throw An Egg Into Space: Auto Upgrade 99, Auto Throw 199; Reverse Tower Defense: 2× Time Speed 99 |
| **Room for more**, 79–349 | Anime Pixel Legends: Bigger Bag 149, More Pet Storage 149; Road to Area 51: Big Backpack 79; Chop a Tree: Bigger Pen 299, Double Inventory 349; Build a Bakery: +1 Layout Slot 99 |
| **2× currency**, 149–399 | Snipe For Animals 149; Build an AI 199; THE BLEAK 349; Thrift Off! 399; Chop a Tree 399 |
| **VIP**, 149–399 | Horror One Block 149; Anime Pixel Legends 199; Build an AI 249; Last Warzone 349; Road to Area 51 399 |
| **Revive or a laugh, again and again**, 16–60 | THATS NOT AUNTIE: Revive 16, Jumpscare everyone 60; THE BLEAK: Revive 19, Be Next Monster 19; GOOF: Revive 20, Push 20 |
| **Tiny impulse items**, 3–39 | Build a Bakery: Speed Up Oven 3, Buy Ingredient 9; Native Southerner: seeds 9, 19, 39 |
| **Status without power** | Half Ragdoll: Custom Kill Sound 49, Aura Outlines 119, Custom Avatar 4,500 |
| **Battle pass** | Voxel Wars: 699 a season |

- A listing shows what is offered, not what sells. The median breakout lists 8 passes and about 68 products; eight product lists hit the 100-item first page, so their real count may be higher and the median covers only what was listed. Loop games mostly offer products, round games revives, sandboxes cosmetics. `fact`
- Games that lead **Top Earning** are not the ones that lead Top Playing: RIVALS is first, Anime Pixel Legends sixteenth, Snipe For Animals eleventh, Practical Basketball fifteenth on 44K CCU. `fact`
- Eggs, crates, spins and server luck bought with Robux are paid random items: full odds and the `PolicyService` gate (monetization-and-policy.md).

## The 14 shared patterns (use as a design checklist)

1. Stat or income per second → multipliers → rebirth.
2. One new action on top of the idle core. December's version is done with visible hands: chop, snipe, thrift, squeeze.
3. A visible journey beats a number on a menu: a tree falling, a road to a named place, a child growing up.
4. The collection is the multiplier: 4–5 items per egg or tier, top item about 0.1%.
5. Merge or fuse tiers (3 into 1, 4 into 1) reuse assets for more rarity levels.
6. Timers everywhere: spawns every 5/15/30 min, restocks, daily shops, daily monster rosters.
7. Offline progress, capped and stated, gives a reason to return tomorrow.
8. Weekly updates on a fixed day. 55 of the top 60 games had an "updated" date in the week before the pull (any publish changes it, so it does not prove new content). Short-wave formats update every 2–4 days.
9. Live events come with the largest jumps we see, and mostly in games that already have players (`inference`).
10. Loss aversion seems to work best when the loot is in your hands (`inference`): Chop a Tree makes you run the fruit home while others try to knock it loose. The pure "steal a" format is saturated.
11. Loop games lean on developer products over passes; round games offer cheap revives. Repeat purchases on different days feed the spend-days signal.
12. Playable within a minute, no long tutorial.
13. Free boosts for social actions: like + favourite + group join bonus, friend boost +10–20%, private servers. (House rule: bonuses only, never a gate, never in the title, thumbnail or description; see liveops-quests-retention.md §social rewards.)
14. Small servers: 5–8 for loop games (Snipe For Animals 6, Chop a Tree 8), 6–12 for rounds and hands-on jobs (THE BLEAK 10, Thrift Off! 12), 16–50 for co-op journeys, 30 for gate-runner war, 24 for the squad RPG; 1 for physics toys.

## Management, job-sim and +1 norms

The measured tables for cozy management and +1 stat lanes are in `market-scan-2026-11.md` (§Cozy management, §+1 / Evolution format norms); the build plans are in `genres/tycoon-and-cozy-management.md` and `genres/plus-one-evolution.md`. What December adds:

- **Every 7 November management leader is gone:** My Small Business 0.4K, Sell a Million Sushi 2.1K, Run A Farm! 1.0K, LINE UP! 3.8K, Warnetopia 3.5K, Barber Empire 6.6K. `fact`; `inference`: a management theme leads for a few weeks at most.
- **Build a Bakery is the exception:** a year old, 9.8K on 26 Nov, 40K now, 98% likes, 63 products from 3 R$. Its edge is a recipe book to complete, animal helpers and decorating, inside a six-player server. `fact`; `inference`: a job sim lasts when it is also a collection.
- **The hands-on rule held (`inference`).** Build an AI makes you carry boxes and seat every card before the idle income starts.
- **+1 looks strongest as a layer (`inference`).** The only +1 game we found above 10K, +1 Animal Rampage, gives the number a body that smashes a town.

## Thumbnail and title playbook v3 (14 rules)

Roblox ranks thumbnails by qualified plays, not clicks, so the first minute must deliver what the tile shows. Home shows 16:9 tiles and uses slot 1 when personalisation is off; with 2–5 thumbnails active, personalisation picks one per user. Tiles show at about 150 px; text under about 40 px is unreadable; nothing important on the bottom edge.

| # | Rule | Do | Don't |
|---|---|---|---|
| 1 | Show the first minute of gameplay | The progression players actually get | A boss they never meet |
| 2 | One focal point, at most 5 elements | Giant character with one item | A busy map overview |
| 3 | Big number in the game's own unit | "1,000,000,000 SIZE" with a heavy outline | Small "earn money" text |
| 4 | Show the climb in one frame | NOOB → GOD, LVL 1 → LVL 99, START → NOW | Only the end state |
| 5 | Readable at 150 px | 3–4 words, top or middle | Key text on the bottom edge |
| 6 | Colour to genre, or break it on purpose | Saturated for sims; near-black with one light source for horror | Bright art for horror |
| 7 | A face sells the emotion | Shock, crying, screaming; the monster's face for horror | A blank standing avatar |
| 8 | Fill all 5 personalisation slots with different hooks | Ladder, odds, VS, rare item, gag; keep each 7+ days | 5 recolours, or resets every 2 days |
| 9 | Title = short name with the verb; status in Promotional Text, refreshed every update | Name `Chop a Tree and Grow an Egg`, Promotional Text "Christmas event"; any tag left in the name 6 characters or fewer | Last season's tag or art; a long leading tag |
| 10 | Copy the format, not the art | Same formula, your own theme | Cloned art or names; a shared template still carrying another game's labels |
| 11 | Show your rarest odds only if they are real | "1 in 50,000,000", same odds shown in-game | Odds that don't exist |
| 12 | Put the live boost in Promotional Text (or a tag of 6 characters or fewer) | "2X SIZE", "6H EVENT", rotated with events | A permanent fake "2X"; "SALE!" or prices on the icon |
| 13 | Don't run ads until the rating is 85% or higher | Wait for the rating to settle | Paying to show "66% Rating" |
| 14 | **New: put the player's own hands in the frame** when the verb is manual | A gloved hand pulling a glowing dress off a rail (Thrift Off!); an axe biting into the trunk (Chop a Tree); a hand around a victim with the key prompt drawn in (THE BLEAK) | A crosshair or a weapon aimed at a character or the viewer: Roblox's thumbnail guidance says to avoid both `[official]` |

Sheet for rule 14: `assets/reference/24-first-person-tile.png`. The rule comes from looking at 168 thumbnails of the 60 biggest games on 28 Dec: 8 of the 25 games created since October use a first-person view in at least one slot, and none of the 35 older games do. `fact`; it is a fresh look, so expect it to wear out. `inference`

Title stats (28 Dec, names on the eight main charts): any bracket tag 42–62%, leading tag 24–51%, emoji 38–65%, winter tag 19–41%. The new-game charts are the plainer ones: on Up-and-Coming only 28% lead with a tag and 38% use an emoji, against 43% and 63% on Top Earning. `fact`

## Discovery facts that change design decisions `[VS]`

Mechanics and measurements are owned by analytics-and-discovery.md; these are the ones that change what you build.

- Recommended For You rewards: no bounce in the first 1–3 min, return days across 28 days (D1, D2–7, D8–28), playtime (counted up to 60 minutes per user per day: a cap on what counts, not a session target), intentional co-play days (joins, invites, private servers; matchmaking does not count), and spending. It tracks both spend days and Robux spent per user; their relative weights are not published `[official]`. Only organic RFY arrivals count, averaged per user, so small games are not disadvantaged.
- About 40% of RFY's weekly top 100 by impressions were games created in the previous three months `[official]`. A new game can reach the front page within weeks, and so can its clones.
- Penalties: near-identical visuals, titles or place files; leading with giveaways or Robux; thumbnails that do not match the game; a custom thumbnail is required to appear at all.
- Gameplay video autoplays in RFY; real gameplay only.
- The new-game gate: for the usual route to Kids (5–8) and Select (9–15), plan for 100 unique plays from highly engaged, age-checked 16+ players within 60 days, plus a safety review `[official]`. Bring older players first. A paid expedited review (50,000 R$, refundable) is a separate option for a launch with a fixed date.
- Standout Games picks mostly small or mid-sized games on D1/D7, growth, originality, monthly updates and experience events; owners can nominate before launch.
- Benchmarks (GameAnalytics 2025, third-party): sessions of 19–24 min show median D1 11.5% (top 2% 32.3%) and D7 1.6% (top 2% 8.5%). Platform-wide minutes per visit fell from 14.6 in October to 14.0 in November (Bloxodes).

## Launch checklist from the v2 report

- [ ] 3–5 distinct thumbnails with personalization on, kept 7+ days, plus a real gameplay video.
- [ ] Unique title, art and place file; no Robux or giveaway lead.
- [ ] Core fun inside 60 s; first number-go-up moment before 180 s. (The report's line. The house target is stricter: first reward under 30 s, first upgrade under 2 min; core-loop-tuning.md.)
- [ ] Average session 19+ min; D1 above 11%, 20–30% as a stretch.
- [ ] Daily return reasons: timers, offline earnings, restocks (no streak-loss anxiety).
- [ ] No padding to reach 60 minutes a day: that is the most that counts, not a goal.
- [ ] Rewards for friend joins and private servers.
- [ ] Cheap repeatable dev products beside game passes.
- [ ] A plan for 100 unique plays by highly engaged 16+ players within 60 days, and for the safety review; monthly-or-faster updates logged as Experience Events; a Standout nomination.
- [ ] Launch on a Saturday or holiday. In November the busiest hour of the week was Saturday 15:00 UTC (Bloxodes).

## Gap ranking (1–5 each, 35 max; scored 28 December 2026)

Scores: demand (D), competition (C, 5 = empty), buildability (B), money (M), thumbnail (T), timing (Ti), durability (Du). Our judgement on the 28 Dec evidence.

| Rank | Gap | Score | MVP | Why |
|---|---|---|---|---|
| 1 | A second "by hand, then carry it home" game with a new material | 31 (D5 C5 B4 M5 T5 Ti5 Du2) | 3–4 weeks | Chop a Tree holds 199K and 36 of its 40 search neighbours are under 1K |
| 2 | Squad RPG with original characters and a two-minute first fight | 30 (D5 C5 B2 M5 T4 Ti5 Du4) | 8–12 weeks | 1.07M on one game; no second squad battler above 12K; anime likenesses are an IP risk you can avoid |
| 3 | Restoration at a workbench, close-up | 29 (D4 C5 B4 M4 T5 Ti4 Du3) | 4–6 weeks | PorePop! 24K in 13 days; the best restore game has 1.4K |
| 4 | Asymmetric monster round with one physical gag | 29 (D5 C4 B3 M4 T5 Ti4 Du4) | 6–8 weeks | THE BLEAK 38K in three weeks; Violence District and Forsaken show it lasts for years |
| 5 | Building sandbox with goals | 27 (D4 C3 B3 M4 T4 Ti4 Du5) | 6–8 weeks | Five new sandboxes hold 12–17K at 63–82% likes; none gives you a reason to finish |
| 6 | Word or trivia duel in one under-served language | 27 (D3 C4 B5 M3 T3 Ti4 Du5) | 2–3 weeks | Indonesian, Spanish, Russian and Arabic games hold 1–5K with almost no art |

## Idea bank (28 December 2026)

Original concepts, not recreations: each takes a rising or open format and adds its own verb and setting. All follow the house rules: every visible object is a solid Blender model with collision, and the default product set is sold without blocking play. Only ideas marked "Luck: yes" have a luck mechanic and may sell Luck and Server Luck (full odds, `PolicyService` gate). MVP is a solo-developer estimate (`inference`). Search figures are the best game whose name matches, 28 Dec.

1. **Split a Geode** — 31 (D5 C5 B4 M5 T5 Ti5 Du2); MVP 3–4 weeks; Luck: yes. *Pitch:* chisel a boulder along its seam, then run the glowing crystal home before someone knocks it loose. *Loop:* strike the seam (timing decides how clean the split is) → crystal by rarity → carry it to your cave → crystals pay per second and light the walls → better chisels and deeper quarries → rebirth. *Verb:* strike. *Why now:* the only by-hand-then-carry hit we found is Chop a Tree at 199K; a search for geode games returned no relevant results. *Risk:* it must not read as an ore reskin: the split, in slow motion, is the whole advert. *Thumbnail:* gloved hands, a chisel, a grey rock opening on violet light.
2. **Little Legends of Lantern Street** — 30 (D5 C5 B2 M5 T4 Ti5 Du4); MVP 8–12 weeks; Luck: yes. *Pitch:* shop signs come alive at night and join your squad. *Loop:* light a lantern (summon) → squad of four fights automatically, you fire the finishers → street by street → weekly street boss the whole server fights → awaken duplicates → offline rewards. *Verb:* time the finisher. *Why now:* squad RPG is number one with one leader. *Risk:* the most content-hungry idea here; ship 24 heroes, not 90. *Thumbnail:* a tiny noodle-bowl hero → the same hero awakened, "AWAKEN".
3. **The Mending Bench** — 29 (D4 C5 B4 M4 T5 Ti4 Du3); MVP 4–6 weeks; Luck: no. *Pitch:* two friends restore one broken toy at one bench, camera a hand's width away. *Loop:* order → scrape rust, pull the dent, sand, paint, wind the key → it walks off your bench into your shop window → visitors pay → better tools → a shelf of 60 toys. *Verb:* scrape. *Why now:* close-up care is rising and restoration has no leader (best 1.4K). *Risk:* touch precision: forgive the input. *Thumbnail:* half rust, half mirror-bright, one thumb on the scraper.
4. **Moving Day, With Giant** — 29 (D5 C4 B3 M4 T5 Ti4 Du4); MVP 6–8 weeks; Luck: no. *Pitch:* nine movers empty an apartment block while one giant looks through the windows. *Loop:* 4-minute rounds → carry sofas in pairs down the stairs → the giant lifts the roof, grabs, shakes, puts people back wrong → van full or time out → coins → giants, hats, furniture skins. *Verb:* carry together, or grab. *Why now:* one-vs-all is rising and comedic grab physics made THE BLEAK. *Risk:* giant hands need clean collision. *Thumbnail:* an eye filling a window, two movers frozen with a sofa.
5. **Last Bus Home** — 28 (D4 C4 B3 M4 T5 Ti4 Du4); MVP 6–8 weeks; Luck: no. *Pitch:* four friends run a night bus; some passengers are not what they sound like. *Loop:* stop → check the ticket, the face, the reflection → let on or drive off → keep the bus fuelled and lit → depot upgrades → longer routes. *Verb:* open or do not open the door. *Why now:* co-op journeys and impostor horror both rise; a search for night-bus games returned no relevant results. *Risk:* The Last Train already checks passengers: the reflection rule must be yours. *Thumbnail:* a wet window, a smile that is slightly too wide, a hand on the door lever.
6. **Finish This House** — 27 (D4 C3 B3 M4 T4 Ti4 Du5); MVP 6–8 weeks; Luck: no. *Pitch:* a building sandbox where every plot starts half-built with a client and a deadline. *Loop:* read the brief → finish the house with a small kit of blocks → the client walks through and reacts → fee → bigger kits → your street. *Verb:* finish. *Why now:* five free-build sandboxes charted since 13 Nov with 63–82% likes and no goals. *Risk:* do not judge taste; judge the brief. *Thumbnail:* a house cut down the middle, half scaffold, half lit.
7. **Crossed Words, [Your Language]** — 27 (D3 C4 B5 M3 T3 Ti4 Du5); MVP 2–3 weeks; Luck: no. *Pitch:* one-minute word duels in one language, done properly. *Loop:* a letter and a category → rarer answers score more → best of five → a town leaderboard → word packs. *Verb:* think of the one nobody else will. *Why now:* local-language word games hold 1–5K with little competition. *Risk:* typed answers need text filtering and a clean dictionary. *Thumbnail:* one huge letter and a clock.
8. **Lunar Parade** — 26 (D3 C5 B4 M4 T4 Ti4 Du2); MVP 3–4 weeks; Luck: no. *Pitch:* each friend is one segment of a festival dragon. *Loop:* learn a beat → move as one body through the street → crowd throws coins → longer dragons, new masks → a server parade every 15 minutes. *Verb:* follow the head. *Why now:* Lunar New Year is 6 February 2027 and no themed game has more than 1K. *Risk:* a short window; keep the parade for other festivals. *Thumbnail:* a dragon made of ten avatars rounding a corner.

**What happened to the 26 November ideas:** a "train, drop, collect" ice-fishing game arrived on 12 Dec and holds 7.6K; sled jumping, hermit crabs, dog grooming, snow globes, balloon journeys and gift wrapping still have no game above 1K. The full list stays in `market-scan-2026-11.md` §Idea bank.

## Review gate

- [ ] The concept names its one new action or visible journey, not only a theme.
- [ ] The loop is hands-on in 3D before it is a menu; any map or route layer plays like a toy.
- [ ] Collection, merge tiers, timers, offline income, friend bonus and a fixed weekly update day are in the plan.
- [ ] Product plan leans on cheap repeatable dev products; passes are the convenience layer.
- [ ] Title and art are distinct from the nearest hit; names avoid "Sell a Million", "Run a" and "For Animals".
- [ ] Thumbnail plan follows rules 1–14; no ads until the rating is 85%+.
- [ ] The 16+ first plan for the 100-play gate exists; launch date sits on a Saturday or in a seasonal window.
- [ ] The wave's age is checked: ideally the parent is 2–8 weeks into its rise (`inference`), judged by daily averages, not one snapshot.
- [ ] The parent's numbers were read twice, an hour or more apart, if lifetime visits divided by CCU is below 100.
- [ ] A seasonal theme outlives its holiday, or ships as an update to a game that already has players.

## Sources

All accessed 2026-12-28.

- Roblox explore API, `https://apis.roblox.com/explore-api/v1/get-sorts` (device=all, country=all), pulled 07:28 UTC: 28 sorts, of which 26 hold games; 902 games returned details from `https://games.roblox.com/v1/games` (CCU, visits, favourites, created, updated, genre, server size) and `/v1/games/votes`.
- Roblox search API, `https://apis.roblox.com/search-api/omni-search`, first 40 results for 42 format words (07:30–07:34 UTC) and 39 idea words (about 07:40 UTC). Search can include false matches and miss rivals beyond the first 40, so counts are neither an upper nor a lower bound.
- Roblox game-pass and developer-product endpoints for 28 breakout games. Roblox thumbnails API, 168 thumbnails of the 60 largest games, looked at one by one.
- RoWatcher public API, `https://rowatcher.com/docs/api` (tracker peaks, derived from its published current-to-peak ratio), and its weekly reports: https://rowatcher.com/news/roblox-week-in-numbers-2026-w48, https://rowatcher.com/news/roblox-week-in-numbers-2026-w49, https://rowatcher.com/news/roblox-week-in-numbers-2026-w50 and https://rowatcher.com/news/roblox-week-in-numbers-2026-w51; Saturday reports for 5, 12 and 19 December (https://rowatcher.com/news/roblox-hits-17-2m-ccu-as-horror-surges-into-the-holidays) (read; third-party).
- RoStats, December 2026 chart, https://rostats.io/charts/2026-12 (read; monthly averages and peaks to 27 Dec; third-party).
- Bloxodes, "Roblox in November 2026", https://bloxodes.com/stats/reports/roblox-november-2026 (read; hourly heatmap, minutes per visit; third-party).
- Roblox, "The 2026 Roblox Replay", 15 Dec 2026, https://about.roblox.com/newsroom/2026/12/the-2026-roblox-replay-what-players-searched-wore-and-watched-and-what-comes-next (read) `[official]`.
- GEEIQ, "Top Roblox games" (8 Dec 2026 pull), https://geeiq.com/top-roblox-games, and "What will Roblox look like in 2027?" (19 Nov 2026), https://geeiq.com/resources/blog/what-will-roblox-look-like-in-2027 (read; quotes Roblox's Q3 2026 shareholder letter).
- Roblox thumbnail guidance, https://create.roblox.com/docs/production/publishing/thumbnails `[official]`.
- Rolimons, used in November, refused automated reads on this date and was not used. YouTube and TikTok were not measured for this snapshot.
