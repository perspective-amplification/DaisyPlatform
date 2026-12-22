# DaisyPlatform

Open hardware for a flexible Daisy Seed guitar effects platform: a controller board with footswitches, knobs, encoders, a colour display and audio jacks. The hardware is deliberately not tied to one effect, so the same board can run a stereo multi-effects pedal or sit inside an amp as a mono effects loop with a cab simulator, depending on the firmware loaded.

## Companion projects

| Project | Contents | Tested with this hardware |
|---------|----------|---------------------------|
| [DaisyFX](https://github.com/perspective-amplification/DaisyFX) | Multi-effects firmware (stereo pedal and amp builds) | v1.5.0, on R1 and R2 boards |

The firmware is a separate project with its own licence (GPL-3.0-or-later). Pin assignments are defined in `hardware_pins.h` in DaisyFX and must be kept consistent with this design.

## What is on the board

From the firmware's point of view the board provides:

- a Daisy Seed module
- six potentiometers and an expression input
- four footswitches
- two rotary encoders with push buttons
- five jack insertion-detect signals
- two LEDs and an active-low true-bypass output
- a 240 x 320 colour SPI display *[Check: display module and size]*

*[Check: add the audio input and output stage, power supply and board dimensions.]*

## Repository layout

| Path | Contents |
|------|----------|
| `hardware/` | `Daisy.eprj2`, the EasyEDA Pro project (schematic sheets: Daisy, Input Output, Potentiometers, Switches; one PCB) |
| `mechanical/` | `Panel.dxf` (panel artwork), `Display.scad` (parametric display bezel and standoff), `Bezel1.stl` to `Bezel3.stl` (versions of the bezel, for printing) and `Standoff.stl` (the standoff) |
| `docs/reference/` | Index of third-party documents (the documents themselves are not committed) |

Print `Bezel3.stl`: it is currently the best of the three. The pots set the depth at which the board, and so the display, sits behind the top panel. This bezel extends below the level of the display, so it still reaches below the top panel at that depth.

`Display.scad` uses the OpenSCAD [threadlib](https://github.com/adrianschlatter/threadlib) library, which is not included. `Display.stl` is generated from it and is not committed.

## Licence

Copyright (c) 2026 Oliver Gardiner.

This source describes Open Hardware and is licensed under the CERN-OHL-S v2. You may redistribute and modify it under the terms of the [CERN Open Hardware Licence Version 2 - Strongly Reciprocal](LICENSE).

This source is distributed WITHOUT ANY EXPRESS OR IMPLIED WARRANTY, INCLUDING OF MERCHANTABILITY, SATISFACTORY QUALITY AND FITNESS FOR A PARTICULAR PURPOSE. Please see the CERN-OHL-S v2 for applicable conditions.

Earlier revisions that were published under the MIT licence remain available under that licence.

The firmware is a separate project with its own licence.

Source location: https://github.com/perspective-amplification/DaisyPlatform
