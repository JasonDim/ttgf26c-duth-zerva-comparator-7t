#!/usr/bin/env python3
"""Post-layout characterisation (PEX of final GDS) vs schematic, GF180 gf180mcuD, VDPWR nominal 3.3 V."""
import os, sys, json, itertools, statistics, concurrent.futures as cf
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gen, dut
P = dict(w12=4, l12=2, w34=4, l34=1, w56=2, l56=2, w7=0.5, l7=20)
SCH = gen.subckt
def sub(kind): return SCH(P) if kind == "sch" else dut.subckt_pex()
def run(net): return gen.run(net, timeout=1500)[0]
def dc(kind, vdd=3.3, vref=None, corner="typical", temp=27):
    vref = vdd/2 if vref is None else vref
    n = gen.header(corner) + sub(kind) + f"""
.temp {temp}
Vdd vdd 0 {vdd}
Vss vss 0 0
Vref vref 0 {vref}
Vin vin 0 {vref}
Xc vdd vss vin vref vout comparator_7t
.control
op
let itot = -i(vdd)
print itot
dc vin {max(0,vref-0.3)} {min(vdd,vref+0.3)} 0.0005
meas dc vth when v(vout)={vdd/2}
let g = deriv(v(vout))
meas dc gmax max g
meas dc voh max v(vout)
meas dc vol min v(vout)
.endc
.end
"""
    v = run(n); v.update(kind=kind, vdd=vdd, vref=vref, corner=corner, temp=temp)
    v["off_mV"] = (v["vth"]-vref)*1e3 if "vth" in v else None
    v["functional"] = bool(v.get("off_mV") is not None and abs(v["off_mV"]) < 10 and v.get("voh",0) >= vdd-0.3 and v.get("voh",0)-v.get("vol",9) >= 1.0)
    return v
def tran(kind, ov=0.05, cl=5, rs=500, corner="typical", temp=27, vdd=3.3):
    vr = vdd/2; T = 400e-6 if cl >= 20 else 160e-6
    n = gen.header(corner) + sub(kind) + f"""
.temp {temp}
Vdd vdd 0 {vdd}
Vss vss 0 0
Vref vref 0 {vr}
Vin vin 0 PULSE({vr-ov} {vr+ov} 5u 10n 10n {T/2} {T})
Xc vdd vss vin vref vout comparator_7t
Rs vout pad {max(rs,1e-3)}
Cl pad 0 {cl}p
.control
tran 20n {T+6e-6} 0 100n
meas tran tplh TRIG v(vin) VAL={vr} RISE=1 TARG v(pad) VAL={vdd/2} RISE=1
meas tran tphl TRIG v(vin) VAL={vr} FALL=1 TARG v(pad) VAL={vdd/2} FALL=1
.endc
.end
"""
    v = run(n); v.update(kind=kind, ov=ov, cl=cl, rs=rs, corner=corner, temp=temp, vdd=vdd); return v
def powerup(kind, tr_us, sign, corner="typical", temp=27):
    n = gen.header(corner) + sub(kind) + f"""
.temp {temp}
Vdd vdd 0 PWL(0 0 {tr_us}u 3.3)
Vss vss 0 0
Vref vref 0 PWL(0 0 {tr_us}u 1.65)
Vin vin 0 PWL(0 0 {tr_us}u {1.65+sign*0.05})
Xc vdd vss vin vref vout comparator_7t
Rs vout pad 500
Cl pad 0 5p
.control
tran 50n {tr_us+80}u 0 200n
meas tran vout_end FIND v(pad) AT={tr_us+79}u
let idd=-i(vdd)
meas tran i_end FIND idd AT={tr_us+79}u
.endc
.end
"""
    v = run(n); v.update(kind=kind, tr_us=tr_us, sign=sign, corner=corner, temp=temp); return v
def mc(seed, kind="pex"):
    n = gen.header("typical") + ".param sw_stat_global=0 sw_stat_mismatch=1\n" + sub(kind) + f"""
Vdd vdd 0 3.3
Vss vss 0 0
Vref vref 0 1.65
Vin vin 0 1.65
Xc vdd vss vin vref vout comparator_7t
.control
setseed {seed}
dc vin 1.45 1.85 0.0002
meas dc vth when v(vout)=1.65
.endc
.end
"""
    v = run(n); return (v["vth"]-1.65)*1e3 if "vth" in v else None
if __name__ == "__main__":
    what = sys.argv[1]; out = {}
    with cf.ThreadPoolExecutor(10) as ex:
        if what == "dc":
            out["nominal"] = [dc("sch"), dc("pex")]
            out["cm_pex"] = list(ex.map(lambda r: dc("pex", vref=r), [0.2,0.3,0.4,0.5,0.7,0.9,1.1,1.3,1.65,2.0,2.3,2.5,2.6,2.7,2.8,3.0]))
            out["pvt_pex"] = list(ex.map(lambda c: dc("pex", vdd=c[2], corner=c[0], temp=c[1]), itertools.product(["typical","ff","ss","fs","sf"], [-40,27,125], [3.0,3.3,3.6])))
        elif what == "tran":
            jobs = [("sch",0.05,c,500,"typical",27,3.3) for c in (1,5,15)]
            jobs += [("pex",ov,5,500,"typical",27,3.3) for ov in (0.005,0.01,0.02,0.05,0.2)]
            jobs += [("pex",0.05,cl,rs,"typical",27,3.3) for cl in (1,5,10,20,50) for rs in (0,500,2000)]
            jobs += [("pex",0.05,cl,500,c,t,v) for cl in (1,5,15) for (c,t,v) in [("ss",125,3.0),("ff",-40,3.6),("sf",125,3.0),("fs",-40,3.6)]]
            jobs += [("pex",0.01,5,500,"ss",125,3.0)]
            out["tran"] = list(ex.map(lambda j: tran(*j), jobs))
        elif what == "powerup":
            jobs = [("pex",tr,s,c,t) for tr in (1,100,1000) for s in (1,-1) for (c,t) in [("typical",27),("ss",125),("ff",-40)]]
            out["powerup"] = list(ex.map(lambda j: powerup(*j), jobs))
        elif what == "mc":
            offs = [o for o in ex.map(mc, range(1, 101)) if o is not None]
            out["mc_pex"] = dict(n=len(offs), mean=statistics.mean(offs), sigma=statistics.pstdev(offs), min=min(offs), max=max(offs))
    json.dump(out, open(f"post_{what}.json", "w"), indent=1, default=str)
    print(what, "done")
