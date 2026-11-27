// Intended meaning: 33'(a) sign-extends the signed 32-bit input, so y = -a as a 33-bit signed value.
module tb; reg signed [31:0] a; wire signed [32:0] y; integer i, bad = 0;
  reg signed [32:0] exp;
  t dut(.a(a), .y(y));
  initial begin
    for (i = 0; i < 2000; i++) begin
      a = (i < 4) ? (i == 0 ? 32'sh80000000 : i == 1 ? 32'sh7fffffff : i == 2 ? 0 : -1) : $random;
      #1; exp = -(33'sd0 + a); if (y !== exp) bad++; end
    if (bad == 0) $display("FUNC PASS"); else $display("FUNC FAIL %0d", bad); end
endmodule
