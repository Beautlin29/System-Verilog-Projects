interface fifo_if;
  logic clk, rst;
  logic [7:0] din;
  logic wr, rd;
  logic [7:0] dout;
  logic full, empty;
endinterface