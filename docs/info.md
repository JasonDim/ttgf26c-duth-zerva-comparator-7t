<!---
This file is used to generate the project datasheet.
-->

## How it works

A full-custom 7-transistor CMOS open-loop voltage comparator (design: Maria Zerva), implemented in GF180MCU
(`gf180mcuD`) with 3.3 V devices (`nfet_03v3`, `pfet_03v3`) in a 1x2 analog tile, supplied from `VDPWR` = 3.3 V.

- **M3/M4:** NMOS differential pair. `vin` (`ua[2]`) drives M3 and `vref` (`ua[1]`) drives M4.
- **M1/M2:** PMOS current-mirror load. M1 is diode-connected.
- **M5/M6/M7:** internal bias. M7 (PMOS, gate tied to `VGND`) feeds the M5 diode, and M6 mirrors this current as the tail source.
  No external bias pin is needed.
- **Output polarity:** `vout` (`ua[0]`) goes **high when `vin > vref`** and low when `vin < vref`.

| Device | Type | W / L (µm) |
|---|---|---|
| M1, M2 | pfet_03v3 | 4 / 2 |
| M3, M4 | nfet_03v3 | 4 / 1 |
| M5, M6 | nfet_03v3 | 2 / 2 |
| M7 | pfet_03v3 | 0.5 / 20 |

Simulated GF180 performance (post-layout, extracted from the final GDS; TT corner, 27 °C, VDD 3.3 V, VREF 1.65 V unless noted):

| Parameter | Value |
|---|---|
| Supply current / power | 3.53 µA / 11.6 µW (1.86 to 6.24 µA over process, −40 to 125 °C and 3.0 to 3.6 V) |
| Gain at the switching point | 328 V/V (301 to 347 over PVT) |
| Input offset | −2.2 mV systematic; mismatch σ ≈ 3.9 mV (Monte Carlo, 100 runs) |
| Input common-mode range | 0.3 to 2.7 V (typical); **0.4 to 2.3 V guaranteed** over the simulated corners |
| Output high (VOH) | ≈ VDD |
| Output low (VOL) | **not rail-to-rail**: ≈0 V for VREF below 1 V, 0.51 V at VREF 1.65 V, about 0.73 V with 50 mV overdrive; rises with VREF (1.26 V at 2.6 V) |
| Delay, 50 mV overdrive, 500 Ω series + 5 pF (assumed load) | 5.2 µs (rising) / 10.0 µs (falling); worst corner (SS, 125 °C, 3.0 V) 10.5 / 19.3 µs |
| Delay vs. load | about 1 µs/pF rising and 2 µs/pF falling. A series resistance of 0 to 2 kΩ changes the delay by less than 0.1 µs |

The output is a weak analog node with about 1.8 µA per branch, so the switching speed is set by the external capacitance on
`ua[0]`, including pad, board and probe.

**Load assumptions:** the GF180 analog switch and pad characteristics for this shuttle are not published. The loads above
(series resistance of 0 to 2 kΩ, capacitance of 1 to 50 pF to ground) are **assumed** values for simulation, not official interface specifications.

**Limitations:**
- The output is not rail-to-rail. VOL follows the reference: about 0.5 V at VREF 1.65 V, rising with VREF.
- Propagation delay is in the µs range and scales with the load capacitance (about 1 µs/pF rising, 2 µs/pF falling).
- The bias has no reference, so the supply current varies from 1.9 to 6.2 µA over process, temperature and supply, and the speed varies with it.
- Keep both inputs within 0.4 to 2.3 V (guaranteed over the simulated corners; 0.3 to 2.7 V typical).

## How to test

1. Supply 3.3 V (`VDPWR`) and enable the project.
2. Apply a DC reference to `ua[1]` (`vref`), for example 1.0 to 1.65 V. Keep `vref` and `vin` within **0.4 to 2.3 V**.
3. Apply a slow triangle or sine wave to `ua[2]` (`vin`) around `vref`, for example 1 kHz, ±0.3 V.
4. Observe `ua[0]` (`vout`) with a high-impedance oscilloscope probe (10 MΩ, preferably ≤ 10 pF). `vout` is high while
   `vin > vref` and low while `vin < vref`. Expect µs-range edges, and a low level of a few hundred mV (not 0 V) at mid-rail references.
5. To estimate the offset, sweep `vin` slowly through `vref` and note where `vout` crosses VDD/2. Expect a few mV, which varies from chip to chip.
6. Optionally measure the supply current of the project (≈3.5 µA typical).

Do not load `ua[0]` with low impedances. The comparator cannot drive resistive loads or more than a few tens of pF at useful speed.
Use a buffer (for example an op-amp follower or a Schmitt-trigger input) if a logic-level signal is needed.

## External hardware

Adjustable DC supply or DAC for `vref`, function generator for `vin`, and an oscilloscope with a high-impedance probe for `vout`.
