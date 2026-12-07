#!/usr/bin/env python3
"""Write the GF180 7T comparator Xschem schematic (PDK symbols nfet_03v3/pfet_03v3) and its symbol."""
devs = [  # name, sym, x, y, D, G, S, B, W, L
 ("M1","pfet_03v3",-200,-300,"n1","n1","vdd","vdd",4,2),
 ("M2","pfet_03v3", 200,-300,"vout","n1","vdd","vdd",4,2),
 ("M3","nfet_03v3",-200,-50,"n1","vin","tail","vss",4,1),
 ("M4","nfet_03v3", 200,-50,"vout","vref","tail","vss",4,1),
 ("M5","nfet_03v3",-500, 200,"vbias","vbias","vss","vss",2,2),
 ("M6","nfet_03v3", 0,  200,"tail","vbias","vss","vss",2,2),
 ("M7","pfet_03v3",-500,-300,"vbias","vss","vdd","vdd",0.5,20)]
L = ["v {xschem version=3.4.8 file_version=1.2}", "G {}", "K {}", "V {}", "S {}", "E {}",
     "T {7-transistor CMOS comparator (design: Maria Zerva) - GF180MCU gf180mcuD, 3.3 V devices} -600 -520 0 0 0.4 0.4 {}",
     "T {vout high when vin > vref; M7 (gate at vss) biases the M5 diode, M6 mirrors it as tail source} -600 -480 0 0 0.3 0.3 {}"]
n = 0
for name, sym, x, y, d, g, s, b, w, l in devs:
    L.append(f"C {{symbols/{sym}.sym}} {x} {y} 0 0 {{name={name}\nL={l}u\nW={w}u\nnf=1\nm=1\nad=\"'int((nf+1)/2) * W/nf * 0.18u'\"\npd=\"'2*int((nf+1)/2) * (W/nf + 0.18u)'\"\nas=\"'int((nf+2)/2) * W/nf * 0.18u'\"\nps=\"'2*int((nf+2)/2) * (W/nf + 0.18u)'\"\nnrd=\"'0.18u / W'\" nrs=\"'0.18u / W'\"\nsa=0 sb=0 sd=0\nmodel={sym}\nspiceprefix=X\n}}")
    pins = [((20,-30), d), ((-20,0), g), ((20,30), s), ((20,0), b)] if sym.startswith("nfet") else [((20,30), d), ((-20,0), g), ((20,-30), s), ((20,0), b)]
    for (dx, dy), net in pins:
        n += 1; flip = 1 if dx > 0 else 0
        L.append(f"C {{lab_pin.sym}} {x+dx} {y+dy} 0 {flip} {{name=l{n} sig_type=std_logic lab={net}}}")
for i,(sym, net, x, y) in enumerate([("iopin","vdd",-700,-560),("iopin","vss",-700,-530),("ipin","vin",-700,-500),("ipin","vref",-700,-470),("opin","vout",-600,-440)]):
    L.append(f"C {{{sym}.sym}} {x} {y} 0 0 {{name=p{i+1} lab={net}}}")
open("comparator_7t.sch","w").write("\n".join(L)+"\n")
sym = """v {xschem version=3.4.8 file_version=1.2}
G {type=subcircuit
format="@name @pinlist @symname"
template="name=x1"
}
V {}
S {}
E {}
L 4 -60 -60 60 0 {}
L 4 -60 60 60 0 {}
L 4 -60 -60 -60 60 {}
B 5 -82.5 -32.5 -77.5 -27.5 {name=vin dir=in}
B 5 -82.5 27.5 -77.5 32.5 {name=vref dir=in}
B 5 77.5 -2.5 82.5 2.5 {name=vout dir=out}
B 5 -2.5 -82.5 2.5 -77.5 {name=vdd dir=inout}
B 5 -2.5 77.5 2.5 82.5 {name=vss dir=inout}
L 7 -80 -30 -60 -30 {}
L 7 -80 30 -60 30 {}
L 7 60 0 80 0 {}
L 7 0 -80 0 -30 {}
L 7 0 30 0 80 {}
T {+} -55 -40 0 0 0.25 0.25 {}
T {-} -55 20 0 0 0.25 0.25 {}
T {@name} 10 -70 0 0 0.2 0.2 {}
T {comparator_7t} -40 -10 0 0 0.2 0.2 {}
T {vin} -95 -45 0 1 0.15 0.15 {}
T {vref} -95 15 0 1 0.15 0.15 {}
T {vout} 85 -15 0 0 0.15 0.15 {}
T {vdd} 5 -95 0 0 0.15 0.15 {}
T {vss} 5 85 0 0 0.15 0.15 {}
"""
open("comparator_7t.sym","w").write(sym)
print("written")
