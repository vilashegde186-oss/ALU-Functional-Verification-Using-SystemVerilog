class environment;
  genarator gen;
  driver drv;
  monitor mon;
  reference_model rm;
  scoreboard sb;
  coverage cov;
  
  mailbox # (transaction) gen2drv_mbox;
   mailbox # (transaction) mn2sb_mbox;
  mailbox # (transaction) mn2rm_mbox;
   mailbox # (transaction)rm2sb_mbox;
  
  virtual alu_if.drv_mp drv_vif;
  virtual alu_if.mon_mp vif;
  
  function new( virtual alu_if.drv_mp drv_vif,virtual alu_if.mon_mp vif);
    
    this.drv_vif = drv_vif;
    this.vif = vif;
     
    gen2drv_mbox = new();
    mn2sb_mbox = new();
    mn2rm_mbox = new();
    rm2sb_mbox = new();
    
    endfunction
  
  function void build();
    gen = new(gen2drv_mbox);
    drv = new(drv_vif,gen2drv_mbox);
    mon = new(vif,mn2sb_mbox,mn2rm_mbox);
    rm = new(mn2rm_mbox,rm2sb_mbox);
    sb = new(mn2sb_mbox,rm2sb_mbox);
    cov = new(vif);
  endfunction
  
  task run();
    drv.reset();
    fork
      drv.run();
      mon.run();
      rm.run();
      sb.run();
    join_none
    gen.run();
     wait((sb.passed + sb.failed) == gen.n_txns);

    sb.report();
    $finish;
  endtask
endclass