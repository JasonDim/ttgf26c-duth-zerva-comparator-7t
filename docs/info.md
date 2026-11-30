<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This project implements a full-custom 7-transistor CMOS open-loop analog voltage comparator (`comparator_7t`) designed in the SkyWater 130 nm (`SKY130A`) technology for Tiny Tapeout ($1\times 2$ analog tile).

The circuit consists of an on-chip biasing branch ($M_7, M_6, M_5$) generating an internal gate bias voltage of $V_{bias} \approx 0.651\,\text{V}$ and a tail current of $\approx 3.32\,\mu\text{A}$ ($P_{DC} \approx 5.97\,\mu\text{W}$ at $1.8\,\text{V}$), driving an NMOS differential input pair ($M_3, M_4$) with a PMOS current-mirror active load ($M_1, M_2$). When the non-inverting input `vin` (`ua[2]`) exceeds the reference voltage `vref` (`ua[1]`), the output `vout` (`ua[0]`) switches rail-to-rail toward $1.8\,\text{V}$ (`VDPWR`); when `vin < vref`, `vout` discharges to $0\,\text{V}$ (`VGND`).

## How to test

1. Apply the nominal $1.8\,\text{V}$ core supply ($V_{DPWR} = 1.8\,\text{V}$, $V_{GND} = 0\,\text{V}$) and select the `tt_um_zerva_comparator_7t` project on the Tiny Tapeout demoboard.
2. Apply a fixed DC reference voltage (e.g., $V_{ref} = 0.9\,\text{V}$) to analog pin `ua[1]`.
3. Apply a periodic input waveform (e.g., a $1\,\text{kHz}$ to $100\,\text{kHz}$ sine or triangle wave spanning $0.2\,\text{V}$ to $1.6\,\text{V}$) to analog pin `ua[2]` (`vin`).
4. Monitor analog pin `ua[0]` (`vout`) on an oscilloscope using a high-impedance ($10\,\text{M}\Omega$), low-capacitance probe to verify rail-to-rail switching ($0\,\text{V}$ to $1.8\,\text{V}$).

## External hardware

DC power supply (for $V_{ref}$), function generator (for $V_{in}$), and digital oscilloscope (to observe $V_{out}$).
