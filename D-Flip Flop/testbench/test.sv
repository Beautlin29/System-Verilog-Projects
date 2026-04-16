program test(dff_if dif);
  environment e;
  
  initial begin
    e = new(dif);
    e.a.g.count = 10;
    e.pre_test();
    e.run();
    e.post_test();
  end
endprogram