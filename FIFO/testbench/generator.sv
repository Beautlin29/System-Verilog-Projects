class generator;
  transaction t;
  mailbox #(transaction) gen2drv;
  int count;
  event next, done;
  
  function new(mailbox #(transaction) gen2drv);
    t = new();
    this.gen2drv = gen2drv;
  endfunction
  
  task run();
    for (int i=0; i<count; i++) begin
      assert(t.randomize()) else $display("RANDOMIZATION FAILED!");
      gen2drv.put(t.copy());
      $display("------------------------------------------------------------------------------");
      $display("[GEN] DIN: %0d\t Operation: %0b", t.din, t.op);
      @(next);
    end
    ->done;
  endtask
endclass