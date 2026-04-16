program test(spi_if sif);
  environment e;
  
  initial begin
    e = new(sif);
    e.a.g.count = 10;
    e.pre_test();
    e.run();
    e.post_test();
  end
endprogram