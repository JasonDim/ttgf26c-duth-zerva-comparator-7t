#!/usr/bin/env python3
import json, statistics, concurrent.futures as cf, random
from gen import subckt, header, run
P = dict(w12=4, l12=2, w34=4, l34=1, w56=2, l56=2, w7=0.5, l7=20)
def tran(cl_pf, corner="typical", temp=27, vdd=3.3, ov=0.05):
    vr = vdd/2
    n = header(corner) + subckt(P) + f"""
.temp {temp}
Vdd vdd 0 {vdd}
Vss vss 0 0
Vref vref 0 {vr}
Vin vin 0 PULSE({vr-ov} {vr+ov} 2u 10n 10n 40u 80u)
Xc vdd vss vin vref vout comparator_7t
Rpath vout pad 500
Cl pad 0 {cl_pf}p
.control
tran 20n 82u 0 50n
meas tran tplh TRIG v(vin) VAL={vr} RISE=1 TARG v(pad) VAL={vdd/2} RISE=1
meas tran tphl TRIG v(vin) VAL={vr} FALL=1 TARG v(pad) VAL={vdd/2} FALL=1
.endc
.end
"""
    v, out = run(n); return v
res = {}
with cf.ThreadPoolExecutor(6) as ex:
    jobs = {(cl, c, t, vdd): ex.submit(tran, cl, c, t, vdd) for cl in (1, 5, 15) for (c, t, vdd) in [("typical",27,3.3),("ss",125,3.0),("ff",-40,3.6)]}
    for k, j in jobs.items():
        v = j.result(); res[str(k)] = v
        print(f"CL={k[0]:>2}pF {k[1]:>7} {k[2]:>4}C {k[3]}V : tPLH={v.get('tplh',float('nan'))*1e6:6.2f}us  tPHL={v.get('tphl',float('nan'))*1e6:6.2f}us")
# power-up: supply ramps 1us and 100us, vin=vref+50mV and vref-50mV -> final output and vbias
def pwr(tr, sign):
    n = header() + subckt(P) + f"""
Vdd vdd 0 PWL(0 0 {tr}u 3.3)
Vss vss 0 0
Vref vref 0 1.65
Vin vin 0 {1.65+sign*0.05}
Xc vdd vss vin vref vout comparator_7t
Rpath vout pad 500
Cl pad 0 5p
.control
tran 50n {tr+60}u 0 200n
meas tran vout_end FIND v(pad) AT={tr+59}u
meas tran vb_end FIND v(xc.vbias) AT={tr+59}u
.endc
.end
"""
    return run(n)[0]
for tr in (1, 100):
    for s in (1, -1):
        v = pwr(tr, s); print(f"power-up ramp {tr:>3}us, vin=vref{'+' if s>0 else '-'}50mV: vout={v.get('vout_end',float('nan')):.3f} V  vbias={v.get('vb_end',float('nan')):.3f} V")
# Monte Carlo mismatch (local) + global, offset at vref=1.65, VDD 3.3
def mc(seed):
    n = f"""
.param sw_stat_global=1 sw_stat_mismatch=1
""" + header("typical", mc=True) + subckt(P) + f"""
Vdd vdd 0 3.3
Vss vss 0 0
Vref vref 0 1.65
Vin vin 0 1.65
Xc vdd vss vin vref vout comparator_7t
.option seed={seed}
.control
dc vin 1.45 1.85 0.0005
meas dc vth when v(vout)=1.65
let ib=-i(vdd)
meas dc imax max ib
.endc
.end
"""
    return run(n)[0]
with cf.ThreadPoolExecutor(8) as ex: mcr = list(ex.map(mc, range(1, 201)))
off = [(v["vth"] - 1.65) * 1e3 for v in mcr if "vth" in v]; cur = [v["imax"]*1e6 for v in mcr if "imax" in v]
res["mc"] = dict(n=len(off), mean_mV=statistics.mean(off), sigma_mV=statistics.pstdev(off), min=min(off), max=max(off), i_min=min(cur), i_max=max(cur))
print(f"Monte Carlo (global+mismatch) {len(off)}/200 runs: offset mean {statistics.mean(off):+.2f} mV, sigma {statistics.pstdev(off):.2f} mV, range {min(off):+.2f}..{max(off):+.2f} mV; supply current {min(cur):.2f}..{max(cur):.2f} uA")
json.dump(res, open("char_tran_mc.json","w"), indent=1, default=str)
