# Monetization and policy

Plan a Roblox shop, price products, time offers and check the rules for passes, subscriptions, ads and paid random items.

Open it when you write a product plan for a new game, or when a live game has a monetisation symptom (jump to "Level-up"). Distilled from knowledge-base sections 3.6–3.8 and 1.6.5; platform facts re-read on 2026-11-11 in `Roblox/creator-docs` (commit of 2026-11-10), the live docs, the staff DevForum announcements and the Roblox Community Standards, and updated on 26 Nov 2026 against the docs commit of 2026-11-25 (pass free trials, paid-access demo mode, rewarded-video changes, the Content Ratings Questionnaire). The house rule is "push microtransactions heavily, but never invasively"; non-invasive wins every conflict. Tags: `[official]` Roblox docs, `[community]` forum/press/third-party (heuristic), `[VS]` version-sensitive (re-check https://create.roblox.com/docs), `[house]` house estimate, `[lihfolk]` adapted from LihFolk Vault V2 (CC BY 4.0; rules of thumb from its reference project unless stated).

## Start here by level

| Level | Do these | Ignore for now |
|---|---|---|
| Beginner | Pick 5–8 rows from the house default set. Read every price with `GetProductInfoAsync`. Grant only in the receipt handler. No offer before the first win and 10 minutes. No paid random items until you can show odds. | Subscriptions, premium currency, ads, experiments |
| Intermediate | A four-rung ladder that passes the value tests. The offer gate and timing map. Managed Pricing and the platform Shop. Two or three rewarded-video placements. Full odds disclosure with the PolicyService gate. A purchase log. | LTV models, webhooks |
| Expert | Payer segments and a repeatable top rung. Elasticity tests with guardrails, cannibalisation and pull-forward checks. Refund webhooks and a clawback policy. Cohort LTV and ad payback. Season-pass arithmetic. | — |

Terms: **conversion** = paying users ÷ daily active users (DAU); **ARPPU** = revenue per paying user; **ARPDAU** = revenue per daily active user; a **rung** is one price band of the ladder; a **paid random item** is anything random reached with Robux, directly or through a currency Robux can buy.

Contents: Catalogue · Benchmarks, segments and unit economics · Default product set · Price ladder by genre and ladder tests · Offer and shop playbook (timing map, honest timers) · Price elasticity and experiments · Rewarded video · Gifts · Refunds and purchase support · Policy · Anti-patterns · Level-up table · Review gate · Sources.

Related: economy-and-progression.md (currency design, sinks, the paid-multiplier cap); gameplay-systems-cookbook.md §3 Shop and §24 Server-wide events and boosts (implementation); data-and-purchases.md (ReceiptService, passes, gifts); ui-design-figma.md (shop screen recipe); liveops-quests-retention.md (season pass missions, social rewards).

## Fast routes

For a common task, read only these sections, in this order; the last one is the gate to pass. §N is the section numbered N in that file; quoted names are exact headings (trailing `[tags]` omitted).

| Task | Read |
|---|---|
| What to sell | "The house default product set", "Price ladder and product mix by genre", "Policy: what is banned and what must be disclosed"; `genres/<genre>.md` "Monetisation set that fits"; `templates/monetization-product-plan.md` "Product set", "Ladder check", "Policy checklist for this plan"; this file "Review gate" (about 201–204 lines) |
| Nobody buys (live) | "Level-up: monetisation symptoms → likely cause → fix", "What the numbers say (benchmarks, 2025–2026)"; `analytics-and-discovery.md` "Benchmarks: one table"; this file "The house default product set", "Price elasticity and experiments"; `templates/monetization-product-plan.md` "Mode and baseline"; this file "Review gate" (about 173 lines) |
| Starter pack, offers, shop | "Offer and shop playbook (house rule: never invasive)", "Anti-patterns and the reason each is banned"; `templates/monetization-product-plan.md` "Offer timing map", "Offer gate configuration (Configs keys)"; this file "Review gate" (about 193 lines) |
| Set or change prices | "Price ladder and product mix by genre", "Price elasticity and experiments", "What the numbers say (benchmarks, 2025–2026)"; `economy-and-progression.md` "Pricing soft currency against Robux", "Paid multipliers and the curve", "Hard currency or direct Robux prices?"; `templates/monetization-product-plan.md` "Ladder check"; this file "Review gate" (about 201 lines) |

## Catalogue of monetization surfaces

| Surface | Rules and limits `[VS]` | Use for |
|---|---|---|
| Game pass | One-time, non-transferable. 5-day payout hold. Regional pricing on by default. Free trials (opt-in per on-sale pass, shown to players in the Shop from 2 Dec 2026; off by default on new passes): one game session, one trial per pass per player. So ownership is checked live on the server and pass benefits are applied at runtime, never saved (data-and-purchases.md "Game passes"). | Permanent perks: 2× Cash, Auto-Collect, VIP, extra slots |
| Developer product | Repeatable, 1–1,000,000,000 R$. Grant only inside the receipt callback. Roblox's own guide: "Dev Products generally monetize better, as they can be repeatedly purchased" `[official]`. | Boosts, currency packs, revives, skips, Gift versions of passes |
| Robux subscription | At least 49 R$ per month, single tier (no mutually exclusive Bronze/Silver/Gold), price change at most every 60 days and increases need 30 days' notice, 50 subscriptions per game including inactive ones (checked 28 Dec 2026), no refunds, forced regional pricing. Gate on `IsEligibleToPurchaseSubscription`. | VIP monthly |
| Local-currency subscription | $2.99 / $4.99 / $7.99 / $9.99 / $14.99; creator receives 70% in month one then 100%; 30-day hold; web, App Store and Google Play only; unavailable in 12 countries; creator account verified by ID or phone; the price cannot be edited (delete and recreate). | VIP monthly on supported platforms |
| Paid access | 25–1,000 R$, or $9.99 / $29.99 / $49.99 in local currency with a 50 / 60 / 70% share (held at least 60 days, paid monthly through Tipalti). Not available on Xbox; local currency is bought on desktop and web only. Cannot be combined with private servers. Demo mode (both kinds; Robux version added to the docs on 17 Nov 2026) lets non-buyers join: gate content on the server with `PlayerOwnsAssetAsync(player, game.PlaceId)` and re-check after an in-session purchase. Schedule the demo switch in advance. A cooldown follows either toggle (4 Dec 2026 recap). | Premium games only; not for discovery-driven titles |
| Private servers | Free or a monthly Robux fee. Changing the price cancels every active subscription. Plus subscribers get paid servers free; you still earn up to 100 R$ per subscriber per month for 60+ minutes of play. From 3 Dec 2026, enable private servers in Creator Dashboard and call `MarketplaceService:PromptVIPServerPurchase(player)` from a deliberate lobby button to create one. Existing servers are still opened outside the game. | Groups of friends; co-play signal |
| Roblox Plus | Subscribers pay 10% less (20% from month three) on passes, products, subscriptions and paid access; Roblox funds the discount, you still receive 70% of list. `PromptRobloxSubscriptionPurchase` pays 250 R$ a month for three months (750 R$) per new subscriber; 60-day hold. Premium is no longer sold to new subscribers; the free six-month Plus grants ended on 19 Nov 2026 and Plus is sold for 1, 3, 6 or 12 months (staff post, update of 30 Oct 2026). | One quiet "Plus members save 10–20% here" line in the shop footer |
| Robux transfers | Plus subscribers only, 10–500 R$ per transfer via `PromptRobuxTransferAsync`; the game receives 10% (DevEx-eligible), the recipient 90% (not DevEx-eligible). | Player-to-player tipping |
| Roblox Shop | Platform storefront generated for every game: all passes plus "Listed" developer products, personalised ranking, Top Picks, Robux packages. Global Shop button is off by default (Creator Hub ⟩ Monetization ⟩ Shop). `MarketplaceService:OpenShop(player)`. | A second, zero-effort storefront; Listed products can surface outside the game |
| Avatar items | 40% affiliate share on items sold in-experience | Shop surfaces |
| Rewarded video | Reward is a fixed, non-random developer product worth 3–10 R$; 2,000+ unique monthly visitors, publisher 13+, ID verification and 2FA, public unrestricted game with no free-form user creation, strong language, romance or social hangout with private spaces (eligibility as of 26 Nov 2026) | Free alternative to paid boosts |
| Immersive ads | Image, video and portal ad units. An `AdGui` must sit on a block `Part` 8×4.5 to 32×18 studs `[official]`; same eligibility as rewarded video; paid on the 25th of the following month. House rule 1 tension: the Part is the flat screen only, set inside a Blender-modelled billboard frame. | Lobby walls, never in the play path |
| Pre-roll ads `[official]` `[VS]` | Automatic limited rollout from 15 Dec 2026 on mobile in free-to-play games. Plus subscribers and Paid Access games are excluded. Skippable after five seconds. Creators earn 70% in Earned Robux | No reward or product receipt. Test arrival before **15 Feb 2027**, the planned start for games needing adjustments. See `tutorial-and-onboarding.md` for the join test |
| Creator Rewards | Daily Engagement: 5 R$ per Active Spender ($9.99+ platform spend in 60 days) per day, only if your game is one of the first three they play for 10+ minutes. Audience Expansion: 35% of a new or reactivated user's first $100 in 60 days (needs an average of 100+ DAU and an ID-verified account). 60-day hold. Bots, alt-account farming and manipulated teleports forfeit rewards. | Income you influence through daily return reasons and 10-minute sessions |

Other facts `[VS]`: the creator share on Robux sales is 70%. Cross-game sales of passes and developer products have been disabled since 30 May 2026. The DevEx rate is $0.0038 per Robux (from 5 September 2025; legacy $0.0035; checked 28 Dec 2026), and $0.0054 from 8 June 2026 for pass, product, subscription and private-server sales to age-verified US 18+ players, in games where no player character can ever be R6 (platform avatars set to R15 Only, or custom characters that meet the articulation rules in `18-plus-devex-rate.md`). Paid access bought in Robux earns the 18+ rate too, from 21 Sep 2026 (staff update of 12 Oct 2026; the docs page does not list it yet). An 18+ game may ask a player to age-check with `Player:PromptAgeCheck()` and read `Player.AgeChecked`; the house limits on that prompt are in `community-moderation-safety.md` §2. Per 100 R$ sold you keep 70 R$, worth about $0.266 (or $0.378 at the 18+ rate). Managed Pricing (regional pricing plus price optimization) sets regional prices at 30–100% of base; new games and new items are enrolled by default (item-level opt-out), and price tests need roughly 60,000 transactions in 30 days and rerun at least every 90 days.

Never hard-code prices in UI: regional cohorts, price-test cohorts and Plus subscribers are all charged a different amount from the list price. Read `PriceInRobux` through `MarketplaceService:GetProductInfoAsync(id, Enum.InfoType.Product or GamePass)` (`GetProductInfo` is deprecated) and cache it per session only. `RankProductsAsync` is throttled to 10 calls a minute; call it once at join. `RecommendTopProductsAsync` returns up to 50 products, and an empty list when the game has had no sale in the past 28 days.

Honest price label (unexecuted sketch; a strike-through appears only when Roblox reports a real discount such as Plus):

```lua
--!strict
local MarketplaceService = game:GetService("MarketplaceService")
local function priceLabel(id: number, infoType: Enum.InfoType): (string, string?)
	local ok, info = pcall(MarketplaceService.GetProductInfoAsync, MarketplaceService, id, infoType)
	if not ok or info.PriceInRobux == nil then return "—", nil end
	local pay: number = info.PriceInRobux
	local base: number = info.UserBasePriceInRobux or pay
	return `{pay} R$`, if base > pay then `{base} R$` else nil -- second value = struck-through base
end
```

## What the numbers say (benchmarks, 2025–2026)

Each row says whether its source was read. The GameAnalytics sample is 500+ games with 1M+ MAU, so its medians describe large games; compare against your own Creator Hub ⟩ Monetization ⟩ Overview (conversion = paying users ÷ DAU; ARPDAU = conversion × ARPPU).

| Metric | Figure | Source and scope |
|---|---|---|
| Players who pay at all | 3.8% over a year (4.2% two years earlier, per a digest of the report) | GameAnalytics 2026 report, 500+ games with 1M+ MAU, Aug 2025–Jul 2026 (read) `[community]` |
| ARPPU per game | Median $0.70; p75 $1.25, p90 $2.33, p95 $4.80, p99 $55.31 | Same report (read) `[community]` |
| Spend per paying player | Median $0.81; p75 $2.75, p90 $8.88, p95 $20.31, p99 $86.36 | Same report (read) `[community]` |
| Daily payer conversion, platform-wide | About 1.25% of DAU; daily bookings per user $0.14 | Newzoo, Roblox as a platform in 2025, through a digest (read) `[community]` |
| Session length vs spend | Games with median sessions under 6 min: D1 about 6%, ARPPU under $1. Top tier: ARPPU above $6, average transaction $3–4 | GameAnalytics 2025 report, one secondary summary, not re-read `[community]` |
| Price optimization | Eligible creators grew earnings 4% on average; Slap Battles "over a 15% increase" by lowering some prices | Managed Pricing announcement, 2026-06-15 (read) `[official]` |
| Regional pricing | Share of users spending up about 17% in Mexico, 26% in Brazil, 52% in the Philippines in early tests with top games (newsroom, April 2025). Later: 4–10% more Robux spent overall, 1–6% more players and playtime, 43–52% more pass purchases in discounted regions (Managed Pricing announcement) | Roblox (read) `[official]` |
| Starter pack | "An increase in revenue of 2-10% on average" (industry benchmark quoted by Roblox) | Roblox starter-pack design guide (read) `[official]` |
| Subscriptions | Creators who add them "increase their revenue by 7%" | Roblox announcement, 2024-05-09 (read) `[official]` |
| Rewarded video | Expected to be "up to 3%" of earnings in the first months, with a 5–10% long-term goal for all ads products; targets: opt-in 10–20%+, 2–4+ views per viewer per day (incremental sims: 13%+ opt-in, 2.8 views) | Roblox DevForum 2025-07-24 and the optimisation docs (read) `[official]` |

What follows from them `[house]`: the median payer spends less than one dollar, so the first rung must sit under 100 R$ and there must be something cheap to buy again tomorrow (repeat spend days are also a Recommended For You signal; see analytics-and-discovery.md). The top 1% spend about 100 times the median, so the ladder needs a real top end. Spend follows session length: fix retention before pricing. No published revenue-per-visit benchmark was found; do not quote one.

Payer segments, from minnow to whale (spend figures are the GameAnalytics 2026 percentiles above `[community]`; segment names and the design column are `[house]`, with `[lihfolk]` where marked):

| Segment | Size and spend | Buys | Design for them |
|---|---|---|---|
| Non-payer | About 96% of players | Nothing | Rewarded video, free alternatives, friend bonuses. They are the population payers play with; never make them worse off to sell a fix |
| Minnow | The median payer: under $1 in a year | One impulse item | Entry rung under 100 R$, starter pack, prices that fit a leftover balance (75, 79, 99) |
| Dolphin | Top 10% of payers: about $9 | Permanent passes, a bundle or two | Core rung, the complementary pass, a season pass, gifts |
| Whale | Top 5% about $20; top 1% about $86 and up | Repeatable value | A top rung that can be bought again (currency, consumables, ×10 packs), never a one-time 4,999 R$ pass that converts a handful once `[lihfolk]`; prestige cosmetics; purchase support that answers. No pressure, no exclusive power |

Roblox exposes coarse segments at runtime: `AnalyticsService:GetPlayerSegmentsAsync(player)` (server only, cached per session, `HasData` false when unknown) returns buckets such as `ActivePayerStatus`, `PlatformSpenderStatus`, `EngagementLevel` and `UserAcquisitionSource` `[official]` `[VS]`. House use: shop ordering (a first-time buyer opens on the starter shop) and analytics splits. Never a price, discount, timer or popup aimed at a spender bucket (review gate).

Players spend from a Robux balance filled earlier by a fixed bundle or a gift card, often a child's finite gift `[lihfolk]`. A price just under a common bundle size fits one top-up; just over forces a second. After a 399 R$ purchase the leftover is what your impulse rung competes for. Check current bundle sizes on the Robux purchase page `[VS]`.

Unit economics `[lihfolk]`. The dashboard shows daily averages; decisions need cohorts. `LTV_d = Robux spent by a join cohort up to day d ÷ cohort size` (store first-seen day and acquisition source; log every receipt's real amount; use cohorts of hundreds). Add expected Creator Rewards. Ad payback at day d = value per new player ÷ (cost per play ÷ share of plays that are new players); above 1.0 the campaign has paid back. Using cost per play as cost per new player is the usual error. Net Robux per sale ≈ 0.70 × list price × regional factor (0.3–1.0): 1,000 sales of a 499 R$ product with 30% of buyers at a 0.6 factor earn about 307,000 R$, not 349,300. Compute revenue from receipt amounts (`CurrencySpent`), never from config prices. See analytics-and-discovery.md and growth-and-marketing.md.

## The house default product set

| Product | Type | Price (R$) | Notes |
|---|---|---|---|
| 2× Cash, 10 min | Dev product | 29–49 | Counts play time, pauses offline; buying again extends |
| 2× Cash, 30 min | Dev product | 79–99 | |
| 2× EXP, 10 / 30 min | Dev product | 29–49 / 79–99 | Only if the game has XP |
| 2× Speed (delivery, gather, click), 10 min | Dev product | 25–39 | |
| Luck 2×, 15 min | Dev product | 49–79 | Only with luck mechanics; paid random item rules apply |
| Server Luck | Dev product | 149–249 | Server-wide, runs in real time; announced to all, with activator and end time |
| Starter Pack | Dev product | 49–99 | One per account (saved flag); popup after first win only; contents listed with their shop value |
| Auto-Collect | Game pass | 199–299 | Convenience |
| Extra storage / slots | Game pass | 129–199 | |
| Permanent 2× Cash | Game pass | 399 | |
| VIP | Game pass or subscription | 799 one-time, or 499 R$ per month / $4.99 | Cosmetic plus convenience, never power in PvP |
| Gift versions of passes | Dev product | Same price as the pass | Grants an entitlement in the recipient's data |
| Currency packs | Dev product | 49 / 99 / 399 / 999 / 2,499 | Bulk bonus up to +15% |
| Revive / second chance | Dev product | 15–30 | Roguelike, horror; never during a chase |
| Private server | Server | 0–100 | |

Market prices are a 2026-11-07 snapshot `[VS]`. Luck and Server Luck exist only in games with random rewards; in those games they are paid random items and need odds disclosure plus the PolicyService gate.

Boost rules: stacking the same boost extends duration (cap it, for example at 6 hours) and never multiplies; different boost types multiply with each other; personal paid boosts count play time and pause offline, server-wide boosts run in real time and show their end time, and the product card says which; show a HUD timer pill with the honest remaining time.

Recommendation. Lower-risk: ship the default set above plus two or three rewarded-video placements, all surfaced through the shop and contextual, dismissible offers. Bold: add a VIP subscription, a premium season pass and Server Luck events, but only after D1 and D7 retention meet your genre's benchmark; monetizing a leaky funnel burns the audience Recommended For You sends you.

## Price ladder and product mix by genre

Every ladder needs four rungs: entry (under 100 R$), core (100–399), premium (400–999) and top (1,000+). Rungs are `[house]`, anchored on the observed prices below. Start from the row, then let Managed Pricing test it.

| Genre | Mix | Entry < 100 | Core 100–399 | Premium 400–999 | Top 1,000+ | Never sell |
|---|---|---|---|---|---|---|
| Simulator, +1, incremental | 30+ cheap repeatable products, 4–6 passes | Stat or cash pack 10–49; 2× 10 min 29–49; idle pad 69; ×8 pad 79; starter pack 49–99 | Auto pass 175–299; slots 129–375; 2× lucky 275; ×15 pad 199 | Permanent 2× 399–450; VIP 400–799; ×30 pad 499 | ×99 pad 1,299; hunter-style pass 2,400–3,250; pack 2,499 | Unbounded paid multipliers (cap the stack; see economy-and-progression.md) |
| Tycoon, cozy management | Product-heavy; passes are convenience | Cash pack 49; restock or timer skip 39–79; 2× cash 10 min | Auto-collect 199–299; extra worker or plot slot; 2× speed pass | Permanent 2× cash 399; VIP 499–799 with offline bonus | Cash pack 2,499; founder bundle | Timers that exist only to be paid away |
| Collection, RNG, gardening | Pack ×1 / ×3 / ×10 ladders, luck boosts, limited packs | Luck 15 min 49–79; restock 39–79; single egg 79 | Pack ×1 at 199; Server Luck 149–249 | Pack ×3 at about 575 | Pack ×10 at about 1,699; limited pack 1,999 | Any random item without odds and the PolicyService gate |
| RPG, anime grinder | Passes first (2× XP, 2× money), then consumables | 2× XP 10 min 29–49; stat or class re-roll 99 | Fast travel 350; storage 129–199 | 2× Money 450; 2× Mastery 450 | Notifier-style utility 2,700 | Best gear or stats usable in PvP |
| Round-based horror, survival | Consumables before the run, revive after it | Revive 15–30; soft-currency pack 49 | Starter kit 99–199 | VIP 400 (extra revives, cosmetics) | Cosmetic bundle 999+ | A revive prompt mid-chase |
| Obby, tower | Tiny impulse products | Skip stage 15–29 (5–20 seen); checkpoint save | Gravity coil, speed coil 99–199 | All-coils VIP 400 | — | Purchase pads on the path |
| Roleplay, social | Passes and cosmetics; subscription suits regulars | Emote or prop pack 49–99 | Premium pass 275; vehicle pack 349–399 | House or estate pass 499–799 | Season or founder bundle | Access to social spaces that raises the maturity rating unplanned |
| Competitive PvP, shooter | Cosmetics, bundles, season pass only | Skin 49–99; key or crate with odds 79 | Bundle 199–399; season premium track | Prestige skin 499–999 | Collector bundle 1,000+ | Stat power of any kind (house rule) |

Observed live prices `[community]` `[VS]` (wikis, guides and the owner's 2026-11-07 scan; rows marked † read from the game-passes and developer-products APIs on 26 Nov 2026; fan sources disagree on some, check the game's store page):

| Game | Prices (R$) |
|---|---|
| Pet Simulator 99 | Auto Farm 175, Lucky 275, Auto Tap 350, +15 Pets 375, VIP 400, Ultra Lucky 800, Super Drops 2,400, Huge Hunter 3,250 |
| Blox Fruits | 2× Money 450, 2× Mastery 450, Fast Boats 350, Fruit Notifier 2,700 |
| Brookhaven | Premium 275; vehicle pack 349–399 (sources differ) |
| Doors | VIP 400 |
| Grow a Garden / Grow a Garden 2 | Shop restock 79 / 39; seed packs 199 ×1, 575 ×3, 1,699 ×10 (bulk −4% and −15%; unchanged 26 Nov †); premium eggs 149 / 429 / 1,249 †; Event Shop Restock 79 †; Divine Seed Rain 699 †; limited pack 1,999 |
| Steal An Egg † | X2 Money 299, X2 Growth Speed 467; limited egg ×1 / ×3 / ×10 / ×50 at 99 / 249 / 799 / 3,499; shop reroll 49 |
| Throw Food For Animals † | x2 Cash 99, x2 Training Power 149; Server Luck 2× / 4× / 8× / 16× at 19 / 39 / 79 / 159; training boost 5 / 15 / 30 min at 39 / 99 / 179; eggs ×1 / ×3 / ×10 at 79 / 199 / 649 |
| Steal a Brainrot † | 2× Money 299, VIP 375, Admin Commands 7,999 |
| Fish It † | Server boost ×2 / ×4 / ×8 at 99 / 396 / 792; ×8 for 6 h 1,287, 12 h 1,989; gift versions of each |
| RIVALS † | Season-pass levels +1 at 99 up to +70 at 6,999; Season Bundle 689, Deluxe 749; bundles 59–1,425 |
| +1 / Evolution format | Pads ×8 / ×15 / ×30 / ×99 at 79 / 199 / 499 / 1,299; 2× Wins 90–99; size packs 10 / 41 / 86 / 167; idle pad 69; Robux egg 79 |
| Obbies (DevForum anecdotes) | Skip stage 5–20; one reply argues 19–49 |

Pass prices across the top 41 games on 26 Nov 2026 (265 passes on sale, games API): median 299 R$; 15% under 100, 53% at 100–399, 25% at 400–999, 7% at 1,000+; 61% end in 9; the most common points are 299, 199, 99, 399 and 149. Several hits sell only 1–3 passes (Steal An Egg 2, Throw Food For Animals 2, 99 Nights 1, Steal a Brainrot 3) and carry their whole range in developer products. Black Friday 2026 (RIVALS from 25 Nov, Evade 20% off 27–30 Nov) was run by cutting the price and labelling the pass name ("[30% OFF]"); none of the 265 passes used the platform discount field, so keeping the reference price honest is the creator's job ("Anti-patterns" below) `[community]` `[VS]`.

Conflict (starter-pack price): the house default is 49–99 R$. Roblox's starter-pack guide names 99, 199 and 299 R$ as common points, "anything less than 399" as reasonable, and recommends a discount of around 90% against the contents' value `[official]`. Keep 49–99 as the first-purchase rung (the median payer spends under a dollar) and add a second, larger value pack at 199–399 for the second purchase; test rather than replace. Whatever discount is shown is computed from the contents' real shop prices.

### Ladder arithmetic and tests

For a category sold in sizes (packs, boost bundles), compute value per Robux for each rung, `v = amount ÷ price`, and run three tests `[lihfolk]`:

1. **Monotone value.** v rises with size. If a rung gives worse value than the rung under it, it is a trap; players notice, and it shows as near-zero sales of that rung. Live failures on 26 Nov 2026 †: an egg ladder 1 / 3 / 10 / 50 at 399 / 1,200 / 3,200 / 14,999 (×3 costs more per egg than ×1), and an exclusive-egg ladder 2 / 8 / 35 / 170 / 400 at 240 / 950 / 2,950 / 14,500 / 32,000 (170 costs more per egg than 35).
2. **Diminishing extra bonus.** Each step up adds less bonus than the last, or the top rung makes the middle look foolish and you lose mid-tier buyers who would never spend 1,999.
3. **Computed labels.** "+15%" and "Best value" come from the same table the grant uses, asserted at server start. A typed label drifts the first time an amount changes.

- Show bulk bonuses in units ("+500 Cash free") rather than a percentage: regional prices are set per product, so ratios between rungs can differ by region.
- Leave room between rungs (399 beside 449: the cheaper wins unless the extra is obvious). Prices ending in 9 are the platform convention, not a source of value.
- Price a permanent multiplier by lifetime value: the same Robux on a pass must buy something structurally better than a one-hour boost.
- Cannibalisation: a new 299 R$ bundle "earning" 10,000 R$ a week may have taken 9,000 from the 399 R$ pass. Judge total revenue per user, not the product's own line.

Conflict (bulk bonus size): LihFolk's worked gem ladder steps +32% / +43% / +49% `[lihfolk]`; the house ladder caps at +15%, matching the observed ×3 / ×10 seed packs (−4% / −15%). Keep 15–20% for soft-currency and item packs, because a pack is a faucet and a deep bonus accelerates inflation; a premium-currency ladder with real sinks can go deeper. Test it as a content experiment. Its rung bands (under 100, 150–600, 700–1,500, 2,000+) have the same shape as ours; ours stay because they are anchored on observed pass prices.

## Offer and shop playbook (house rule: never invasive)

Shop design `[official]`: integrated into the world (a Blender-modelled shop counter with a prompt), contextual (offer the thing the player is looking at), and inviting. Use neutral calls to action such as "View Item", "See Price" or "Open Shop", not "BUY NOW".

Shop layout that sells without annoying:

- Tabs in this order: Featured (at most 3 cards: starter or value pack, the pass that fits the player's stage, the live event bundle), Boosts, Passes, Currency, Gifts. Mark owned passes "Owned" instead of hiding them, so the player sees what they already have and what is left.
- Every card states the effect in the game's own unit ("+4,200 Cash in 10 min at your current rate"), not only "2×". Starter-pack buyers hesitate when contents are hidden `[community]`: list them with the price each has elsewhere in the shop.
- Anchor honestly: a "Best value" tag is allowed on exactly one pack per ladder and only when its unit price is the lowest; show the arithmetic ("+15% Cash per R$"). A struck-through price is allowed only for a real, ended-on-time discount or a Roblox-reported discount (the "Honest price label" sketch under "Catalogue of monetization surfaces").
- Limited-time offers are real: one `endsAt` timestamp in Configs, shown as a date or honest countdown, never extended and never restarted for the same item. Bring an item back as a named rerun at least 30 days later `[house]`.
- Complementary offers `[official]`: after a pass purchase, show the related pass once inside the shop, or sell both as a bundle; do not chain prompts.
- Turn on the platform Shop button, mark products Listed with icons and categories, and keep the receipt handler correct for purchases that start outside your UI.
- Pass free trials (Creator Hub ⟩ Monetization ⟩ Shop ⟩ Free Trials; live for players from 2 Dec 2026) `[official]`: the Try button lives in Roblox's Shop and the in-trial Buy button is Roblox's, so neither spends the offer-gate budget. Enable trials on passes whose value shows inside one session (Auto-Collect, 2× Speed, VIP perks) once the pass code checks ownership live. Leave them off for passes that raise a saved cap (extra slots, storage) until the game handles a player who is over the cap when the trial ends: keep every item, block adding more `[house]`. Read Free Trials metrics (shown, started, converted, revenue per pass) before keeping a pass on trial `[VS]`.
- Enable Managed Pricing for every pass and product, and run the dynamic price check tool first.
- First-time buyers open on a short "starter shop" (starter pack, one cheap pass, one pack), not the full catalogue: long lists paralyse a first purchase `[lihfolk]`. Card states: BUY, OWNED, ACTIVE mm:ss, UNAVAILABLE.
- Timers that cannot lie `[lihfolk]`: most dishonest countdowns are bugs (computed from the client clock, server start or "since this GUI opened", so they reset on rejoin). Every end time is a server fact: global windows come from the event calendar in Configs; a personal window is written to the profile once, when the offer is first actually shown; the client renders from `endsAt` and `workspace:GetServerTimeNow()` and never starts a countdown itself.
- "Was / now" labels need a reference price that was live for at least 30 days; an item discounted most weeks has the discount as its real price; no discount window under 24 hours `[lihfolk]`. A quantity limit needs an atomic global counter with reservations; if you will not build that, do not claim one.
- Judge a sale on the sale days plus the two following weeks: revenue pulled forward is not revenue gained `[lihfolk]`.

Offer gate rules (implement as Configs so you can tune them live):

- Grace period: no offers until the player has at least 10 minutes of lifetime play **and** has had a first win.
- Positive triggers only: after a delivery, a level-up, a round win, a rebirth. Never on death, failure, loading or join.
- Size: at most 25% of the screen, in a safe-area corner outside thumb zones, with an X, never stacked.
- Frequency: at least 8 minutes between offers, at most 3 per session, at most 1 starter-pack prompt per day, and suppress an offer for 24 hours after two dismissals.
- No sound stings, no shaking buttons, no countdowns that restart, honest copy.
- Passive surfaces (shop button, shop shelves, HUD boost pill, a starter-pack tile inside the shop) are unlimited and may exist from the first minute.
- Always show a free alternative next to a paid one (rewarded video, wait, or earn in play).

Conflict (starter-pack timing): Roblox's starter-pack guide recommends making the pack available as soon as new players spawn, a 24-hour to 3-day availability timer, a HUD button showing the countdown, and popups "sparingly", including after a lost match `[official]`. House rule 3 overrides three of those. Resolution: the pack is visible passively in the shop from minute one; the popup waits for the gate and fires on wins only; a personal timer is allowed only as a real window written once to the profile when the offer is first shown, at least 24 hours long, never restarted.

Conflict (popup cadence): LihFolk's reference project allows a new pop-up 8 seconds after the last, caps first-session non-payers at one unprompted offer, and treats near-miss rolls and boss losses as valid moments for small dismissible offers (while calling the near-miss "the most ethically loaded") `[lihfolk]`. The house rule is stricter and wins: 8 minutes, three a session, nothing before the first win, popups on wins only. Loss and near-miss offers exist only as inline buttons. Adopted from it: one server-side engine decides every unprompted offer (the client never does), and it also blocks during roll animations, cutscenes and while any panel is open.

### Offer timing map

One row per loop moment. "Inline" means a button on a screen the player already opened; only "popup" rows spend the offer-gate budget.

| Loop moment (server-known signal) | Offer | Surface | Free alternative |
|---|---|---|---|
| First session before the first win | Nothing pushed | Shop tile only | — |
| First win or first rebirth, 10+ min played | Starter Pack, once per account | Popup (gate) | Earn the contents in about 30 min |
| Second failed attempt to afford the same upgrade | 2× Cash 10 min or the smallest pack that covers the gap | Inline on the upgrade card | Rewarded video; "about N min of play" |
| Storage full for the second time | Slots pass | Inline on the full-storage notice | Sell items |
| 20th manual collect, or 10 min of one repeated action | Auto-Collect pass | Popup (gate) after the action completes | Keep collecting |
| Round or run ends in a win; intermission | Boost for the next round; cosmetic the winner used | Inline on the results screen | — |
| Run ends in a loss | Revive or second chance | Inline on the results screen, never a popup | Rewarded video revive |
| Pre-run lobby or loadout | Consumables for this run | World shop counter | Soft currency |
| Return after 4+ hours away | Double the offline earnings just shown | Inline on the welcome-back panel | Rewarded video doubler (1 a day) |
| Timed boost has under 60 s left | Extend the same boost | HUD pill pulses once | Rewarded video 5 min |
| Rebirth completed | 2× Cash or XP, 30 min (the post-reset grind is its best-value moment) | Popup (gate) | Free 5-min boost granted with the rebirth |
| Third hatch or roll within 2 min | Luck, auto-hatch, ×3 pack | Inline on the hatch UI, odds visible, PolicyService-gated | Free daily luck window |
| Pass just bought | The complementary pass, or the bundle | Inline in the shop, once | — |
| Event start or weekly update day | Limited bundle with a real end time | Featured tab and one toast | Event currency earned in play |
| Day 7+ player with two or more purchases | VIP subscription | Featured card | VIP one-time pass |

Friction and loss rows are inline only. "Positive triggers only" governs popups; a quiet button on a screen the player already sees is a passive surface, and Roblox's rewarded-video playbook names out-of-currency and end-of-run moments as the best opt-in placements `[official]`.

Gate sketch (server-side, unexecuted fragment of an `OfferGate` module; `num(key)` reads a number from the game's config snapshot; the caller records `sessionShown`, `lastShownAt` and dismissals in the same step that fires the offer, with no yield in between):

```lua
-- Defaults: offer_grace_seconds = 600, offer_min_gap_seconds = 480, offer_max_per_session = 3,
-- offer_dismiss_limit = 2, offer_dismiss_cooldown = 86400
type OfferState = {
	hadFirstWin: boolean, lifetimeSeconds: number, busy: boolean, -- busy = combat, roll animation, cutscene or any open panel
	sessionShown: number, lastShownAt: number, dismissals: { [string]: { count: number, at: number } },
}
function OfferGate.canShow(state: OfferState, offerId: string): boolean
	local now = os.time()
	if not state.hadFirstWin or state.lifetimeSeconds < num("offer_grace_seconds") then return false end
	if state.busy then return false end
	if state.sessionShown >= num("offer_max_per_session") then return false end
	if now - state.lastShownAt < num("offer_min_gap_seconds") then return false end
	local d = state.dismissals[offerId]
	if d and d.count >= num("offer_dismiss_limit") and now - d.at < num("offer_dismiss_cooldown") then return false end
	return true
end
```

The Bundles feature package sample prompts a StarterBundle on `PlayerAdded`. Do not copy that; call `Bundles.promptIfValidAsync(player, "StarterBundle")` from the offer gate after the first win.

Boosts module sketch (unexecuted sketch; personal boosts are `{ [boostId]: remainingPlaySeconds }` in the profile, ticked by the server only while the player is online; a server-wide boost is a server-side `endsAt` in real time):

```lua
--!strict
local Boosts = {}
local MAX_STACK_SECONDS = 6 * 60 * 60
function Boosts.add(state: { [string]: number }, boostId: string, seconds: number)
	state[boostId] = math.min((state[boostId] or 0) + seconds, MAX_STACK_SECONDS)
end
function Boosts.tick(state: { [string]: number }, dt: number) -- once a second per online player
	for boostId, left in state do
		state[boostId] = if left > dt then left - dt else nil
	end
end
function Boosts.remaining(state: { [string]: number }, boostId: string): number
	return state[boostId] or 0
end
function Boosts.multiplier(state: { [string]: number }, boostId: string): number
	return if Boosts.remaining(state, boostId) > 0 then 2 else 1
end
return Boosts
```

## Price elasticity and experiments

Elasticity = % change in units sold ÷ % change in price. Below −1 a price cut raises revenue; between −1 and 0 a rise does. Roblox's showcase result (Slap Battles, over 15% more earnings) came from lowering some prices, and the test report counts the products it recommends cutting `[official]`, so expect some products to sit on the elastic side.

| Situation | Method |
|---|---|
| 60,000+ transactions in 30 days | Managed Pricing price tests: about three weeks, cohort-split by Roblox, applied only if total revenue rises, then a four-week review with a 2% holdout. Do not hand-tune a product during its test `[official]`. |
| Smaller games | Sequential test `[house]`: change one product's price, hold at least 14 days on each side covering the same weekdays, with no event, update or featuring inside the window. Measure buyers per 1,000 players who saw the card, not sales per day. It is weak evidence: reverse it once to confirm. |
| Any size | Experiments on Configs (14–60 days, a control and up to two variants, a Custom metric set with up to three metrics from custom, economy or funnel events `[official]`) for timing, surface, pack contents and boost duration. Never different Robux prices for the same thing through duplicate products: a fairness and trust risk `[lihfolk]`, and off the table under the house rule. |

Worked example (illustrative `[house]`): 2× Cash moves from 49 to 39 R$ (−20%). Buyers per 1,000 exposed go from 20 to 28 (+40%): elasticity −2, revenue per 1,000 exposed 980 → 1,092 R$ (+11%), keep it. Had buyers gone to 23 (+15%), elasticity is −0.75 and revenue falls to 897 R$ (−8%): revert.

Guards `[lihfolk]`: per-player metrics, never per-day (a few large purchases move a day more than any design change); at least a full week and a few hundred buyers per arm, otherwise treat the result as a hint; guardrails of D1, first-session bounce and like ratio, because an offer that lifts revenue and drops D1 costs distribution; total revenue per user to catch cannibalisation.

## Rewarded video

- Opt-in, 6–30 seconds (the Rewarded Video Playbook of Nov 2026 targets 15–30 s), rewards a fixed developer product worth 3–10 R$ that is normally sold in the shop; never a gate, never random, never Robux; pause gameplay damage while it plays. The reward must not inflate currency or unbalance the economy `[official]`. Roblox's own survey (Feb 2026, n = 423) found gameplay-progression rewards preferred by 81%, cosmetics 48%, access or premium unlocks 22% `[official]`.
- Eligibility: the catalogue row above, plus the content ratings questionnaire reviewed and approved by Roblox; resubmitting it pauses ad eligibility `[VS]`.
- Formats as of 26 Nov 2026 `[official]` `[VS]`: in-game rewarded video (below); Rewarded Video Billboard templates dropped into the world (a Roblox surface: mount it in a Blender-modelled frame, as for immersive ads); and Join with Reward (closed beta, mobile only), an ad watched on the game's details page before joining, whose reward arrives as a developer-product receipt through `ProcessReceipt` on join. With several active Join with Reward items Roblox picks one at random each time it serves the ad, so keep them of similar value `[house]`.
- **Rewarded Video HUD** `[official]` `[VS]` (closed beta, checked 28 Dec 2026). For eligible participants only, the credit offer requires implementation, confirmation and 1,000 Rewarded Video impressions by 31 Dec 2026. Check the Placement ID in the report. Roblox lists $100 in Ads Manager credit by 31 Jan 2027 after verification. Keep normal opt-in and frequency limits. Budget without the credit until confirmed.
- API: `AdService:GetAdAvailabilityNowAsync(Enum.AdFormat.RewardedVideo)` (call it when the menu opens, not at join), `AdService:CreateAdRewardFromDevProductId`, `AdService:ShowRewardedVideoAdAsync`, `AdService:RegisterAdOpportunityAsync`.
- Placement `[official]`: visible within one or two taps of the triggering moment (end-of-level bonus, low-resource HUD button, welcome-back doubler), reward shown before the player commits, more than one reward type, a cap of at least 2–3 a session. A "Watch Ad" button three menus deep is the documented failure.
- Turn on "Exclude your most likely purchasers" only when the same reward is also sold; leave it off for ad-only rewards `[official]`.
- Good placements by genre are in genre-playbooks.md.

## Gift passes

Game passes cannot be transferred, so a gift is a developer product that writes an entitlement into the recipient's profile. Flow: the buyer picks a recipient; the server checks `canGift` (not self, recipient does not own it, verify permanent ownership first using the trial checks in `data-and-purchases.md`, stop if unavailable, not already gifted, buyer's price level is at least the recipient's via `GetUsersPriceLevelsAsync`, fail closed on errors); store `PendingGiftTarget` in the buyer's profile; prompt the product; in the receipt handler set `Entitlements[passId] = true` on the recipient's profile if it is loaded, or deliver through `ProfileStore MessageAsync`, keyed by the `PurchaseId` so repeats are harmless. Every perk check is `ownsPass or data.Entitlements[pass]`. Code is in data-and-purchases.md. No published evidence was found that gifting raises revenue; treat it as a co-play feature and measure it.

## Refunds, clawbacks and purchase support

| Purchase | Ownership lives in | On a refund through Roblox `[official]` `[VS]` |
|---|---|---|
| Pass, avatar item | Roblox | Revoked automatically, but only code that re-checks ownership notices (a session cache keeps the perk until rejoin; a benefit written to save data keeps it for good) |
| Developer product; extras granted alongside a pass | Your save data | Nothing changes in game; removing the benefit is your job |
| Subscription | Roblox | Separate "Subscription Refunded" notification |

- Roblox can post a "Transaction Refunded" webhook (products, passes, private servers, paid access) to an HTTPS endpoint set in Creator Hub. Verify `roblox-signature` (HMAC-SHA256 over `timestamp.body`, Base64, 300-second window). After five failed deliveries Roblox stops sending, so monitor the endpoint; for a group-owned game only the group owner can configure webhooks `[official]`. The game cannot receive webhooks: the receiver appends a record through Open Cloud to a per-user key that the server reads at join (data-and-purchases.md).
- Keep a purchase log: Roblox stores no per-user product history for you. Record `PurchaseId`, product key, Robux actually spent, the exact grant and the time; the webhook amount is the product's original price, not what the buyer paid `[official]`.
- Clawback policy, decided before coding `[lihfolk]`: unspent granted currency is removed (floor at zero); an item still owned and untraded is removed; a consumed boost or revive, and an item already traded on, are written off (the receiver traded in good faith); a one-time-pack flag is cleared.
- Conflict: LihFolk suggests a negative balance repaid from future income when refunded currency was already spent. House position: write it off. Most refunds are a parent reversing a child's purchase, and a debt punishes the child; flag repeat refunders for review instead.
- Support `[lihfolk]`: answer "paid and got nothing" from the log using date, time and product name, never account details. Product keys are permanent; retire a product by taking it off sale and keeping its grant code for pending receipts; announce content changes and let earlier buyers keep what they bought. Enforce one-per-account limits when prompting, not in the receipt handler, and honour a receipt that arrives after an offer expired: refusing a paid receipt charges the player for nothing.

## Policy: what is banned and what must be disclosed `[VS]`

- Discounts must be genuine and fair `[official]`: not genuine if the item is always "on sale" for the same amount; not fair if offered only for a very short time to pressure a purchase. No false scarcity, no countdowns that are inaccurate or restart for the same item.
- Players "must never be misled, confused, or pressured into purchases in ways they did not intend" `[official]`. Avoid pushy or urgent messages when interacting with minors.
- **Paid random items** include anything bought with Robux or with currency bought with Robux whose outcome is random: crates, eggs, wheels, enhancement items with a chance of failing, combination or fusion items, probability modifiers (Luck, pity, rate-up) and indirect purchases (keys, re-roll tokens, spin tickets).
  - Show every possible outcome with numeric odds before the purchase. An "Info" or "Details" button opening a popup is acceptable; a bare (i) icon is not.
  - **Test the last two prizes** `[official]` `[VS]` (28 Dec 2026). If only one copy is allowed and the player owns A, remove A and recalculate every remaining chance for that player before the next spend. If only B remains, show B at 100%. Apply active luck modifiers to the same odds the server rolls. For a paid key or ticket, show the outcomes before spending it. The exact percentages must total 100%. Disclose rounding for long decimals.
  - When `PolicyService:GetPolicyInfoForPlayerAsync(player).ArePaidRandomItemsRestricted` is true, offer a free earnable path, a fixed disclosed order, direct sale at expected value, or hide or block the feature; never sell the random item.
  - `IsPaidItemTradingAllowed` gates trading of paid items. Rewarded-video rewards cannot be random.
  - Random rewards earned without Robux or Robux-bought currency need no odds disclosure, but showing them anyway is the house default.
  - Every outcome must give the buyer something: "there cannot be a possible outcome which results in the user simply losing their payment" (Community Standards). House reading: a paid upgrade or fusion that can fail still returns value (a pity point, part of the paid currency, a consolation item), and that outcome is listed in the odds.
  - A pack or single transaction that contains any random item makes the whole bundle a paid random item (Community Standards).
  - Audit the money paths first `[lihfolk]`: direct (Robux egg), indirect (a currency Robux can buy), modifier (paid luck, pity, drop-rate boosts), a bundle containing any random item, a premium season-pass tier that grants a crate. All are covered.
  - Flatten tier odds into per-outcome odds with the same function the server rolls from; never show a non-zero chance as 0%; for pity disclose the rule and the effective rate (economy-and-progression.md). A modifier card states multiplier, duration, scope and a before/after for the tier players care about `[lihfolk]`.
- Other PolicyService gates: `AreAdsAllowed` (immersive and independent ads; never infer eligibility from age yourself), `IsEligibleToPurchaseSubscription`, `IsEligibleToPurchaseCommerceProduct`.
- Subscriptions `[official]`: same benefits on every platform, benefits honoured for the full term, no extra tasks required after payment (a subscription battle pass is the stated exception), no directing players to buy on another platform. Deleting an active subscription refunds everyone and pays you nothing; take it off sale instead.
- Season pass arithmetic `[lihfolk]`: tune to a target player (say 5 days a week, 25 minutes). XP for the last tier ≈ 80–85% of days × share of days played × XP per play day (30 × 0.71 × 600 ≈ 12,600, so about 10,300). Give premium extra tiers on the same bar rather than only faster XP; premium tiers hold fixed items only; sell premium as one developer product recorded per season id; never re-release a reward sold as exclusive. Fewer than half of target players finishing the free track means the season was too long. Mission design is in liveops-quests-retention.md.
- Advertising `[official]`: disclose ads as ads; no third-party ad servers, SDKs or measurement calls; brand content and promotion of off-platform products is registered as an ad integration (`team-business-legal.md` §16).
- Community Standards, Roblox Economy section (read 2026-11-11) `[official]`: no contests, games of chance or competitions with Robux or anything of real-money value as the prize; no prompts to donate to a charity or cause, and no claim that sales go to one (a tip jar is allowed when it is clear the player receives nothing in return); no off-platform sale of in-game items or perks; no removing paid functionality from buyers without proper notice; no "indirect benefits for purchasing content or packages in other Roblox properties" (listed under circumventing payment systems or fees). Contests are barred "without Roblox's direct involvement".
- Content ratings: paid random items, the items that unlock or boost them (keys, crafting material, drop boosts) and paid-item trading are declared in the Content Ratings Questionnaire (the renamed Maturity & Compliance Questionnaire, 11 Nov 2026); playable gambling, including simulated, is banned; resubmitting the questionnaire pauses ad eligibility. Ratings and the design choices that move them are in `community-moderation-safety.md` §3.
- Video thumbnails `[official]`: no spoken audio or lyrics, no real-life footage, no advertising or promotional text (`growth-and-marketing.md`).
- Notifications: never gate gameplay or rewards on opting in `[house]`.
- Player-written text is filtered and rate-limited (`community-moderation-safety.md` §4).
- Rewards for group joins, likes, favourites and friend joins are in the house default set as bonuses only (one-time boost, cash bump, badge or skin), never as a gate on progress, products or content, and never mentioned in the title, thumbnail or description. What Roblox's rules say, as read on 2026-11-11: **no rule naming in-game rewards for likes or favourites was found** in the Community Standards or the creator docs, and no staff statement was found on the DevForum. The nearest written rules are the Community Standards ban on "deceptive, sensational, duplicative, or otherwise misleading content or metadata … used to drive discoverability, monetization, or engagement" and one creator-reported moderation note (DevForum t/4776239, August 2026) that lists "artificially inflating experience statistics" as prohibited; that game rewarded joining its off-platform server, and forum replies (not staff) read like-for-reward as covered too. The Terms of Use page could not be opened. Risk reading `[house]`: a group-join reward is verifiable on-platform and widely used; a reward for joining any off-platform space is out; a like or favourite reward is unverifiable (no API) and is the one most exposed to that rule, so keep it small, word it as a thank-you rather than a trade, and drop it if Roblox publishes a rule. Mechanics are in liveops-quests-retention.md §Social rewards.

Policy module sketch (unexecuted sketch; fetch on the server with `pcall`, cache per player, 3 retries; when every try fails pass an empty table, so each check fails closed):

```lua
--!strict
type PolicyInfo = { [string]: any }
local function canBuyRandomItems(info: PolicyInfo): boolean return info.ArePaidRandomItemsRestricted == false end
local function canTradePaidItems(info: PolicyInfo): boolean return info.IsPaidItemTradingAllowed == true end
local function canSeeAds(info: PolicyInfo): boolean return info.AreAdsAllowed == true end
local function canSubscribe(info: PolicyInfo): boolean return info.IsEligibleToPurchaseSubscription == true end
```

## Anti-patterns and the reason each is banned

| Anti-pattern | Reason | Do instead |
|---|---|---|
| Item permanently "on sale"; fake struck-through price | Not a genuine discount `[official]` | Real end date, or no discount |
| Countdown that restarts; "deal of the day" shown every login | False urgency `[official]` | One `endsAt`; rerun later under a new name |
| Selling a missed calendar day (seen at 9 and 37 R$, Nov 2026) | Monetises a loss the calendar created; reads as punishment `[house]` | A cumulative calendar that counts days played: nothing to buy back |
| "Only 3 left" on unlimited stock | False scarcity `[official]` | Real server-counted stock or nothing |
| Minutes-long flash sale popups | "Not fair" discount; pressure on minors `[official]` | Sales that last days, shown in the Featured tab |
| "GET IT NOW", "LAST CHANCE" | Language Roblox tells creators to avoid `[official]` | "View Item", "See Price", "Open Shop" |
| Egg, crate or wheel without numeric odds, or behind a bare (i) | Paid random items policy `[official]` | Odds table behind a labelled "Details" button |
| Luck or pity sold without live boosted odds | Probability modifiers are paid random items `[official]` | Show boosted odds while active |
| Random items sold to restricted players | PolicyService gate is mandatory `[official]` | Direct sale at expected value, free path or hide |
| Random or Robux rewarded-video reward; ad during danger | Rewarded-video rules `[official]` | Fixed product; safe zone or paused damage |
| Ad reward that prints currency | Reward must not inflate the economy `[official]` | Time-boxed boost, daily cap |
| Third-party ad SDK or tracking calls | Advertising standards; suspension risk `[official]` | Roblox ad units only |
| Purchase pads on the path; buy button under the jump thumb | Unintended purchases `[official]`; the most-cited player complaint on the DevForum; A is both jump and confirm on a controller `[community]` | Prompts only from a deliberate tap on a shop surface |
| Prompt on join or on the first loading screen | House rule 3; docs say no starter pack on the first load `[official]` | Offer gate after the first win |
| Hard-coded price text | Wrong price for regional, test and Plus cohorts; blocks Managed Pricing `[official]` | `GetProductInfoAsync` at runtime |
| Pass label that over-promises ("VIP" that is mostly decoration) | Buyer's remorse drives dislikes and refund requests `[community]` | State exact effects on the card |
| Stat power sold in competitive modes | House rule 3; pay-to-win reads as unfair and costs ratings `[house]` | Cosmetics, convenience, season pass |
| Timers whose only purpose is to be paid away | The player pays to remove a problem the game made `[house]` | Timers as return reasons, with a free path |
| Tasks required after paying for a subscription; mutually exclusive tiers; off-platform purchase links | Subscription guidelines `[official]` | Distinct benefit sets, delivered in full |
| Paid-item trading or gifting without `IsPaidItemTradingAllowed` and price levels | Policy; regional-price arbitrage `[official]` | Gate both, fail closed |
| Granting from a client signal or `PromptProductPurchaseFinished` | Spoofable; double grants | Receipt handler only, idempotent |
| Title or thumbnail that leads with free Robux or giveaways | Exposure penalty (analytics-and-discovery.md) | Lead with the game |
| Changing a private-server price casually; deleting a live subscription | Cancels every active server subscription; full refunds and zero payout `[official]` | Set once; take off sale instead |
| Duplicate products at different prices to test price on players | Fairness and trust risk; Managed Pricing exists for this `[lihfolk]` | Managed Pricing, or a sequential test |
| Selling a currency that expires; wiping paid value in a reset | Destroys what was paid for; refund requests follow `[lihfolk]` | Sell the track, not the tokens; paid value survives every reset |
| Bonus or "% off" label typed by hand | Drifts from the grant and becomes a false claim `[lihfolk]` | Compute from the grant table; assert at server start |
| Re-releasing an item sold as "exclusive" or "never again" | The scarcity claim was untrue (misleading users is banned `[official]`) | Call it "Season 3 reward" and leave the future open |
| Refusing a paid receipt because a limit or timer lapsed | The player is charged for nothing and the receipt sticks `[lihfolk]` | Check limits when prompting; always honour the receipt |
| Comeback discounts as a habit | Teaches players to leave and wait `[lihfolk]` | A welcome-back gift, not a price cut |

## Level-up: monetisation symptoms → likely cause → fix

Read Creator Hub ⟩ Monetization ⟩ Overview for 28 days first. Compare against your own history before any benchmark; a DevForum report notes the built-in ARPDAU benchmark showing a 50th percentile of zero `[community]`.

| Symptom | Likely cause | Fix |
|---|---|---|
| Low payer conversion (under about 1% of DAU; the platform-wide daily figure is about 1.25% `[community]`) | No rung under 100 R$; shop hard to find; offers fire before the player understands value; list prices too high for the regions that play | Add 25–79 R$ products and a starter pack after the first win; enable the Shop button and Listed products; enable Managed Pricing |
| Good conversion, low ARPPU | Only one-time passes; nothing to buy twice; ladder stops at 399 | Add consumables, ×3 / ×10 bundles, 999 and 2,499 rungs, a season pass, seasonal items |
| High ARPPU, low ARPDAU | Revenue rests on a few big spenders | Widen the entry rungs; welcome offer for first-time buyers; rewarded video for non-payers |
| Payers buy once and never again | No reason to spend on day 2+ | Timed boosts, restocks, rotating Featured tab, weekly limited bundle; show the complementary pass |
| Starter pack is seen but rarely bought | Contents hidden or not valued; shown before the loop makes sense | List contents and their shop value; move the popup to the first rebirth; A/B the price |
| Timed boosts sell poorly, passes sell well | Boost outlasts the session (median session 6.6 min platform-wide in GameAnalytics 2025; 9.8 min per game among 1M+ MAU games in 2026 `[community]`) or its value is abstract | Count boost time only while playing; add a 5-min rung; show the gain in the game's unit |
| D1 or rating drops after a monetisation update | Offers too early, too often or too large | Check offer-gate logs; restore grace and caps; cut popups to inline surfaces |
| Dislike, complaint or refund-request spike | Label does not match delivery; accidental prompts; grants failing | Rewrite card copy; remove path pads and thumb-zone buttons; audit receipt errors and idempotency |
| Currency-pack sales decay week over week | Inflation: a pack buys fewer minutes of progress than it used to | Scale packs to the player's stage; add sinks (economy-and-progression.md) |
| Paid eggs sell in some regions and nothing in others | Restricted players see a hidden or dead feature | Direct sale at expected value or a fixed-order track for them |
| Rewarded-video opt-in under 10% | Button buried, reward unclear, one reward type | Move to HUD or results screen; show the reward; add a second reward |
| Price test recommends lower prices | List price above what your audience pays | Accept it; the test applies a price only when total revenue rises `[official]` |
| Subscription churn after month one | Value was front-loaded | Monthly drop with clear contents; keep the one-time VIP as the alternative |
| Revenue falls after an event | Event paid out main currency | Event currency with expiring sinks |
| One rung of a ladder sells almost nothing | Worse value per Robux than the rung below, or priced too close to it | Monotone-value test ("Ladder arithmetic and tests"); widen the gap `[lihfolk]` |
| New bundle sells, revenue per user is flat | Cannibalisation of an existing product | Judge total revenue per user; differentiate the bundle `[lihfolk]` |
| Sale-day spike, then a two-week dip | Purchases pulled forward | Measure sale plus two weeks against baseline; fewer, event-tied sales `[lihfolk]` |
| Dashboard revenue below list price × units | Regional pricing (your share is of the lower price), not a bug | Compute from receipt amounts `[lihfolk]` |
| "Paid and got nothing" tickets | Receipt not processed (profile not loaded, save failed) or a second `ProcessReceipt` overwrote the first | Purchase-log lookup; fix in data-and-purchases.md |
| Refund notifications went silent | Endpoint failed five deliveries and was marked invalid | Re-save the webhook; add monitoring |
| Pass perks outlive a free trial, or vanish mid-session for buyers | Ownership cached for the session or written to save data; a grant on `PromptGamePassPurchaseFinished` (it also fires when a trial starts) | Live ownership check at each use; runtime-only benefits; `Owned` before anything permanent (data-and-purchases.md "Game passes") |
| Passes are seen in the Shop but rarely bought | Players cannot feel the effect before paying | Free trial on the passes whose value shows in one session; compare trial conversion per pass after two weeks |

## Review gate

The compliance ship gate. Every box is ticked before products go live and again after any monetisation update.

- [ ] Every paid random item (including any bundle that contains one) shows full numeric odds (summing to 100%) before purchase, including boosted odds; no outcome leaves the buyer with nothing.
- [ ] `PolicyService` gates random items, paid-item trading, ads and subscriptions; failures fail closed.
- [ ] No fake discounts, restarting countdowns or false scarcity anywhere; every limited offer has one real end time.
- [ ] No offers in the first 10 minutes, on loading, or before the first win; rate limits in place; no purchase pads or thumb-zone buy buttons.
- [ ] Prices are read from `GetProductInfoAsync`; nothing is hard-coded; the dynamic price check passes; Managed Pricing is on.
- [ ] Grants happen only in the receipt handler or pass ownership checks, never from UI signals; pass benefits come from a live ownership check and are never saved, so a free trial or refund ends them.
- [ ] Rewarded-video rewards are fixed, opt-in, capped and never a gate.
- [ ] The ladder has an entry rung under 100 R$, a repeatable product and a top rung; no stat power in competitive modes.
- [ ] Every offer in the timing map names its trigger, surface and free alternative.
- [ ] Content Ratings Questionnaire answered truthfully; features that raise the rating (free-form creation, private spaces) are deliberate.
- [ ] All user-generated text filtered on the server.
- [ ] No contest or giveaway with Robux or real-money-value prizes, no donation or charity claim, no reward for joining an off-platform space; like and favourite thank-yous are small, optional and absent from the title, thumbnail and description.
- [ ] Gift and trade flows check price levels.
- [ ] A free alternative exists next to every paid shortcut.
- [ ] Each sized ladder passes the monotone-value and diminishing-bonus tests; every bonus, discount and timer shown is computed from server data.
- [ ] A purchase log records real Robux spent and the exact grant; a clawback policy is written; limits are enforced at prompt time and every paid receipt is honoured.
- [ ] The top rung is repeatable; no offer, timer or discount targets a failure moment or a specific spender.
- [ ] Live game: 28-day conversion, ARPPU and ARPDAU recorded before the change, with one primary metric and one guardrail (D1 or rating) per experiment.

For the full source text, grep `references/knowledge-base.md` for `## 3.6`, `## 3.7` and `## 3.8`.

## Sources

- Demo mode and 18+ rate for Robux access (read 2026-12-28) https://devforum.roblox.com/t/5016804 · https://create.roblox.com/docs/production/monetization/paid-access-robux · https://devforum.roblox.com/t/4607091

- Rewarded HUD terms (read 2026-12-28) https://create.roblox.com/docs/production/promotion/rewarded-video-huds-preview · https://create.roblox.com/docs/production/promotion/rewarded-video-ads

- Pricing, trials and subscriptions (read 2026-12-28) https://create.roblox.com/docs/production/monetization/regional-pricing · https://create.roblox.com/docs/production/monetization/price-optimization · https://create.roblox.com/docs/production/monetization/subscriptions · https://devforum.roblox.com/t/4995943
- Private servers, ads and random items (read 2026-12-28) https://create.roblox.com/docs/production/monetization/private-servers · https://devforum.roblox.com/t/5014427 · https://devforum.roblox.com/t/5032249 · https://create.roblox.com/docs/production/monetization/paid-random-items
- Exchange rates (read 2026-12-28) https://create.roblox.com/docs/production/monetization/developer-exchange · https://create.roblox.com/docs/production/monetization/18-plus-devex-rate

Accessed 2026-11-11 unless dated. "(read)" = opened and read; "(search summary)" = seen only through web search result text on 2026-11-10 and not re-opened.

- `Roblox/creator-docs` (commit of 2026-11-10), `content/en-us/production/monetization/`: `index.md`, `passes.md`, `developer-products.md`, `subscriptions.md`, `managed-pricing.md`, `price-optimization.md`, `regional-pricing.md`, `paid-random-items.md`, `paid-access-robux.md`, `paid-access-local-currency.md`, `roblox-plus.md`, `robux-transfers.md`, `shop.md`, `private-servers.md`, `immersive-ads.md`, `developer-exchange.md`, `18-plus-devex-rate.md` (read)
- Same repo: `creator-rewards.md`, `get-started/monetization.md`, `production/game-design/monetization-foundations.md`, `contextual-purchases.md`, `subscription-design.md`, `production/promotion/rewarded-video-ads.md`, `rewarded-video-optimization.md`, `rewarded-video-playbooks/incremental-sim.md`, `comply-with-advertising-standards.md`, `content-maturity.md`, `production/publishing/thumbnails.md`, `resources/feature-packages/bundles.md`, `cloud/webhooks/webhook-notifications.md`, `production/experiments.md`, `reference/engine/classes/PolicyService.yaml`, `MarketplaceService.yaml` (read)
- https://create.roblox.com/docs/production/game-design/starter-pack-design (read on the live site, last updated 2026-08-04; not in the mirror)
- Update of 26 Nov 2026, `Roblox/creator-docs` diff from commit 7cbffff (2026-11-10) to 47ec857 (2026-11-25) (read): `production/monetization/passes.md` (free trials, 18 Nov), `paid-access-robux.md` (demo mode, 17 Nov), `production/promotion/rewarded-video-ads.md` (Join with Reward, eligibility), `rewarded-video-playbook.md` (new), `content-ratings.md` (new; `content-maturity.md` deleted 11 Nov), `immersive-ads.md`, `reference/engine/classes/Player.yaml` (`PromptAgeCheck`, `AgeChecked`). `GetPassOwnershipAsync` is described in `passes.md` but not yet in the `MarketplaceService` API reference `[VS]`
- Staff DevForum posts (read 2026-11-26): Introducing Pass Free Trials, 2026-11-18, https://devforum.roblox.com/t/4995943 · US 18+ DevEx rate, update of 2026-10-12 (Age Check API, paid access), https://devforum.roblox.com/t/4607091 · Introducing Roblox Plus, updates of 2026-10-30 and 2026-11-12, https://devforum.roblox.com/t/4567894 · Experiments metric sets, 2026-11-12, https://devforum.roblox.com/t/4988305
- Roblox Community Standards, https://about.roblox.com/community-standards (read: Roblox Economy, Paid Random Items, Contests, Repetitive and Misleading Content, Directing Users Off-Platform)
- Staff DevForum posts (read): Managed Pricing, 2026-06-15, https://devforum.roblox.com/t/4684738 · Price Optimization, 2024-10-07, https://devforum.roblox.com/t/3186081 · Regional Pricing for Passes, 2025-04-21, https://devforum.roblox.com/t/3621382 · Rewarded Video Ads, 2025-07-24, https://devforum.roblox.com/t/3838678 · Subscription payouts, 2024-05-09, https://devforum.roblox.com/t/2963619
- https://corp.roblox.com/newsroom/2025/04/roblox-launches-regional-pricing-for-in-experience-items (read: the per-country figures)
- https://www.gameanalytics.com/reports/2026-roblox-report (read, last updated 2026-09-01); https://gamedevreports.substack.com/p/gameanalytics-key-roblox-and-roblox and https://gamedevreports.substack.com/p/newzoo-roblox-as-a-platform-in-2025 (read; digests). The GameAnalytics 2025 report was not re-read.
- https://devforum.roblox.com/t/4776239 (read; a creator's report of a moderation note, with non-staff replies), https://devforum.roblox.com/t/4810765 and /t/4524009 (read; feature requests confirming no API returns a player's like or favourite)
- https://devforum.roblox.com/t/how-can-i-get-people-to-purchase-my-starter-pack/4032577, https://devforum.roblox.com/t/is-it-a-good-strategy-to-constantly-show-the-player-gamepasses/1090505, https://devforum.roblox.com/t/monetization-benchmarks-are-not-accurate/3006968, https://devforum.roblox.com/t/whats-the-best-price-for-a-skip-stage-devproduct/3364893 (search summary; anecdotes)
- https://techraptor.net/gaming/news/roblox-scammers-are-abusing-controller-bindings, https://rowatcher.com/news/the-roblox-free-to-play-illusion-what-players-think-they-bought (search summary)
- Live prices: https://pet-simulator.fandom.com/wiki/Gamepasses_(Pet_Simulator_99), https://blox-fruits.fandom.com/wiki/Shop, https://bloxodes.com/wiki/brookhaven-rp/gamepasses, Grow a Garden guides on beebom.com and deltiasgaming.com (search summary); +1 format from `references/market-scan-2026-11.md`
- LihFolk Vault V2 (CC BY 4.0, https://github.com/lihfolk-cy/v2-vault): `LihFolk Vault V2/11 Monetization Publishing and Live Ops/` (`Robux Price Points and Offer Design`, `Pricing and Store Design`, `Unit Economics - ARPDAU, Payer Conversion, LTV and Ad Payback`, `Refunds Chargebacks and Purchase Support`, `Paid Random Items and Odds Disclosure in Practice` headings, `Subscriptions and Premium Payouts` headings), `38 Live Ops Deep Dive/Limited-Time Offers - Design and Ethics.md`, `Battle Pass and Season Design.md`, `Skill - Roblox Monetization Compliance.md`, `skills/roblox-monetization-compliance/SKILL.md` (read). Ideas adapted in our words; its offer-engine, ladder and webhook code was not imported.
- Not read: the Roblox Terms of Use and Advertising Standards on en.help.roblox.com (HTTP 403); reddit.com (not reachable).
