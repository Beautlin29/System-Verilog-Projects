class monitor;
  virtual spi_if sif;
  transaction t;
  mailbox #(transaction) mon2sco;
  
  function new(virtual spi_if sif, mailbox #(transaction) mon2sco);
    this.sif = sif;
    this.mon2sco = mon2sco;
  endfunction
  
  task run();
    forever begin
      t = new();
      repeat(2) @(posedge sif.sclk);
      @(posedge sif.done);
      t.new_data = sif.new_data;
      t.din = sif.din;
      t.dout = sif.dout;
      t.done = sif.done;
      $display("[MON] NEW_DATA: %0b\t DIN: %0d\t DOUT: %0d\t DONE: %0b", t.new_data, t.din, t.dout, t.done);
      mon2sco.put(t);
    end
  endtask
endclass