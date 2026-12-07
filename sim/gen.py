#!/usr/bin/env python3
"""GF180 (gf180mcuD, 3.3 V devices) 7T comparator netlist + ngspice runner. Same topology as the SKY130 original:
M1/M2 PMOS mirror (M1 diode on n1), M3 (gate vin, n1 side) / M4 (gate vref, vout side) NMOS pair, M5 NMOS diode on vbias,
M6 NMOS tail, M7 PMOS (gate=VSS) pull-up into the M5 diode."""
import subprocess, re, os, tempfile
PDK = os.path.join(os.environ.get("PDK_ROOT", "/foss/pdks"), "gf180mcuD", "libs.tech", "ngspice")
DEF = dict(w12=4, l12=2, w34=4, l34=1, w56=2, l56=2, w7=0.5, l7=10)
def subckt(p):
    p = {**DEF, **p}
    return f"""
.subckt comparator_7t vdd vss vin vref vout
XM1 n1 n1 vdd vdd pfet_03v3 w={p['w12']}u l={p['l12']}u
XM2 vout n1 vdd vdd pfet_03v3 w={p['w12']}u l={p['l12']}u
XM3 n1 vin tail vss nfet_03v3 w={p['w34']}u l={p['l34']}u
XM4 vout vref tail vss nfet_03v3 w={p['w34']}u l={p['l34']}u
XM5 vbias vbias vss vss nfet_03v3 w={p['w56']}u l={p['l56']}u
XM6 tail vbias vss vss nfet_03v3 w={p['w56']}u l={p['l56']}u
XM7 vbias vss vdd vdd pfet_03v3 w={p['w7']}u l={p['l7']}u
.ends
"""
def header(corner="typical", mc=False):
    return f""".include {PDK}/design.ngspice
.lib {PDK}/sm141064.ngspice {corner}
""" + (f".lib {PDK}/sm141064.ngspice statistical\n" if mc else "")
def run(netlist, timeout=1500):
    with tempfile.NamedTemporaryFile("w", suffix=".spice", delete=False, dir=".") as f: f.write(netlist); fn = f.name
    r = subprocess.run(["ngspice", "-b", fn], capture_output=True, text=True, timeout=timeout); os.unlink(fn)
    out = r.stdout + r.stderr
    vals = {m.group(1).lower(): float(m.group(2)) for m in re.finditer(r"^\s*(\w+)\s*=\s*([-+0-9.eE]+)", out, re.M)}
    return vals, out
def dc_char(p, vdd=3.3, vref=1.65, corner="typical", temp=27):
    n = header(corner) + subckt(p) + f"""
.temp {temp}
Vdd vdd 0 {vdd}
Vss vss 0 0
Vref vref 0 {vref}
Vin vin 0 {vref}
Xc vdd vss vin vref vout comparator_7t
.control
op
let vb = v(xc.vbias)
let itot = -i(vdd)
print vb itot
dc vin {vref-0.3} {vref+0.3} 0.0005
let g = deriv(v(vout))
meas dc vth when v(vout)={vdd/2}
meas dc gmax max g
let ib = -i(vdd)
meas dc imax max ib
meas dc voh max v(vout)
meas dc vol min v(vout)
.endc
.end
"""
    v, out = run(n)
    if "vth" not in v: v["err"] = out[-400:]
    return v
if __name__ == "__main__":
    for l7 in (2, 4, 6, 8, 10, 15, 20, 30):
        v = dc_char({"l7": l7, "w7": 0.5})
        print(f"L7={l7:>3}um  vbias={v.get('vb',0):.3f}  Itot(op)={v.get('itot',0)*1e6:6.2f}uA  vth-vref={ (v.get('vth',0)-1.65)*1e3:+6.2f}mV  gain={v.get('gmax',0):6.1f}  VOL={v.get('vol',0):.3f} VOH={v.get('voh',0):.3f}  {v.get('err','')[:200]}")
