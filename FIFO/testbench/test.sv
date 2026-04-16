program test(fifo_if fif);
  environment e;
  
  initial begin
    e = new(fif);
    e.a.g.count = 100;
    e.pre_test();
    e.run();
    e.post_test();
  end
endprogram