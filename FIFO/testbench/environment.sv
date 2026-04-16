class environment;
  agent a;
  scoreboard s;
  
  mailbox #(transaction) mon2sco;
  event next;
  
  function new(virtual fifo_if fif);
    mon2sco = new();
    a = new(fif, mon2sco);
    s = new(mon2sco);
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
    a.post_test();
  endtask
endclass