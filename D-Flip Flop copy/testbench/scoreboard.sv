class scoreboard;
  transaction t;
  mailbox #(transaction) mon2sco;
  event next;
  
  bit [7:0] temp;
  bit [7:0] q[$];
  
  function new(mailbox #(transaction) mon2sco);
    this.mon2sco = mon2sco;
  endfunction
  
  task run();
    forever begin
      mon2sco.get(t);
      $display("[SCO] DIN: %0d\t WR: %0b\t RD: %0b\t DOUT: %0d\t FULL: %0b\t EMPTY: %0b", t.din, t.wr, t.rd, t.dout, t.full, t.empty);
      
      if (t.wr && !t.full) begin
        q.push_back(t.din);
        $display("[SCO] DATA WRITTEN TO QUEUE: %0d", t.din);
      end else if (t.wr && t.full) begin
        $display("[SCO] QUEUE IS FULL!");
      end else if (t.rd && !t.empty) begin
        temp = q.pop_front();
        if (temp == t.dout) begin
          $display("[SCO] DATA MATCHED!");
        end else begin
          $display("[SCO] DATA MISMATCHED!");
        end
      end else begin
        $display("[SCO] QUEUE IS EMPTY!");
      end 
      $display("------------------------------------------------------------------------------");
      ->next;
    end
  endtask
endclass