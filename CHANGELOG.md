# Changelog

Dated by data and content, newest first. The plugin has no version number on purpose: Claude Code then treats every commit on `main` as an update.

## 28 December 2026

**Built for agents**
- New [starter kit](kit/README.md): 17 Luau modules Claude copies into your game instead of rewriting them each time. They cover saves with a session lock and import from an old store, purchase receipts, game passes and free trials, boosts, offer timing, onboarding with a funnel, odds, paid random item rules, remote checks, live flags, prices, following pets and phone-safe UI. The server modules pass behaviour tests against a mock server and all of them pass a strict type check. None has run in a live game yet.
- Every skill now lists, for each task, the exact lines to read, the kit modules to copy and a "Done when" list to check before reporting back.
- Skill descriptions now match how people really ask ("nothing happens when I click", "why is my fps 20"). In our own test with 36 new wordings, the right skill loaded for 34, up from 22. It stayed quiet for 8 of 8 prompts about a normal website.
- `scripts/check_routes.py --write-routes` keeps the line numbers right when a guide changes.

**Market**
- New [December 2026 market scan](references/market-scan-2026-12.md): 902 games from 26 Roblox charts, 42 format searches, the prices of 28 breakout games and 168 thumbnails viewed. The November scan is now an archive.
- All genre playbooks carry 28 December numbers.
- The top 100 is published as [CSV](assets/data/roblox-top-100-2026-12-28.csv), and `scripts/market/snapshot.py` takes a new one.

**New playbooks and teardowns**
- [Hero collector and squad RPG](references/genres/hero-collector-rpg.md) and [One versus all](references/genres/one-vs-all.md).
- Teardowns of Anime Pixel Legends, Chop a Tree and Grow an Egg, Thrift Off!, THE BLEAK and Roburbia.
- Eight new game ideas and a January to March 2027 calendar with Roblox platform deadlines.

**Platform changes**
- 33 guides brought up to date with Roblox announcements, engine releases and documentation changes from 26 November to 28 December 2026, each with a dated source: Studio testing and asset drafts, notifications, ads, experiments, ragdolls, badges, purchase callbacks and content ratings.

**Codex**
- Installs in Codex with `npx skills add jestermaxdelta/roblox-building-skill -a codex`. The 13 focused skills now say how to find their guides when Claude Code's path variable is missing.

**Site**
- The [trend report](https://jestermaxdelta.github.io/roblox-building-skill/roblox-trends/), the [top 100](https://jestermaxdelta.github.io/roblox-building-skill/top-roblox-games/) and the 24 [genre playbooks](https://jestermaxdelta.github.io/roblox-building-skill/genres/) can now be read as web pages.

**Deadlines**
- New guide: [Roblox changes that can break your game, January to May 2027](references/roblox-changes-2027.md).
- Notifications can be scheduled for later without your own queue; the LiveOps guide now says how.

**Images**
- Reference sheet 23 (the life of a format wave) and 24 (the first-person thumbnail), light and dark market charts, a new header.

**Fixes**
- The guidance that turn-based games do not suit Roblox is gone. The evidence says otherwise.
- `scripts/check_routes.py` now checks the main `SKILL.md` too, and its test passes on Windows.
- The guide no longer promises that purchases or data can never be lost. Test yours.

## 26 November 2026

- Refresh from 931 charted games, the throw-for-distance playbook, five teardowns, a 13-idea bank and the 2026–27 holiday calendar.

## 11 November 2026

- First full review against the Roblox documentation, 22 reference sheets and the visual library.
