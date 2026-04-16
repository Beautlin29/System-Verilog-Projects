module spi_slave(input sclk, mosi,
                 input cs,
                 output [11:0] dout,
                 output reg done);
  
  typedef enum bit {idle = 1'b0, receive = 1'b1} state_t;
  state_t state;
  
  reg [11:0] temp;
  int count;
  
  always @(posedge sclk) begin
    case(state)
      idle: begin
        done <= 1'b0;
        if (cs) begin
          state <= idle;
        end else begin
          state <= receive;
        end
      end
      
      receive: begin
        if (count < 12) begin
          temp <= {mosi, temp[11:1]};
          count++;
        end else begin
          done <= 1'b1;
          count <= '0;
          state <= idle;
        end
      end
    endcase
  end
  
  assign dout = temp;
endmodule