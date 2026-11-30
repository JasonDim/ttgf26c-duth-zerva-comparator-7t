
  ![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg)

# 7-Transistor CMOS Analog Comparator (`tt_um_zerva_comparator_7t`)

- **Author:** Maria Zerva
- **Technology / PDK:** SkyWater 130nm (`SKY130A`)
- **Target Shuttle:** Tiny Tapeout SKY130 (`TTSKY26d`)
- **Tile Footprint:** `1x2` (`161.000 µm × 225.760 µm`)
- **Analog Pins Used:** `3` (`ua`: `vout`, `ua`: `vref`, `ua`: `vin`)
- **Power Supply:** `1.8 V` (`VDPWR` / `VGND`)


## Overview

This repository contains the complete design, layout, verification, and documentation files for a **7-transistor CMOS analog comparator** with an **internal self-biasing circuit**, implemented in `SKY130A` for fabrication through Tiny Tapeout.

The circuit comprises an NMOS differential input pair (`M3`, `M4`), an active PMOS current-mirror load (`M1`, `M2`), and an internal biasing network (`M5`, `M6`, `M7`) that generates the bias voltage (`vbias`) on-chip without requiring an external bias pin.

## Pinout

| Tiny Tapeout Pin | Signal Name | Direction | Description |
| :--- | :--- | :--- | :--- |
| `VDPWR` | `vdd` | Power | `1.8 V` positive power supply |
| `VGND` | `vss` | Ground | `0 V` ground reference |
| `ua[0]` | `vout` | Analog Output | Rail-to-rail comparator output |
| `ua[1]` | `vref` | Analog Input | Inverting reference voltage input |
| `ua[2]` | `vin` | Analog Input | Non-inverting comparator input |

*(All unused digital output pins `uo_out[7:0]`, `uio_out[7:0]`, and `uio_oe[7:0]` are tied to `VGND` according to Tiny Tapeout analog specifications.)*

## Repository Structure

- `info.yaml`: Tiny Tapeout project metadata, tile configuration (`1x2`), and pinout mapping.
- `src/project.v`: Verilog black-box module stub for Tiny Tapeout chip integration.
- `gds/tt_um_zerva_comparator_7t.gds`: Final hierarchical GDSII layout file.
- `lef/tt_um_zerva_comparator_7t.lef`: Abstract LEF file exported with `-pinonly`.
- `xschem/`: Xschem schematics (`.sch`), symbol (`.sym`), and testbench (`tb_7t_sb.sch`).
- `mag/`: Hierarchical Magic VLSI layout files (`tt_um_zerva_comparator_7t.mag`, `comparator_7t.mag`, and device/pair subcells).
- `spice/`: Extracted layout and post-layout parasitic (PEX) SPICE netlists (`comparator_7t_layout.spice`, `comparator_7t_pex.spice`).
- `verification/`: DRC (`0 errors`) and Netgen LVS (`Circuits match uniquely`) reports (`drc_report.txt`, `lvs_report.txt`).
- `docs/info.md`: Project datasheet and hardware testing instructions.
- `docs/tt_um_zerva_comparator_7t.pdf`: Full technical report (PDF).
/info.md).
- For general Tiny Tapeout analog specifications, see [tinytapeout.com](https://tinytapeout.com/).

