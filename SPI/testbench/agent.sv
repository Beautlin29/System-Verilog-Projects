class agent;
  generator g;
  driver d;
  monitor m;
  
  virtual spi_if sif;
  mailbox #(transaction) gen2drv, mon2sco;
  mailbox #(bit [11:0]) drv2sco;
  
  function new(virtual spi_if sif, mailbox #(transaction) mon2sco, mailbox #(bit [11:0]) drv2sco);
    gen2drv = new();
    g = new(gen2drv);
    this.mon2sco = mon2sco;
    this.drv2sco = drv2sco;
    d = new(sif, gen2drv, drv2sco);
    m = new(sif, mon2sco);
  endfunction
  
  task pre_test();
    d.reset();
  endtask
  
  task run();
    fork
      g.run();
      d.run();
      m.run();
    join_any
  endtask
  
  task post_test();
    wait(g.done.triggered);
    #20 $finish();
  endtask
endclass