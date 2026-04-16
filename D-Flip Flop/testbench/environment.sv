class environment;
  agent a;
  scoreboard s;
  
  mailbox #(transaction) gen2sco;
  mailbox #(transaction) mon2sco;
  
  event next;
  
  function new(virtual dff_if dif);
    gen2sco = new();
    mon2sco = new();
    a = new(dif, gen2sco, mon2sco);
    s = new(gen2sco, mon2sco);
    a.g.next = s.next;
  endfunction
  
  task pre_test();
    a.pre_test();
  endtask
  
  task run();
    fork
      a.run();
      s.run();
    join_any
  endtask
  
  task post_test();
    wait(a.g.done.triggered);
    #10 $finish();
  endtask
  
endclass