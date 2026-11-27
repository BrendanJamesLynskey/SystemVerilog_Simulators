module tb; reg [6:0] a; wire [7:0] y; integer i, bad = 0;
  t dut(.a(a), .y(y));
  initial begin for (i = 0; i < 128; i++) begin a = i; #1; if (y !== {1'b1, a}) bad++; end
    if (bad == 0) $display("FUNC PASS"); else $display("FUNC FAIL %0d", bad); end
endmodule
