`include "interface.sv"   
`include "transaction.sv"  
`include "generator.sv"    
`include "driver.sv"
`include "monitor.sv"
`include "agent.sv"
`include "scoreboard.sv"
`include "environment.sv"
`include "test.sv"


module tb;  
  dff_if dif();
  
  test t(dif);
  
  dff dut (.clk(dif.clk), .rst(dif.rst), .din(dif.din), .dout(dif.dout));
  
  initial dif.clk = 0;
  
  always #5 dif.clk = !dif.clk;
  
endmodule