# GF180 layout of the 7T comparator (Maria Zerva design), 1x2 analog tile, VDPWR 3.3 V.
# Devices: Magic PDK generators (gf180mcu::nfet_03v3 / pfet_03v3), no per-device guard rings;
# shared p+ substrate tap (VGND) and n-well with n+ tap (VDPWR). Routing: m2 vertical, m3 horizontal, m4 pins/power.
set TOP tt_um_zerva_comparator_7t
set TEMPLATE $::env(TEMPLATE_DEF)
proc um {v} { return "${v}um" }
proc rect {layer x1 y1 x2 y2} { box [um $x1] [um $y1] [um $x2] [um $y2]; paint $layer }
# via = 0.26 um cut + 0.40 um metal squares on both connected layers (enclosure 0.07 um)
array set VIAMETALS {m2contact {metal1 metal2} m3contact {metal2 metal3} via3 {metal3 metal4}}
proc viabox {layer x y} {
  global VIAMETALS
  foreach m $VIAMETALS($layer) { rect $m [expr {$x-0.20}] [expr {$y-0.20}] [expr {$x+0.20}] [expr {$y+0.20}] }
  set c [expr {$layer eq "m2contact" ? 0.13 : 0.14}]
  rect $layer [expr {$x-$c}] [expr {$y-$c}] [expr {$x+$c}] [expr {$y+$c}]
}
proc vwire {layer x y1 y2 {w 0.30}} { set h [expr {$w/2.0}]; if {$y1>$y2} {set t $y1; set y1 $y2; set y2 $t}; rect $layer [expr {$x-$h}] $y1 [expr {$x+$h}] $y2 }
proc hwire {layer y x1 x2 {w 0.30}} { set h [expr {$w/2.0}]; if {$x1>$x2} {set t $x1; set x1 $x2; set x2 $t}; rect $layer $x1 [expr {$y-$h}] $x2 [expr {$y+$h}] }
# terminal (m1) -> m2 stub -> m3 track
proc stub {x y ytrack} { viabox m2contact $x $y; vwire metal2 $x $y $ytrack; viabox m3contact $x $ytrack }

# ---------------- device cells (PDK generators) ----------------
foreach {name type w l} {dn34 nfet_03v3 4 1 dn56 nfet_03v3 2 2 dp12 pfet_03v3 4 2 dp7 pfet_03v3 0.5 20} {
  load $name -silent
  set p [dict merge [gf180mcu::${type}_defaults] [dict create w $w l $l nf 1 m 1 guard 0]]
  gf180mcu::${type}_draw $p
  save $name
}
# ---------------- top from official template ----------------
def read $TEMPLATE
cellname rename tt_um_template $TOP
load $TOP
select top cell
proc place {cell inst x y} { box [um $x] [um $y] [um $x] [um $y]; getcell $cell child 0 0; identify $inst }
place dn56 M5 256 30
place dn56 M6 264 30
place dn34 M3 274 30
place dn34 M4 280 30
place dp12 M1 272.5 45
place dp12 M2 281.5 45
place dp7  M7 250 58
select clear
# ---------------- wells and taps ----------------
rect nwell 236 40 286 62
rect nsubstratendiff 237 49.5 285 50.5
rect metal1 237.1 49.8 284.9 50.2
rect nsubstratencontact 237.2 49.88 284.8 50.12
rect psubstratepdiff 251 21.5 283 22.5
rect metal1 251.1 21.8 282.9 22.2
rect psubstratepcontact 251.2 21.88 282.8 22.12
# ---------------- signal routing ----------------
# VGND: M5.S, M6.S -> y24 track; M7 gate -> y24; p-tap
stub 254.74 30 24 ; stub 262.74 30 24 ; stub 250 57.47 24
rect metal1 254.54 22.2 254.94 23.2 ; vwire metal2 254.74 24 23.0 ; viabox m2contact 254.74 23.0
hwire metal3 24 231.5 262.74
# vbias: M5.D, M5.G(top), M6.G(top), M7.D -> y34
stub 257.26 30 34 ; stub 256 31.28 34 ; stub 264 31.28 34 ; rect metal1 260.145 57.81 261.3 58.19 ; stub 261.1 58 34
hwire metal3 34 256 264
# tail: M6.D, M3.S, M4.S -> y26
stub 265.26 30 26 ; stub 273.24 30 26 ; stub 280.76 30 26
hwire metal3 26 265.26 280.76
# n1: M3.D, M1.D, M1.G(bottom), M2.G(bottom) -> y36
stub 274.76 30 36 ; stub 273.76 45 36 ; stub 272.5 42.72 36 ; stub 281.5 42.72 36
hwire metal3 36 272.5 281.5
# vout: M4.D, M2.D -> y38 -> ua[0]
stub 279.24 30 38 ; stub 280.24 45 38
hwire metal3 38 279.24 327.32
# vin: M3.G(bottom) -> y20 -> ua[2] ; vref: M4.G(bottom) -> y18 -> ua[1]
stub 274 27.72 20 ; hwire metal3 20 239.96 274
stub 280 27.72 18 ; hwire metal3 18 280 283.64
# VDPWR: M1.S, M2.S, M7.S -> y52 ; n-tap
stub 271.24 45 52 ; stub 282.76 45 52 ; rect metal1 238.7 57.81 239.855 58.19 ; stub 238.9 58 52
rect metal1 271.04 50.2 271.44 51.0 ; viabox m2contact 271.24 50.8 ; rect metal1 282.56 50.2 282.96 51.0 ; viabox m2contact 282.76 50.8
hwire metal3 52 225.5 283
# ---------------- analog pins (metal4 onto template pins) ----------------
foreach {x yt} {239.96 20 283.64 18 327.32 38} { viabox via3 $x $yt; rect metal4 [expr {$x-1.0}] 0 [expr {$x+1.0}] [expr {$yt+0.2}] }
# ---------------- power stripes ----------------
proc stripe {name x1} {
  box [um $x1] 5um [um [expr {$x1+2.0}]] 320.36um
  paint metal4
  label $name FreeSans 0.25u -metal4
  port make
  port use [expr {$name eq "VGND" ? "ground" : "power"}]
  port class bidirectional
  port connections n s e w
}
stripe VDPWR 225
stripe VGND 231
viabox via3 226 52 ; viabox via3 232 24
# ---------------- unused digital outputs tied to VGND ----------------
foreach x $::env(OUTPUT_XS) {
  rect metal4 [expr {$x-0.15}] 319.9 [expr {$x+0.15}] 325.36
  viabox via3 $x 320.3
}
hwire metal3 320.3 32.4 232.4 0.40
viabox via3 232 320.3
# ---------------- save / export ----------------
select top cell
save $TOP
drc check
drc catchup
set n [drc listall count total]
puts "DRC_TOTAL $n"
puts "DRC_WHY [drc listall why]"
gds write $::env(OUTDIR)/gds/$TOP.gds
lef write $::env(OUTDIR)/lef/$TOP.lef -hide -pinonly
puts "BBOX [box values]"
quit -noprompt
