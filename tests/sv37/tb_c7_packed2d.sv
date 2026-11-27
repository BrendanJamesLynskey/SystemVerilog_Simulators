module tb; reg clk = 0; reg [1:0] i; reg [7:0] d; wire [31:0] m; integer k, bad = 0;
  t dut(.clk(clk), .i(i), .d(d), .m(m));
  always #5 clk = ~clk;
  initial begin
    for (k = 0; k < 4; k++) begin i = k; d = 8'h10 + k * 8'h11; @(posedge clk); #1; end
    if (m !== {8'h43, 8'h32, 8'h21, 8'h10}) bad++;
    if (bad == 0) $display("FUNC PASS"); else $display("FUNC FAIL %0d", bad); $finish; end
endmodule
