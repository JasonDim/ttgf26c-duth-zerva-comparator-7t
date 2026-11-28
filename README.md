<!-- ![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg)

# Tiny Tapeout Analog Project Template

- [Read the documentation for project](docs/info.md)

## What is Tiny Tapeout?

Tiny Tapeout is an educational project that aims to make it easier and cheaper than ever to get your digital designs manufactured on a real chip.

To learn more and get started, visit https://tinytapeout.com.

## Analog projects

For specifications and instructions, see the [analog specs page](https://tinytapeout.com/specs/analog/).

## Enable GitHub actions to build the results page

- [Enabling GitHub Pages](https://tinytapeout.com/faq/#my-github-action-is-failing-on-the-pages-part)

## Resources

- [FAQ](https://tinytapeout.com/faq/)
- [Digital design lessons](https://tinytapeout.com/digital_design/)
- [Learn how semiconductors work](https://tinytapeout.com/siliwiz/)
- [Join the community](https://tinytapeout.com/discord)

## What next?

- [Submit your design to the next shuttle](https://app.tinytapeout.com/).
- Edit [this README](README.md) and explain your design, how it works, and how to test it.
- Share your project on your social network of choice:
  - LinkedIn [#tinytapeout](https://www.linkedin.com/search/results/content/?keywords=%23tinytapeout) [@TinyTapeout](https://www.linkedin.com/company/100708654/)
  - Mastodon [#tinytapeout](https://chaos.social/tags/tinytapeout) [@matthewvenn](https://chaos.social/@matthewvenn)
  - X (formerly Twitter) [#tinytapeout](https://twitter.com/hashtag/tinytapeout) [@tinytapeout](https://twitter.com/tinytapeout)
  - Bluesky [@tinytapeout.com](https://bsky.app/profile/tinytapeout.com)  -->

  ![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg)

# 7-Transistor CMOS Analog Comparator (`tt_um_zerva_comparator_7t`)

- **Author:** Maria Zerva
- **Technology / PDK:** SkyWater 130nm (`SKY130A`)
- **Target Shuttle:** Tiny Tapeout SKY130 (`TTSKY26d`)
- **Tile Footprint:** `1x2` (`160 µm × 225 µm`)
- **Analog Pins Used:** `3` (`ua`, `ua`, `ua`)
- **Power Supply:** `1.8 V` (`VDPWR` / `VGND`)

## Overview

This repository contains the complete design, layout, verification, and documentation files for a **7-transistor CMOS analog comparator** with an **internal self-biasing circuit**, implemented in `SKY130A` for fabrication through Tiny Tapeout.

The circuit comprises an NMOS differential input pair (`M3`, `M4`), an active PMOS current-mirror load (`M1`, `M2`), and an internal biasing network (`M5`, `M6`, `M7`) that generates the bias voltage (`vbias`) on-chip without requiring an external bias pin.

## Pinout

| Tiny Tapeout Pin | Signal Name | Direction | Description |
| :--- | :--- | :--- | :--- |
| `VDPWR` | `vdd` | Power | `1.8 V` positive power supply |
| `VGND` | `vss` | Ground | `0 V` ground reference |
| `ua` | `vin` | Analog Input | Non-inverting comparator input |
| `ua` | `vref` | Analog Input | Inverting reference voltage input |
| `ua` | `vout` | Analog Output | Rail-to-rail comparator output |

*(All unused digital output pins `uo_out[7:0]`, `uio_out[7:0]`, and `uio_oe[7:0]` are tied to `VGND` according to Tiny Tapeout analog specifications.)*

## Repository Structure

- `info.yaml`: Tiny Tapeout project metadata, tile configuration (`1x2`), and pinout mapping.
- `src/project.v`: Verilog black-box module stub for Tiny Tapeout chip integration.
- `gds/tt_um_zerva_comparator_7t.gds`: Final hierarchical GDSII layout file.
- `lef/tt_um_zerva_comparator_7t.lef`: Abstract LEF file exported with `-pinonly`.
- `xschem/`: Xschem schematics (`.sch`), symbols (`.sym`), and testbenches.
- `mag/`: Hierarchical Magic VLSI layout files (`.mag`).
- `spice/`: Pre-layout and post-layout extracted SPICE netlists and simulation results.
- `verification/`: DRC (`0 errors`) and Netgen LVS (`Circuits match uniquely`) reports.
- `docs/info.md`: Project datasheet and hardware testing instructions.
- `docs/`: Technical report (PDF) and simulation/layout figures.

## Documentation

- Detailed circuit operation and testing procedures are available in [`docs/info.md`](docs/info.md).
- For general Tiny Tapeout analog specifications, see [://tinytapeout.com](https://://tinytapeout.com/).

