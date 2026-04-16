module fifo(input clk, input rst, 
            input [7:0] din, 
            input wr, input rd,
            output reg [7:0] dout,
            output full, empty
            );
  
  logic [7:0] mem [16];
  logic [3:0] wptr, rptr;
  logic [4:0] count;
  
  always @(posedge clk) begin
    if (rst) begin
      dout <= '0;
      wptr <= '0;
      rptr <= '0;
      count <= '0;
    end else if (wr && !full) begin
      mem [wptr] <= din;
      wptr <= wptr + 1;
      count <= count + 1;
    end else if (rd && !empty) begin
      dout <= mem [rptr];
      rptr <= rptr + 1;
      count <= count - 1;
    end
  end 
  
  assign full = (count == 16);
  assign empty = (count == 0);
endmodule