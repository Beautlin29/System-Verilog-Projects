class transaction;
  rand bit new_data;
  rand bit [11:0] din;
  bit [11:0] dout;
  bit done;
  
  constraint new_data_c {new_data == 1'b1;}
  
  function transaction copy();
    copy  = new();
    copy.new_data = this.new_data;
    copy.din = this.din;
    copy.dout = this.dout;
    copy.done = this.done;
  endfunction
endclass