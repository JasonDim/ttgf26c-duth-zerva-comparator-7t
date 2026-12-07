v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -240 -110 -210 -110 {lab=0}
N -210 -130 -210 -110 {lab=0}
N -240 -20 -210 -20 {lab=0}
N -210 -30 -210 -20 {lab=0}
N -210 -190 -90 -190 {lab=#net1}
N -90 -190 -90 -90 {lab=#net1}
N -90 -90 -90 -40 {lab=#net1}
N -90 -40 -50 -40 {lab=#net1}
N -210 -90 -110 -90 {lab=vref}
N -110 -90 -110 -30 {lab=vref}
N -110 -20 -50 -20 {lab=vref}
N -110 -30 -110 -20 {lab=vref}
N -340 0 -330 0 {lab=vin}
N -330 -0 -50 -0 {lab=vin}
N -340 60 -340 70 {lab=0}
N -340 70 -340 80 {lab=0}
N 250 -40 290 -40 {lab=vout}
N -360 -0 -340 -0 {lab=vin}
N -50 20 -50 30 {lab=0}
N -50 30 -50 40 {lab=0}
C {vsource.sym} -210 -160 0 0 {name=Vdd value=1.8 savecurrent=false}
C {vsource.sym} -210 -60 0 0 {name=Vref value=\{vref_val\} savecurrent=false}
C {gnd.sym} -240 -110 0 0 {name=l1 lab=0}
C {gnd.sym} -240 -20 0 0 {name=l2 lab=0}
C {vsource.sym} -340 30 0 0 {name=Vin value="PULSE(0.8 1.0 100n 10n 10n 500n 1u)" savecurrent=false}
C {code_shown.sym} 0 -480 0 0 {name=SIM only_toplevel=false
value="
.lib /foss/pdks/sky130A/libs.tech/combined/sky130.lib.spice tt
.param vref_val=0.9
.control
save all

op
print @m.x1.xm5.msky130_fd_pr_nfet_01v8[id]
print v(x1.vbias) v(vout) i(Vdd)

foreach val 0.3 0.5 0.7 0.9 1.1 1.3 1.5
	alterparam vref_val=$val 
	reset
	dc Vin 0 1.8 0.005
end
plot dc1.v(vout) dc2.v(vout) dc3.v(vout) dc4.v(vout)
+ dc5.v(vout) dc6.v(vout) dc7.v(vout)

alterparam vref_val=0.9
reset 
tran 1n 3u 
plot v(vin) v(vref) v(vout) v(x1.vbias)

meas tran tphl TRIG v(vin) VAL=0.9 FALL=1 TARG v(vout) VAL=0.9 FALL=1
meas tran tplh TRIG v(vin) VAL=0.9 RISE=1 TARG v(vout) VAL=0.9 RISE=1

.endc
"}
C {gnd.sym} -340 80 0 0 {name=l4 lab=0}
C {lab_pin.sym} 290 -40 0 1 {name=p1 sig_type=std_logic lab=vout}
C {lab_pin.sym} -360 0 0 0 {name=p2 sig_type=std_logic lab=vin
}
C {gnd.sym} -50 40 0 0 {name=l3 lab=0}
C {comparator_7t_sb.sym} 100 -10 0 0 {name=x1}
C {lab_pin.sym} -110 -20 0 0 {name=p3 sig_type=std_logic lab=vref

}
