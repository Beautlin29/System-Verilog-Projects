class agent;
  generator g;
  driver d;
  monitor m;
  
  virtual fifo_if fif;
  mailbox #(transaction) gen2drv;
  
  function new(virtual fifo_if fif, mailbox #(transaction) mon2sco);
    gen2drv = new();
    g = new(gen2drv);
    d = new(fif, gen2drv);
    m = new(fif, mon2sco);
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