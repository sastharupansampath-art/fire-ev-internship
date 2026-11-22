v {xschem version=3.4.8 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {FIRE EV WEEK 5 - TRANSISTOR-LEVEL 2-BIT SYNCHRONOUS COUNTER} 100 -1540 0 0 0.34 0.34 {}
T {Master-slave transmission-gate D flip-flops; D0 = NOT(Q0), D1 = Q1 XOR Q0; positive-edge count sequence 00 -> 01 -> 10 -> 11 -> 00} 100 -1490 0 0 0.22 0.22 {}
T {SKY130A 1.8V CMOS. Master/slave latches have explicit transistor-level feedback and stage-to-stage wiring; CMOS inverters and transmission gates use visible shared buses.} 100 -1450 0 0 0.18 0.18 {}
T {CLOCK INVERTER} 105 -1360 0 0 0.18 0.18 {}
C {devices/pfet_compact.sym} 200 -1310 0 0 {name=M01 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
C {devices/nfet_compact.sym} 200 -1200 0 0 {name=M02 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 180 -1310 140 -1310 {}
N 180 -1200 140 -1200 {}
N 140 -1310 140 -1200 {}
C {devices/lab_wire.sym} 140 -1310 0 0 {name=l9 lab=CLK}
N 220 -1280 245 -1280 {}
N 220 -1230 245 -1230 {}
N 245 -1280 245 -1230 {}
C {devices/lab_wire.sym} 245 -1280 0 0 {name=l10 lab=CLK_B}
N 220 -1340 280 -1340 {}
N 220 -1310 280 -1310 {}
N 280 -1340 280 -1310 {}
C {devices/lab_wire.sym} 280 -1340 0 0 {name=l11 lab=VDD}
N 220 -1200 280 -1200 {}
N 220 -1170 280 -1170 {}
N 280 -1200 280 -1170 {}
C {devices/lab_wire.sym} 280 -1170 0 0 {name=l12 lab=0}
T {Q0 COMPLEMENT / D0} 325 -1360 0 0 0.18 0.18 {}
C {devices/pfet_compact.sym} 420 -1310 0 0 {name=M03 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
C {devices/nfet_compact.sym} 420 -1200 0 0 {name=M04 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 400 -1310 360 -1310 {}
N 400 -1200 360 -1200 {}
N 360 -1310 360 -1200 {}
C {devices/lab_wire.sym} 360 -1310 0 0 {name=l21 lab=Q0}
N 440 -1280 465 -1280 {}
N 440 -1230 465 -1230 {}
N 465 -1280 465 -1230 {}
C {devices/lab_wire.sym} 465 -1280 0 0 {name=l22 lab=Q0_B}
N 440 -1340 500 -1340 {}
N 440 -1310 500 -1310 {}
N 500 -1340 500 -1310 {}
C {devices/lab_wire.sym} 500 -1340 0 0 {name=l23 lab=VDD}
N 440 -1200 500 -1200 {}
N 440 -1170 500 -1170 {}
N 500 -1200 500 -1170 {}
C {devices/lab_wire.sym} 500 -1170 0 0 {name=l24 lab=0}
T {Q1 COMPLEMENT} 545 -1360 0 0 0.18 0.18 {}
C {devices/pfet_compact.sym} 640 -1310 0 0 {name=M05 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
C {devices/nfet_compact.sym} 640 -1200 0 0 {name=M06 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 620 -1310 580 -1310 {}
N 620 -1200 580 -1200 {}
N 580 -1310 580 -1200 {}
C {devices/lab_wire.sym} 580 -1310 0 0 {name=l33 lab=Q1}
N 660 -1280 685 -1280 {}
N 660 -1230 685 -1230 {}
N 685 -1280 685 -1230 {}
C {devices/lab_wire.sym} 685 -1280 0 0 {name=l34 lab=Q1_B}
N 660 -1340 720 -1340 {}
N 660 -1310 720 -1310 {}
N 720 -1340 720 -1310 {}
C {devices/lab_wire.sym} 720 -1340 0 0 {name=l35 lab=VDD}
N 660 -1200 720 -1200 {}
N 660 -1170 720 -1170 {}
N 720 -1200 720 -1170 {}
C {devices/lab_wire.sym} 720 -1170 0 0 {name=l36 lab=0}
T {XOR path Q0=0} 760 -1305 0 0 0.17 0.17 {}
C {devices/nfet_compact.sym} 870 -1230 0 0 {name=M07 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 850 -1230 785 -1230 {lab=Q0_B}
C {devices/lab_wire.sym} 785 -1230 0 0 {name=l38 lab=Q0_B}
C {devices/lab_wire.sym} 890 -1230 0 0 {name=l40 lab=0}
C {devices/pfet_compact.sym} 870 -1140 0 0 {name=M08 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
N 850 -1140 785 -1140 {lab=Q0}
C {devices/lab_wire.sym} 785 -1140 0 0 {name=l42 lab=Q0}
C {devices/lab_wire.sym} 890 -1140 0 0 {name=l44 lab=VDD}
N 890 -1260 915 -1260 {}
N 890 -1110 915 -1110 {}
N 915 -1260 915 -1110 {}
C {devices/lab_wire.sym} 915 -1260 0 0 {name=l45 lab=Q1}
N 890 -1200 950 -1200 {}
N 890 -1170 950 -1170 {}
N 950 -1200 950 -1170 {}
C {devices/lab_wire.sym} 950 -1200 0 0 {name=l46 lab=D1}
T {XOR path Q0=1} 970 -1305 0 0 0.17 0.17 {}
C {devices/nfet_compact.sym} 1080 -1230 0 0 {name=M09 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 1060 -1230 995 -1230 {lab=Q0}
C {devices/lab_wire.sym} 995 -1230 0 0 {name=l48 lab=Q0}
C {devices/lab_wire.sym} 1100 -1230 0 0 {name=l50 lab=0}
C {devices/pfet_compact.sym} 1080 -1140 0 0 {name=M10 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
N 1060 -1140 995 -1140 {lab=Q0_B}
C {devices/lab_wire.sym} 995 -1140 0 0 {name=l52 lab=Q0_B}
C {devices/lab_wire.sym} 1100 -1140 0 0 {name=l54 lab=VDD}
N 1100 -1260 1125 -1260 {}
N 1100 -1110 1125 -1110 {}
N 1125 -1260 1125 -1110 {}
C {devices/lab_wire.sym} 1125 -1260 0 0 {name=l55 lab=Q1_B}
N 1100 -1200 1160 -1200 {}
N 1100 -1170 1160 -1170 {}
N 1160 -1200 1160 -1170 {}
C {devices/lab_wire.sym} 1160 -1200 0 0 {name=l56 lab=D1}
T {CMOS XOR: Q1 XOR Q0} 820 -1410 0 0 0.22 0.22 {}
T {DFF0 MASTER} 1170 -1150 0 0 0.18 0.18 {}
T {DFF0 MASTER input TG} 1210 -1145 0 0 0.17 0.17 {}
C {devices/nfet_compact.sym} 1320 -1070 0 0 {name=M11 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 1300 -1070 1235 -1070 {lab=CLK_B}
C {devices/lab_wire.sym} 1235 -1070 0 0 {name=l58 lab=CLK_B}
C {devices/lab_wire.sym} 1340 -1070 0 0 {name=l60 lab=0}
C {devices/pfet_compact.sym} 1320 -980 0 0 {name=M12 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
N 1300 -980 1235 -980 {lab=CLK}
C {devices/lab_wire.sym} 1235 -980 0 0 {name=l62 lab=CLK}
C {devices/lab_wire.sym} 1340 -980 0 0 {name=l64 lab=VDD}
N 1340 -1100 1365 -1100 {}
N 1340 -950 1365 -950 {}
N 1365 -1100 1365 -950 {}
C {devices/lab_wire.sym} 1365 -1100 0 0 {name=l65 lab=Q0_B}
N 1340 -1040 1400 -1040 {}
N 1340 -1010 1400 -1010 {}
N 1400 -1040 1400 -1010 {}
C {devices/lab_wire.sym} 1400 -1040 0 0 {name=l66 lab=M0X}
T {DFF0 MASTER INV1} 1225 -950 0 0 0.18 0.18 {}
C {devices/pfet_compact.sym} 1320 -900 0 0 {name=M13 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
C {devices/nfet_compact.sym} 1320 -790 0 0 {name=M14 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 1300 -900 1260 -900 {}
N 1300 -790 1260 -790 {}
N 1260 -900 1260 -790 {}
C {devices/lab_wire.sym} 1260 -900 0 0 {name=l75 lab=M0X}
N 1340 -870 1365 -870 {}
N 1340 -820 1365 -820 {}
N 1365 -870 1365 -820 {}
C {devices/lab_wire.sym} 1365 -870 0 0 {name=l76 lab=M0XB}
N 1340 -930 1400 -930 {}
N 1340 -900 1400 -900 {}
N 1400 -930 1400 -900 {}
C {devices/lab_wire.sym} 1400 -930 0 0 {name=l77 lab=VDD}
N 1340 -790 1400 -790 {}
N 1340 -760 1400 -760 {}
N 1400 -790 1400 -760 {}
C {devices/lab_wire.sym} 1400 -760 0 0 {name=l78 lab=0}
T {DFF0 MASTER INV2} 1225 -750 0 0 0.18 0.18 {}
C {devices/pfet_compact.sym} 1320 -700 0 0 {name=M15 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
C {devices/nfet_compact.sym} 1320 -590 0 0 {name=M16 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 1300 -700 1260 -700 {}
N 1300 -590 1260 -590 {}
N 1260 -700 1260 -590 {}
C {devices/lab_wire.sym} 1260 -700 0 0 {name=l87 lab=M0XB}
N 1340 -670 1365 -670 {}
N 1340 -620 1365 -620 {}
N 1365 -670 1365 -620 {}
C {devices/lab_wire.sym} 1365 -670 0 0 {name=l88 lab=M0Q}
N 1340 -730 1400 -730 {}
N 1340 -700 1400 -700 {}
N 1400 -730 1400 -700 {}
C {devices/lab_wire.sym} 1400 -730 0 0 {name=l89 lab=VDD}
N 1340 -590 1400 -590 {}
N 1340 -560 1400 -560 {}
N 1400 -590 1400 -560 {}
C {devices/lab_wire.sym} 1400 -560 0 0 {name=l90 lab=0}
T {DFF0 MASTER feedback TG} 1210 -535 0 0 0.17 0.17 {}
C {devices/nfet_compact.sym} 1320 -460 0 0 {name=M17 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 1300 -460 1235 -460 {lab=CLK}
C {devices/lab_wire.sym} 1235 -460 0 0 {name=l92 lab=CLK}
C {devices/lab_wire.sym} 1340 -460 0 0 {name=l94 lab=0}
C {devices/pfet_compact.sym} 1320 -370 0 0 {name=M18 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
N 1300 -370 1235 -370 {lab=CLK_B}
C {devices/lab_wire.sym} 1235 -370 0 0 {name=l96 lab=CLK_B}
C {devices/lab_wire.sym} 1340 -370 0 0 {name=l98 lab=VDD}
N 1340 -490 1365 -490 {}
N 1340 -340 1365 -340 {}
N 1365 -490 1365 -340 {}
C {devices/lab_wire.sym} 1365 -490 0 0 {name=l99 lab=M0Q}
N 1340 -430 1400 -430 {}
N 1340 -400 1400 -400 {}
N 1400 -430 1400 -400 {}
C {devices/lab_wire.sym} 1400 -430 0 0 {name=l100 lab=M0X}
N 1400 -1040 1450 -1040 {}
N 1450 -1040 1450 -430 {}
N 1400 -430 1450 -430 {}
N 1450 -1040 1450 -1115 {}
N 1450 -1115 1220 -1115 {}
N 1220 -1115 1220 -900 {}
N 1220 -900 1260 -900 {}
N 1365 -870 1470 -870 {}
N 1365 -870 1190 -870 {}
N 1190 -870 1190 -700 {}
N 1190 -700 1260 -700 {}
N 1365 -670 1160 -670 {}
N 1160 -670 1160 -490 {}
N 1160 -490 1365 -490 {}
N 1160 -670 1210 -670 {}
N 1210 -670 1210 -1210 {}
N 1210 -1210 1665 -1210 {}
N 1665 -1210 1665 -1100 {}
T {DFF0 SLAVE} 1470 -1150 0 0 0.18 0.18 {}
T {DFF0 SLAVE input TG} 1510 -1145 0 0 0.17 0.17 {}
C {devices/nfet_compact.sym} 1620 -1070 0 0 {name=M19 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 1600 -1070 1535 -1070 {lab=CLK}
C {devices/lab_wire.sym} 1535 -1070 0 0 {name=l102 lab=CLK}
C {devices/lab_wire.sym} 1640 -1070 0 0 {name=l104 lab=0}
C {devices/pfet_compact.sym} 1620 -980 0 0 {name=M20 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
N 1600 -980 1535 -980 {lab=CLK_B}
C {devices/lab_wire.sym} 1535 -980 0 0 {name=l106 lab=CLK_B}
C {devices/lab_wire.sym} 1640 -980 0 0 {name=l108 lab=VDD}
N 1640 -1100 1665 -1100 {}
N 1640 -950 1665 -950 {}
N 1665 -1100 1665 -950 {}
C {devices/lab_wire.sym} 1665 -1100 0 0 {name=l109 lab=M0Q}
N 1640 -1040 1700 -1040 {}
N 1640 -1010 1700 -1010 {}
N 1700 -1040 1700 -1010 {}
C {devices/lab_wire.sym} 1700 -1040 0 0 {name=l110 lab=S0X}
T {DFF0 SLAVE INV1} 1525 -950 0 0 0.18 0.18 {}
C {devices/pfet_compact.sym} 1620 -900 0 0 {name=M21 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
C {devices/nfet_compact.sym} 1620 -790 0 0 {name=M22 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 1600 -900 1560 -900 {}
N 1600 -790 1560 -790 {}
N 1560 -900 1560 -790 {}
C {devices/lab_wire.sym} 1560 -900 0 0 {name=l119 lab=S0X}
N 1640 -870 1665 -870 {}
N 1640 -820 1665 -820 {}
N 1665 -870 1665 -820 {}
C {devices/lab_wire.sym} 1665 -870 0 0 {name=l120 lab=S0XB}
N 1640 -930 1700 -930 {}
N 1640 -900 1700 -900 {}
N 1700 -930 1700 -900 {}
C {devices/lab_wire.sym} 1700 -930 0 0 {name=l121 lab=VDD}
N 1640 -790 1700 -790 {}
N 1640 -760 1700 -760 {}
N 1700 -790 1700 -760 {}
C {devices/lab_wire.sym} 1700 -760 0 0 {name=l122 lab=0}
T {DFF0 SLAVE INV2} 1525 -750 0 0 0.18 0.18 {}
C {devices/pfet_compact.sym} 1620 -700 0 0 {name=M23 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
C {devices/nfet_compact.sym} 1620 -590 0 0 {name=M24 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 1600 -700 1560 -700 {}
N 1600 -590 1560 -590 {}
N 1560 -700 1560 -590 {}
C {devices/lab_wire.sym} 1560 -700 0 0 {name=l131 lab=S0XB}
N 1640 -670 1665 -670 {}
N 1640 -620 1665 -620 {}
N 1665 -670 1665 -620 {}
C {devices/lab_wire.sym} 1665 -670 0 0 {name=l132 lab=Q0}
N 1640 -730 1700 -730 {}
N 1640 -700 1700 -700 {}
N 1700 -730 1700 -700 {}
C {devices/lab_wire.sym} 1700 -730 0 0 {name=l133 lab=VDD}
N 1640 -590 1700 -590 {}
N 1640 -560 1700 -560 {}
N 1700 -590 1700 -560 {}
C {devices/lab_wire.sym} 1700 -560 0 0 {name=l134 lab=0}
T {DFF0 SLAVE feedback TG} 1510 -535 0 0 0.17 0.17 {}
C {devices/nfet_compact.sym} 1620 -460 0 0 {name=M25 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 1600 -460 1535 -460 {lab=CLK_B}
C {devices/lab_wire.sym} 1535 -460 0 0 {name=l136 lab=CLK_B}
C {devices/lab_wire.sym} 1640 -460 0 0 {name=l138 lab=0}
C {devices/pfet_compact.sym} 1620 -370 0 0 {name=M26 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
N 1600 -370 1535 -370 {lab=CLK}
C {devices/lab_wire.sym} 1535 -370 0 0 {name=l140 lab=CLK}
C {devices/lab_wire.sym} 1640 -370 0 0 {name=l142 lab=VDD}
N 1640 -490 1665 -490 {}
N 1640 -340 1665 -340 {}
N 1665 -490 1665 -340 {}
C {devices/lab_wire.sym} 1665 -490 0 0 {name=l143 lab=Q0}
N 1640 -430 1700 -430 {}
N 1640 -400 1700 -400 {}
N 1700 -430 1700 -400 {}
C {devices/lab_wire.sym} 1700 -430 0 0 {name=l144 lab=S0X}
N 1700 -1040 1750 -1040 {}
N 1750 -1040 1750 -430 {}
N 1700 -430 1750 -430 {}
N 1750 -1040 1750 -1115 {}
N 1750 -1115 1520 -1115 {}
N 1520 -1115 1520 -900 {}
N 1520 -900 1560 -900 {}
N 1665 -870 1770 -870 {}
N 1665 -870 1490 -870 {}
N 1490 -870 1490 -700 {}
N 1490 -700 1560 -700 {}
N 1665 -670 1460 -670 {}
N 1460 -670 1460 -490 {}
N 1460 -490 1665 -490 {}
T {DFF1 MASTER} 1870 -1150 0 0 0.18 0.18 {}
T {DFF1 MASTER input TG} 1910 -1145 0 0 0.17 0.17 {}
C {devices/nfet_compact.sym} 2020 -1070 0 0 {name=M27 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 2000 -1070 1935 -1070 {lab=CLK_B}
C {devices/lab_wire.sym} 1935 -1070 0 0 {name=l146 lab=CLK_B}
C {devices/lab_wire.sym} 2040 -1070 0 0 {name=l148 lab=0}
C {devices/pfet_compact.sym} 2020 -980 0 0 {name=M28 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
N 2000 -980 1935 -980 {lab=CLK}
C {devices/lab_wire.sym} 1935 -980 0 0 {name=l150 lab=CLK}
C {devices/lab_wire.sym} 2040 -980 0 0 {name=l152 lab=VDD}
N 2040 -1100 2065 -1100 {}
N 2040 -950 2065 -950 {}
N 2065 -1100 2065 -950 {}
C {devices/lab_wire.sym} 2065 -1100 0 0 {name=l153 lab=D1}
N 2040 -1040 2100 -1040 {}
N 2040 -1010 2100 -1010 {}
N 2100 -1040 2100 -1010 {}
C {devices/lab_wire.sym} 2100 -1040 0 0 {name=l154 lab=M1X}
T {DFF1 MASTER INV1} 1925 -950 0 0 0.18 0.18 {}
C {devices/pfet_compact.sym} 2020 -900 0 0 {name=M29 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
C {devices/nfet_compact.sym} 2020 -790 0 0 {name=M30 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 2000 -900 1960 -900 {}
N 2000 -790 1960 -790 {}
N 1960 -900 1960 -790 {}
C {devices/lab_wire.sym} 1960 -900 0 0 {name=l163 lab=M1X}
N 2040 -870 2065 -870 {}
N 2040 -820 2065 -820 {}
N 2065 -870 2065 -820 {}
C {devices/lab_wire.sym} 2065 -870 0 0 {name=l164 lab=M1XB}
N 2040 -930 2100 -930 {}
N 2040 -900 2100 -900 {}
N 2100 -930 2100 -900 {}
C {devices/lab_wire.sym} 2100 -930 0 0 {name=l165 lab=VDD}
N 2040 -790 2100 -790 {}
N 2040 -760 2100 -760 {}
N 2100 -790 2100 -760 {}
C {devices/lab_wire.sym} 2100 -760 0 0 {name=l166 lab=0}
T {DFF1 MASTER INV2} 1925 -750 0 0 0.18 0.18 {}
C {devices/pfet_compact.sym} 2020 -700 0 0 {name=M31 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
C {devices/nfet_compact.sym} 2020 -590 0 0 {name=M32 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 2000 -700 1960 -700 {}
N 2000 -590 1960 -590 {}
N 1960 -700 1960 -590 {}
C {devices/lab_wire.sym} 1960 -700 0 0 {name=l175 lab=M1XB}
N 2040 -670 2065 -670 {}
N 2040 -620 2065 -620 {}
N 2065 -670 2065 -620 {}
C {devices/lab_wire.sym} 2065 -670 0 0 {name=l176 lab=M1Q}
N 2040 -730 2100 -730 {}
N 2040 -700 2100 -700 {}
N 2100 -730 2100 -700 {}
C {devices/lab_wire.sym} 2100 -730 0 0 {name=l177 lab=VDD}
N 2040 -590 2100 -590 {}
N 2040 -560 2100 -560 {}
N 2100 -590 2100 -560 {}
C {devices/lab_wire.sym} 2100 -560 0 0 {name=l178 lab=0}
T {DFF1 MASTER feedback TG} 1910 -535 0 0 0.17 0.17 {}
C {devices/nfet_compact.sym} 2020 -460 0 0 {name=M33 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 2000 -460 1935 -460 {lab=CLK}
C {devices/lab_wire.sym} 1935 -460 0 0 {name=l180 lab=CLK}
C {devices/lab_wire.sym} 2040 -460 0 0 {name=l182 lab=0}
C {devices/pfet_compact.sym} 2020 -370 0 0 {name=M34 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
N 2000 -370 1935 -370 {lab=CLK_B}
C {devices/lab_wire.sym} 1935 -370 0 0 {name=l184 lab=CLK_B}
C {devices/lab_wire.sym} 2040 -370 0 0 {name=l186 lab=VDD}
N 2040 -490 2065 -490 {}
N 2040 -340 2065 -340 {}
N 2065 -490 2065 -340 {}
C {devices/lab_wire.sym} 2065 -490 0 0 {name=l187 lab=M1Q}
N 2040 -430 2100 -430 {}
N 2040 -400 2100 -400 {}
N 2100 -430 2100 -400 {}
C {devices/lab_wire.sym} 2100 -430 0 0 {name=l188 lab=M1X}
N 2100 -1040 2150 -1040 {}
N 2150 -1040 2150 -430 {}
N 2100 -430 2150 -430 {}
N 2150 -1040 2150 -1115 {}
N 2150 -1115 1920 -1115 {}
N 1920 -1115 1920 -900 {}
N 1920 -900 1960 -900 {}
N 2065 -870 2170 -870 {}
N 2065 -870 1890 -870 {}
N 1890 -870 1890 -700 {}
N 1890 -700 1960 -700 {}
N 2065 -670 1860 -670 {}
N 1860 -670 1860 -490 {}
N 1860 -490 2065 -490 {}
N 1860 -670 1910 -670 {}
N 1910 -670 1910 -1210 {}
N 1910 -1210 2365 -1210 {}
N 2365 -1210 2365 -1100 {}
T {DFF1 SLAVE} 2170 -1150 0 0 0.18 0.18 {}
T {DFF1 SLAVE input TG} 2210 -1145 0 0 0.17 0.17 {}
C {devices/nfet_compact.sym} 2320 -1070 0 0 {name=M35 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 2300 -1070 2235 -1070 {lab=CLK}
C {devices/lab_wire.sym} 2235 -1070 0 0 {name=l190 lab=CLK}
C {devices/lab_wire.sym} 2340 -1070 0 0 {name=l192 lab=0}
C {devices/pfet_compact.sym} 2320 -980 0 0 {name=M36 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
N 2300 -980 2235 -980 {lab=CLK_B}
C {devices/lab_wire.sym} 2235 -980 0 0 {name=l194 lab=CLK_B}
C {devices/lab_wire.sym} 2340 -980 0 0 {name=l196 lab=VDD}
N 2340 -1100 2365 -1100 {}
N 2340 -950 2365 -950 {}
N 2365 -1100 2365 -950 {}
C {devices/lab_wire.sym} 2365 -1100 0 0 {name=l197 lab=M1Q}
N 2340 -1040 2400 -1040 {}
N 2340 -1010 2400 -1010 {}
N 2400 -1040 2400 -1010 {}
C {devices/lab_wire.sym} 2400 -1040 0 0 {name=l198 lab=S1X}
T {DFF1 SLAVE INV1} 2225 -950 0 0 0.18 0.18 {}
C {devices/pfet_compact.sym} 2320 -900 0 0 {name=M37 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
C {devices/nfet_compact.sym} 2320 -790 0 0 {name=M38 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 2300 -900 2260 -900 {}
N 2300 -790 2260 -790 {}
N 2260 -900 2260 -790 {}
C {devices/lab_wire.sym} 2260 -900 0 0 {name=l207 lab=S1X}
N 2340 -870 2365 -870 {}
N 2340 -820 2365 -820 {}
N 2365 -870 2365 -820 {}
C {devices/lab_wire.sym} 2365 -870 0 0 {name=l208 lab=S1XB}
N 2340 -930 2400 -930 {}
N 2340 -900 2400 -900 {}
N 2400 -930 2400 -900 {}
C {devices/lab_wire.sym} 2400 -930 0 0 {name=l209 lab=VDD}
N 2340 -790 2400 -790 {}
N 2340 -760 2400 -760 {}
N 2400 -790 2400 -760 {}
C {devices/lab_wire.sym} 2400 -760 0 0 {name=l210 lab=0}
T {DFF1 SLAVE INV2} 2225 -750 0 0 0.18 0.18 {}
C {devices/pfet_compact.sym} 2320 -700 0 0 {name=M39 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
C {devices/nfet_compact.sym} 2320 -590 0 0 {name=M40 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 2300 -700 2260 -700 {}
N 2300 -590 2260 -590 {}
N 2260 -700 2260 -590 {}
C {devices/lab_wire.sym} 2260 -700 0 0 {name=l219 lab=S1XB}
N 2340 -670 2365 -670 {}
N 2340 -620 2365 -620 {}
N 2365 -670 2365 -620 {}
C {devices/lab_wire.sym} 2365 -670 0 0 {name=l220 lab=Q1}
N 2340 -730 2400 -730 {}
N 2340 -700 2400 -700 {}
N 2400 -730 2400 -700 {}
C {devices/lab_wire.sym} 2400 -730 0 0 {name=l221 lab=VDD}
N 2340 -590 2400 -590 {}
N 2340 -560 2400 -560 {}
N 2400 -590 2400 -560 {}
C {devices/lab_wire.sym} 2400 -560 0 0 {name=l222 lab=0}
T {DFF1 SLAVE feedback TG} 2210 -535 0 0 0.17 0.17 {}
C {devices/nfet_compact.sym} 2320 -460 0 0 {name=M41 L=0.15 W=0.5 nf=1 ad=0.145 as=0.145 pd=1.58 ps=1.58 nrd=0.58 nrs=0.58 sa=0 sb=0 sd=0 mult=1 model=nfet_01v8 spiceprefix=X}
N 2300 -460 2235 -460 {lab=CLK_B}
C {devices/lab_wire.sym} 2235 -460 0 0 {name=l224 lab=CLK_B}
C {devices/lab_wire.sym} 2340 -460 0 0 {name=l226 lab=0}
C {devices/pfet_compact.sym} 2320 -370 0 0 {name=M42 L=0.15 W=1 nf=1 ad=0.29 as=0.29 pd=2.58 ps=2.58 nrd=0.29 nrs=0.29 sa=0 sb=0 sd=0 mult=1 model=pfet_01v8 spiceprefix=X}
N 2300 -370 2235 -370 {lab=CLK}
C {devices/lab_wire.sym} 2235 -370 0 0 {name=l228 lab=CLK}
C {devices/lab_wire.sym} 2340 -370 0 0 {name=l230 lab=VDD}
N 2340 -490 2365 -490 {}
N 2340 -340 2365 -340 {}
N 2365 -490 2365 -340 {}
C {devices/lab_wire.sym} 2365 -490 0 0 {name=l231 lab=Q1}
N 2340 -430 2400 -430 {}
N 2340 -400 2400 -400 {}
N 2400 -430 2400 -400 {}
C {devices/lab_wire.sym} 2400 -430 0 0 {name=l232 lab=S1X}
N 2400 -1040 2450 -1040 {}
N 2450 -1040 2450 -430 {}
N 2400 -430 2450 -430 {}
N 2450 -1040 2450 -1115 {}
N 2450 -1115 2220 -1115 {}
N 2220 -1115 2220 -900 {}
N 2220 -900 2260 -900 {}
N 2365 -870 2470 -870 {}
N 2365 -870 2190 -870 {}
N 2190 -870 2190 -700 {}
N 2190 -700 2260 -700 {}
N 2365 -670 2160 -670 {}
N 2160 -670 2160 -490 {}
N 2160 -490 2365 -490 {}
T {CLK input} 150 -170 0 0 0.2 0.2 {}
T {Q0 output (LSB)} 450 -170 0 0 0.2 0.2 {}
T {Q1 output (MSB)} 750 -170 0 0 0.2 0.2 {}
T {VDD=1.8V; bulk ties: PMOS -> VDD, NMOS -> 0} 100 -120 0 0 0.18 0.18 {}
C {devices/vsource.sym} 150 -250 0 0 {name=VCLK value="PULSE(0 1.8 5n 50p 50p 20n 40n)"}
N 150 -280 80 -280 {lab=CLK}
N 150 -220 80 -220 {lab=0}
C {devices/lab_wire.sym} 150 -280 0 0 {name=lvclk lab=CLK}
C {devices/lab_wire.sym} 150 -220 0 0 {name=lgclk lab=0}
C {devices/vsource.sym} 450 -250 0 0 {name=VDD_SRC value=1.8}
N 450 -280 380 -280 {lab=VDD}
N 450 -220 380 -220 {lab=0}
C {devices/lab_wire.sym} 450 -280 0 0 {name=lvdd lab=VDD}
C {devices/lab_wire.sym} 450 -220 0 0 {name=lgvdd lab=0}
C {code_hidden.sym} 2500 -1400 0 0 {name=SIM only_toplevel=true value="
* SKY130A transistor-level 2-bit synchronous counter
.lib /home/sastha-rupan-s/.volare/volare/sky130/versions/c6d73a35f524070e85faff4a6a9eef49553ebc2b/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.ic V(CLK_B)=1.8 V(M0X)=0 V(M0XB)=1.8 V(S0X)=0 V(S0XB)=1.8 V(M1X)=0 V(M1XB)=1.8 V(S1X)=0 V(S1XB)=1.8 V(Q0)=0 V(Q1)=0 V(M0Q)=0 V(M1Q)=0 V(Q0_B)=1.8 V(Q1_B)=1.8 V(D1)=0
.save v(CLK) v(Q0) v(Q1)
.control
set wr_singlescale
set wr_vecnames
tran 100p 205n uic
write 2bit_counter_transistor.raw v(clk) v(q1) v(q0)
wrdata 2bit_counter_transistor_waveforms.txt v(clk) v(q1) v(q0)
.endc
"}
