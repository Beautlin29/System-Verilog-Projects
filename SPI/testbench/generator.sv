class generator;
  transaction t;
  mailbox #(transaction) gen2drv;
  event next, done;
  
  int count;
  
  function new(mailbox #(transaction) gen2drv);
    t = new();
    this.gen2drv = gen2drv;
  endfunction
  
  task run();
    for (int i=0; i<count; i++) begin
      $display("-------------------------------------------------------------");
      assert(t.randomize()) else begin
        $error("[GEN] Randomization Failed!");
      end
      gen2drv.put(t.copy());
      $display("[GEN] NEW_DATA: %0b\t DIN: %0d", t.new_data, t.din);
      @(next);
    end
    ->done;
  endtask
endclass