# Fire EV Week 5: 2-bit counter

## Transistor-level Xschem design

- 2bit_counter_transistor.sch is the full SKY130A transistor-level circuit: 42 MOSFETs implementing two master-slave transmission-gate D flip-flops, a Q0 inverter, a transistor-level XOR MUX, and a clock inverter.
- The circuit implements D0 = NOT(Q0) and D1 = Q1 XOR Q0, with outputs counting 00 -> 01 -> 10 -> 11 -> 00 on rising clock edges. Each latch has explicit transistor-level feedback wiring, and each master stage is wired directly to its slave stage. Identically named Xschem net labels connect the combinational logic to DFF data and clock pins.
- devices/pfet_compact.sym, devices/nfet_compact.sym, and code_hidden.sym are local Xschem support symbols used by the drawing and embedded simulation setup.
- 2bit_counter_transistor.spice is the flattened Xschem netlist. 2bit_counter_transistor.raw is the ngspice result used by the waveform sheet.
- 2bit_counter_transistor_waveforms.sch is a companion Xschem page with preconfigured graphs for CLK and Q1/Q0. It uses the raw file from this folder.
- 2bit_counter_transistor_waveform.png is a quick plot of the transistor-level run.
- 2bit_counter_report.sch is the complete wired logic-level Xschem page for the internship report; matching net labels join Q0, Q1, and CLK. The transistor-level implementation remains in 2bit_counter_transistor.sch.
- 2bit_counter_report_logic.svg and 2bit_counter_report_logic.png are export-ready versions of that report diagram.
- 2bit_counter_report_logic.svg and 2bit_counter_report_logic.png are clean, report-ready logic-level counter diagrams; the detailed 42-MOSFET implementation remains in 2bit_counter_transistor.sch.

Open 2bit_counter_transistor.sch in a SKY130A configured Xschem session to view the transistor diagram. Open 2bit_counter_transistor_waveforms.sch to view the graph page; if its graphs are blank, load 2bit_counter_transistor.raw from Xschem's Simulation → Load/Unload spice .raw file menu.

To regenerate the Xschem netlist and ngspice waveform, run in this folder:

xschem -n -q -f -o . 2bit_counter_transistor.sch
ngspice -b 2bit_counter_transistor.spice

The embedded simulation block points to the Volare SKY130A installation in this environment; update the model include path if your PDK is elsewhere. The transient simulation initializes the state to 00; the schematic does not include a hardware reset input.

## Functional XSPICE reference

2bit_counter.sch, 2bit_counter.spice, 2bit_counter.raw, and 2bit_counter_waveform.png are the earlier functional model. Use 2bit_counter_transistor.sch for the transistor-level drawing.
