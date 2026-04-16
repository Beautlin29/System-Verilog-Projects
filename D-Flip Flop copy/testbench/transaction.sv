class transaction;
  rand bit op;
  rand bit [7:0] din;
  bit wr, rd;
  bit [7:0] dout;
  bit full, empty;
  
  constraint op_c {op dist {0 :/ 50, 1 :/ 50};}
  constraint din_c {din < 25;}
  
  function transaction copy();
    copy = new();
    copy.op = this.op;
    copy.din = this.din;
    copy.wr = this.wr;
    copy.rd = this.rd;
    copy.dout = this.dout;
    copy.full = this.full;
    copy.empty = this.empty;
  endfunction
endclass