module tb; reg [3:0] a; wire y; integer i, bad = 0;
  t dut(.a(a), .y(y));
  initial begin for (i = 0; i < 16; i++) begin a = i; #1; if (y !== (a == 2 || a == 5)) bad++; end
    if (bad == 0) $display("FUNC PASS"); else $display("FUNC FAIL %0d", bad); end
endmodule
