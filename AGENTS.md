# Agent guide

DaisyPlatform is the hardware for a Daisy Seed guitar effects platform, part of the open-hardware range from Perspective Amplification. This repository holds the hardware design only. The firmware ([DaisyFX](https://github.com/perspective-amplification/DaisyFX)) is a separate repository with its own licence.

Conventions shared by the Perspective Amplification hardware repositories are in the [hardware repository standard](https://github.com/perspective-amplification/standards/blob/main/hardware-repo-standard.md). It is written for pedals, so where it mentions pedals read "this platform". The rules below are the essential ones and apply even if that document cannot be read.

## Layout

- `hardware/Daisy.eprj2` - EasyEDA Pro project (schematic and PCB)
- `mechanical/` - `Panel.dxf`, `Display.scad`, `Bezel1.stl` to `Bezel3.stl`, `Standoff.stl`
- `docs/reference/` - index of third-party documents

## Rules

- Treat `*.eprj2`, `*.dxf`, `*.scad` and `*.stl` as design sources. Do not edit them unless explicitly asked; `.eprj2` files are SQLite databases, so open them read-only.
- Do not invent component values, pin assignments, measurements or behaviour. Check the design files, and say when something is unverified.
- The firmware depends on the pin map. Any change to a pin, footswitch, encoder, jack-detect or display connection must be reflected in `hardware_pins.h` in DaisyFX; say so plainly, and record compatibility in the README table.
- `Display.stl` is generated from `Display.scad` and is not committed.
- Do not commit third-party datasheets, manuals or service documents. Keep them ignored and list them in `docs/reference/README.md`.
- Use relative links, and keep images in `assets/` if any are added.
- Write in British English.
- The licence is CERN-OHL-S v2. Keep `LICENSE` unmodified and preserve copyright notices. Check the licence of any third-party material before adding it.
- Commit or push only when asked.
