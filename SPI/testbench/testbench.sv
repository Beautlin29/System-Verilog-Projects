`include "interface.sv" 
`include "spi_master.sv"
`include "spi_slave.sv"
`include "transaction.sv"  
`include "generator.sv"    
`include "driver.sv"
`include "monitor.sv"
`include "agent.sv"
`include "scoreboard.sv"
`include "environment.sv"
`include "test.sv"

module tb;
  spi_if sif();
  
  spi_top dut(.clk(sif.clk), .rst(sif.rst), .new_data(sif.new_data), .din(sif.din), .done(sif.done), .dout(sif.dout));
  
  test t(sif);
  
  assign sif.sclk = dut.sclk;
  
  initial sif.clk = 0;
  always #5 sif.clk = !sif.clk;
endmodule