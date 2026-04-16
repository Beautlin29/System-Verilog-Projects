class generator;
  transaction t;
  mailbox #(transaction) gen2drv;
  mailbox #(transaction) gen2sco;
  event next;
  event done;
  
  int count;
  
  function new(mailbox #(transaction) gen2drv, mailbox #(transaction) gen2sco);
    t = new();
    this.gen2drv = gen2drv;
    this.gen2sco = gen2sco;
  endfunction
  
  task run();
    for (int i=0; i<count; i++) begin
      assert(t.randomize()) else begin
        $error("RANDOMIZATION FAILED!!");
      end
      gen2drv.put(t.copy());
      gen2sco.put(t.copy());      
      $display("---------------------------------------------------------------");
      t.display("GEN");
      @(next);
    end
    ->done;
  endtask
endclass