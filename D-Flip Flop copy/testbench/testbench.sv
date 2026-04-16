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
  fifo_if fif();
  
  test t(fif);
  
  fifo dut(.clk(fif.clk), .rst(fif.rst),
           .din(fif.din), .dout(fif.dout),
           .wr(fif.wr),   .rd(fif.rd),
           .full(fif.full), .empty(fif.empty));
  
  initial fif.clk = 0;
  always #5 fif.clk = ~fif.clk;
  
endmodule