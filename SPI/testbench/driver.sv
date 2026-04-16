class driver;
  virtual spi_if sif;
  transaction t;
  mailbox #(transaction) gen2drv;
  mailbox #(bit [11:0]) drv2sco;
  
  function new(virtual spi_if sif, mailbox #(transaction) gen2drv, mailbox #(bit [11:0]) drv2sco);
    this.sif = sif;
    this.gen2drv = gen2drv;
    this.drv2sco = drv2sco;
  endfunction
  
  task reset();
    @(posedge sif.clk);
    sif.rst <= 1'b1;
    sif.new_data <= 1'b0;
    sif.din <= '0;
    repeat(20) @(posedge sif.clk);
    sif.rst <= 1'b0;
    @(posedge sif.clk);
    $display("[DRV] Reset done.");
  endtask
  
  task run();
    forever begin
      t = new();
      gen2drv.get(t);
      drv2sco.put(t.din);
      @(posedge sif.sclk);
      sif.new_data <= t.new_data;
      sif.din <= t.din;
      @(posedge sif.sclk);
      sif.new_data <= 1'b0;
      $display("[DRV] NEW_DATA: %0b\t DIN: %0d", t.new_data, t.din);
    end
  endtask
  
endclass