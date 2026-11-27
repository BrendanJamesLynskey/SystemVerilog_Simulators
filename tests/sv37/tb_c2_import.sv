module tb; reg [7:0] a; wire [7:0] y; integer i, bad = 0;
  t dut(.a(a), .y(y));
  initial begin for (i = 0; i < 256; i++) begin a = i; #1; if (y !== (a + 8'd3)) bad++; end
    if (bad == 0) $display("FUNC PASS"); else $display("FUNC FAIL %0d", bad); end
endmodule
