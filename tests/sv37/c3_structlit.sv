module t(input logic [6:0] a, output p::s_t y);
  always_comb y = '{v: 1'b1, d: a};
endmodule
