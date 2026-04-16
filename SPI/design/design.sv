module spi_top(input clk, input rst,
               input new_data, input [11:0] din,
               output done, output [11:0] dout);
  
  wire sclk, cs, mosi;
  
  spi_master master(clk, rst, new_data, din, sclk, cs, mosi);
  spi_slave slave(sclk, mosi, cs, dout, done);
endmodule
