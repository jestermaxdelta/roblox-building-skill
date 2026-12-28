# Contributing

The most useful contribution is a correction. Roblox changes every week, and a dated fact goes stale quietly.

## Report a wrong or outdated fact

[Open an issue](https://github.com/jestermaxdelta/roblox-building-skill/issues/new/choose) with the file, the sentence and a link that shows what is true now. A Creator Hub page, a DevForum staff post or your own measurement (say how you measured it) all count.

## Send a change

1. One topic has one owner guide. [references/INDEX.md](references/INDEX.md) says which; other files point to it.
2. Give new facts a source and a date in the guide's `## Sources` section. Mark opinion as opinion: the tags are `[official]`, `[community]`, `[house]` and `[VS]` (volatile, re-check).
3. Do not add other people's art, screenshots, code or paid content. Link to it and say what to look at.
4. Write short sentences with the point first.
5. Run the checks (Python 3.12, no packages needed):

```bash
python scripts/check_routes.py --write-routes  # after editing a guide: refreshes line numbers in the skills
python scripts/check_guides.py
python scripts/check_routes.py
python -m unittest scripts.test_routes
```

If you changed `kit/`, also run `python scripts/check_kit.py --luau <path to the Luau CLI>`. The text the focused skills share is in `scripts/skill-shared.md`.

The three house rules in `SKILL.md` belong to the owner and are not open for edits.

By sending a change you confirm that you wrote it, or that its licence allows it to be here with credit.
