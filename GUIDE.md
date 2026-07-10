# Moomin-Inspired Pet Guide

This guide is for private/local installation only. Do not redistribute this pet package publicly as a Moomin asset without permission from the rights holder.

## Files

`codex/pets/moomin` is the installable Codex pet package. It contains:

```text
pet.json
spritesheet.webp
```

`previews` contains the contact sheet and one GIF per Codex pet state.

`validation` contains the deterministic QA outputs from the hatch-pet pipeline.

## Releases and versioning

Use immutable git tags and GitHub Releases for repository snapshots. The recommended naming convention is `YYYYMMDD-vN`, for example `20260708-v1` and `20260710-v2`.

Release flow:

1. Define the current known-good `main` snapshot as `v1`.
2. Apply the next pet/package update in the repo.
3. Commit the update, tag it as `v2`, and publish the second GitHub Release.
4. Keep `main` moving; use tags to refer to frozen historical snapshots.

## Install

Run:

```sh
./install.sh
```

The script copies the package to `${CODEX_HOME:-$HOME/.codex}/pets/moomin`.

## Select in Codex

After running `./install.sh`, select the pet in Codex:

1. Open Codex settings.
2. Go to `Personal` -> `Pets`.
3. Click `Refresh` if `Moomin` is not visible yet.
4. Select `Moomin`.
5. Confirm the row shows `Selected`.

![Codex Pets settings with Moomin selected](previews/codex-pets-settings-moomin-selected.png)

## Rights

This package was created from a user-provided reference and is not an official Moomin product. It is not affiliated with, endorsed by, or licensed by Moomin Characters Oy Ltd.

Because the name and character likeness are protected, keep the repo private/local unless you obtain permission or replace the art/name with an original non-infringing character.

## Codex Pet Contract

The spritesheet follows the Codex custom pet atlas contract:

- atlas size: `1536x2288`
- grid: `8` columns x `11` rows
- cell size: `192x208`
- format: WebP with alpha
- unused cells: fully transparent

Rows:

| Row | State | Frames |
| --- | --- | ---: |
| 0 | idle | 6 |
| 1 | running-right | 8 |
| 2 | running-left | 8 |
| 3 | waving | 4 |
| 4 | jumping | 5 |
| 5 | failed | 8 |
| 6 | waiting | 6 |
| 7 | running | 6 |
| 8 | review | 6 |
| 9 | look 000-157.5 | 8 |
| 10 | look 180-337.5 | 8 |

## QA Notes

The current v2 final pass verified:

- same pet identity across all rows
- no copied guide marks
- no cropped bodies or slot overlap
- no detached effects, dust, shadows, or text
- transparent background in the final WebP
- `transparent_rgb_residue_pixels: 0`

Use `previews/contact-sheet.png` for a quick visual scan and `previews/*.gif` for motion review.
