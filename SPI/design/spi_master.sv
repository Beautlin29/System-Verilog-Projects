module spi_master(input clk, input rst,
                  input new_data, input [11:0] din,
                  output reg sclk, cs, mosi);
  
  typedef enum bit {idle = 1'b0, send = 1'b1} state_t;
  state_t state;
  
  // Generation of sclk
  int sclk_ctr;
  always @(posedge clk) begin
    if (rst) begin
      sclk_ctr <= '0;
      sclk <= 1'b0;
    end else begin
      if (sclk_ctr < 9) begin
        sclk_ctr++;
      end else begin
        sclk_ctr <= '0;
        sclk = ~sclk;
      end
    end
  end
  
  // Main Sequential Logic
  int count;
  reg [11:0] temp;
  always @(posedge sclk) begin
    if (rst) begin
      cs <= 1'b1;
      mosi <= 1'b0;
    end else begin
      case(state)
        idle: begin
          if (new_data) begin
            cs <= 1'b0;
            temp <= din;
            state <= send;
          end else begin
            state <= idle;
            cs <= 1'b1;
            temp <= '0;
          end
        end
        
        send: begin
          if (count < 12) begin
            mosi <= temp[count];
            count++;
          end else begin
            count <= '0;
            state <= idle;
            mosi <= 1'b0;
            cs <= 1'b1;
          end
        end
        
        default: state <= idle;
      endcase
    end
  end
endmodule