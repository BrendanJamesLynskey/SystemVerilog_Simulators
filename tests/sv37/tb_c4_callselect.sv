module tb; reg [15:0] a; wire [7:0] y; integer i, bad = 0;
  t dut(.a(a), .y(y));
  initial begin for (i = 0; i < 65536; i++) begin a = i; #1; if (y !== (a[7:0] ^ 8'hff)) bad++; end
    if (bad == 0) $display("FUNC PASS"); else $display("FUNC FAIL %0d", bad); end
endmodule
