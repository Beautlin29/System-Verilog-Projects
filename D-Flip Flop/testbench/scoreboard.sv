class scoreboard;
  transaction golden, result;
  mailbox #(transaction) gen2sco;
  mailbox #(transaction) mon2sco;
  event next;
  bit expected_out;
  
  function new(mailbox #(transaction) gen2sco, mailbox #(transaction) mon2sco);
    this.gen2sco = gen2sco;
    this.mon2sco = mon2sco;
  endfunction
  
  task run();
    forever begin
      gen2sco.get(golden);
      mon2sco.get(result);
      golden.display("GOL");
      result.display("SCO");
      
      if (expected_out == result.dout) begin
        $display("[SCO] DATA MATCHED!");
      end else begin
        $display("[SCO] DATA MISMATCHED!");
      end
      $display("---------------------------------------------------------------");
      expected_out = golden.din;
      ->next;
    end
  endtask
endclass