// Illegal in the standard (non-constant part-select bounds). If a tool accepts it, this checks the
// natural reading: bit i of y is the XOR of v[i:0].
module tb; reg [7:0] v; wire [7:0] y; integer i, k, bad = 0; reg p;
  t dut(.v(v), .y(y));
  initial begin for (k = 0; k < 256; k++) begin v = k; #1;
      for (i = 0; i < 8; i++) begin p = ^(v & ((9'd2 << i) - 1)); if (y[i] !== p) bad++; end end
    if (bad == 0) $display("FUNC PASS"); else $display("FUNC FAIL %0d", bad); end
endmodule
