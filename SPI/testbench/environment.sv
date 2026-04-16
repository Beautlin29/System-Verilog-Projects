class environment;
  agent a;
  scoreboard s;
  
  mailbox #(transaction) mon2sco;
  mailbox #(bit [11:0]) drv2sco;
  event next;
  
  function new(virtual spi_if sif);
    mon2sco = new();
    drv2sco = new();
    a = new(sif, mon2sco, drv2sco);
    s = new(mon2sco, drv2sco);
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