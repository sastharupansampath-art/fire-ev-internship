`timescale 1ns/1ps
module tb_waveform;
 reg [7:0] measured_code, uv_threshold, ov_threshold;
 wire under_voltage, over_voltage, normal_operation, fault, threshold_invalid;
 bms_cell_protection dut(.*);
 initial begin
  $dumpfile("simulation/protection_states.vcd"); $dumpvars(0,tb_waveform);
  uv_threshold=50; ov_threshold=200;
  measured_code=25; #10;
  measured_code=125; #10;
  measured_code=220; #10;
  uv_threshold=210; ov_threshold=200; measured_code=125; #10;
  $finish;
 end
endmodule
