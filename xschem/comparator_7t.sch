v {xschem version=3.4.8 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {7-transistor CMOS comparator (design: Maria Zerva) - GF180MCU gf180mcuD, 3.3 V devices} -600 -520 0 0 0.4 0.4 {}
T {vout high when vin > vref; M7 (gate at vss) biases the M5 diode, M6 mirrors it as tail source} -600 -480 0 0 0.3 0.3 {}
C {symbols/pfet_03v3.sym} -200 -300 0 0 {name=M1
L=2u
W=4u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {lab_pin.sym} -180 -270 0 1 {name=l1 sig_type=std_logic lab=n1}
C {lab_pin.sym} -220 -300 0 0 {name=l2 sig_type=std_logic lab=n1}
C {lab_pin.sym} -180 -330 0 1 {name=l3 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -180 -300 0 1 {name=l4 sig_type=std_logic lab=vdd}
C {symbols/pfet_03v3.sym} 200 -300 0 0 {name=M2
L=2u
W=4u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {lab_pin.sym} 220 -270 0 1 {name=l5 sig_type=std_logic lab=vout}
C {lab_pin.sym} 180 -300 0 0 {name=l6 sig_type=std_logic lab=n1}
C {lab_pin.sym} 220 -330 0 1 {name=l7 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 220 -300 0 1 {name=l8 sig_type=std_logic lab=vdd}
C {symbols/nfet_03v3.sym} -200 -50 0 0 {name=M3
L=1u
W=4u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {lab_pin.sym} -180 -80 0 1 {name=l9 sig_type=std_logic lab=n1}
C {lab_pin.sym} -220 -50 0 0 {name=l10 sig_type=std_logic lab=vin}
C {lab_pin.sym} -180 -20 0 1 {name=l11 sig_type=std_logic lab=tail}
C {lab_pin.sym} -180 -50 0 1 {name=l12 sig_type=std_logic lab=vss}
C {symbols/nfet_03v3.sym} 200 -50 0 0 {name=M4
L=1u
W=4u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {lab_pin.sym} 220 -80 0 1 {name=l13 sig_type=std_logic lab=vout}
C {lab_pin.sym} 180 -50 0 0 {name=l14 sig_type=std_logic lab=vref}
C {lab_pin.sym} 220 -20 0 1 {name=l15 sig_type=std_logic lab=tail}
C {lab_pin.sym} 220 -50 0 1 {name=l16 sig_type=std_logic lab=vss}
C {symbols/nfet_03v3.sym} -500 200 0 0 {name=M5
L=2u
W=2u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {lab_pin.sym} -480 170 0 1 {name=l17 sig_type=std_logic lab=vbias}
C {lab_pin.sym} -520 200 0 0 {name=l18 sig_type=std_logic lab=vbias}
C {lab_pin.sym} -480 230 0 1 {name=l19 sig_type=std_logic lab=vss}
C {lab_pin.sym} -480 200 0 1 {name=l20 sig_type=std_logic lab=vss}
C {symbols/nfet_03v3.sym} 0 200 0 0 {name=M6
L=2u
W=2u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {lab_pin.sym} 20 170 0 1 {name=l21 sig_type=std_logic lab=tail}
C {lab_pin.sym} -20 200 0 0 {name=l22 sig_type=std_logic lab=vbias}
C {lab_pin.sym} 20 230 0 1 {name=l23 sig_type=std_logic lab=vss}
C {lab_pin.sym} 20 200 0 1 {name=l24 sig_type=std_logic lab=vss}
C {symbols/pfet_03v3.sym} -500 -300 0 0 {name=M7
L=20u
W=0.5u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {lab_pin.sym} -480 -270 0 1 {name=l25 sig_type=std_logic lab=vbias}
C {lab_pin.sym} -520 -300 0 0 {name=l26 sig_type=std_logic lab=vss}
C {lab_pin.sym} -480 -330 0 1 {name=l27 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -480 -300 0 1 {name=l28 sig_type=std_logic lab=vdd}
C {iopin.sym} -700 -560 0 0 {name=p1 lab=vdd}
C {iopin.sym} -700 -530 0 0 {name=p2 lab=vss}
C {ipin.sym} -700 -500 0 0 {name=p3 lab=vin}
C {ipin.sym} -700 -470 0 0 {name=p4 lab=vref}
C {opin.sym} -600 -440 0 0 {name=p5 lab=vout}
