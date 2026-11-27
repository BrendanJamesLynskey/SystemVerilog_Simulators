module t(input logic [3:0] a, output logic y);
  always_comb y = a inside {4'd2, 4'd5};
endmodule
