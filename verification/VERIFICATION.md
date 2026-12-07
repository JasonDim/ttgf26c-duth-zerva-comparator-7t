# Verification summary: tt_um_zerva_comparator_7t (GF180MCU)

Original design: Maria Zerva (SKY130A, https://github.com/mairazerva/tt_um_zerva_comparator_7t @ `a20a098`).
GF180MCU implementation: same 7-transistor topology, new device sizes and a new layout (no SKY130 geometry reused).

## Tools and PDK
| Item | Version |
|---|---|
| PDK (design, simulation, extraction, LVS) | gf180mcuD, open_pdks `54435919abffb937387ec956209f9cf5fd2dfbee` |
| PDK (official precheck) | gf180mcuD, open_pdks `e8daeda73ca8f5814dbc0b11d1d05802251a3750` (as pinned by `tt-gds-action/precheck@ttgf26c`) |
| Magic / netgen / ngspice / Xschem | 8.3.685 / 1.5.324 / ngspice-47 / 3.4.8RC |
| KLayout (precheck, GF180 DRC deck) | 0.30.8 |
| Tiny Tapeout support tools / template | tt-support-tools `53ac72e`, `tech/gf180mcuD/def/analog/tt_analog_1x2.def` |

## Physical verification (final GDS)
| Check | Result |
|---|---|
| Magic DRC (gf180mcuD) | 0 errors ([drc_magic.txt](drc_magic.txt)) |
| KLayout GF180MCU DRC, full deck without density/antenna (precheck) | pass |
| Antenna (GF180 antenna deck, precheck) | pass |
| Official Tiny Tapeout precheck | **13/13 pass** ([precheck/results.md](precheck/results.md)) |
| LVS (netgen, `gf180mcuD_setup.tcl`) vs Xschem schematic | **Circuits match uniquely**: 7 devices, 8 nets ([lvs/lvs_report.txt](lvs/lvs_report.txt)) |
| LVS negative controls (device recognition) | wrong W → property error (28.6 % > 1 %); PFET → NFET swap → no match; wrong bulk → no match |
| Density (GF180 density deck, informational) | minimum-density rules (Poly, Metal1-5, MetalTop) not met by the bare macro. Tiny Tapeout adds fill at chip level, so this check is excluded from the official precheck ([density_info_drc.xml](density_info_drc.xml)) |

The LVS "port errors" are only the template input pins that the design leaves unconnected (`clk`, `ena`, `rst_n`, `ui_in`,
`uio_in`, `ua[3..7]`). `VDPWR`, `VGND` and `ua[0..2]` match. The unused outputs are tied to `VGND` and merge into that net.

Device check from the extracted netlist: M1/M2 pfet_03v3 4/2 (bulk VDPWR), M3/M4 nfet_03v3 4/1 (bulk VGND),
M5/M6 nfet_03v3 2/2 (bulk VGND), M7 pfet_03v3 0.5/20 (bulk VDPWR). No dualgate layer is used (3.3 V devices).

## Parasitic extraction
Magic C extraction (area, fringe and coupling) of the final GDS: [spice/tt_um_zerva_comparator_7t_pex.spice](../spice/tt_um_zerva_comparator_7t_pex.spice).
Largest node capacitances: vout ≈ 7.5 fF (including the route to `ua[0]`), vbias ≈ 4.6 fF, n1 ≈ 4.2 fF, tail ≈ 2.2 fF; VDPWR-VGND 121 fF.

## Schematic vs. post-layout (TT, 27 °C, 3.3 V, VREF 1.65 V)
| Parameter | Schematic | Post-layout |
|---|---|---|
| Supply current / power | 3.53 µA / 11.6 µW | 3.53 µA / 11.6 µW |
| Gain | 328 V/V | 328 V/V |
| Systematic offset | −2.21 mV | −2.21 mV |
| Mismatch offset σ (100-run MC) | 4.2 mV | 3.9 mV |
| VOL / VOH | 0.51 / 3.30 V | 0.51 / 3.30 V |
| Input CM range (TT) | 0.3 to 2.6 V | 0.3 to 2.7 V (explicit criteria below) |
| tPLH / tPHL, 50 mV, 500 Ω + 5 pF | 5.17 / 9.96 µs | 5.18 / 9.98 µs |
| PVT (5 corners × −40/27/125 °C × 3.0/3.3/3.6 V) | 45/45 functional | 45/45 functional |

Functional criteria: |offset| < 10 mV, VOH ≥ VDD − 0.3 V, VOH − VOL ≥ 1 V, correct polarity.
Guaranteed common-mode range over SS 125 °C 3.0 V, FF −40 °C 3.6 V, SF 125 °C 3.0 V, FS −40 °C 3.6 V and TT 27 °C 3.0/3.6 V: **0.4 to 2.3 V**.

Layout parasitics are negligible against the external load, so there is no measurable schematic-to-layout degradation.

## Delay and load (post-layout)
The output path is modelled as a series resistance Rs (analog switch and pad) followed by a capacitance C to ground. There is no published
GF180 `tt_asw_5v0` specification, so Rs ∈ {0, 0.5, 2} kΩ and C ∈ {1, 5, 10, 20, 50} pF were swept. These are **assumed** interface conditions.

| Condition (TT, 27 °C, 3.3 V, 50 mV, Rs 500 Ω) | 1 pF | 5 pF | 10 pF | 20 pF | 50 pF |
|---|---|---|---|---|---|
| tPLH / tPHL (µs) | 1.05 / 2.03 | 5.18 / 9.98 | 10.35 / 19.92 | 20.69 / 39.81 | 51.70 / 99.46 |

Overdrive at 5 pF: 5 mV 25.5/71.9 µs, 10 mV 18.1/45.1 µs, 20 mV 10.8/23.0 µs, 200 mV 2.6/4.8 µs.
Corners at 5 pF: SS 125 °C 3.0 V 10.5/19.3 µs, SF 125 °C 3.0 V 7.6/14.6 µs, FS −40 °C 3.6 V 3.7/7.4 µs, FF −40 °C 3.6 V 2.8/5.9 µs.
Worst simulated: SS 125 °C 3.0 V, 15 pF: 31.5/48.5 µs. Rs from 0 to 2 kΩ changes the delay by < 0.1 µs.

## Start-up and stress
Supply ramps of 1 µs, 100 µs and 1 ms at TT, SS 125 °C and FF −40 °C: the bias always starts (M7 is always on), and the output settles
correctly for ±50 mV inputs (3.25 to 3.26 V high, 0.73 to 0.75 V low with 50 mV overdrive).
All device terminals stay between VGND and VDPWR, so the maximum terminal voltage is the supply (≤ 3.6 V), within the 3.3 V device
operating range (3.3 V ± 10 %). No 5 V rail is used.

## Hashes
| File | SHA-256 |
|---|---|
| gds/tt_um_zerva_comparator_7t.gds | `e6d14eec33d608d2546d5ccb13c4afb5d324c15a8b1e0a024a0559aeb15e6b38` |
| lef/tt_um_zerva_comparator_7t.lef | `fdc1163dfc3d745a7a58bcf3912821dbeaced9ecafd11d75ccad0bab364e165a` |

## Limitations
- The bias has no reference, so the current varies from 1.9 to 6.2 µA with process, temperature and supply. This is inherent to the original topology.
- The output is not rail-to-rail: VOL follows the tail node (≈0.5 V at mid-rail).
- The output is slow into pad and probe capacitance (µs range).
- The analog switch and pad characteristics of the GF180 chip are not published. The delay figures use the swept, assumed loads above.
- Remote GitHub CI has not run yet (the repository is not published).
