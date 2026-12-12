v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 120 -190 120 -160 {lab=iinv}
N 50 -190 120 -190 {lab=iinv}
N 120 -100 120 -80 {lab=ininv}
N 280 -190 280 -170 {lab=#net1}
N 280 -190 310 -190 {lab=#net1}
N 280 -110 280 -80 {lab=ininv}
N 120 -80 280 -80 {lab=ininv}
N 200 -120 240 -120 {lab=iinv}
N 200 -170 200 -120 {lab=iinv}
N 120 -170 200 -170 {lab=iinv}
N 240 -160 240 -150 {lab=0}
N 390 -120 390 -80 {lab=ininv}
N 390 -190 390 -180 {lab=#net2}
N 370 -190 440 -190 {lab=#net2}
N 440 -190 440 -170 {lab=#net2}
N 440 -170 480 -170 {lab=#net2}
N 480 -130 480 -80 {lab=ininv}
N 520 -120 520 -80 {lab=ininv}
N 520 -190 520 -180 {lab=#net3}
N 520 -190 550 -190 {lab=#net3}
N 610 -190 660 -190 {lab=vout}
N 280 -80 670 -80 {lab=ininv}
N 640 -190 640 -170 {lab=vout}
N 640 -110 640 -80 {lab=ininv}
N 390 -80 390 -70 {lab=ininv}
N 40 -190 50 -190 {lab=iinv}
N 40 -80 120 -80 {lab=ininv}
C {vcvs.sym} 280 -140 0 0 {name=E1 value=10000}
C {res.sym} 120 -130 0 0 {name=Rin
value=10meg
footprint=1206
device=resistor
m=1}
C {res.sym} 580 -190 3 0 {name=Rout
value=50
footprint=1206
device=resistor
m=1}
C {gnd.sym} 240 -150 0 0 {name=l2 lab=0}
C {capa.sym} 640 -140 0 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {res.sym} 340 -190 3 0 {name=Rdom
value=1meg
footprint=1206
device=resistor
m=1}
C {capa.sym} 390 -150 0 0 {name=C2
m=1
value=7.96p
footprint=1206
device="ceramic capacitor"}
C {vcvs.sym} 520 -150 0 0 {name=E2 value=1}
C {devices/code_shown.sym} 130 140 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {devices/code_shown.sym} 730 -230 0 0 {name=NGSPICE only_toplevel=true
value="


.control
save all
ac dec 200 100k 200Meg

let H = v(vout)/v(vinv)
let gain = db(H)
plot gain

set units = degrees
plot phase(H)

meas ac gain_20MHz find gain at=20Meg
meas ac gain_40MHz find gain at=40Meg

.endc
"}
C {ipin.sym} 40 -190 0 0 {name=p2 lab=iinv}
C {ipin.sym} 40 -80 0 0 {name=p4 lab=ininv}
C {opin.sym} 660 -190 0 0 {name=p5 lab=vout}
