#!/usr/bin/env python3
"""Post-layout DUT wrapper: PEX netlist of the final GDS exposed as subckt comparator_7t(vdd vss vin vref vout)."""
import os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gen
PEX = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "spice", "tt_um_zerva_comparator_7t_pex.spice")
txt = open(PEX).read()
hdr = re.search(r"^\.subckt tt_um_zerva_comparator_7t((?:.*\n\+.*)*.*)", txt, re.M).group(1)
ports = hdr.replace("\n+", " ").split()
conn = {"ua[0]": "vout", "ua[1]": "vref", "ua[2]": "vin", "VDPWR": "vdd", "VGND": "vss"}
def subckt_pex(_p=None):
    nodes = " ".join(conn.get(p, "vss") for p in ports)   # unused template inputs / ua[3..7] tied to ground
    return f"\n.include {PEX}\n.subckt comparator_7t vdd vss vin vref vout\nXpex {nodes} tt_um_zerva_comparator_7t\n.ends\n"
def use_pex(): gen.subckt = subckt_pex
