module t(input logic [15:0] a, output logic [7:0] y);
  function automatic logic [15:0] f(input logic [15:0] x); f = x ^ 16'h00ff; endfunction
  assign y = f(a)[7:0];
endmodule
