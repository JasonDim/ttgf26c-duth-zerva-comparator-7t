import statistics, concurrent.futures as cf, json
from gen import subckt, header, run
P = dict(w12=4, l12=2, w34=4, l34=1, w56=2, l56=2, w7=0.5, l7=20)
def mc(seed):
    n = header("typical") + ".param sw_stat_global=0 sw_stat_mismatch=1\n" + subckt(P) + f"""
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
    return run(n)[0]
import sys
r = []
with cf.ThreadPoolExecutor(10) as ex:
    for v in ex.map(mc, range(1, 101)):
        r.append(v)
        if "vth" in v: open("mc_runs.txt","a").write(f"{(v['vth']-1.65)*1e3:.4f}\n")
off = [(v["vth"]-1.65)*1e3 for v in r if "vth" in v]
s = dict(n=len(off), mean=statistics.mean(off), sigma=statistics.pstdev(off), min=min(off), max=max(off))
json.dump(s, open("mc_mismatch.json","w"), indent=1); print("mismatch MC:", {k: round(v,3) for k, v in s.items()})
