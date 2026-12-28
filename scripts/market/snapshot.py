"""Take your own Roblox market snapshot from Roblox's public chart endpoints.

    python scripts/market/snapshot.py                      top 100 to market-snapshot-<UTC time>.csv
    python scripts/market/snapshot.py --top 300 --out my.csv
    python scripts/market/snapshot.py --compare assets/data/roblox-top-100-2026-12-28.csv

Python 3.10+, standard library only, no key and no login. It reads the same public endpoints the
Roblox website uses, one request at a time. They are not a documented API and can change.
Player counts swing 2-3x by hour and weekday: compare snapshots taken at the same hour.
"""
import argparse
import csv
import datetime as dt
import json
from pathlib import Path
import statistics
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
import uuid

EXPLORE = "https://apis.roblox.com/explore-api/v1/get-sorts"
GAMES = "https://games.roblox.com/v1/games"
FIELDS = ["rank", "game", "players_online", "created", "genre", "subgenre", "max_players_per_server",
          "total_visits", "favourites", "like_percent", "creator", "url"]


def get(url, tries=4):
    request = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0 (market-snapshot script)"})
    for attempt in range(tries):
        try:
            with urllib.request.urlopen(request, timeout=20) as reply:
                return json.load(reply)
        except (urllib.error.URLError, TimeoutError, json.JSONDecodeError) as error:
            if attempt == tries - 1:
                raise SystemExit(f"Roblox did not answer {url[:90]}: {error}. If it says 429, wait a minute and run again.")
            wait = getattr(error, "headers", None) and error.headers.get("Retry-After")
            time.sleep(min(int(wait), 20) if wait and wait.isdigit() else 3 * (attempt + 1))


def charted_games():
    """Every game on every public chart, as universe id -> chart entry (name, place, players)."""
    session, token, found = str(uuid.uuid4()), "", {}
    while True:
        query = {"sessionId": session, "device": "all", "country": "all"}
        if token:
            query["sortsPageToken"] = token
        page = get(f"{EXPLORE}?{urllib.parse.urlencode(query)}")
        for sort in page.get("sorts", []):
            for game in sort.get("games") or []:
                found[game["universeId"]] = game
        token = page.get("nextSortsPageToken") or ""
        if not token:
            return found


def details(ids):
    """Created date, visits, genre and votes: only asked for the games that are kept."""
    games, votes = {}, {}
    for start in range(0, len(ids), 50):
        batch = ",".join(map(str, ids[start:start + 50]))
        for row in get(f"{GAMES}?universeIds={batch}").get("data", []):
            games[row["id"]] = row
        time.sleep(1)
        for row in get(f"{GAMES}/votes?universeIds={batch}").get("data", []):
            votes[row["id"]] = row
        time.sleep(1)
    return games, votes


def rows(games, votes, top):
    ranked = sorted(games.values(), key=lambda game: -(game["playing"] or 0))[:top]
    for rank, game in enumerate(ranked, 1):
        vote = votes.get(game["id"], {})
        up, down = vote.get("upVotes", 0), vote.get("downVotes", 0)
        yield dict(zip(FIELDS, [
            rank, " ".join(game["name"].split()), game["playing"], game["created"][:10],
            game.get("genre_l1", ""), game.get("genre_l2", ""), game["maxPlayers"], game["visits"],
            game["favoritedCount"], round(100 * up / (up + down)) if up + down else "",
            game["creator"]["name"], f"https://www.roblox.com/games/{game['rootPlaceId']}"]))


def compare(old_file, charted):
    """Print how many players each game in an older snapshot kept."""
    now = {f"https://www.roblox.com/games/{game['rootPlaceId']}": game["playerCount"] for game in charted.values()}
    with open(old_file, encoding="utf-8", newline="") as handle:
        old = [row for row in csv.DictReader(handle) if int(row["players_online"]) > 0]
    kept = sorted(((now[row["url"]] / int(row["players_online"]), row) for row in old if row["url"] in now),
                  key=lambda pair: -pair[0])
    if not kept:
        raise SystemExit("No game from that file is on a chart now.")
    for ratio, row in kept:
        print(f"{ratio:6.2f}x  {int(row['players_online']):>9,} -> {now[row['url']]:>9,}  {row['game'][:60]}")
    print(f"\nMedian {statistics.median(ratio for ratio, _ in kept):.2f}x over {len(kept)} games; "
          f"{len(old) - len(kept)} of {len(old)} are on no chart now.")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--top", type=int, default=100, help="games to keep (default 100)")
    parser.add_argument("--out", type=Path, help="CSV file to write")
    parser.add_argument("--compare", type=Path, metavar="OLD.csv", help="also print what each game in an older snapshot kept")
    args = parser.parse_args()
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    taken = dt.datetime.now(dt.timezone.utc)
    charted = charted_games()
    biggest = sorted(charted, key=lambda universe: -(charted[universe]["playerCount"] or 0))[:args.top]
    games, votes = details(biggest)
    table = list(rows(games, votes, args.top))
    out = args.out or Path(f"market-snapshot-{taken:%Y-%m-%dT%H%MZ}.csv")
    with open(out, "w", encoding="utf-8", newline="") as handle:
        writer = csv.DictWriter(handle, FIELDS)
        writer.writeheader()
        writer.writerows(table)
    print(f"{taken:%Y-%m-%d %H:%M} UTC: {len(charted)} charted games, top {len(table)} hold "
          f"{sum(row['players_online'] for row in table):,} players. Wrote {out}")
    if args.compare:
        compare(args.compare, charted)


if __name__ == "__main__":
    main()
