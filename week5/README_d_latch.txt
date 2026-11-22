# SKY130A Transmission-Gate D-Latch

Files:
- `d_latch_sky130.sch` — editable Xschem transistor-level schematic.
- `d_latch_sky130.spice` — standalone ngspice transient testbench.

## Topology
- Input transmission gate: `D` to internal node `x`; enabled by `EN` / `ENB`.
- Two CMOS inverters: `x` -> `xb` -> `q`.
- Feedback transmission gate: `q` back to `x`; enabled when `EN=0`.
- Enable inverter creates `ENB` from `EN`.
- Every PMOS bulk is tied to `vdd`; every NMOS bulk is tied to ground.

## Open in Xschem
From a terminal in the folder containing this file, run:

```bash
xschem d_latch_sky130.sch
```

Start Xschem from a terminal where `PDK_ROOT` and `PDK=sky130A` are set, as in the user's existing setup. The schematic's model include line uses this PDK path, read from the supplied terminal screenshot:

`/home/sastha-rupan-s/.volare/volare/sky130/versions/c6d73a35f524070e85faff4a6a9eef49553ebc2b/sky130A/libs.tech/ngspice/sky130.lib.spice`

If your Volare version folder changes, update the `.lib` line in the `SIMULATION` code block to the current `sky130A/libs.tech/ngspice/sky130.lib.spice` path.

## Run standalone ngspice

```bash
ngspice d_latch_sky130.spice
```

The transient run writes `d_latch_waveforms.txt` in the current directory. This package contains the design and simulation setup; the waveform has not been run/verified in this environment.
