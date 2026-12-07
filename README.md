![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg)

# 7-Transistor CMOS Analog Comparator (GF180MCU)

A full-custom 7-transistor CMOS analog comparator with internal biasing.

- **Designer:** Maria Zerva ([@mairazerva](https://github.com/mairazerva)), Democritus University of Thrace
- **Top module:** `tt_um_zerva_comparator_7t`
- **Technology:** GF180MCU (`gf180mcuD`), 3.3 V devices `nfet_03v3` / `pfet_03v3`
- **Shuttle:** Tiny Tapeout TTGF26c (custom analog)
- **Tiles:** 1x2 analog tile, 3 analog pins
- **Supply:** `VDPWR` = 3.3 V, `VGND` (no `VAPWR`)
- **Documentation:** [docs/info.md](docs/info.md)
- **3D viewer:** https://jasondim.github.io/ttgf26c-duth-zerva-comparator-7t/
- **Original SKY130 design:** [mairazerva/tt_um_zerva_comparator_7t](https://github.com/mairazerva/tt_um_zerva_comparator_7t) (kept in [sky130_original/](sky130_original/))

## Pinout

| Pin | Signal | Description |
|---|---|---|
| `ua[0]` | `vout` | Comparator output (high when `vin > vref`) |
| `ua[1]` | `vref` | Reference input |
| `ua[2]` | `vin` | Signal input |
| `VDPWR` / `VGND` | | 3.3 V supply / ground |

The unused digital outputs (`uo_out`, `uio_out`, `uio_oe`) are tied to `VGND` in the layout. The digital inputs are not used.

## GF180 results (post-layout, TT 27 °C, 3.3 V)

3.53 µA / 11.6 µW · gain 328 V/V · offset −2.2 mV systematic, σ ≈ 3.9 mV mismatch · input range 0.4 to 2.3 V over corners ·
VOL ≈ 0.5 V at mid-rail (not rail-to-rail) · delay 5.2 / 10.0 µs at 50 mV overdrive into an assumed 500 Ω + 5 pF load (no official GF180 pad spec) · 45/45 PVT points functional.
Details are in [docs/info.md](docs/info.md) and [verification/VERIFICATION.md](verification/VERIFICATION.md).

## Repository structure

| Path | Content |
|---|---|
| `info.yaml`, `src/project.v` | Tiny Tapeout metadata and Verilog interface stub |
| `gds/`, `lef/` | Final GDS and LEF (`custom_gds` flow) |
| `mag/` | Editable Magic layout (`tt_um_zerva_comparator_7t.mag` and device cells) and the generator script `build_layout.tcl` / `build.sh` |
| `xschem/` | GF180 schematic `comparator_7t.sch` and symbol `comparator_7t.sym` |
| `spice/` | Schematic (LVS) netlist, extracted layout netlist, PEX netlist |
| `sim/` | ngspice characterisation scripts (pre- and post-layout, PVT, Monte Carlo); set `PDK_ROOT` |
| `verification/` | DRC, LVS (including negative controls), PEX, official precheck and simulation results |
| `sky130_original/` | Original SKY130A design (Xschem, Magic, GDS/LEF, SPICE, report) |

## Licence

Apache License 2.0 (see `LICENSE`).
