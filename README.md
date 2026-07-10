# Moomin-Inspired Codex Pet

A private local Codex custom pet package built from a user-provided character reference.

This repository tracks immutable release snapshots with date-stamped tags such as `20260708-v1` and `20260710-v2`.

This repository is intended for personal/local use only. Do not publish, sell, package, or redistribute it as a Moomin asset unless you have permission from the Moomin rights holder.

![Contact sheet](previews/contact-sheet.png)

## Prompt for Codex

Paste this into Codex from this repository:

```md

Install this local Moomin-inspired Codex pet by running ./install.sh, then open Codex Settings > Personal > Pets, refresh, and select Moomin.

```

## Install

```sh
./install.sh
```

The script copies `codex/pets/moomin` into:

```text
${CODEX_HOME:-$HOME/.codex}/pets/moomin
```

After installing, restart or refresh Codex if the pet list is already open.

See [GUIDE.md](GUIDE.md) for the full install and selection steps.

## Included

- `codex/pets/moomin/pet.json`
- `codex/pets/moomin/spritesheet.webp`
- `previews/*.gif`
- `previews/contact-sheet.png`
- `validation/*.json`
- `GUIDE.md`

## Preview GIFs

<p>
  <img src="previews/idle.gif" width="180" alt="Idle preview">
  <img src="previews/running-right.gif" width="180" alt="Running right preview">
  <img src="previews/running-left.gif" width="180" alt="Running left preview">
  <img src="previews/waving.gif" width="180" alt="Waving preview">
  <img src="previews/jumping.gif" width="180" alt="Jumping preview">
  <img src="previews/failed.gif" width="180" alt="Failed preview">
  <img src="previews/waiting.gif" width="180" alt="Waiting preview">
  <img src="previews/running.gif" width="180" alt="Running preview">
  <img src="previews/review.gif" width="180" alt="Review preview">
</p>

## Validation

The current v2 release is validated as:

- `1536x2288`
- `RGBA`
- `spriteVersionNumber: 2`
- `transparent_rgb_residue_pixels: 0`
- no validation errors or warnings

See `validation/validation.json` and `validation/run-summary.json`.

## Releases

- `20260708-v1`: baseline release snapshot for the initial repo state.
- `20260710-v2`: updated release snapshot after the v2 pet package and look-direction update.

## Rights Notice

This project is not affiliated with, endorsed by, or licensed by Moomin Characters Oy Ltd. The Moomin characters and related names/marks are protected intellectual property of their rights holders.

No license is granted for the character design, name, or likeness in this repository. Treat this repo as a private local install package, not a redistributable open-source asset.
