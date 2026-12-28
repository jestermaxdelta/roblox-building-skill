# Case studies and teardowns (what the hits did, what killed the rest, how to take any game apart)

Twenty-eight teardowns of successful Roblox games (five added for the December 2026 breakouts), the patterns they share counted across the set, the well-known collapses, and a stopwatch method for tearing down any game: a competitor, or your own. Open it at concept time to borrow mechanisms instead of themes, and on a live game to find the gap between your first ten minutes, store and cadence and the games your players compare you with. Every number carries a source and date; other creators' revenue, retention and click-through are not published by Roblox and are never guessed here.

## Start here by level

| Level | Do first | Ignore for now |
|---|---|---|
| Beginner | Run the stopwatch protocol (§1.3) on 3 games in your genre and on your own game; fill the template (§1.6); read the 2 teardowns closest to your idea; apply the copy / change / avoid filter (§1.5) | Revenue estimates, tracker peaks, the pattern counts |
| Intermediate | Build the comparison table (§6 step 3); map economy and price ladder (§1.4); log competitors weekly for 8 weeks (§1.7); check your plan against §3 and §4 | Chasing a trend you cannot ship inside its window (§5) |
| Expert | Use badge ratios as a rough funnel, pass-list history as a pricing log and update stamps as a cadence model (§1.2); decide trend vs durable with §5; run §6 as a quarterly review with experiments | Single-source claims: anything marked unverified is a lead, not a fact |

## Contents

0. How to read the numbers · 1. Teardown method and template · 2. Twenty-eight teardowns · 3. Cross-game patterns, ranked · 4. Failure studies · 5. Trend-chasing vs evergreen · 6. Level-up: use a teardown to fix your own game · Review gate · Sources

## 0. How to read the numbers

- **CCU** = concurrent users (players online at one moment). All "now" figures are single snapshots `[VS]`: **LF-27** and **LF-29** = LihFolk's reads of Roblox's public game, votes and game-pass endpoints on 2026-10-27 (US afternoon) and 2026-10-29 08:06 UTC (off-peak; Halloween platform event running) `[lihfolk]`; **V-7** = the owner's vault snapshot, 2026-11-07 09:40–11:00 UTC (see `market-scan-2026-11.md`); **G-26** = this file's refresh, Roblox's explore, games, game-pass and developer-product endpoints read 2026-11-26 10:01–10:17 UTC (a Thursday, US Thanksgiving morning), with Rolimons tracker peaks read at 10:03 UTC. **G-28** = the December refresh from the same endpoints, 2026-12-28 07:28–07:45 UTC (a Monday of the holiday week), with RoWatcher tracker peaks (`market-scan-2026-12.md`). CCU swings 2–3× by hour and by weekday, so two snapshots of one game differ without anything having changed: games created before 2026 stood at a median 0.63× of their V-7 level in G-26, so read any 2026 game against that, not against 1.0.
- **Peaks** come from third-party trackers (Rolimons, RoMonitor, RoStats, RoWatcher, RoTrends) or press. A tracker's "all-time peak" covers only the period it has been recording `[lihfolk]`. Rolimons gives relative dates for recent peaks ("4 days ago"); those are converted to "about <date>". Where sources disagree, both are given.
- **Prices** are public game-pass lists on the stated date `[VS]`. Developer products (repeatable purchases) are not on the store page; for the G-26 entries they were read from an unauthenticated web endpoint (`apis.roblox.com/developer-products/v2/universes/<id>/developerproducts`) that the Creator Docs do not describe (the documented Open Cloud list needs the owner's key), so it may change without notice. Older entries' product prices are guide-reported and marked.
- **Limits of the evidence.** The LihFolk notes were written from store pages, APIs, press and guides; nobody played the games for them. Loop timings below are therefore press- or guide-reported unless marked otherwise; the same holds for the G-26 and G-28 teardowns (§2.19–2.28), which come from endpoints, store pages, thumbnails and trackers. Many G-26 tracker peaks fall on 21–22 Nov 2026, a weekend when several leaders ran Thanksgiving or Saturday events; no press report confirms them, so treat them as tracker-only. Before acting on a teardown, replay the first ten minutes yourself with §1.3: stores, tutorials and prices change every update.
- **Conflict (peaks):** +1 Speed Keyboard Escape 4.04M (V-7, 19 Sep 2026) vs 7.26M (Rolimons, 18 Jul 2026); Animal Hospital about 564K (V-7) vs 736,948 (Rolimons via GosuGamers) vs 1.3M (RoWatcher, 10 Jul 2026). Rolimons dates three earlier conflicts (read 26 Nov 2026): Fisch 1,273,618 on 18 Oct 2025 (V-7 had 510K); Dress to Impress 1,743,147 on 14 Dec 2024 (press only reported 651K+ in Aug 2024); 99 Nights 14,153,173 on 4 Oct 2025. None of these changes a design decision.

## 1. Teardown method

A teardown is a timed, written play-through of someone's game that ends in decisions. It answers four questions: how fast does the fun arrive, what keeps the loop turning, what is sold and when, and what brings the player back tomorrow.

### 1.1 Choose the set

Study 5–8 games in three tiers `[lihfolk]`: 1–2 **leaders** (what players expect, the polish bar, price norms), 2–4 **peers** of your size and age, ideally launched in the last few months (what is achievable now; the tier most teams skip), 1–2 **adjacent** games that use a mechanic you are considering. For your own game, run the identical protocol on it, on the same phone, the same day.

### 1.2 What you can see from outside

| Source | Gives you | Trust |
|---|---|---|
| Store page | Title tags, description (often the tutorial), thumbnails, icon, genre, server size, created and updated dates, events | `[official]` data, snapshot only |
| Public pass and product lists | Every game pass and price, including off-sale ones; the shape of the price ladder. Developer products are not on the store page, but an undocumented web endpoint listed them on 26 Nov 2026 (§0) | `[VS]`; no sales data; treat the product list as a lead that can vanish |
| Badges | How many players earned each: tutorial badge vs zone-3 badge is a rough funnel (biased: late-added badges count only later players) | `[lihfolk]` `[community]` |
| Creator Hub watchlist | Up to nine games; for games you do not own: like ratio, CCU, updated date, title, owner. Benchmark scorecards for your own game need 100+ DAU and are not a ranking signal | `[official]` `[VS]` |
| Third-party trackers | CCU history, spike days, update days, session and revenue *estimates* | `[community]`; sampled, undocumented methods; never enter credentials |
| Your own play-through | Timings, pop-ups, developer-product prices, UI, feel | The only first-hand source; use a fresh account so progress and personalisation do not distort it |

Never exploit, decompile or use third-party tools to read another game: it breaks Roblox's terms and the method does not need it `[lihfolk]`.

### 1.3 Stopwatch protocol

Start the stopwatch when you tap Play. Use a 3 GB Android phone first, PC second. Write during the session, not after: memory smooths out the friction you are measuring.

| Checkpoint | Record | Why it matters |
|---|---|---|
| **First 60 s** | Seconds to a controllable character; first thing on screen (world, menu, tutorial, pop-up); seconds to first core action; seconds to first reward; what another player's presence taught you; anything you had to read | First-play bounce is a top Recommended For You signal `[official]` `[VS]`; 17 of the 23 games below put the verb inside the first two minutes |
| **First 10 min** | Loop length (seconds per cycle); what differs on cycle 10 vs cycle 1; first upgrade decision; first visible long goal; pop-up count in the first 3 min; minute and content of the first purchase prompt; first "wall" (where progress slows) and how it resolves: grind, social, purchase or skill | The loop and its first escalation live here (loop spec in `core-loop-tuning.md` §1; beat script in `tutorial-and-onboarding.md` §2) |
| **First session** | Session length before you ran out of things to want; currencies seen; every sink and source; every timer; shop tabs and all prices; paid random items and whether odds show before purchase; social touchpoints; the best and the worst moment | Economy, monetisation and social maps |
| **Day 2** | What was waiting (offline income, restock, daily, streak, event); whether you remembered the goal; seconds from join to resuming; what changed on the store page; any notification received | Return hooks; D1 is decided by what you left unfinished and what is waiting |

Then press Shift+F5 (debug stats) or switch on Performance Stats in the client settings for memory and ping `[official]` `[VS]`.

### 1.4 The seven maps

| Map | Write down | Red flags worth noting |
|---|---|---|
| Loop | One sentence "You ___ to get ___ so you can ___"; micro loop (seconds), session loop (minutes), meta loop (days) with a time on each | A menu where a visible journey should be; no change by cycle 10 |
| Economy | Each currency; sources (per minute at minute 5, 30, 120); sinks; gates and their prices; multipliers and how they stack; rebirth terms; trading | One currency doing everything; gates growing faster than income with no new verb |
| Monetisation | Every pass and product with price; class of each (time, capacity, cosmetic, access, power, luck, influence over others); cheapest and dearest item; when and where prompts appear; odds disclosure | Power over other players; luck at the top of the ladder; a prompt before the first win |
| Retention hooks | Timers, restocks, offline income, dailies, quests, seasons, events, collections, unfinished goals; which need a long session and which need a short return | Streak-loss threats; anything that punishes absence |
| Social hooks | Server size; what other players can see of you; co-op roles, trading, voting, theft; friend and private-server bonuses; what works with chat off | Interaction that only harms; nothing to do together |
| UI inventory | HUD elements at spawn (count them); taps from spawn to the core action; shop depth; smallest text; thumb reach; what sits on the top and bottom edges; notification style | A HUD more crowded at spawn than the genre leaders'; modal stacks on join (`ui-input-crossplatform.md`) |
| Technical | Seconds to control on phone; memory and ping; pop-in (streaming); separate lobby and run places; rubber-banding on steals, hits or vehicles; obvious automation by other players; frame drops in a full server | Long first load; client-trusted stats; unbounded player-spawned objects |

### 1.5 Copy / change / avoid filter

| Bucket | Rule | Examples from §2 |
|---|---|---|
| **Copy** the mechanism | Structures nobody owns: a shared visible clock, a price-ladder shape, a first-minute order, a fixed update day | Shared restock, lock timer, "anywhere" passes, per-zone checklist |
| **Change** the expression | Verb, theme, characters, names, UI layout and all art are yours: one new verb, every asset authored in Blender with real collision `[house]`. Near-identical metadata or place files are deprioritised `[official]`; copied UI and art are what the Steal a Brainrot owners sued over (Bloomberg via The Star, 2026-03-25) | Steal a Brainrot → Steal An Egg changed the verb order and theme |
| **Avoid** what breaks house rules or drew the criticism | Power over other players for Robux, paid luck as the top of the store, hidden spend tiers, pay-to-continue at the moment of death without a free path, resets of earned progress, retired-pass scarcity used as pressure | Paid steals, admin-command passes, luck ladders |

### 1.6 Fill-in template

```
TEARDOWN  Game: ________  Tier: leader / peer / adjacent / OWN   Date+hour (UTC): ______
Device: ________  Account: fresh Y/N   Update tag in title/description: ________
Public data: created ____  updated ____  server size __  like ratio __%  CCU now ____ (source ____)
             tracker peak ____ on ____ (source ____)   passes on sale __  cheapest __ R$  dearest __ R$

FIRST 60 S    control at __ s | first screen: world/menu/tutorial/pop-up | first action at __ s
              first reward at __ s | text I had to read: ____ | what other players taught me: ____
FIRST 10 MIN  loop sentence: "You ____ to get ____ so you can ____."   cycle = __ s
              cycle 10 differs from cycle 1 by: ____ | first upgrade at __ min | long goal visible Y/N: ____
              pop-ups in first 3 min: __ (list) | first purchase prompt at __ min: ____ for __ R$
              first wall at __ min, resolved by grind/social/purchase/skill
FIRST SESSION length __ min | currencies: ____ | sources: ____ | sinks: ____ | timers: ____
              rebirth/prestige terms: ____ | trading Y/N, gated by ____
DAY 2         waiting for me: ____ | seconds to resume: __ | store page changes: ____ | notification Y/N

MONETISATION  item | price R$ | class (time/capacity/cosmetic/access/power/luck/influence) | where offered
              ...
              paid random items Y/N; numeric odds before purchase Y/N; rewarded ad placements: ____
SOCIAL        visible to others: ____ | reasons to play together: ____ | harmful interactions: ____
UI            HUD elements at spawn: __ | taps to core action: __ | smallest text OK on phone Y/N
TECHNICAL     memory __ MB | ping __ ms | pop-in Y/N | lobby+run places Y/N | automation seen Y/N
FEEL          best moment: ____   worst moment: ____   bugs/friction: ____

COPY (mechanism): ____     CHANGE (verb, theme, art): ____     AVOID (and why): ____
DECISIONS (max 5, each with the metric it should move): ____
```

### 1.7 Tracking over time

One teardown is a photograph; an 8-week log is a model of how the game is run `[lihfolk]`. Fifteen minutes a week across all tracked games: CCU trend, update shipped (weekday), event, new or retired passes, title tag, thumbnail change. A thumbnail that survives for months is probably winning its personalisation pool; a pass that vanishes was either retired on purpose or failed. Use the log to pick an update day that does not collide with the genre leader's.

## 2. Teardowns

Fields: **Is** (what and how big) · **Loop** (with timings) · **First minute** · **Money** (economy shape and observed prices in Robux, R$) · **Keeps** (retention and social) · **Cadence** · **Spread** · **Risks** · **Lessons**. Unless marked otherwise, facts in §2.1–2.18 are `[lihfolk]` (its notes cite press, trackers and guides) cross-checked against V-7, with "now" figures refreshed in G-26. §2.19–2.23 are this pass's own reads: *measured* = Roblox endpoints or Rolimons on 26 Nov 2026; *guide* = a player guide or wiki, not played first-hand; *inferred* = this file's reading.

### 2.1 Grow a Garden (idle farming; the spike-and-collapse reference)
- **Is:** plant, wait, harvest, sell on your own visible plot. A 16-year-old built it within a few days; Splitting Point's partnership began at about 500 CCU and 10–20K daily users, then it reached about 100K CCU in two weeks and 1M in a month (GamesBeat interview, 2025-09-07). Peak 22.3M on 23 Aug 2025 (press citing RoMonitor; Rolimons agrees); 13.6K (LF-27), 19–28K (V-7), 15.3K (G-26).
- **Loop:** seconds to minutes: check the shared seed shop (restock about every 5 min, guide-reported), plant, harvest, sell. Hours: rare stock, multi-harvest crops, pets. Days: mutated crops (guides: Gold ×20, Rainbow ×50) and weekly event goals.
- **First minute:** you spawn beside your own empty plot holding enough currency for the first seed; the shop is a few steps away; a sprout appears on the click; fast crops ripen in 1–2 min. The whole loop shows in 2–3 min with no tutorial screen.
- **Money:** deterministic base loop with random server-wide weather multipliers on top. Spend is almost all consumable; reported prices 2025–26: season pass 749, level skip 49, cosmetic crate 199 / 575 / 1,699 for 1 / 3 / 10, paid crop steal 37 (guides and press; unverified against the store). The public pass list held one off-sale pass (LF-27).
- **Keeps:** offline growth (the icon text is the promise), the restock as a server-wide moment, weather, live admin events, plots everyone can walk up to.
- **Cadence:** weekly Saturday updates with named themes; two event teams from July 2025. **Spread:** a verb from real life, nothing to learn, rare-mutation clips, the 23 Aug 2025 crossover "admin war" with Steal a Brainrot.
- **Risks:** players called weekly events repetitive by Aug 2025 and the studio acknowledged it; paid stealing drew press criticism; rare pets were resold for real money; under the waiting loop there was little else.
- **Lessons:** (1) make leaving an investment: stamp server time on every growing thing and cap the payout; (2) a shared, visible restock turns a shop into an event; (3) put randomness on top of a dependable loop, never in place of it; (4) a loop built on waiting needs goals that survive a month without new content; (5) never sell an action that takes from another player.

### 2.2 Steal a Brainrot (idle tycoon with theft)
- **Is:** buy units from a shared conveyor, earn per second in your base, steal from the other 7 players. Created 16 May 2025; peak 25.4–25.8M in Oct 2025 (sources differ; Rolimons 25.84M on 11 Oct 2025); 244K (LF-27), 103K (V-7), 24.1K (G-26) with a 722K spike on its 21–22 Nov event weekend (Rolimons): now event-driven; 74.2B visits; 85.1% approval. Estimated $64M of player spending from launch to March 2026 (RoMonitor via Bloomberg via The Star; an estimate of spend, not developer income).
- **Loop:** watch the conveyor, buy the best affordable unit, collect, re-lock the base (about 60 s, +10 s per rebirth, guide-reported); decide whether to leave it exposed to raid someone richer; rebirth resets cash and most units for a multiplier, more slots and a longer lock. A guide puts the first price-tier jump about 8 min in.
- **First minute:** price tags float over every unit on the conveyor, so the economy teaches itself; other players demonstrate stealing by doing it to you.
- **Money:** passes on LF-27: Admin Commands 7,999, VIP 375, 2x Money 299 (older guides list lower prices; the ladder was raised). Gear, lucky blocks and skips are developer products.
- **Keeps:** loss creates attention, and a steal-back is always possible; rare units appear to the whole server at once; scheduled "admin abuse" events; a countdown on the icon itself; concerts and crossovers (12.8M CCU at a January 2026 concert).
- **Cadence:** a named update roughly weekly (Update 44 by early 2026). **Spread:** the verb is the title; clip-ready drama; a meme the audience already knew; the lead developer built the community through Discord, video and live events.
- **Risks:** Polygon called the best items cash-only; power over other players is sold; automation scripts for collecting and stealing; a character was pulled from Sept to Nov 2025 in a licensing dispute; hundreds of clones and at least four lawsuits by the owners; each event peak decays faster than the last (RoWatcher).
- **Lessons:** (1) put the verb in the title and show income as a rate; (2) express risk as a timer anyone can read; (3) let rebirth add safety and slots, not only multipliers; (4) validate every steal on the server: distance, lock state, carry state, cooldown; (5) the theft that makes the clips also makes the 85% rating: protect newcomers and sell no weapon aimed at players.

### 2.3 Steal An Egg (the 2026 remix of the steal loop)
- **Is:** train speed, outrun an egg's guardian, hatch a pet that earns, guard your pen. Created 25 Jul 2026; 7-player servers; peak 14.31M on 19 Sep 2026 (RoStats; V-7 ties it to a crossover); 950K (LF-29), 1.14M (V-7), 706K (G-26, still #1) with a 6.9M tracker spike on its Turkey Takeover event from 21 Nov (Rolimons; event dates from guides); 91.2% approval.
- **Loop:** treadmill raises speed; speed gates biomes; grabbing an egg wakes its guardian; carry it over the safe line; it grows at your pen (10 s to 25 min); the pet pays per second and adds speed. Nests reset every 5 min and events run every 30 min (V-7). Average session about 16 min (Adellion, unverified).
- **First minute:** the treadmill beside spawn makes a number climb at once; the first biome needs almost no speed, so the first grab and chase happen inside a minute, with nothing to read.
- **Money:** public passes X2 Money 399 and X2 Growth Speed 467 (LF-29): self-only multipliers. Products are not visible from outside.
- **Keeps:** two stats: speed is personal and only goes up, money sits in a shared world and can be taken, so a robbed player never feels reset to zero; biome gates as the visible next goal; size and mutation variants keep duplicates worth having.
- **Cadence:** weekly numbered Saturday updates, crossovers and a concert (V-7). **Spread:** a known loop plus one physical skill moment; eggs and pets need no meme literacy; it arrived a year past the brainrot peak, just as the loop's loyal players were looking for a fresh take.
- **Risks:** disappeared from the platform for a few hours on 24–25 Aug 2026 and returned without its scrolling video panel (allthings.how; no Roblox statement found); five more egg titles sat in the top 100 within three months; guide-level odds tables disagree.
- **Lessons:** (1) remix by changing the order and feel of the verb, not the theme; (2) pair a stat that cannot be lost with one that can; (3) an environmental guardian teaches risk before any player does; (4) seven players keeps theft possible without a crowd; (5) do not bolt on a feature that can get the whole game pulled.

### 2.4 Pet Simulator 99 (collection incremental run as a weekly machine)
- **Is:** break, collect, hatch, equip, unlock the next area. Launched 1 Dec 2023 by BIG Games as a sequel that carried pets forward; 79.9K (LF-27), 46–48K (V-7), 86–92K (G-26, its Turkey update week); peak 732,936 on 9 Dec 2023 (Rolimons; RoTrends had 481K); about 95% approval; 10-player servers.
- **Loop:** coins fly in the first ten seconds; first egg in 1–2 min; first coin-priced gate soon after; the newest area always pays most. Nine rebirths at areas 25, 50, 75, 99, 125, 150, 175, 199, 219, each +75% pet strength and no longer resetting progress (guide, Oct 2026). Sessions reported at 111 min (Adellion, unverified).
- **First minute:** starter pets swarm whatever you tap; quest arrows and two rank goals are always on screen.
- **Money:** 13 passes, 175–3,250 (LF-27): Auto Farm 175, Lucky 275, Auto Tap 350, +15 Pets 375, VIP 400, +15 Eggs 625, Ultra Lucky 800, Magic Eggs 1,200, Double Stars 2,400, Huge Hunter 3,250. Five of thirteen sell luck and the top of the ladder is luck on the rarest pet; prices rose over time. Per-world coins plus one global currency (diamonds).
- **Keeps:** rank goals as the daily driver; Huge pets as the chase; a Trading Plaza unlocked only after the first rebirth, so day-one accounts cannot be scammed; a "Potato Mode" for weak phones.
- **Cadence:** Saturdays 5 PM GMT, weekly, numbered (Update 73 on 14 Mar 2026); limited-time events about every two weeks whose pets do not return (RoWatcher, search summary). **Spread:** franchise audience, weekly video topics for creators, physical toys with codes.
- **Risks:** paid luck is the most policy-exposed store shape for a young audience (RoWatcher calls it the platform's most aggressive); the predecessor's NFT sales were refunded in Feb 2023; off-platform sale of rare pets; the predecessor needed duped currency reverted and accounts banned (BIG Games post, search summary).
- **Lessons:** (1) rebirth as an unlock, not a loss; (2) one currency per world resets pacing without taking anything away; (3) gate trading behind progress; (4) a fixed weekly slot is a product in itself; (5) do not copy a luck-led store: under house rules luck is at most a disclosed, timed boost, never the top of the ladder.

### 2.5 Blox Fruits (action RPG grind with a power-item chase)
- **Is:** quest, fight, level, sail to the next island; 42 fruits (power sets) from common to mythical. Created 16 Jan 2019 as "Blox Piece", renamed under copyright pressure; 65.1B visits; 92.3% approval; 12-player servers; peak about 2.77–2.78M on 31 Dec 2024 after the Dragon rework; 127K (LF-27), 325K (V-7), 210K (G-26).
- **Loop:** take an island quest sized to your level, kill N enemies or a boss, spend stat points across five stats, repeat until the next island; level cap 3,000 across three seas (second sea at level 700). The dealer's stock rotates every 4 h on a fixed UTC grid, and a second dealer every 2 h (fan trackers; unconfirmed by the studio).
- **First minute:** choose Pirates or Marines, talk to the quest giver beside spawn, win fights within the first couple of minutes; stat points from level 1 mean a build decision before you understand the game.
- **Money:** six passes (LF-27): Fast Boats 350, 2x Boss Drops 350, 2x Money 450, 2x Mastery 450, Dark Blade 1,200, Fruit Notifier 2,700. Main revenue is fruits sold as products, guide-reported from 50 up to 5,000 for a permanent Dragon. Paid fruits are chosen, not random.
- **Keeps:** one global stock on a clock makes "it is in stock" news that travels through Discord and video within minutes; world spawns and boss respawns; mastery as a second ladder; crews, bounty PvP, trading since 2022.
- **Cadence:** few, large, numbered updates with long teasers; a tracker showed about −40% over 30 days between updates, and a rival shipping weekly is cited as part of the slowdown (RoWatcher, search summary); teasers without firm dates draw criticism. A Fourth Sea "in December 2026" (V-7) is fan speculation: no developer date was found, and a 4 Oct 2026 fan post calls it unsourced (timesaver.gg, search summary). **Spread:** borrowed anime fantasy, tier-list and stock-alert creators, record-setting update days.
- **Risks:** a rework converted paid Dragon fruits into tokens and angered owners; raw power sold in a game with PvP; IP borrowing forced the rename; trading around 5,000 R$ items attracts scams.
- **Lessons:** (1) an identity choice in the first ten seconds costs almost nothing; (2) levels are the floor, a rare swappable power set is the dream; (3) one global timed stock builds a check-in habit with no login streak; (4) write down what "permanent" means before selling it, and let owners keep the old version through a rework; (5) fill the gap between big updates with small dated events.

### 2.6 Brookhaven RP (social sandbox; a stage, not a game)
- **Is:** a town with free houses, cars and outfits for pretend play. Created 21 Apr 2020 by a two-person team; sold to Voldex (announced 4 Feb 2025, about 60B visits then); 88.9B visits; 30-player servers; all-time peak 1,296,208 on 19 Dec 2025 (Rolimons), under the new owner and without one large new mechanic; 334K (LF-27), 438K (V-7), 194K (G-26).
- **Loop:** no scored loop: join friends, claim a house, pick a role and outfit, spawn a car, improvise a scene in a purpose-built building, switch.
- **First minute:** no gate at all. One menu holds houses, vehicles and avatar; a free house and car are yours within a minute or two. The first reward is ownership, not currency.
- **Money:** 18 passes on sale, 35–749 (LF-27): Vehicle Upgrade 35, On Demand Fire 40, Horse Upgrade 85, Penthouse 180, Music Unlocked 199, Premium 320, Land Unlocked 375, Estates 599, House Pets 599, VIP 749. Five passes cost 199 or less; everything sold expands expression or control, nothing sells power. Private servers are sold with a long list of admin powers. A guide reports an event radar for 9 R$ or one rewarded ad.
- **Keeps:** friends, weekly novelty, private servers as a tool for running a community, event hunts that hide collectibles across the existing map (60 pieces, 23 Oct–6 Nov 2026, guide-reported).
- **Cadence:** weekly, typically Fridays, with seasonal events on top. **Spread:** roleplay stories are a natural video format; players join friends in progress.
- **Risks:** the most crowded category on Roblox, so a smaller town loses on every measure; unbounded props and vehicles are a performance and abuse load; free-form hangouts carry rating and safety obligations (`genre-playbooks.md`, social hangout); placeholder passes left public look careless.
- **Lessons:** (1) in a stage game any gate between player and props is friction with no payoff; (2) buildings are scene prompts: each one implies a role; (3) sell scale and control, with several entry points under 200 R$; (4) a mature social game can set records on cadence and polish alone; (5) reuse the map for events instead of building a new area.

### 2.7 Adopt Me! (pet care, collection and trading)
- **Is:** raise pets through care tasks, fuse duplicates, trade. Created July 2017 as family roleplay; pets added mid-2019 made it a giant; peak 1.92M in April 2021 (studio press release; Rolimons 1,884,171 on 16 Apr 2021); 207K (LF-27), 167K (V-7), 125K (G-26); 35-player servers; about 40 staff in 2021.
- **Loop:** a need icon appears, walk to the matching place, get paid and age the pet; six growth stages; four full-grown copies make a Neon, four Neons a Mega Neon (16 copies). Trading sits across everything.
- **First minute:** pick Parent or Baby; collect a Starter Egg that can only hatch a dog or a cat; the first need is always hunger and the sandwich is handed to you. A scripted first success and a safe first roll: randomness arrives only after the player owns something.
- **Money:** only 6 of 24 passes on sale (LF-27): 1.25x Candy Multiplier 50 (event-long), Premium Plots 285, +1 Pet Pen Slot 295, VIP 480, Cozy Home Lure 765, Millionaire Pack 795. Robux-only pets and eggs are products. Shape: a cheap event pass for the first purchase, 285–480 for permanent convenience and status, 765–795 for bundles.
- **Keeps:** fusion gives every duplicate a purpose; event-only and retired pets; one event currency with weekly drops inside each event; trade licences, trade history and unfair-trade warnings since Nov 2020; daily task board (guide-reported).
- **Cadence:** a rolling event calendar; major updates have roughly tripled CCU (V-7). **Spread:** adding one strong meta system (collect, fuse, trade) to an existing social sandbox was worth more than a new game.
- **Risks:** rare pets sold for real money, trust-trade scams, a widely reported A$8,000 child bill (2020); the economy is the product, so a duplication exploit would be fatal; event surges strain servers and data.
- **Lessons:** (1) script the first success and make the first roll impossible to regret; (2) fusion ladders (4 into 1) turn duplicates into goals and reuse art; (3) a 50 R$ event-long multiplier is an honest first purchase; (4) ship anti-scam UI with trading or do not ship trading; (5) do not use retired passes as a pressure lever: real end dates only.

### 2.8 DOORS (co-op horror roguelite)
- **Is:** open 100 doors, learn each entity's rule, survive. Released 10 Aug 2022; press names two developers; 7.96B visits; about 93% approval; 45K during a platform Halloween event (LF-27), 8.6K (G-26); peak 381,720 on 29 Jan 2023 (Rolimons). Best Use of Audio, 2026 Innovation Awards (Roblox newsroom).
- **Loop:** lobby, elevator with friends or strangers, pre-run shop (soft currency buys a flashlight, lockpick or vitamins), run. Fixed set pieces anchor each run: chases near doors 35 and 75, a stealth room at 50 and 100; rooms, items and spawns vary between them. Death returns you to the lobby with currency.
- **First minute:** a walk-in elevator is the party system; cheap scares in the first rooms; a lethal entity within minutes that telegraphs with flickering lights and has one answer (hide). Death is the tutorial: a friendly guide explains what killed you.
- **Money:** three passes (LF-27): event pass 99, cosmetic bundle 299, Admin Panel 499. Revives are Robux-only (30 R$, V-7; one free for new players and for joining the group); currency packs and boosts are products. No paid power, luck or gacha.
- **Keeps:** you improve, the character does not, so newcomers and veterans can share a run; achievements, difficulty modifiers, floors; a feature that lets a streamer's audience interfere with the run.
- **Cadence:** slow and big: Floor 2 arrived two years after launch (30 Aug 2024) and was coolly received by part of the audience (Roonby); mid-size updates and platform events between. **Spread:** screams on video; a wordmark readable at 50 pixels; entity fan culture and merchandise.
- **Risks:** a two-year gap works only on a base replayable hundreds of times; long teasers raise expectations; pay-to-continue at the moment of death needs a free path and a cooldown; a shop tier that appears only after heavy spending is reported by a community wiki (do not build one).
- **Lessons:** (1) teach by failing, then explain; (2) fixed anchors inside random runs give every run a story; (3) one tell and one answer per threat; (4) a tiny store survives parents and press; (5) sell before or after the run, never during a chase, and give revives away generously.

### 2.9 Dress to Impress (round-based social judging)
- **Is:** theme, timed dressing, runway, peer vote, podium. Released 11 Nov 2023 by a teenage-led team; 11.25B visits; 13-player servers; 651K+ after a pop-album collaboration (Aug 2024, NYT), 1.74M on 14 Dec 2024 (Rolimons); 97.7K (LF-27), 66.8K (V-7), 34.9K (G-26).
- **Loop:** the theme is announced in the lobby; dressing ran 360 s in Oct 2024 (Game Rant); each player walks the runway while the rest rate 1–5 stars; the top three take the podium and everyone is paid stars (rank) and cash. A new player has been through the full loop, judged by real people, in about 7 min. A Freeplay mode has no timer or votes.
- **First minute:** you join a server mid-cycle; a theme and a countdown remove the blank page; many items are free.
- **Money:** 14 passes (LF-27): Increased Item Limit 129, Run Faster 149, eight clothing sets at 279–449, Custom Makeup 349, x2 Money 399, VIP 799. No random items, no stats. Sets are a style edge in a judged game; Run Faster is the one pass that changes the competition.
- **Keeps:** a rank ladder built from peer votes; limited-time code items; a story told through seasonal quests that players theorise about between updates; duo mode; collaborations.
- **Cadence:** event-led (a 40-tier Halloween pass in 2026, guide-reported); collaborations in 2024 and 2025. **Spread:** a pose became a TikTok meme; streamers; press around the collaboration.
- **Risks:** a three-hour code item crashed the game when everyone redeemed at once (Dec 2024); peer voting invites friend-boosting and revenge votes; a single round format fell to about a sixth of peak or less despite later collaborations; a 2025 celebrity live event was criticised as less personal than promised.
- **Lessons:** (1) a constraint plus a timer is the best onboarding for a creative game; (2) pay everyone, celebrate three; (3) let players be each other's content and judges, with vote weighting and rate limits from day one; (4) sell sets, not stats; (5) spread any timed drop over a window and load-test the redeem path.

### 2.10 Bee Swarm Simulator (the long-lived solo simulator)
- **Is:** gather pollen with a growing swarm, convert to honey, buy bees and gear. Created 21 Mar 2018 by one developer; 4.63B visits; 95.6% approval; 6-player servers; 30.3K (LF-29), 32.5K (V-7), 45.3K (G-26, one of few games above its 7 Nov level); winter-event peak 264,505 on 29 Dec 2025 (Rolimons).
- **Loop:** claim a hive, swing a tool in a field, fill the backpack, walk home, convert, spend; a bear's quest points at the next purchase. Sessions of 25–31 min are reported for long-lived simulators including this one (Adellion, unverified).
- **First minute:** the first bee hatches as you claim the hive; pollen numbers pop on the first swing; the bag fills fast enough to force the first trip home.
- **Money:** four multiplier passes (x2 pollen, x2 convert speed, x2 ticket chance, one special bee) with no price returned on LF-29; premium currency and items as products.
- **Keeps:** fields gated by bee count, so the collection is also the map key; years of quest lines give a returning player an obvious next step; a slow, visible, permanent hive; secrets the community documents; a yearly winter event (the 2025 one ran from December into March 2026).
- **Cadence:** slow and careful; pace is the community's most consistent complaint, and the latest winter event's quests were criticised as grindy (RoWatcher, search summary). **Spread:** a specific warm fantasy instead of "collect coins"; one consistent voice.
- **Risks:** long droughts between rituals; a paid drop-chance pass is a probability modifier and needs numeric disclosure `[VS]`.
- **Lessons:** (1) let the collection double as the key to new places; (2) quest lines are cheap retention for lapsed players; (3) one annual ritual can carry an evergreen; (4) depth at the top is what "lasting" means; (5) a solo developer's game still holds about 30K CCU eight years on, at the price of slow updates.

### 2.11 Tower Defense Simulator and Anime Vanguards (two store shapes for tower defence)
- **Is:** co-op wave defence from a lobby. TDS: created 5 Jun 2019, 5.05B visits, 94% approval, 9.6K (LF-29), 9.7K (G-26), peak 159,824 on 4 Oct 2025 (Rolimons), 50-player lobby with matches in separate servers. Anime Vanguards (renamed "Vanguards: Embers of Justice" by 26 Nov 2026): released 8 Sep 2024, peak 340,167 in launch week (Rolimons), 96.7% approval on 2.7M votes, average session 48.2 min (Rolimons), 13.6K at check with an 84.5K 30-day peak (LF-29), 8.5K (G-26). For a 2026 anime TD that set its record by relaunching, see §2.22.
- **Loop:** form a party in the lobby, teleport to a match, place and upgrade units as cash flows, beat waves and a boss, earn currency and materials, upgrade or summon, push a harder mode.
- **First minute:** AV gives a guided first summon and an easy first stage that teaches place, upgrade and sell. TDS's group-join reward is +$100 starting cash: it helps the first match rather than adding permanent power.
- **Money:** TDS (LF-29): Sandbox Plus+ 7,999, Hacker 2,249, Engineer 1,690, Mercenary Base 1,350, limited-time towers 499–799, VIP 375, Custom Music 85, emotes 55, plus crates and a battle pass; many retired towers remain on the list off sale. AV: Shiny Hunter 1,299, Cosmetic Recolor 799, Display All Units 599, VIP 299, Extra Unit Storage 149; buying summons with Robux, or with currency bought for Robux, makes them paid random items.
- **Keeps:** mode ladders (story, challenges, raids, infinite) reuse units and maps; episodic content gives the title a reason to change (TDS's title read "[🌙 NIGHT 3]"); long matches are filled with planning.
- **Cadence:** TDS episodic; AV large numbered updates every few months with events and code drops between. **Spread:** anime rosters, tier-list creators, co-op carries.
- **Risks:** paid towers that beat free ones make free players passengers; limited-time towers lean on urgency with a young audience; idle farming with parked towers; many enemies and effects in late waves (`genres/tower-defense.md`).
- **Lessons:** (1) spend effort on information design: range shapes on placement, costs and enemy health always visible; (2) one unit you love and one win in the first minute; (3) new rule sets multiply content faster than new maps; (4) a premium sandbox mode is a high-price item that touches nobody else; (5) keep paid units side-grades and show odds on every paid roll.

### 2.12 Blade Ball (one-input skill PvP)
- **Is:** a homing ball picks a target, the target parries, the ball speeds up; last player standing wins. Created 17 Jun 2023 by two developers; peak 511,924 on 19 Nov 2023; 11K (LF-29), 11.3K (G-26); 93.5% approval; average session about 13 min (Rolimons); 16-player servers.
- **Loop:** rounds of a few minutes; knock-outs pay coins; coins buy abilities and cosmetic swords and effects.
- **First minute:** you often join mid-round and spectate, which teaches the whole game; the first round uses one button, and the difficulty curve is simply the ball's speed.
- **Money:** passes VIP 240, Double Coins 240, Instant Spin 120, Trading Sign 112 (LF-29). In Oct 2023 a knock-out paid 7 coins and the first ability cost about 300, so 80+ games; about 90% of revenue was reported to come from purchases and premium case rolls (Naavik, unverified).
- **Keeps:** short sessions that fit spare minutes; weekly updates in the launch period; a Discord above 500K members (Oct 2023).
- **Cadence:** weekly at launch; seasonal events now hold a 30-day peak near 27K. **Spread:** two finalists trading parries at rising speed is a natural clip; it grew from about 15K to over 100K CCU in three days in Sept 2023, largely through TikTok, with about $1,500 of early ads (Naavik, unverified).
- **Risks:** a slow free earn rate beside purchasable abilities is spending pressure inside PvP; case rolls fall under paid-random-item rules; variable server placement hurt a timing game early; about 98% below peak.
- **Lessons:** (1) one input with rising tempo is the purest onboarding; (2) losses must feel like the player's own mistake: readable tells, timestamped inputs with a capped rewind; (3) effects everyone sees sell cosmetics; (4) in PvP, sell looks, and make abilities earnable at a fair rate with a free rotation; (5) a skill toy without a meta falls as fast as it rose.

### 2.13 Fisch and Fish It (fishing: the original and the simplifier)
- **Is:** cast, play a minigame, catch, sell, upgrade the rod, sail on. Fisch: solo-built, released 5 Oct 2024; 5.07B visits; 57.9K (LF-27), 78.9K (V-7), 56.1K (G-26); peak 1.27M on 18 Oct 2025 (Rolimons). Fish It: created 21 Oct 2024; peak 2,716,766 on 7 Dec 2025 (Rolimons); 58.6K (LF-29), 63.3K (V-7), 67.8K (G-26, above its 7 Nov level); 82.8% approval.
- **Loop:** Fisch: the starter rod is free with zero stats; the next rods cost 300, 750 and 2,000 cash (guide); the reel minigame is the skill layer and size and mutation rolls the luck layer; weather, time of day and season decide which fish bite; each island has a finite bestiary (16 species on the first, guide-reported). Fish It: click to charge, click quickly; auto-equip, quest arrows, islands close together, "1 in X" odds on every fish, AFK auto-fish (sessions about 30 min, unverified).
- **First minute:** Fisch prints its controls in the store description, so players arrive knowing the verb; first catch in under a minute in both.
- **Money:** Fisch (LF-27): Emote Pack 99, Bobber Pack 99, Supporter 169, Enchant Anywhere 239, Double XP 239, Spawn Boat Anywhere 299, Appraisers Luck 299, Sell Anywhere 399, Appraise Anywhere 499: mostly "anywhere" passes that remove a walk. Fish It (LF-29): Small Luck 50, Extra Luck 245, Advanced Luck 545, More Mutations 295, Sell Anywhere 315, VIP 445, Hyper Pack 999: a luck ladder, plus a gacha and battle pass.
- **Keeps:** a per-zone checklist gives the first session an end; world state as a schedule ("it only bites at night in the rain"); crews and group events (Fish It, 2026).
- **Cadence:** weekly, usually Saturday (guides). **Spread:** Fisch proved the genre; Fish It removed friction, displayed odds as spectacle and out-peaked it (2.72M in Dec 2025), climbing during Fisch's weak period. Fishing is up 55% year on year (V-7).
- **Risks:** Fisch's Second Sea (29 Mar 2025) required a high level (200 per Destructoid, 250 per Sportskeeda and PCGamesN), introduced a new currency so everyone restarted, weakened old rods and raised the level cap; players left "by the thousands", an in-game poll drew almost 50,000 voters and a fan wiki says the area was removed on 31 Aug 2025; trading was switched off after that update with no official reason (Sportskeeda); ownership moved to an operator and back within a year (fan wiki). Fish It's luck passes are probability modifiers `[VS]`.
- **Lessons:** (1) put a small skill on top of a luck roll; (2) "anywhere" passes save the buyer a minute and make nobody stronger; (3) never ship an expansion that resets earned progress: let old gear and currency count; (4) poll before you build, not on whether to delete; (5) being first is no moat: a follower that removes friction can take the genre.

### 2.14 Dead Rails (co-op journey survival)
- **Is:** ride a train south through a zombie-infested 1899 desert with friends. Place created 1 Jan 2025 by a studio with many earlier horror games; 6.63B visits; about 93% approval; 16-player servers; peak 1,476,198 on 19 Apr 2025 (Rolimons); 13.4K (LF-29), about 29K (V-7), 10.5K (G-26); V-7 calls it "roguelike variety, now niche". For the 2026 journey-survival successor shape (raft, river, storm), see §2.23.
- **Loop:** the train is home, transport and progress bar at once; fuel and supplies force stops; every stop is a group risk decision under a day and night clock (guide-reported); runs can be lost or finished.
- **First minute:** a one-paragraph premise: one goal, one vehicle, one enemy, one instruction (bring friends).
- **Money:** four passes (LF-29): Tommy Gun 175, Mauser C96 148, Sawed-Off Shotgun 148, +5 Storage 95.
- **Keeps:** roles emerge without a class menu (driver, scavenger, defender); distance travelled is the score.
- **Cadence:** not verified; a tracker page showed −38% over 30 days (RoWatcher, undated). **Spread:** a large YouTuber's video passed 2M views soon after launch and the recommendation system amplified it; a GameAnalytics essay reads this as distribution mattering more than quality once a threshold is crossed, plus novelty layered on familiar play (search summary). The premise fits one thumbnail and a five-second clip.
- **Risks:** paid weapons shift difficulty for free players in mixed groups; players standing and fighting on a moving platform is a hard physics problem (`physics-and-vehicles.md`); long routes with empty stretches; without a persistent meta the audience drifted.
- **Lessons:** (1) make the base itself the progress display; (2) force stops with a resource and a clock so the group has to decide; (3) a premise that fits one thumbnail is distribution; (4) runs need a meta layer (classes, unlocks) to outlast the wave; (5) give every paid weapon a free path.

### 2.15 99 Nights in the Forest (co-op survival; the most durable 2025 hit)
- **Is:** survive nights around a campfire, rescue four children, reach night 99. Began as a week-long jam in March 2025 and launched after about three months, built by three co-creators plus an artist and an animator in New Zealand (DevForum Creator Spotlight, 2025-10-31, which gives a June 2025 launch and a 14M peak); peak 14,153,173 on 4 Oct 2025 (Rolimons; V-7 gives 11.2–14.2M); about 250K mid-2026; 158K (LF-27), 221K (V-7), 151K (G-26); 90.5% approval. Best Survival Game, 2026 Innovation Awards.
- **Loop:** by day, chop, loot, craft and explore; by night, return to the fire and defend (cultists from about day 3); feed resources into the fire for a wider safe radius and into the bench for better recipes; rescues need keys from special enemies and fire levels gate them. Meta: diamonds from chests, badges and a repeatable stronghold buy classes from a rotating daily shop (guide, July 2025: 10 to 500 diamonds).
- **First minute:** an axe, a small sack and an obvious task (wood for the fire); the first night falls within the first few minutes; the monster flinches from a flashlight beam. The environment is the tutorial.
- **Money:** one pass on sale, Decorator 199 (LF-27); earlier class passes are off sale; diamonds are sold for Robux and also drop in play. In co-op, bought power helps your own team.
- **Keeps:** every run is a story with an ending; classes make groups want a mix of roles; the fire is a visible, growing progress object.
- **Cadence:** weekly updates, each preceded by a 45-minute "update party" where the developers play with the community and find bugs; three-part seasonal events with their own currency and class. **Spread:** a mascot readable at icon size; a scary but funny tone for a broad audience; a film deal and a cross-platform collaboration followed.
- **Risks:** long runs on unstable phones need reconnect or checkpoints; tone against the rating; hundreds of clones carrying the name; content "into the thousands" needs strict mesh and instance budgets.
- **Lessons:** (1) put the first scare inside five minutes and make the safe zone visibly grow; (2) one monster, one tell, one counter; (3) sell roles through a currency that can also be earned; (4) build systems first, then pour content on top weekly; (5) of the 2025 mega-hits, the one built on co-op depth kept the highest floor (above 1% of peak against about 0.1% for Grow a Garden).

### 2.16 Restaurant Tycoon 3 and My Small Business (hands-on tycoon and cozy management)
- **Is:** run a business with your own character, then automate it. Restaurant Tycoon 3: a paid-access beta from 2025 by Ultraw Games, six years after its predecessor; tracker peak 67.4K (RoTrends); 8.0K (V-7), 4.2K (G-26). My Small Business: 20.0K with a 44.8–46K peak (V-7; Rolimons 44,878 in early Nov); 15.2 min sessions (V-7); then 992 in G-26, a 98% fall from peak in three weeks despite 95.5% approval and 20.5 min sessions (Rolimons): see §5.
- **Loop:** do the job by hand (design, print, pack and ship, or cook and serve), earn within a minute, hire workers, expand the room, idle income. RT3 sends you into the map for ingredients (farmers' market, supermarket, butcher). My Small Business runs offline income and 6–8 player servers with a plot each (V-7).
- **First minute:** hands on a task in a small 3D space; menu-led managers stay under 1K CCU however deep they are (V-7).
- **Money:** cheap repeatable products carry the format: My Small Business has 39; two rivals have no passes at all (V-7). RT3 sells convenience passes such as auto-collect and precision building, none required to progress (search summary).
- **Keeps:** RT3's stated pillars are activity, creativity and depth; staff, merge tiers and an index stand in for pets; a friend boost.
- **Cadence:** RT3 ships updates sometimes several times a week from player feedback, and its team posts at least two short-form videos a week (Creator Spotlight, 2025-07-25). **Spread:** a sequel audience; price-flip thumbnails; a relatable job.
- **Risks:** decorating raises favourites but shortens sessions (7.9 min in a decorating-led rival, V-7); driving is hard for young players; near-duplicate risk against the format leader (`genres/tycoon-and-cozy-management.md`).
- **Lessons:** (1) the player does the work before a worker does; (2) creativity (layout, menu) gives a tycoon expression as well as numbers; (3) the hiring ladder is this genre's pet collection; (4) repeatable products fit an audience that returns daily; (5) two short videos a week is part of the job.

### 2.17 Tower of Hell (round-based obby)
- **Is:** climb a randomly assembled tower with no checkpoints before the round timer ends. Created 18 Jun 2018; 29.3B visits; 20-player servers; peak 170,829 on 4 Sep 2020 (Rolimons); 29.8K (LF-29), 36.3K (V-7), 16.2K (G-26); 73.6% approval, the lowest in this file.
- **Loop:** climb, fall, restart from the bottom; a new tower each round from a hand-built section library; coins for progress and finishes; shop gear helps for the current round only.
- **First minute:** the first section is clearable on the first try; then you fall and learn the rule by experience; a visible round timer promises that a bad tower is never permanent.
- **Money:** on sale (LF-29): Haunted Bundle 480, Double Coins 195, Halloween Coils Bundle 90; seasonal bundles rotate. Private-server owners can skip rounds, set tower size and lock the shop.
- **Keeps:** procedural variety from hand-made parts; short rounds reset frustration; mastery as status; faster climbers above you as the tutorial.
- **Cadence:** small, safe drops: a new section or a seasonal bundle (updated 10 Oct 2026). **Spread:** "no checkpoints" is a dare, and falling from the top is the most relatable obby clip.
- **Risks:** difficulty divides the audience (see the rating); in a skill game, climbing-aid gear amounts to a soft advantage.
- **Lessons:** (1) difficulty can be the brand if rounds are short; (2) hand-made pieces assembled at random give freshness without generated-level quality problems; (3) offer a shop-locked mode for purists; (4) a low rating does not stop visits, but it costs in a system that weighs retention: choose it deliberately; (5) pick an update unit you can ship in a day.

### 2.18 +1 Speed Keyboard Escape (the +1 format with a skill twist)
- **Is:** every step adds speed; more speed makes the keyboard-themed course harder to control. Created 18 Jan 2026; 22-player servers; 96.7% approval on 10M votes; peak in the conflict note above; 25.0K (LF-29), 33.3K (V-7), 13.1K (G-26); average playtime about 9 min (Rolimons via The Bloxline). Best Party & Casual Game, 2026 Innovation Awards.
- **Loop:** walk and gain speed, attempt the course, fall, notice you are already faster, finish for Wins, unlock themed worlds; treadmills and equipped trails and auras multiply the gain.
- **First minute:** the counter ticks with a key-click sound from the first step; the course is in view from spawn; failing is itself progress.
- **Money:** 64 passes (LF-29): treadmills 79 to 1,199, trails and auras 19 to 2,999, Wins Multiplier x2 95, More Equipped Items 299, Premium Trade Booth 159, Unlock Soundpacks 85. Almost all fixed-price cosmetics or self-only multipliers; no random items on the list.
- **Keeps:** a personal stat that only rises; world themes that change the title suffix; a full server of trails as social proof; purely comparative competition with nothing harmful.
- **Cadence:** a themed world per major update; a concert during the July 2026 surge (figures unverified). **Spread:** the shortest promise on the platform ("always getting stronger"), one sensory theme, launched in the lull after the brainrot wave.
- **Risks:** CCU fell 61.5% from August to September 2026 and the genre is "crowded and fading" (V-7); dozens of near-identical variants; client-reported speed and thin collision at high speed are the standard exploits (`genres/plus-one-evolution.md`).
- **Lessons:** (1) let the stat feed back into difficulty so the number never trivialises the game; (2) a 19-to-2,999 cosmetic ladder gives every budget a purchase without random items; (3) add a movement rule per world, not a bigger number; (4) short sessions suit a system that credits at most 60 minutes per player per day `[official]`; (5) a format game needs its next verb before the clones finish copying the last one.

### 2.19 Throw Food For Animals and Throw a Seed (throw-for-distance collection; the November 2026 surge and its fastest follower)
- **Is:** throw food down a runway; the zone it lands in decides which animal comes to eat it; the animal earns per second on your plot. Created 18 Sep 2026 by Goofy Chupacabra; 5-player servers; Simulation › Tycoon; 467M visits; 94.1% approval; average playtime 16.2 min (measured). 311–324K (V-7) → tracker peak 2.45M during its Thanksgiving event on 21–22 Nov (Rolimons; press has not confirmed it) → 164K (G-26). Throw a Seed (Fish Time Studios, created 7 Nov, seven weeks into the parent's rise) swaps animals for plants: peak 172.9K about 22 Nov, 35.2K (G-26), 93.9% (measured). Format and build plan: `genres/throw-for-distance.md`.
- **Loop (guide):** tap on a power meter at the line (PERFECT adds +19–20 power); the camera follows the food over 10–19 coloured zones while a Luck multiplier climbs on screen; an animal from the landing zone walks up; a counter cycles "1 in X" odds and stops on a card with species, size, mutation and $/s. Place it on the plot (14 slots in the guide's mid-game save) or sell it at 20× its income. Between throws, an auto-rep pull-up bar adds +5 Throw Power per level (a level every 35–45 s around level 270); each bar upgrade doubles XP per rep; 50 foods from Common to Sovereign raise rarity. Rolls: 79.5% no mutation, Rainbow ×20 income; size chain 20% for the first step, +5% per success, capped at 40%; income scales with size^1.8 (AllThingsHow, 14 Nov 2026). Throw cycle about 10–20 s (inferred from guide screenshots, not timed).
- **First minute (guide):** the starter Carrot is equipped, the runway starts beside your plot, the first throw is one tap, and a frog or bunny walks up and is yours. The store description is the whole tutorial in six lines.
- **Money (measured):** two passes: x2 Cash 99, x2 Training Power 149. 53 developer products, 2–12,000: Lucky Throws (one Super Lucky Throw 9; packs 27 to 499), Server Luck 2×/4×/8×/16× at 19/39/79/159, timed training 39–179, cash packs 24–199, eggs 60–799, and named animals sold outright up to Velociraptor 4,400 and Hydra 12,000. Throw a Seed: passes 79–799 including permanent Double Luck 249 and a Rainbow Seed 799 (×15 luck forever), plus 35 products 5–10,000. Server Luck, Lucky Throws and eggs are paid random items; whether full odds show before purchase was not checked.
- **Keeps:** a stat you watch become distance on every throw; a cheap re-roll with a spectacle every few seconds; server-wide banners for rare rolls ("INSANE LUCK! 1 in 220", guide); offline earnings; an Index; a new zone each week.
- **Cadence (Bloxodes' event list):** every Saturday at 06:00–09:00 PT a new map plus a 30–60 min admin event (31 Oct, 7 Nov, 14 Nov), a 27-hour Thanksgiving event from 21 Nov, a winter event on 28 Nov. Throw a Seed runs its events on the same Saturdays. **Spread:** the thumbnail is the whole loop in one frame: player, arc over coloured zone blocks, a rare animal with a "$/s" tag; the icon is a crowned turkey biting a steak (a seasonal swap).
- **Risks:** the format is trivially cloneable: ten weeks after the parent's creation, 31 of the first 40 search results for "throw for animals" were "Throw ___" titles and 23 of those had under 1K players; followers that changed the object (seed, arrow, fishing line) reached 10–36K, name swaps sit under 1K (G-26 search). Shoot Arrows For Animals (created 5 Nov, 29K) copies the thumbnail composition and mirrors most of the parent's developer-product ladder item for item at prices about 3–5% lower (measured), so the parent's store gives no moat either. Paid luck and 12,000 R$ animals sit at the top of the list. The event spike fell 93% within four days (snapshot hour differs).
- **Lessons:** (1) turn the stat into distance the player watches: the training number becomes a flight through visible zones (the vault's "the stat must become a place", borne out); (2) put the roll after a skill moment (the timed tap) so luck feels earned; (3) one tap per cycle and no reading suits a phone; (4) a follower that changes the object and adds one system (Throw a Seed's offline garden) peaked at 173K within 15 days; name swaps stayed under 1K; (5) do not copy the store: under house rules luck is a disclosed timed boost, not a permanent pass, and top animals are earned, not sold for 12,000 R$.

### 2.20 Hyper Realistic Ragdoll (a single-player physics toy with an unlock ladder)
- **Is:** hit, shoot, grab and throw dummies whose body parts react separately: a shot leg limps, a broken leg crawls, a head hit faints; an X-ray Body Scan shows broken bones; revive and repeat. Created 29 Oct 2026 by Emo Playworks; **1-player servers**; Simulation › Physics Sim; Mild with blood and violence descriptors (guide); 74.5M visits; 91.8% approval; average playtime 18.4 min; tracker peak 201K about mid-Nov (Rolimons); 64.9K on 18 Nov 21:37 UTC (GGRecon); 54.5K (G-26).
- **Loop (guide):** knock out dummies → a top-right tracker fills toward the next tool (the Molotov at 20 KOs early; the Katana much later) → each tool gives new reactions on the same bodies. Disasters (Tornado, Tsunami, Meteor Rain, Black Hole, animal raids) break walls, towers and trees with the same physics. The Lab changes map, weather and time, stops time and flies.
- **First minute (guide):** four tools at spawn (Fire Axe, Fists, Pistol, Grenade), keybinds printed on the HUD, a dummy in front of you (G spawns another), the next unlock named with a count.
- **Money (measured):** 17 passes 39–699: category unlocks (All Melee 79, All Guns 99, All Powers 129), Endless Events 299, vehicles 249–549, Everything Pass 699. 146 developer products, 98 of them under 50 R$ (median 39): single tools 9–49, one disaster charge 15–39 with ×3 and ×6 packs, "Try A Tool" 9 R$ for 10 minutes of a locked tool, a 5 R$ "First Boom". Nothing random; nothing reaches another player, because nobody else is there.
- **Keeps:** the unlock ladder; week-long events (windows from 18, 23 and 30 Nov, Bloxodes); dummies that talk back and take orders; a medic role (heal, revive) that turns destruction into a loop.
- **Cadence:** updates within days of launch; weekly events. **Spread:** the icon and first thumbnail show the selling point, an X-ray skull flashing inside a dummy's head on impact; every reaction is a clip.
- **Risks:** a crowded wave: of the first 40 "ragdoll" search results, 17 were above 2K and most were created in Oct–Nov 2026 (G-26 search), several with a blood-drop emoji in the title; blood and violence press against the label and the young audience (GGRecon left a bloody rival out of its list for that reason); a 1-player server has no social growth loop.
- **Lessons:** (1) a reaction system is the content: limb-by-limb damage multiplies every tool, so one system makes 40 tools feel different; (2) a sandbox can carry progression without becoming a grind: a visible count to the next toy; (3) a single-player server is a valid choice for a physics toy (no griefing, no shared physics budget), but plan the friend hook elsewhere; (4) micro-priced spectacle (5–39 R$) beside category passes, with a 9 R$ try-before-buy, gives every budget a purchase without random items; (5) keep the gore cartoon-level if you want Kids and Select reach.

### 2.21 Dandy's World (a co-op horror relaunched as 1.0)
- **Is:** a team of toons descends floor by floor through a facility, finishing extraction machines while "twisted" toons hunt them; 40 playable toons with six stats and an active and passive ability each (wiki). Created 26 Jan 2024 by BlushCrunch Studio; Survival › Escape; 35-player servers; 8.07B visits; 89.0% approval; average playtime 16.3 min. 128K (V-7) → left alpha with "1.0" on 20 Nov 2026, 20:00 UTC (Beebom) → 7-day tracker peak 788.6K about 21 Nov (Rolimons; all-time 866.6K on 18 Apr 2025) → 57.1K (G-26).
- **Loop (wiki):** a run is a descent with no win state, only depth; on each floor, find and complete machines (skill checks), hide or kite twisteds, grab research capsules; a card every odd floor; Duo Machines with two sections. Between runs, Ichor buys toons and trinkets; research on each twisted unlocks trinkets and toons. 1.0 added a harder mode, 10+ floors, a card system, a coordinator NPC and over 10,000 words of lore (Beebom, pre-launch).
- **First minute:** not verified first-hand; the wiki describes a toon pick, a lobby and an elevator to floor 1.
- **Money (measured):** 6 passes on sale, 100–700, all cosmetic or social (profile bundles 100, +2 Sticker Wheels 199, cosmetic packs 200 and 700). 40 developer products 10–1,500: Ichor from 300 for 75 R$ to 5,500 for 1,250 R$, Ambrosia vials 40–360, seasonal event currencies, and a "[Gift]" twin for nearly every item.
- **Keeps:** a research collection per twisted; role choice from the roster; weekly "Toon of the Week" and skin quests; seasonal events with their own currencies (Pumpkins, Baskets, Ornaments).
- **Cadence:** weekly events on Fridays at 12:00 PT (Bloxodes); 1.0, also a Friday, after about 22 months of alpha. **Spread:** a mascot face readable at icon size; a theme song and animated music video for a fictional series.
- **Risks:** relaunch spikes decay in days: 789K to 57K within five days (peak vs a Thursday-morning snapshot); a Duo Machine achievement drew a heavily upvoted complaint that it is unfair to solo players (search summary); co-op horror needs a strict label.
- **Lessons:** (1) a version milestone ("leaving alpha") is a launch date you control: it took a 128K game to about 790K; (2) a relaunch must add systems (a mode, cards), not only floors, because the spike itself lasts days; (3) a roster with stats and abilities gives co-op horror roles without a class menu; (4) give every currency product a gift twin; (5) never gate an achievement on a partner without a solo path.

### 2.22 Anime Crusaders X (a renamed relaunch sets an anime TD's record)
- **Is:** anime tower defence: summon units with gems, six slots plus one Hero, Story, Infinite and Raid modes; traits, relics, evolutions and curses between matches (wiki). Created 7 May 2025 by 32x; 30-player lobby; Strategy › Tower Defense; 145M visits; 98.1% approval on 409K votes; average playtime 46.4 min. Relaunched as "X" with an event on 16–20 Nov 2026 (Bloxodes) and tagged "ANNI P2"; all-time tracked peak 115.0K on 25 Nov (Rolimons, "16 hours ago" at 10:03 UTC) and 104.7K in G-26, #8 on Top Playing Now.
- **Loop (wiki):** lobby → summon → team → match: place units with in-match Yen and upgrade them as waves come; Flying enemies need hill units (ground units deal 33.3%); rewards feed trait rerolls, stat potential, relics and evolutions. Up to three idle units train 25 levels an hour to level 100, offline included. Guidebook tasks pay 500 gems each.
- **First minute:** not verified; the store page promises extra starting gems and rerolls for joining the group and liking (a social reward), and posts new codes at like and favourite milestones.
- **Money (measured):** 4 passes: Unit Storage 99, VIP 299, Display All Units 349, Shiny Hunter 1,299 (the same names and top price as Anime Vanguards in §2.11). 97 developer products 19–12,499, median 599: reroll and cube packs (Trait Reroll ×500 at 12,499), gem packs, named unit bundles 399–9,999, a Thanksgiving pass 799–6,499. Rerolls and summons bought with Robux or Robux-bought gems are paid random items.
- **Keeps:** depth (46-min sessions); offline training; 38 active codes; a battle pass; raids.
- **Cadence:** large dated update events (Christmas 2025, Jan, Feb and Apr 2026, the X relaunch). **Spread:** the icon shows characters that closely resemble famous anime heroes, a borrowed-IP look the house rules forbid.
- **Risks:** 12,499 R$ reroll packs for a young audience; IP resemblance in the art; anime TD is a treadmill of new units.
- **Lessons:** (1) a relaunch with a new name, an event window and an anniversary tag can set an all-time record 18 months in; (2) idle training adds offline progress to a match game; (3) depth, not spectacle, gives 46-min sessions and 98% approval; (4) cap reroll bundles and show odds on every paid roll; (5) original characters from day one.

### 2.23 100 Miles Down the River (co-op journey survival on a raft)
- **Is:** "No one has ever made it to Mile 100": chop trees on the bank, build a raft with friends, push off, stay in the light when the storm and the thing in it come. Created 12 Oct 2026 by "goin with the flow"; 20-player servers; Survival; 25.0M visits; 95.1% approval; average playtime 18.7 min; tracker peak 91.4K about 22 Nov (Rolimons); 23.8K (G-26).
- **Loop (guide):** gather → build → float → defend and repair → mile markers; distance counts only inside one run, so death resets the trip. Runs pay Ember, spent between runs on classes that change the next start. The badge funnel is the difficulty curve: about 3 in 4 players who pass Mile 10 never reach Mile 25, and about 2% of those with the first badge have Mile 100 (AllThingsHow reading badge stats).
- **First minute:** a three-sentence premise, an axe and trees, a raft to build with whoever is there; badges at Mile 1 give a first reward.
- **Money (measured):** one pass on sale, Animal Rescuer 199. 25 developer products, 19 under 50 R$ (median 25): consumables (Bandage 5, Repair Kit 10, Metal Plank 10, Sail 25, Turbo 25), classes (Lumberjack 49, Cook 149, Medic 299), Revive 99, an Axolotl 199, and comic products that act on the monster ("Shrink Stormwalker" 25, "Yeet Stormwalker" 99).
- **Keeps:** every run is a story with an ending; badges reward play style (Untouched to Mile 25, Lone Paddler solo, Lifesaver for five revives, held by about 4% of eligible players); classes give a reason to restart.
- **Cadence:** not verified. **Spread:** the icon is two players paddling a raft under a giant shadow figure in a storm: premise, team and threat in one frame.
- **Risks:** a paid revive inside a run needs a free path and a cap; long runs on phones need reconnects; the premise is easy to copy, and this family already copies openly (100 Days at Sea, 14.6K in G-26, says in its description that it was inspired by 99 Nights in the Forest).
- **Lessons:** (1) a distance counter is both the goal and the score, and marked miles turn the funnel into badges; (2) a one-line dare in the description ("No one has ever made it") is the hook; (3) a shared vehicle makes strangers a team without a party system; (4) cheap consumables (5–25 R$) and classes fit a run game better than passes; (5) comic products aimed at the monster sell fun without selling power over players.

### 2.24 Anime Pixel Legends (a squad RPG takes first place)

- **Is:** summon pixel heroes, build a squad and fight through story, raids and endless waves, "auto or manual". Created 5 Nov 2026 by FairsGames; 24-player servers; RPG › Turn-based RPG; 437M visits; 93% likes; 1.07M (G-28), tracker peak 1.52M.
- **Loop (store page):** fight → summon currency → 90+ heroes from Rare to Divine → awaken, gear, crests → harder stage → World Boss, guild boss, boss rush. Pets, trading and an auction house sit around it.
- **The curve:** an average of 18K in the week of 30 Nov, 669K the week after, above 1M in the week of 14 Dec (RoWatcher). What caused the jump is not known from outside.
- **Money (measured):** 8 passes (Skip Summon Animation 99, 2× Speed 149, Bigger Bag 149, VIP 199, 2× Drops 399) and 90 products: gems 79–999, a starter bundle at 99, extra slots 99–499, skins 399–599, bundles to 1,999, Revive 49. 16th on Top Earning while first on Top Playing.
- **Keeps (hypothesis):** progress continues without skill or attention; a shared boss and guild shop give weak squads a reason to log in.
- **Spread:** thumbnails show one hero before and after ("LVL 1 → 99"), which is the whole promise.
- **Risks:** anime-inspired heroes are an IP exposure; gems that buy summons are paid random items; 90 heroes need a schedule.
- **Lessons:** (1) "that genre does not work on Roblox" is a guess until someone ships it for a phone; (2) flat art probably made a cast of 90 affordable (hypothesis; the team's costs are not public); (3) its passes sell speed and room, not raw power; (4) it ranked first for players online and sixteenth on Top Earning. The charts give neither payer conversion nor revenue per payer, so do not read either from them. Build plan: `genres/hero-collector-rpg.md`.

### 2.25 Chop a Tree and Grow an Egg (a physical job with a risky walk home)

- **Is:** chop fruit trees, run the fruit to your base, feed it to an egg, hatch pets that earn. Created 4 Nov 2026; 8-player servers; Simulation › Tycoon; 98% likes; 199K (G-28), tracker peak 612K.
- **Loop (store page):** chop in 17 zones → carry → others can bonk you and set bear traps → feed the egg → it evolves → hatch → income → train Strength → next zone. 14 mutations; a Christmas map with its own fruit and shop.
- **First minute (from the store page and images; not played):** an axe, a tree and a visible fruit. The verb needs no words.
- **Money (measured):** 10 passes (mounts 199–999, Double Income 399, Bigger Pen 299, Double Inventory 349) and at least 100 products: trails from 19, a x2 offline claim at 32, cash by the hour 45–2,999, a 15-minute Steal Shield at 19, and a gift version of almost everything.
- **Keeps (hypothesis):** each walk home is a small story with a risk in it; the egg changes shape as you feed it.
- **Spread:** first-person hands and an axe biting into the trunk; "START → NOW".
- **Risks:** selling a shield against other players' interference is close to paid protection; keep a free way to be safe.
- **Lessons:** (1) theft works better when only what you carry is at risk; (2) one strong animation can carry the store page; (3) mounts are speed you can see; (4) 36 of 40 "chop a tree" results are under 1K, so this lane is still open for a different material.

### 2.26 Thrift Off! (dress-up becomes a draft)

- **Is:** grab clothes from a shared thrift shop, build the best board, win rounds, keep a collection. Created 29 Nov 2026; 12-player servers; 95% likes; 87K (G-28), tracker peak 125K, 577 visits per player online: a very young hit.
- **Loop (store page):** theme → thrift → board → judged → cash → bigger wardrobe → next round.
- **Money (measured):** 6 passes: Double Theme Vote 79, Big Board 99, Dye Kit 149, Lucky Thrifter 199, 2× Cash 399, VIP 399. 21 products: Starter Pack 59, +1 Minute 59, Pick the Next Theme 59, Restock My Rails 99, themed clothing drops at 129.
- **Spread:** a gloved hand pulling one glowing dress off a rail: the verb, the rarity and the fashion theme in one frame.
- **Risks:** +1 Minute and Lucky Thrifter may help you win a judged round. Fairness recommendation `[house]`: keep paid help out of judged rounds.
- **Lessons:** (1) add scarcity to a creative game and it becomes a contest before anyone votes; (2) let players keep what they made; (3) a new style drop every few days is cheap content; (4) the leader of an old genre can be passed by changing one rule, not the theme.

### 2.27 THE BLEAK (a monster that picks people up)

- **Is:** 2–10 players in a facility; survivors shut the gates, one player is the monster. Created 6 Dec 2026; Survival › 1 vs All; 93% likes; 18 languages; 38K (G-28), tracker peak 81K.
- **Loop (store page):** lobby → one Bleak → gates and containment → caught, thrown or safe → next monster.
- **Money (measured):** Be Next Monster 19, Revive 19, Suit Color 29, coins 25–999, Coin Magnet 79, 2× Monster Chance 199, a taser holster 249, 2× Coins 349, monster skins 199–399.
- **Spread:** thumbnails are staged like the game's own screen, in first person with the key prompt drawn in: "CLICK TO GRAB", "CLICK TO THROW". You know what your hands will do.
- **Risks:** the store page says it is inspired by a known internet horror character: check that licence before building on one. Paid monster turns and a paid taser look like paid role chance and paid power, going by their names; their effect in play was not tested.
- **Lessons:** (1) one physical gag is enough for a launch; (2) translate at launch: 18 languages in the first month; (3) a prompt inside the picture is a tutorial; (4) sell looks for the monster, because everyone looks at it. Build plan and the fair version: `genres/one-vs-all.md`.

### 2.28 Roburbia (role-play that remembers)

- **Is:** suburban family life with babies that grow into toddlers, a preschool, birthdays and homes. Created 14 Jun 2026; 8-player servers; Roleplay & avatar sim › Life; 92% likes; 113K (G-28), tracker peak 155K.
- **The curve:** a monthly average of 7.7K became 67K (RoStats) in the month of the updates that let a child grow up. The game was six months old by then; the timing fits the updates but does not prove they caused it.
- **Loop (store page):** care → first birthday → walking, talking toddler with a personality → preschool, lunchboxes, parties → a better home → share the home and earn coins.
- **Money (measured):** 9 passes 99–299 (Starter Kit 99, Build Slots 149, Architect 199, Happy Baby 249, Club Roburbia 299) and cash packs 49–1,999.
- **Keeps:** something in the world is older than it was yesterday, and it is yours.
- **Risks:** a long content bill per life stage; a hangout framing would make it 16+ (`genres/social-roleplay.md`).
- **Lessons:** (1) in a genre of stages without memory, progress is the new verb; (2) small servers make a neighbourhood; (3) update titles that name a life event ("Toddler Update") explain themselves; (4) a game can break out in month six (hypothesis: because the update changed what it is about).

## 3. Cross-game patterns, ranked

Count = teardowns above (of 23) where the cited evidence shows the pattern. Absence means "not evidenced", not "absent". Codes: GaG, SaB, SAE, PS99, BF, BH, AM, DO, DTI, BSS, TD, BB, FI, DR, 99N, CM (§2.16), ToH, +1, TFA (§2.19), HRR, DW, ACX, 100M.

| # | Pattern | Count | Games | Use it as |
|---|---|---|---|---|
| 1 | The core verb is performed in the first two minutes with no tutorial screen | 17 | GaG SaB SAE PS99 BF BH AM DO BSS BB FI 99N ToH +1 TFA HRR 100M | A gate: no screen before the first action |
| 2 | The visible store sells time, capacity, cosmetics or control, not power over others | 14 | SAE BH AM DO DTI BSS FI(Fisch) 99N CM ToH +1 HRR DW 100M | The default store shape under house rule 3 |
| 3 | Other players are the show: visible plots, status, demonstrations, judges, server-wide rare-roll banners | 13 | GaG SaB SAE PS99 BH AM DTI BSS BB CM ToH +1 TFA | Server size and sight lines are design choices |
| 4 | A collection with rarity tiers is also the multiplier or the key | 13 | GaG SaB SAE PS99 BF AM BSS TD FI +1 TFA DW ACX | Make every duplicate useful (fusion, mutation, map key) |
| 5 | All-time peak to current level is a fall of 85% or more | 12 | GaG SaB SAE BF AM DTI BB FI 99N +1 TFA DW | Budget for the floor, never the peak |
| 6 | A fixed weekly (or faster) update slot | 11 | GaG SaB SAE PS99 BH BB FI 99N CM TFA DW | Pick a weekday you can keep; biweekly kept beats weekly missed |
| 7 | The record came on a scheduled event, crossover, big update, relaunch or holiday | 11 | GaG SaB SAE BF BH AM DTI BSS TFA DW ACX | Treat event days as launches: flags, load tests |
| 8 | Sessions end in an arc (run, round or match) | 10 | DO DTI TD BB DR 99N ToH DW ACX 100M | Gives a reason to restart and a clip |
| 9 | A shared clock everyone can see (restock, stock, round, weather, day and night) | 9 | GaG SaB SAE BF DTI FI DR 99N ToH | Derive it from server time so all servers agree |
| 10 | Loss or danger with a visible counter | 8 | SaB SAE DO BB DR 99N ToH 100M | Timer, tell, safe line, mile marker or short round for every loss |
| 11 | Originated with a team of five or fewer (SaB's figure is an unverified analyst post) | 7 | GaG SaB BH BSS BB FI 99N | Scope is not the barrier; operations after breakout are |
| 12 | Tradable rares brought real-money resale, scams, dupes or a trading shut-off | 4 | GaG PS99 AM FI | Gate trading by progress; ship it last |
| 13 | Monetisation drew press or tracker-analyst criticism | 3 | GaG SaB PS99 | All three sold power over other players or paid luck |
| 14 | Lobby place plus separate run or match places | 3 | DO TD 99N | Party in the lobby, sell before the run |
| 15 | Offline progress as the stated promise | 3 | GaG CM TFA | Strong for idle and management, not universal |
| 16 | Forced change over IP | 2 | SaB BF | Original names and characters from day one |

Reading: patterns 1–4 are close to table stakes; 5 is the honest shape of success; 13 lines up with the stores house rule 3 already forbids. The five November 2026 cases add two things the older set lacked: a relaunch (1.0, a renamed "X" edition) counts as a launch day (pattern 7), and a monetised store can be almost entirely developer products under 50 R$ (HRR 98 of 146, 100M 19 of 25), which only became visible once the product list could be read (§0). The vault's 14-pattern list (`market-scan-2026-11.md`) was coded from current trend hits; this count spans evergreens too, which is why offline income ranks low here and high there. Approval loosely follows tension `[lihfolk]`: 73.6% for Tower of Hell, 79.2% for a 100-player elimination game, 83.1% for a hazard-run brainrot game and about 85% for SaB, against 95–97% for BSS, PS99, +1 and Anime Vanguards. Fish It (82.8%) is a calm game that breaks the rule, so treat it as a tendency; none of it stopped visits.

## 4. Failure studies

| Case | What happened (source, date) | Cause class | Early signal | Prevention |
|---|---|---|---|---|
| Theme-only clone waves | 21 brainrot spin-offs at a median 8.4K CCU; of 40 "Steal a" results 7 above 10K; standalone RNG games fall under 3K fast; dozens of "+1 … Escape" variants (V-7) | Clone fatigue | Parent's 30-day peak under about 10% of all-time; your pitch needs the parent's name | A new verb, own art and place file; see §5 |
| Plants vs Brainrots | 8.65M peak on 11 Oct 2025 (Rolimons) to 2.5K (LF-29) | Loop loyalty, not title loyalty | Each event peak lower than the last | A mechanic per major update; plan the floor |
| November 2026 format churn | Same-hour snapshots: 38 mid-tier games named in V-7 stood at a median 0.27× of their 7 Nov CCU on 26 Nov, against 0.63× for pre-2026 games; 18 of the 38 kept under a quarter: +1 Spider Arm 30.4K → 2.2K, Bug Evolution 29.4K → 2.0K, Bike For Egg 37K → 6.3K, Kukirin Life 29K → 2.1K, My Small Business 20.3K → 992 (G-26 and the parallel market pull, 10:05 UTC) | Format fatigue; 95–98% approval did not protect them | A newer format for the same audience climbing the chart (throw-for-distance, ragdoll) | Plan the next verb before launch; a meta loop that outlives the format (§5) |
| December 2026 format churn | 47 format games named on 26 Nov stood at a median 0.37× on 28 Dec, while 30 established games stood at 1.6×; 19 of the 47 kept under a quarter: Throw Food For Animals 168K → 9.5K, Throw a Seed 35.5K → 0.5K, Shoot Arrows For Animals 29.4K → 0.4K, Ant Evolution 12.9K → 1.3K, Anime Crusaders X 105K → 20K after its event (G-26, G-28) | Format fatigue in a month when the platform grew | The same players trying a newer verb (snipe, chop) | Ship the second verb before week 3; judge a relaunch by its fourth week, not its first |
| DONT SPLASH; Cat Battles | DONT SPLASH: 167K peak about 5 Nov to 12.2K, 85.2% approval, 7.5 min average playtime; Cat Battles: 100K on 24 Oct to 1.3K, 73.2%, 7.8 min (Rolimons; G-26) | Single gimmick with short sessions | Average playtime under 10 min in the first week | A second activity and a progression layer before pushing events or ads |
| Kick a Lucky Block; Animal Hospital | 1.7M (23 May 2026) to 13K in about five months (V-7); Animal Hospital peaked at 0.56–1.3M (sources conflict), won Best New Game and three more awards on 12 Sep 2026 (Roblox newsroom) and sits at 18–21.5K (V-7; RoWatcher) | Single gimmick | Session length shrinking; the second week of play repeats the first | A meta loop before launch; a second verb by week 4 |
| The Forge | About 1.05M (Dec 2025) to 3.2K (Oct 2026) (Adellion via LihFolk); one blog says updates stopped and communication went quiet (Roonby, 2026-07; single weak source) | Update drought | No update stamp for weeks; silent community channels | A cadence you can keep; say when the next update is |
| Fisch, Second Sea | See §2.13: level gate, new currency, weaker old gear, higher cap, then polls and removal | Progress reset | Design doc contains "new currency" and "old items rebalanced" together | Old progress counts; staged rollout; concept poll first |
| Blox Fruits and DOORS gaps | About −40% in 30 days between updates; Floor 2 after two years, coolly received | Long silent gaps, over-teasing | Teasers without dates | Small dated events between large updates; announce what you can date |
| Grow a Garden | Event fatigue by Aug 2025; paid crop steals; more than 99.8% below peak | Treadmill without depth; pay-to-interfere | "Repetitive" in feedback; refund and parent complaints | Systems before content; nothing bought can take from a player |
| Steal a Brainrot | Character pulled Sept–Nov 2025 (licensing); automation scripts; 85% approval | Borrowed IP; client trust; paid power over others | A meme creator or agent surfaces; scripted steals | Own characters; server-validated steals; no paid weapons |
| Steal An Egg | Offline for a few hours on 24–25 Aug 2026; a video-feed panel was gone on return (allthings.how; no official statement) | Risky feature | A feature outside the tested content rules | Review anything that streams or embeds external media |
| Toilet-themed tower defence | The category leader was reported taken down after a copyright complaint from the source series' creator (guide sites; cause and date unconfirmed) | Whole game built on someone else's IP | The title contains another property's name | Format yes, names and characters no |
| Dress to Impress | Three-hour code item crashed the game (Dec 2024); live event criticised (2025) | Load spike on a timed drop; over-promise | A single redeem window for the whole audience | Stagger, queue, load-test; describe events exactly |
| Pet Simulator X | NFT purchases refunded (Feb 2023); duped currency reverted and accounts banned (BIG Games post) | Real-money adjacency; dupes | Items gaining cash value off-platform | Session-locked atomic trades (`data-and-purchases.md`); no cash-value features |

Dupe incidents: this pass found no verified 2025–26 case of a top game's economy collapsing from duplication. Search results are dominated by scam "dupe script" pages, which are themselves a threat to your players. The risk is still real wherever items trade (pattern 12).

Level-up: symptoms → likely cause → fix

| Symptom on your live game | Likely failure class | First fix |
|---|---|---|
| CCU halves within 3–4 weeks of each update | Content treadmill without depth | One system with long goals (collection, fusion, roles) before more content |
| Rating sliding under 85% | Loss without counterplay, or pay-to-interfere | Lock timers, grace periods, remove paid harm |
| Spike on update day, then a crash and data errors | No load plan | Flags, staged rollout, queue the hot remote (`engineering-architecture.md`) |
| Veterans quit after an expansion | Progress reset | Restore the value of old gear; convert, never delete |
| Impressions fall while metrics hold | Near-duplicate metadata | Unique title, thumbnails and place file (`analytics-and-discovery.md`) |

## 5. Trend-chasing vs evergreen

The vault's lifecycle model (inference, V-7): a mega-hit peaks 7–8 weeks after launch, holds 2–5 months on weekly updates, then falls 90–99% to a 50–300K floor; a format hit peaks at 0.5–4M and loses 90%+ in 1–4 months; a clone that ships during the parent's rise can pass 1M (Break and Steal an Egg: launched about 6 weeks in, 1.31M peak, 129K on 7 Nov, 57K in G-26); a clone after the peak settles at 4–32K; a remix with a new action reaches 0.4–5M; durable games are co-op or skill-based with real depth.

What 7–26 Nov 2026 added (measured, G-26 against V-7 and Rolimons): **format waves now turn in 3–6 weeks.** The +1, egg-journey and cozy-management leaders of 7 Nov kept a median 0.27× of their CCU in 19 days against 0.63× for pre-2026 games (§4), while the next formats (throw-for-distance §2.19, ragdoll sandboxes §2.20) rose for the same audience. A follower that changed the object inside the parent's rise still worked: Throw a Seed, created seven weeks after Throw Food For Animals, peaked at 173K in 15 days. A third path appeared for live games with depth: a dated **relaunch** (Dandy's World 1.0: 128K to about 790K; Anime Crusaders X: an all-time record 18 months in) gives a spike of days, so it must ship systems, not only content.

What December 2026 added (measured, G-28): **the holiday lifts what already has history.** Old games with something to work toward took the gains (Murder Mystery 2 8×, Bee Swarm Simulator 4.5×, Fisch 3.7×), while format games shrank through the busiest weeks of the year. New number ones still appear, but from depth (Anime Pixel Legends, §2.24) or from a new physical verb (§2.25). November's two relaunch records were spikes: Anime Crusaders X was back at 20K a month later; Dandy's World held 90K.

**Conflict:** the vault puts the clone window at 2–8 weeks into the parent's rise; LihFolk derives 2–6 weeks. Both are inferences from the same public curves and nobody has measured it. Use "inside the first two months of a visible rise, earlier is better", and do not treat either number as a deadline you can plan to the day.

| Question | Trend remix | Durable or evergreen |
|---|---|---|
| What you are betting on | An audience already loyal to a loop | A fantasy and depth that outlast a wave |
| Build time under house rules | Weeks, only with your own format kit (below) | Months |
| Typical session (trackers, unverified) | 9–16 min | 25–48 min |
| Expected life | Weeks to a few months; a floor of 1–10% of peak if you keep updating | Years, with event swings of 2–5× |
| What decides it | Timing, one new verb, first minute, weekly events | Meta loop, co-op or skill depth, cadence kept for 6+ months |
| Main risks | Missed window; near-duplicate deprioritisation; lawsuits over copied UI and art; clone below you within weeks | Slow start; cadence burnout; one bad expansion |
| Evidence in §2 | SAE, +1, Fish It (out-peaked the original), Throw a Seed (§2.19) | 99N, BF, BH, BSS, Fisch, Anime Vanguards, Anime Crusaders X |

Honest risks of a fast clone:

- **You are probably late.** By the time a trend is obvious on the charts, the leader has months of content. Followers that were not first or second peaked one to two orders of magnitude lower `[lihfolk]`.
- **The platform filters copies.** Games whose metadata and place files closely resemble existing games are no longer prioritised for recommendations `[official]`; Roblox's own advice is to add your own spin.
- **Copying expression is the legal risk.** Mechanics are generally free to use; UI layout, art and names are what the Steal a Brainrot owners sued over (at least four suits since Nov 2025, Bloomberg via The Star). Not legal advice.
- **New games reach older players first.** The 100-play gate (250 until 19 Nov 2026) before Kids and Select audiences `[VS]` (`market-scan-2026-12.md`) puts weeks between a launch and the core 9–15 trend audience.
- **House rules make a 7-day clone impossible.** **Conflict:** LihFolk's trend-game skill plans a 7-day build from reusable templates and its own asset pack. Under house rule 1 every visible asset is authored in Blender with real collision, so that plan does not apply here. `[house]` The compliant version is a **format kit** built before any trend: your own server-authoritative codebase (plots, income per second, rarity tables, rebirth, timers, receipts) and your own Blender kit (plot, pads, pedestals, UI frames, VFX). A remix is then a new verb, a new theme mesh set and tuning, not a new game.
- **Spikes with short sessions fade fastest.** Approval of 90%+ with 25–30 min sessions predicted longevity better than spike size (Adellion via LihFolk, `[community]`). **Conflict (26 Nov 2026):** across 43 games created Aug–Oct 2026 with a 30-day peak above 30K, approval did not predict who kept players (most were above 90%; My Small Business at 95.5% and 20.5 min sessions fell 98% from peak), and longer average playtime helped only weakly (Rolimons; this file's count). Under 10 minutes is still a warning (DONT SPLASH, Cat Battles, §4); 90%+ and 20+ minutes is necessary, not sufficient, when the whole format is fading.

Decision rules:

1. Chase a trend only if all four hold: the parent is still rising and under about 8 weeks old; you can state one new verb in a sentence and show it in the thumbnail; your format kit makes a playable build possible in about 2 weeks `[house]`; you have a plan for the first 100 engaged 16+ plays.
2. If the parent has peaked, do not reskin. Either remix the loop with a new verb for the same audience (Escape Tsunami about 5M; Steal An Egg 14.3M a year after the original) or go durable. In Nov 2026 "peaked" arrived within 3–6 weeks of a format's first hit, so check the parent's 7-day trend, not its age.
3. Choose durable when the team can keep a cadence for six months and the idea has co-op roles, skill, or a collection deep enough to survive a month without content.
4. Whichever you choose, write the floor plan now: what the game is at 5% of its peak, and whether that still pays for weekly updates.
5. For a live game with depth, a dated relaunch (1.0, a renamed edition, an anniversary part) is a launch: announce the date, ship a new mode or system with it, and plan for the spike to last days (§2.21, §2.22).
6. Never use another property's characters or name, a competitor's UI layout, or a title built from a competitor's name.

## 6. Level-up: use a teardown to fix your own game

1. **Pick the comparison set** (§1.1): the games your players would otherwise be in. Check Creator Analytics → Acquisition → Home Recommendations for the similar experiences Roblox groups you with `[official]` `[VS]`, and add up to nine to a watchlist.
2. **Run the same protocol on all of them and on your own game** (§1.3), on the same phone, with fresh accounts, in one sitting per game.
3. **Build the gap table.** Rows: seconds to control; seconds to first action; seconds to first reward; pop-ups in the first 3 min; minute of first purchase prompt; loop length; minute of first wall; cheapest item; number of items under 200 R$; update weekday; days since last update. Columns: each competitor, then yours. The first-minute gap is usually larger and cheaper to close than any content gap `[lihfolk]`.
4. **Sort every gap into one of five bins:** table stakes you lack; first-minute fixes; store and price shape; cadence and timing; a gap nobody fills (your positioning). Discard anything that fails §1.5.
5. **Write at most five changes**, each as: change → metric it should move → size of the move you expect → how you will measure it. Route them: loop changes to `core-loop-tuning.md` §5–6, store changes to `monetization-and-policy.md`, cadence to `liveops-quests-retention.md`, everything through the safe-change protocol in `audit-existing-game.md` §9.
6. **Ship behind a config or experiment**, one change per metric, never on the leader's update day.
7. **Re-run the stopwatch on your own game two weeks later** and update the table. Repeat quarterly; the leaders will have moved.

| Symptom in your game | Study these teardowns | Look at |
|---|---|---|
| High first-play bounce, low D1 | §2.1, §2.3, §2.12, §2.18, §2.19 | Seconds to first action and reward; what the spawn point shows |
| Sessions under 10 min | §2.15, §2.11, §2.10, §2.23 | Run arcs, mode ladders, quest lines |
| D7 collapses | §2.5, §2.13, §2.4 | Shared stock clocks, world state, rank goals |
| Store ignored | §2.6, §2.18, §2.13, §2.20 | Entry items under 200 R$, cosmetic ladders, "anywhere" convenience |
| Rating under 85% | §2.2 vs §2.3, §2.17 | Where loss has no counter; what is sold against players |
| Spike then crash on updates | §2.5 vs §2.6; §2.21 | Big-and-rare vs small-and-weekly |
| Nobody plays together | §2.8, §2.9, §2.15 | Walk-in parties, peer judging, complementary roles |
| Trading scams, inflation | §2.7, §2.4 | Trade gating, warnings, fusion sinks |

## Review gate

- [ ] Every number in the teardown has a source, a date and an hour or "snapshot" label; conflicts are stated, not averaged.
- [ ] The first ten minutes were played first-hand on a phone with a fresh account and a stopwatch; nothing was exploited or decompiled.
- [ ] All seven maps are filled; developer-product prices were recorded in-game, not assumed.
- [ ] Copy / change / avoid is written, and nothing in "copy" is a name, character, UI layout or asset.
- [ ] Nothing adopted sells power over other players, paid luck as the top of the store, hidden spend tiers or progress resets.
- [ ] A trend decision passes all four tests in §5 rule 1, with one new verb and Blender-authored art; otherwise the plan is a remix or a durable game.
- [ ] The floor plan exists (the game at 5% of peak).
- [ ] The output is at most five changes, each tied to a metric and shipped behind a config or experiment.
- [ ] The same protocol is scheduled again after the change and each quarter.

## Sources

Accessed 2026-11-10. News and tracker sites could not be fetched then; those entries are WebSearch summaries only and stay marked "(search summary)". The two DevForum creator spotlights and the docs were read on 2026-11-11.

- LihFolk Vault V2 (CC BY 4.0, https://github.com/lihfolk-cy/v2-vault): `32 Case Studies of Top Roblox Games/` (Start Here; Case Study - Grow a Garden, Steal a Brainrot, Pet Simulator 99, Blox Fruits, Brookhaven RP, Adopt Me, Doors, Dress to Impress, Fisch, 99 Nights in the Forest, Dead Rails, Tower Defense Simulator); `59 Viral and Trend Game Teardowns/` (Start Here; Viral Game Anatomy - Hooks, Loops and Timing; Teardown - Steal An Egg, +1 Speed Keyboard Escape, Bee Swarm Simulator, Tower of Hell, Sol's RNG, Fish It, Plants vs Brainrots, Escape Tsunami for Brainrots, Ink Game); `60 High-Craft Game Teardowns/` (Start Here; What Craft Looks Like on Roblox; Teardown - Blade Ball, Anime Vanguards); `27 Marketing and Growth/Competitor Analysis Method.md`; `skills/roblox-trend-game/SKILL.md` and `references/trend-games-research.md` (read)
- Owner's vault: `references/market-scan-2026-11.md`, `references/market-research-v2-raw.md` (read)
- https://github.com/Roblox/creator-docs/blob/main/content/en-us/production/analytics/index.md (read; watchlist of nine games, public stats shown, 100+ DAU benchmarks)
- https://github.com/Roblox/creator-docs/blob/main/content/en-us/discovery.md (read; first-play bounce, 60-minute playtime cap, non-unique games, "add your own spin")
- https://github.com/Roblox/creator-docs/blob/main/content/en-us/performance-optimization/identify.md (read; Shift+F5, Performance Stats)
- https://gamesbeat.com/janzen-madsen-interview/ (read 2026-11-11; Grow a Garden origin and growth)
- https://www.thestar.com.my/tech/tech-news/2026/03/25/robloxs-hit-game-steal-a-brainrot-battles-its-many-imitators (read 2026-11-11; Bloomberg story: at least four lawsuits, US$64M spend estimate from RoMonitor)
- https://www.pcgamer.com/games/a-brainrot-themed-roblox-game-is-taking-a-brainrot-themed-fortnite-game-to-court-for-being-a-copy/ (search summary)
- https://allthings.how/steal-an-egg-roblox-ban-why-it-happened-and-how-it-returned/ (read 2026-11-11; 24–25 Aug 2026 removal, no confirmed cause)
- https://devforum.roblox.com/t/creator-spotlight-the-story-behind-99-nights-in-the-forest/4036940 (read; week-long jam, three-month build, team of three plus an artist and an animator, 45-minute "Update Party" before each weekly update)
- https://devforum.roblox.com/t/creator-spotlight-how-ultraw%E2%80%99s-love-for-food-became-a-trending-tycoon/3840933 (read; Restaurant Tycoon 3 pillars, paid-access beta, cadence, video output)
- https://rotrends.com/game/7094518649/Restaurant-Tycoon-3 (search summary; tracker peak)
- https://about.roblox.com/newsroom/2026/09/2026-roblox-innovation-awards (read 2026-11-11; 2026 winners, four awards for Animal Hospital) and https://www.pockettactics.com/roblox/innovation-awards-2026 (search summary)
- https://www.netinfluencer.com/roblox-crowns-animal-hospital-sweep-at-2026-innovation-awards/ and https://rowatcher.com/games/10148749921/animal-hospital-anomaly (search summary; awards, peak and decline)
- https://destructoid.com/roblox-fisch-second-sea-removed (read 2026-11-11; level 200 gate, vote of almost 50,000 on 7 Apr 2025), https://www.sportskeeda.com/roblox-news/why-trading-disabled-fisch-possible-reasons-explored, https://progameguides.com/roblox/cursed-seas-or-cursed-update-the-future-of-fisch-second-sea/ (search summaries; Second Sea backlash, polls, trading disabled)
- https://www.gameanalytics.com/blog/dead-rails-and-the-hit-makers-formula and https://rowatcher.com/games/7018190066/dead-rails/dying (search summaries)
- https://rowatcher.com/news/pet-simulator-99-inside-roblox-s-most-aggressive-monetization-machine and https://www.biggames.io/post/pet-simulator-x-hellish-update (search summaries)
- https://rowatcher.com/games/994732206/blox-fruits/dying and https://rowatcher.com/news/blox-fruits-vs-sailor-piece-which-anime-rpg-is-actually-growing-faster-in-2026 (search summaries; −40% over 30 days, update cycle)
- https://rowatcher.com/news/bee-swarm-simulator-how-one-developer-built-a-roblox-empire-that-won-t-quit (search summary)
- https://rowatcher.com/news/sol-s-rng-and-the-luck-based-game-craze-why-players-keep-rolling (search summary; RNG clones fade within months)
- https://roonby.com/2026/07/10/9-roblox-games-that-are-big-and-flop-downfalls-of-the-most-popular-games/ (search summary; The Forge, single weak source)
- https://gamertweak.com/what-happened-toilet-tower-defense and https://www.game.guide/why-was-toilet-tower-defense-deleted-on-roblox (search summaries; reported takedown, unconfirmed)
- https://app.mergerlinks.com/transactions/2025-02-04-brookhaven (search summary; acquisition)
28 Dec 2026 refresh (G-28; accessed 2026-12-28): Roblox explore, games, votes, game-pass, developer-product and thumbnail endpoints; RoWatcher API and weekly reports; RoStats December chart. Links and method: `references/market-scan-2026-12.md` §Sources. The five December games were not played for these teardowns.

26 Nov 2026 refresh (G-26; accessed 2026-11-26; raw pulls kept in the research scratch folder `data/genres/`):

- Roblox endpoints (measured, 10:01–10:17 UTC): `apis.roblox.com/explore-api/v1/get-sorts` (Top Playing Now, Top Trending, Up-and-Coming), `games.roblox.com/v1/games?universeIds=` (playing, visits, favourites, created, server size, dashboard genre), `apis.roblox.com/game-passes/v1/universes/<id>/game-passes?passView=Full` (the older `games.roblox.com/v1/games/<id>/game-passes` returned errors that day), `apis.roblox.com/developer-products/v2/universes/<id>/developerproducts` (undocumented; the documented Open Cloud list is https://create.roblox.com/docs/cloud/reference/features/developer-products, read), `apis.roblox.com/search-api/omni-search` (first-40 counts), thumbnails API (icons and first thumbnails viewed, not copied)
- https://www.rolimons.com/game/<placeId> pages for about 190 games (read 10:03–10:17 UTC; all-time, 30-day, 7-day and 24-hour peaks, average playtime, rating)
- https://www.ggrecon.com/articles/roblox-top-games-didnt-exist-before-october/ (read; 19 Nov 2026: 30 of 99 Top Playing Now games created in Oct–Nov, chart read 18 Nov 21:37 UTC) and https://www.ggrecon.com/articles/fastest-growing-new-roblox-games-november-2026/ (read; 2 Nov 2026 visits-per-day ranking)
- AllThingsHow guides (read): https://allthings.how/throw-food-for-animals-food-and-zone-guide-prehistoric-forest-to-deep-waters/, https://allthings.how/throw-food-for-animals-mutations-every-chance-and-income-multiplier/, https://allthings.how/throw-food-for-animals-sizes-and-mutations-odds-and-income/, https://allthings.how/throw-food-for-animals-mutation-guide-throw-power-training/, https://allthings.how/hyper-realistic-ragdoll-guide-controls-and-how-body-damage-works/, https://allthings.how/roblox-100-miles-down-the-river-how-to-reach-mile-100-and-every-badge/
- Bloxodes wikis and event lists (read): https://bloxodes.com/wiki/throw-food-for-animals, https://bloxodes.com/wiki/throw-a-seed, https://bloxodes.com/wiki/hyper-realistic-ragdoll, https://bloxodes.com/wiki/dandys-world, https://bloxodes.com/wiki/anime-crusaders-x
- https://beebom.com/dandys-world-1-0-release-time-countdown/ (read; 1.0 date and contents, written before launch)
- https://timesaver.gg/blog/blox-fruits-fourth-sea (search summary; no official Fourth Sea date)
- Not confirmed: the cause of the many tracker peaks dated 21–22 Nov 2026 (several games ran Thanksgiving or Saturday admin events that weekend; no press report of the peaks was found); first-minute timings for Dandy's World and Anime Crusaders X; team sizes behind the five new cases.
- No evidence found: a verified 2025–26 dupe-driven economy collapse in a top game; an official explanation for the Steal An Egg removal; session agendas or post-mortem talks from RDC 2026; developer-authored post-mortems for Doors, Dead Rails, Blade Ball or Dress to Impress.
