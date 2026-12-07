#!/usr/bin/env python3
import itertools, json, statistics, concurrent.futures as cf
from gen import subckt, header, run, dc_char
P = dict(w12=4, l12=2, w34=4, l34=1, w56=2, l56=2, w7=0.5, l7=20)
res = {"sizing": P}
# 1) input common-mode range (VDD 3.3, TT 27C)
cm = []
with cf.ThreadPoolExecutor(12) as ex:
    for vref, v in zip([0.3,0.5,0.7,0.9,1.1,1.3,1.65,2.0,2.3,2.6,2.8,3.0], ex.map(lambda r: dc_char(P, vref=r), [0.3,0.5,0.7,0.9,1.1,1.3,1.65,2.0,2.3,2.6,2.8,3.0])):
        cm.append(dict(vref=vref, off_mV=(v.get("vth", float("nan"))-vref)*1e3 if "vth" in v else None, gain=v.get("gmax"), vol=v.get("vol"), voh=v.get("voh"), i_uA=v.get("itot",0)*1e6))
res["cm"] = cm
# 2) PVT at vref = 1.65 V
pvt = []
combos = list(itertools.product(["typical","ff","ss","fs","sf"], [-40,27,125], [3.0,3.3,3.6]))
def f(c):
    corner, t, vdd = c; v = dc_char(P, vdd=vdd, vref=vdd/2, corner=corner, temp=t)
    return dict(corner=corner, temp=t, vdd=vdd, off_mV=(v["vth"]-vdd/2)*1e3 if "vth" in v else None, gain=v.get("gmax"), i_uA=v.get("itot",0)*1e6, vol=v.get("vol"), voh=v.get("voh"))
with cf.ThreadPoolExecutor(15) as ex: pvt = list(ex.map(f, combos))
res["pvt"] = pvt
json.dump(res, open("char_dc.json","w"), indent=1)
print("CM range (VDD 3.3, TT):")
for c in cm: print(f"  vref={c['vref']:.2f}  off={c['off_mV'] if c['off_mV'] is None else round(c['off_mV'],2)} mV  gain={c['gain'] and round(c['gain'],1)}  VOL={c['vol'] and round(c['vol'],3)}  VOH={c['voh'] and round(c['voh'],3)}  I={c['i_uA']:.2f}uA")
ok = [p for p in pvt if p["off_mV"] is not None]
print(f"PVT ({len(ok)}/{len(pvt)} functional): I {min(p['i_uA'] for p in ok):.2f}..{max(p['i_uA'] for p in ok):.2f} uA, offset {min(p['off_mV'] for p in ok):+.2f}..{max(p['off_mV'] for p in ok):+.2f} mV, gain {min(p['gain'] for p in ok):.0f}..{max(p['gain'] for p in ok):.0f}, VOL max {max(p['vol'] for p in ok):.3f} V, VOH min {min(p['voh'] for p in ok):.3f} V")
for p in sorted(ok, key=lambda p: p['i_uA'])[:2]+sorted(ok, key=lambda p: p['i_uA'])[-2:]: print("   ", p)
