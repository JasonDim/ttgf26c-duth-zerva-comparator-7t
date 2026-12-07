#!/usr/bin/env bash
# Rebuild the GF180 layout (mag/*.mag), GDS and LEF from mag/build_layout.tcl.
# Requires: magic with the gf180mcuD tech (PDK_ROOT), and the official TT GF180 analog template DEF
# (https://github.com/TinyTapeout/tt-support-tools/blob/main/tech/gf180mcuD/def/analog/tt_analog_1x2.def).
set -euo pipefail
cd "$(dirname "$0")"
: "${PDK_ROOT:?set PDK_ROOT}"; export PDK=gf180mcuD
export TEMPLATE_DEF="${TEMPLATE_DEF:-$PWD/tt_analog_1x2.def}"
export OUTDIR="$(cd .. && pwd)"
# x positions (um) of uo_out[7:0], uio_out[7:0], uio_oe[7:0] in the 1x2 template (tied to VGND)
export OUTPUT_XS="83.72 76.44 69.16 61.88 54.60 47.32 40.04 32.76 141.96 134.68 127.40 120.12 112.84 105.56 98.28 91.00 200.20 192.92 185.64 178.36 171.08 163.80 156.52 149.24"
magic -dnull -noconsole -rcfile "$PDK_ROOT/gf180mcuD/libs.tech/magic/gf180mcuD.magicrc" build_layout.tcl
