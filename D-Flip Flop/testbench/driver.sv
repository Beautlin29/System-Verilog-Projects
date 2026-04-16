class driver;
  transaction t;
  virtual dff_if dif;
  mailbox #(transaction) gen2drv;
  
  function new(virtual dff_if dif, mailbox #(transaction) gen2drv);
    this.dif = dif;
    this.gen2drv = gen2drv;
  endfunction
  
  task reset();
    dif.rst <= 1'b1;
    repeat(5) @(posedge dif.clk);
    dif.rst <= 1'b0;
    @(posedge dif.clk);
    $display("[DRV] Reset done.");
  endtask
  
  task run();
    forever begin
      gen2drv.get(t);
      @(posedge dif.clk);
      dif.din <= t.din;
      t.display("DRV");
    end
  endtask
  
endclass