`timescale 1ns/1ps

module tb_riscv_single;

  reg clk;
  reg reset;
  integer fails;

  riscv_single #(.WIDTH(32)) dut (
    .clk(clk),
    .reset(reset)
  );

  always #5 clk = ~clk;

  task check_reg;
    input [4:0]  idx;
    input [31:0] expected;
    input [127:0] name;
    reg [31:0] actual;
    begin
      actual = (idx == 5'd0) ? 32'd0 : dut.u_datapath.u_Reg_file.regs[idx];
      if (actual !== expected) begin
        $display("[FAIL] %0s (x%0d): got %h, expected %h", name, idx, actual, expected);
        fails = fails + 1;
      end else begin
        $display("[PASS] %0s (x%0d) = %h", name, idx, actual);
      end
    end
  endtask

  initial begin
    fails = 0;
    clk   = 0;
    reset = 1;

    #12;
    reset = 0;

    #400;

    $display("===== RV32I EDGE-CASE CHECK =====");
    check_reg(0,  32'h0000_0000, "x0 hardwired 0");
    check_reg(29, 32'h0000_0006, "6 non-taken branches");
    check_reg(30, 32'h0005_0000, "lw offset 0");
    check_reg(31, 32'h0000_006c, "jalr LSB clear link");

    // Check internal regs[0] directly to be sure write to x0 was ignored
    if (dut.u_datapath.u_Reg_file.regs[0] !== 32'h0000_0000 &&
        dut.u_datapath.u_Reg_file.regs[0] !== 32'hxxxx_xxxx) begin
      $display("[FAIL] regs[0] was overwritten: %h", dut.u_datapath.u_Reg_file.regs[0]);
      fails = fails + 1;
    end else begin
      $display("[PASS] regs[0] protected");
    end

    $display("=================================");
    if (fails == 0)
      $display("ALL EDGE CASES PASSED!");
    else
      $display("TOTAL FAILS: %0d", fails);

    $stop;
  end

endmodule
