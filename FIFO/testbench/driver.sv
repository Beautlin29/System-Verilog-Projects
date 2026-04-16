class driver;
  virtual fifo_if fif;
  transaction t;
  mailbox #(transaction) gen2drv;
  
  function new(virtual fifo_if fif, mailbox #(transaction) gen2drv);
    this.fif = fif;
    this.gen2drv = gen2drv;
  endfunction
  
  task reset();
    @(posedge fif.clk);
    fif.rst <= 1;
    repeat(5) @(posedge fif.clk);
    fif.rst <= 0;
    @(posedge fif.clk);
    $display("[DRV] Reset done");
  endtask
  
  task read();
    @(posedge fif.clk);
    fif.rst <= 0;
    fif.wr <= 0;
    fif.rd <= 1;
    @(posedge fif.clk);
    fif.rd <= 0;
    $display("[DRV] Read Operation");
  endtask
  
  task write();
    @(posedge fif.clk);
    fif.rst <= 0;
    fif.wr <= 1;
    fif.rd <= 0;
    fif.din <= t.din;
    @(posedge fif.clk);
    fif.wr <= 0;
    $display("[DRV] Write Operation");
  endtask
  
  task run();
    forever begin
      t = new();
      gen2drv.get(t);
      if (t.op) begin
        write();
      end else begin
        read();
      end
      $display("[DRV] DIN: %0d\t WR: %0b\t RD: %0b", t.din, t.op, !t.op);
    end
  endtask
endclass