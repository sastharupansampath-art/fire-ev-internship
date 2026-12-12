`timescale 1ns/1ps
module tb_bms_cell_protection;
    reg  [7:0] measured_code, uv_threshold, ov_threshold;
    wire under_voltage, over_voltage, normal_operation, fault, threshold_invalid;
    integer passed = 0;
    integer failed = 0;
    integer code;
    reg exp_uv, exp_ov, exp_normal, exp_fault, exp_invalid;
    reg [8*56-1:0] case_name;

    bms_cell_protection #(.WIDTH(8)) dut (.*);

    // Independent decision-table model. Select a category from configuration,
    // then classify measurement using mutually exclusive interval regions.
    task model;
      input [7:0] m, u, o;
      begin
        exp_invalid = (u > o);
        exp_uv = 0; exp_ov = 0; exp_normal = 0;
        if (exp_invalid) begin
          exp_fault = 1;
        end else if (m < u) begin
          exp_uv = 1; exp_fault = 1;
        end else if (m > o) begin
          exp_ov = 1; exp_fault = 1;
        end else begin
          exp_normal = 1; exp_fault = 0;
        end
      end
    endtask

    task compare_outputs;
      begin
        #1;
        if ({under_voltage, over_voltage, normal_operation, fault, threshold_invalid} ===
            {exp_uv, exp_ov, exp_normal, exp_fault, exp_invalid}) passed = passed + 1;
        else begin
          failed = failed + 1;
          $display("FAIL: %0s m=%0d uv=%0d ov=%0d expected=%b%b%b%b%b got=%b%b%b%b%b",
            case_name, measured_code, uv_threshold, ov_threshold,
            exp_uv, exp_ov, exp_normal, exp_fault, exp_invalid,
            under_voltage, over_voltage, normal_operation, fault, threshold_invalid);
        end
      end
    endtask

    task directed;
      input [8*56-1:0] label_text;
      input [7:0] m, u, o;
      begin
        case_name=label_text; measured_code=m; uv_threshold=u; ov_threshold=o;
        model(m,u,o); compare_outputs;
        if (failed == 0 || (under_voltage === exp_uv && over_voltage === exp_ov &&
            normal_operation === exp_normal && fault === exp_fault && threshold_invalid === exp_invalid))
          $display("PASS: %0s", label_text);
        else $display("FAIL: %0s", label_text);
      end
    endtask

    initial begin
      $dumpfile("simulation/bms_cell_protection.vcd");
      $dumpvars(0, tb_bms_cell_protection);
      directed("below UV threshold", 8'd49, 8'd50, 8'd200);
      directed("equal to UV threshold", 8'd50, 8'd50, 8'd200);
      directed("inside normal range", 8'd125, 8'd50, 8'd200);
      directed("equal to OV threshold", 8'd200, 8'd50, 8'd200);
      directed("above OV threshold", 8'd201, 8'd50, 8'd200);
      directed("equal thresholds, input equal", 8'd100, 8'd100, 8'd100);
      directed("equal thresholds, input below", 8'd99, 8'd100, 8'd100);
      directed("equal thresholds, input above", 8'd101, 8'd100, 8'd100);
      directed("invalid thresholds", 8'd125, 8'd201, 8'd200);
      directed("minimum code", 8'd0, 8'd50, 8'd200);
      directed("maximum code", 8'd255, 8'd50, 8'd200);

      // Exhaustively exercise every 8-bit measurement for one valid band.
      for (code=0; code<256; code=code+1) begin
        measured_code=code[7:0]; uv_threshold=8'd37; ov_threshold=8'd219;
        model(measured_code, uv_threshold, ov_threshold);
        case_name="exhaustive valid-band sweep";
        compare_outputs;
      end
      // Broad input and threshold sweep across additional configurations.
      for (code=0; code<256; code=code+1) begin
        measured_code=code[7:0]; uv_threshold=8'd0; ov_threshold=8'd255;
        model(measured_code, uv_threshold, ov_threshold);
        case_name="full-range valid configuration";
        compare_outputs;
      end
      // Additional invalid configuration sweep verifies no false UV/OV.
      for (code=0; code<64; code=code+1) begin
        measured_code=code[7:0]; uv_threshold=8'd192+code[5:0]; ov_threshold=8'd191;
        model(measured_code, uv_threshold, ov_threshold);
        case_name="invalid threshold sweep";
        compare_outputs;
      end
      $display("SUMMARY: passed=%0d failed=%0d", passed, failed);
      if (failed == 0) begin $display("OVERALL RESULT: PASS"); $finish(0); end
      else begin $display("OVERALL RESULT: FAIL"); $fatal(1, "verification failures"); end
    end
endmodule
