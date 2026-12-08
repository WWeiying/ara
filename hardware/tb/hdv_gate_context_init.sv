// Gate-level-only task context initialization for HDV power simulations.
// The synthesized scalar backend keeps xrf_q/frf_q hierarchy, but its reset
// parameters are constants. Seed those registers before the mock host starts.
module hdv_gate_context_init (
  input logic clk_i,
  input logic rst_ni
);

  logic [63:0] gpr_arg [0:7];
  logic [63:0] fpr_arg [0:7];
  logic [7:0]  gpr_valid;
  logic [7:0]  fpr_valid;

  initial begin : p_seed_context
    longint unsigned value;

    gpr_valid = '0;
    fpr_valid = '0;

    if ($value$plusargs("HDV_A0=%d", value)) begin gpr_valid[0] = 1'b1; gpr_arg[0] = value; end
    if ($value$plusargs("HDV_A1=%d", value)) begin gpr_valid[1] = 1'b1; gpr_arg[1] = value; end
    if ($value$plusargs("HDV_A2=%d", value)) begin gpr_valid[2] = 1'b1; gpr_arg[2] = value; end
    if ($value$plusargs("HDV_A3=%d", value)) begin gpr_valid[3] = 1'b1; gpr_arg[3] = value; end
    if ($value$plusargs("HDV_A4=%d", value)) begin gpr_valid[4] = 1'b1; gpr_arg[4] = value; end
    if ($value$plusargs("HDV_A5=%d", value)) begin gpr_valid[5] = 1'b1; gpr_arg[5] = value; end
    if ($value$plusargs("HDV_A6=%d", value)) begin gpr_valid[6] = 1'b1; gpr_arg[6] = value; end
    if ($value$plusargs("HDV_A7=%d", value)) begin gpr_valid[7] = 1'b1; gpr_arg[7] = value; end

    if ($value$plusargs("HDV_FA0=%h", value)) begin fpr_valid[0] = 1'b1; fpr_arg[0] = value; end
    if ($value$plusargs("HDV_FA1=%h", value)) begin fpr_valid[1] = 1'b1; fpr_arg[1] = value; end
    if ($value$plusargs("HDV_FA2=%h", value)) begin fpr_valid[2] = 1'b1; fpr_arg[2] = value; end
    if ($value$plusargs("HDV_FA3=%h", value)) begin fpr_valid[3] = 1'b1; fpr_arg[3] = value; end
    if ($value$plusargs("HDV_FA4=%h", value)) begin fpr_valid[4] = 1'b1; fpr_arg[4] = value; end
    if ($value$plusargs("HDV_FA5=%h", value)) begin fpr_valid[5] = 1'b1; fpr_arg[5] = value; end
    if ($value$plusargs("HDV_FA6=%h", value)) begin fpr_valid[6] = 1'b1; fpr_arg[6] = value; end
    if ($value$plusargs("HDV_FA7=%h", value)) begin fpr_valid[7] = 1'b1; fpr_arg[7] = value; end

    if (!$test$plusargs("HDV_GATE_CONTEXT")) begin
      $fatal(1, "[HDV-GATE] +HDV_GATE_CONTEXT is required");
    end
    if (gpr_valid == '0) begin
      $fatal(1, "[HDV-GATE] no GPR task arguments were supplied");
    end

    @(posedge rst_ni);
    @(negedge clk_i);

    if (gpr_valid[0]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1407:1344] = gpr_arg[0];
    if (gpr_valid[1]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1343:1280] = gpr_arg[1];
    if (gpr_valid[2]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1279:1216] = gpr_arg[2];
    if (gpr_valid[3]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1215:1152] = gpr_arg[3];
    if (gpr_valid[4]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1151:1088] = gpr_arg[4];
    if (gpr_valid[5]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1087:1024] = gpr_arg[5];
    if (gpr_valid[6]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1023:960] = gpr_arg[6];
    if (gpr_valid[7]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[959:896] = gpr_arg[7];

    if (fpr_valid[0]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1407:1344] = fpr_arg[0];
    if (fpr_valid[1]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1343:1280] = fpr_arg[1];
    if (fpr_valid[2]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1279:1216] = fpr_arg[2];
    if (fpr_valid[3]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1215:1152] = fpr_arg[3];
    if (fpr_valid[4]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1151:1088] = fpr_arg[4];
    if (fpr_valid[5]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1087:1024] = fpr_arg[5];
    if (fpr_valid[6]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1023:960] = fpr_arg[6];
    if (fpr_valid[7]) force ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[959:896] = fpr_arg[7];

    // In IDLE the register-file next state holds its current value. One active
    // edge therefore transfers the forced values into the underlying flops.
    @(posedge clk_i);
    #1ps;

    if (gpr_valid[0]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1407:1344];
    if (gpr_valid[1]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1343:1280];
    if (gpr_valid[2]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1279:1216];
    if (gpr_valid[3]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1215:1152];
    if (gpr_valid[4]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1151:1088];
    if (gpr_valid[5]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1087:1024];
    if (gpr_valid[6]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1023:960];
    if (gpr_valid[7]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[959:896];

    if (fpr_valid[0]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1407:1344];
    if (fpr_valid[1]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1343:1280];
    if (fpr_valid[2]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1279:1216];
    if (fpr_valid[3]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1215:1152];
    if (fpr_valid[4]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1151:1088];
    if (fpr_valid[5]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1087:1024];
    if (fpr_valid[6]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1023:960];
    if (fpr_valid[7]) release ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[959:896];

    @(negedge clk_i);
    if (gpr_valid[0] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1407:1344] !== gpr_arg[0]) $fatal(1, "[HDV-GATE] A0 injection failed");
    if (gpr_valid[1] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1343:1280] !== gpr_arg[1]) $fatal(1, "[HDV-GATE] A1 injection failed");
    if (gpr_valid[2] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1279:1216] !== gpr_arg[2]) $fatal(1, "[HDV-GATE] A2 injection failed");
    if (gpr_valid[3] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1215:1152] !== gpr_arg[3]) $fatal(1, "[HDV-GATE] A3 injection failed");
    if (gpr_valid[4] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1151:1088] !== gpr_arg[4]) $fatal(1, "[HDV-GATE] A4 injection failed");
    if (gpr_valid[5] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1087:1024] !== gpr_arg[5]) $fatal(1, "[HDV-GATE] A5 injection failed");
    if (gpr_valid[6] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[1023:960] !== gpr_arg[6]) $fatal(1, "[HDV-GATE] A6 injection failed");
    if (gpr_valid[7] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.xrf_q[959:896] !== gpr_arg[7]) $fatal(1, "[HDV-GATE] A7 injection failed");
    if (fpr_valid[0] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1407:1344] !== fpr_arg[0]) $fatal(1, "[HDV-GATE] FA0 injection failed");
    if (fpr_valid[1] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1343:1280] !== fpr_arg[1]) $fatal(1, "[HDV-GATE] FA1 injection failed");
    if (fpr_valid[2] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1279:1216] !== fpr_arg[2]) $fatal(1, "[HDV-GATE] FA2 injection failed");
    if (fpr_valid[3] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1215:1152] !== fpr_arg[3]) $fatal(1, "[HDV-GATE] FA3 injection failed");
    if (fpr_valid[4] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1151:1088] !== fpr_arg[4]) $fatal(1, "[HDV-GATE] FA4 injection failed");
    if (fpr_valid[5] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1087:1024] !== fpr_arg[5]) $fatal(1, "[HDV-GATE] FA5 injection failed");
    if (fpr_valid[6] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[1023:960] !== fpr_arg[6]) $fatal(1, "[HDV-GATE] FA6 injection failed");
    if (fpr_valid[7] && ara_tb.dut.i_ara_soc.i_system.i_hdv_scalar_backend.frf_q[959:896] !== fpr_arg[7]) $fatal(1, "[HDV-GATE] FA7 injection failed");

    $display("[HDV-GATE] task context injected: GPR mask=0x%02h FPR mask=0x%02h", gpr_valid, fpr_valid);
  end

endmodule
