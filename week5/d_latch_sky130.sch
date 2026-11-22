v {xschem version=3.4.8 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
# SKY130A transmission-gate D latch. Open with Xschem from a session configured for SKY130A.
# Topology: input TG (D->x), two-inverter buffer (x->q), feedback TG (q->x).
# EN=1: input TG ON, feedback TG OFF. EN=0: input TG OFF, feedback TG ON.
C {sky130_fd_pr/pfet_01v8.sym} 300 -600 0 0 {name=M1
L=0.15
W=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 300 -400 0 0 {name=M2
L=0.15
W=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 800 -600 0 0 {name=M3
L=0.15
W=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 800 -400 0 0 {name=M4
L=0.15
W=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 1300 -600 0 0 {name=M5
L=0.15
W=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 1300 -400 0 0 {name=M6
L=0.15
W=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 1800 -600 0 0 {name=M7
L=0.15
W=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 1800 -400 0 0 {name=M8
L=0.15
W=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 2300 -200 0 0 {name=M9
L=0.15
W=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
nf=1 mult=1
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 2300 0 0 0 {name=M10
L=0.15
W=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
nf=1 mult=1
model=nfet_01v8
spiceprefix=X
}
N 280 -600 210 -600 {lab=enb}
N 320 -550 320 -510 {lab=x}
N 320 -650 320 -690 {lab=d}
N 340 -600 410 -600 {lab=vdd}
N 280 -400 210 -400 {lab=en}
N 320 -450 320 -490 {lab=d}
N 320 -350 320 -310 {lab=x}
N 340 -400 410 -400 {lab=0}
N 780 -600 710 -600 {lab=x}
N 820 -550 820 -510 {lab=xb}
N 820 -650 820 -690 {lab=vdd}
N 840 -600 910 -600 {lab=vdd}
N 780 -400 710 -400 {lab=x}
N 820 -450 820 -490 {lab=xb}
N 820 -350 820 -310 {lab=0}
N 840 -400 910 -400 {lab=0}
N 1280 -600 1210 -600 {lab=xb}
N 1320 -550 1320 -510 {lab=q}
N 1320 -650 1320 -690 {lab=vdd}
N 1340 -600 1410 -600 {lab=vdd}
N 1280 -400 1210 -400 {lab=xb}
N 1320 -450 1320 -490 {lab=q}
N 1320 -350 1320 -310 {lab=0}
N 1340 -400 1410 -400 {lab=0}
N 1780 -600 1710 -600 {lab=en}
N 1820 -550 1820 -510 {lab=x}
N 1820 -650 1820 -690 {lab=q}
N 1840 -600 1910 -600 {lab=vdd}
N 1780 -400 1710 -400 {lab=enb}
N 1820 -450 1820 -490 {lab=q}
N 1820 -350 1820 -310 {lab=x}
N 1840 -400 1910 -400 {lab=0}
N 2280 -200 2210 -200 {lab=en}
N 2320 -150 2320 -110 {lab=enb}
N 2320 -250 2320 -290 {lab=vdd}
N 2340 -200 2410 -200 {lab=vdd}
N 2280 0 2210 0 {lab=en}
N 2320 -50 2320 -90 {lab=enb}
N 2320 50 2320 90 {lab=0}
N 2340 0 2410 0 {lab=0}
C {devices/code_shown.sym} 2750 -420 0 0 {name=SIMULATION only_toplevel=false value=".lib /home/sastha-rupan-s/.volare/volare/sky130/versions/c6d73a35f524070e85faff4a6a9eef49553ebc2b/sky130A/libs.tech/ngspice/sky130.lib.spice tt
VDD vdd 0 DC 1.8
VD d 0 PULSE(0 1.8 1n 50p 50p 2n 4n)
VEN en 0 PULSE(1.8 0 4n 50p 50p 4n 8n)
CLOAD q 0 5f
.tran 10p 32n
.save all"}
