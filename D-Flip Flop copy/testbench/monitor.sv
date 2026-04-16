class monitor;
  virtual fifo_if fif;
  transaction t;
  mailbox #(transaction) mon2sco;
  
  function new(virtual fifo_if fif, mailbox #(transaction) mon2sco);
    this.fif = fif;
    this.mon2sco = mon2sco;
  endfunction
  
  task run();
    forever begin
      t = new();
      repeat(2) @(posedge fif.clk);
      t.din = fif.din;
      t.wr = fif.wr;
      t.rd = fif.rd;
      t.dout = fif.dout;
      t.full = fif.full;
      t.empty = fif.empty;
      mon2sco.put(t);
      $display("[MON] DIN: %0d\t WR: %0b\t RD: %0b\t DOUT: %0d\t FULL: %0b\t EMPTY: %0b", t.din, t.wr, t.rd, t.dout, t.full, t.empty);
    end
  endtask
endclass