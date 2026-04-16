class scoreboard;
  mailbox #(bit [11:0]) drv2sco;
  mailbox #(transaction) mon2sco;
  transaction t;
  bit [11:0] temp;
  event next;
  
  function new(mailbox #(transaction) mon2sco, mailbox #(bit [11:0]) drv2sco);
    this.mon2sco = mon2sco;
    this.drv2sco = drv2sco;
  endfunction
  
  task run();
    forever begin
      drv2sco.get(temp);
      mon2sco.get(t);
      $display("[SCO] NEW_DATA: %0b\t DIN: %0d\t DOUT: %0d\t DONE: %0b", t.new_data, t.din, t.dout, t.done);
      if(temp == t.dout) begin
        $display("[SCO] DATA MATCHED!");
      end else begin
        $display("[SCO] DATA MISMATCHED! TEMP: %0d\t", temp);
      end
      $display("-------------------------------------------------------------");
      ->next;
    end
  endtask
endclass