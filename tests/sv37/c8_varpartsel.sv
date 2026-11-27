module t(input logic [7:0] v, output logic [7:0] y);
  always_comb for (int i = 0; i < 8; i++) y[i] = ^v[i:0];
endmodule
