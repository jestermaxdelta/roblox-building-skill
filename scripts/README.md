![Roblox Game Design](../.github/banner.svg)

# Creator tools

Choose the check that fits the asset you are reviewing. Run commands from the repository root and work with a copy of your project.

| Goal | Tool | Requirement |
| --- | --- | --- |
| Check mesh budgets and collisions | [Asset checker](blender/check_asset.py) | Blender 5.x |
| Compare silhouettes | [Silhouette sheet](blender/silhouette_sheet.py) | Blender 5.x |
| Preview store images at small sizes | [Tile test](images/tile_test.py) | Python and Pillow |
| Take a market snapshot or compare with an old one | [Snapshot](market/snapshot.py) | Python; internet access |
| Redraw the market charts | [Charts](market/charts.py) | Python |
| Build the public site | [Site](site/build.py) | Python and `markdown` |
| Review a place without changing it | [House rules](studio/house_rule_scan.luau) | Studio in Edit mode |
| Check UI across devices | [Device check](ui/ui_device_check.luau) | Roblox Studio |
| Test the starter kit | [Kit check](check_kit.py) | Luau CLI; luau-lsp for the type check |
| Search local project notes | [Vault](vault/Start%20Here.md) | Python |

## Try a store preview

Put a copy of your icon and thumbnail in a scratch checkout. Run these commands in a Python virtual environment.

```sh
python -m pip install Pillow
python scripts/images/tile_test.py icon.png thumb1.png
```

Inspect `tile_test.png` for readable shapes and text on light and dark backgrounds. Move any previous output before repeating the test.

## Verify a guide change

Run `python scripts/check_routes.py --write-routes` after editing a guide: it refreshes the line numbers, reading costs and section lists in every skill, and copies the shared sections from [skill-shared.md](skill-shared.md). Then run `python scripts/check_guides.py`, and `python scripts/check_kit.py --luau <path to luau>` if you touched `kit/`. Review the [full reference](REFERENCE.md) for Blender naming conventions, Studio test limits and tool credits before using a script.

[Installation](../README.md#install) · [Design references](../references/INDEX.md)
