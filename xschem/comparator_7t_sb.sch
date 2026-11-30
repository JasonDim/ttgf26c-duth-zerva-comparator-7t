v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -170 -110 -170 -100 {lab=vdd}
N 160 -110 160 -100 {lab=vdd}
N -250 -140 0 -140 {lab=vdd}
N 0 -110 160 -110 {lab=vdd}
N -170 -110 0 -110 {lab=vdd}
N -250 -140 -250 -70 {lab=vdd}
N -0 -170 -0 -140 {lab=vdd}
N 260 -140 260 -70 {lab=vdd}
N 0 -140 0 -110 {lab=vdd}
N 0 -140 260 -140 {lab=vdd}
N 160 -100 160 -90 {lab=vdd}
N 260 -70 260 -60 {lab=vdd}
N 160 -60 170 -60 {lab=vdd}
N 170 -60 260 -60 {lab=vdd}
N -130 -70 -130 -60 {lab=#net1}
N -130 -60 120 -60 {lab=#net1}
N -0 -60 -0 -40 {lab=#net1}
N -170 -40 0 -40 {lab=#net1}
N -170 -40 -170 -30 {lab=#net1}
N -170 -30 -100 -30 {lab=#net1}
N -100 -30 -100 -20 {lab=#net1}
N 80 -30 120 -30 {lab=vout}
N 80 -30 80 -20 {lab=vout}
N 120 -30 160 -30 {lab=vout}
N 120 -30 120 -20 {lab=vout}
N 120 -20 130 -20 {lab=vout}
N 130 -20 290 -20 {lab=vout}
N -260 10 -140 10 {lab=vin}
N 120 10 200 10 {lab=vref}
N -100 40 80 40 {lab=#net2}
N -10 40 -10 60 {lab=#net2}
N -170 90 -50 90 {lab=vbias}
N -10 120 -10 160 {lab=vss}
N -10 90 80 90 {lab=vss}
N 80 90 80 160 {lab=vss}
N -10 160 80 160 {lab=vss}
N -100 10 -20 10 {lab=vss}
N -20 10 -20 50 {lab=vss}
N -80 50 -20 50 {lab=vss}
N -80 180 -10 180 {lab=vss}
N -0 10 80 10 {lab=vss}
N -0 10 -0 50 {lab=vss}
N -0 50 10 50 {lab=vss}
N 10 50 80 50 {lab=vss}
N 80 50 80 90 {lab=vss}
N -250 -70 -170 -70 {lab=vdd}
N -80 50 -80 180 {lab=vss}
N -10 160 -10 180 {lab=vss}
N -370 180 -370 200 {lab=vss}
N -370 200 -50 200 {lab=vss}
N -50 180 -50 200 {lab=vss}
N -370 150 -260 150 {lab=vss}
N -260 150 -260 200 {lab=vss}
N -440 150 -410 150 {lab=vbias}
N -440 110 -440 150 {lab=vbias}
N -440 110 -370 110 {lab=vbias}
N -370 110 -370 120 {lab=vbias}
N -370 110 -170 110 {lab=vbias}
N -170 90 -170 110 {lab=vbias}
N -370 60 -300 60 {lab=vdd}
N -300 50 -300 60 {lab=vdd}
N -300 30 -300 50 {lab=vdd}
N -370 30 -300 30 {lab=vdd}
N -370 -130 -370 30 {lab=vdd}
N -370 -140 -370 -130 {lab=vdd}
N -370 -160 -370 -140 {lab=vdd}
N -370 -160 0 -160 {lab=vdd}
N -0 -180 -0 -170 {lab=vdd}
N -490 60 -410 60 {lab=vss}
N -490 60 -490 220 {lab=vss}
N -490 220 -50 220 {lab=vss}
N -50 200 -50 220 {lab=vss}
N -370 90 -370 110 {lab=vbias}
C {sky130_fd_pr/pfet_01v8.sym} -150 -70 0 1 {name=M1
W=2.0
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 140 -60 0 0 {name=M2
W=2.0
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -120 10 0 0 {name=M3
W=1.0
L=0.5
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 100 10 0 1 {name=M4
W=1.0
L=0.5
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} -30 90 0 0 {name=M5
W=2.0
L=1.0
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {ipin.sym} 0 -180 0 0 {name=p1 lab=vdd}
C {ipin.sym} -260 10 0 0 {name=p2 lab=vin}
C {ipin.sym} 200 10 0 1 {name=p3 lab=vref}
C {ipin.sym} -10 160 0 0 {name=p6 lab=vss}
C {opin.sym} 290 -20 0 0 {name=p7 lab=vout
}
C {sky130_fd_pr/nfet_01v8.sym} -390 150 0 0 {name=M6
W=2.0
L=1.0
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -390 60 0 0 {name=M7
W=0.5
L=7.2
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} -170 90 0 0 {name=p4 sig_type=std_logic lab=vbias
}
