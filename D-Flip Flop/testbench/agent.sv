class agent;
  generator g;
  driver d;
  monitor m;
  
  mailbox #(transaction) gen2drv;
    
  function new(virtual dff_if dif, mailbox #(transaction) gen2sco, mailbox #(transaction) mon2sco);
    gen2drv = new();
    g = new(gen2drv, gen2sco);
    d = new(dif, gen2drv);
    m = new(dif, mon2sco);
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
endclass