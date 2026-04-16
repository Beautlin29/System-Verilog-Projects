interface spi_if;
  logic clk, rst;
  logic new_data;
  logic [11:0] din;
  logic [11:0] dout;
  logic done, sclk;
endinterface