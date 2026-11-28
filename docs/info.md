<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

<!-- ## How it works

Explain how your project works

## How to test

Explain how to use your project

## External hardware

List external hardware used in your project (e.g. PMOD, LED display, etc), if any
## How it works -->

This project implements a **7-transistor CMOS analog comparator** with an **internal self-biasing circuit**, designed in the open-source **SkyWater 130nm (`SKY130A`)** process for a **1.8 V** supply (`VDPWR` / `VGND`).

### Circuit Architecture & Transistor Sizing
The comparator consists of a single-stage NMOS differential amplifier with an active PMOS current-mirror load and a self-biased tail current source:

- **Differential Input Pair (`M3`, `M4`):** Matched `nfet_01v8` transistors (`W = 1.0 µm`, `L = 0.5 µm`) driven by the non-inverting input `vin` (`ua[0]`) and the inverting reference voltage `vref` (`ua[1]`).
- **Active Current-Mirror Load (`M1`, `M2`):** Matched `pfet_01v8` transistors (`W = 2.0 µm`, `L = 0.5 µm`) connected to `VDPWR` (`1.8 V`), converting the differential current into a single-ended output voltage at `vout` (`ua[2]`).
- **Internal Biasing & Tail Current Source (`M5`, `M6`, `M7`):** A long-channel `pfet_01v8` transistor (`M7`, `W = 0.5 µm`, `L = 7.2 µm`) with its gate tied to `VGND` acts as an active resistor limiting the bias current into the diode-connected `nfet_01v8` (`M6`, `W = 2.0 µm`, `L = 1.0 µm`). This generates the internal bias voltage (`vbias`), which is mirrored `1:1` by `M5` (`W = 2.0 µm`, `L = 1.0 µm`) to sink the tail current to `VGND`.

### Simulated Performance Summary (`SKY130A`, `1.8 V`)
- **Optimal Rail-to-Rail Input Range:** `vref = 0.3 V` to `0.9 V`, achieving clean rail-to-rail switching (`V_OL ≈ 0 V`, `V_OH = 1.8 V`).
- **Extended Switching Range:** Functional threshold detection up to `vref = 1.5 V` (with `V_OL` rising up to `~0.75 V` at `vref = 1.5 V` before snapping to `1.8 V`, remaining below the `0.9 V` CMOS logic threshold).
- **Propagation Delay (`vref = 0.9 V`):** `t_PLH ≈ 5.5 ns` (low-to-high) and `t_PHL ≈ 11 ns` (high-to-low), yielding an average propagation delay of `t_P ≈ 8.2 ns`.

### Pinout Summary
- `ua[0]` (`vin`): Non-inverting analog input
- `ua[1]` (`vref`): Inverting reference analog input
- `ua[2]` (`vout`): Analog comparator output

## How to test

1. **Power Supply:** Power the Tiny Tapeout demoboard with standard `VDPWR = 1.8 V` and `VGND = 0 V`. No external bias pin is required since `vbias` is generated internally.
2. **Reference Voltage (`ua[1]`):** Apply a constant DC reference voltage `vref` (optimally between `0.3 V` and `0.9 V`, e.g., `0.9 V`) to `ua[1]` using a DC power supply or DAC channel.
3. **Input Signal (`ua[0]`):** Apply a low-frequency triangular wave or square wave (`0 V` to `1.8 V`, e.g., `1 kHz` – `10 kHz`) to `ua[0]` (`vin`) using a function generator. Note that on-chip testing through the Tiny Tapeout analog switch (`tt_asw_3v3`) and oscilloscope probe capacitance limits external switching speed compared to internal simulation.
4. **Output Observation (`ua[2]`):** Connect a high-impedance oscilloscope probe (`1 MΩ` / high-Z) to `ua[2]` (`vout`) and verify that `vout` transitions cleanly between `0 V` and `1.8 V` whenever `vin` crosses `vref`.

## External hardware

- DC power supply or Analog Discovery / DAC (to provide `vref` on `ua[1]`)
- Function generator (to apply a ramp/triangular or pulse test signal to `vin` on `ua[0]`)
- Two-channel digital oscilloscope with high-impedance probes (to observe `vin` on `ua[0]` and `vout` on `ua[2]`)
