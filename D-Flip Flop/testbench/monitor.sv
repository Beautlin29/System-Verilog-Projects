class monitor;
  transaction t;
  virtual dff_if dif;
  mailbox #(transaction) mon2sco;
  
  function new(virtual dff_if dif, mailbox #(transaction) mon2sco);
    this.dif = dif;
    this.mon2sco = mon2sco;
  endfunction
  
  task run();
    forever begin
      @(posedge dif.clk);
      t = new();
      t.din = dif.din;
      t.dout = dif.dout;
      t.display("MON");
      mon2sco.put(t);
    end
  endtask
endclass