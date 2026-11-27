module t(input logic clk, input logic [1:0] i, input logic [7:0] d, output logic [3:0][7:0] m);
  always_ff @(posedge clk) m[i] <= d;
endmodule
