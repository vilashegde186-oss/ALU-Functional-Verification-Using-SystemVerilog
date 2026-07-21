class driver;
  virtual alu_if.drv_mp drv_vif;
  mailbox # (transaction) gen2drv_mbox;
  
  function new(virtual alu_if.drv_mp drv_vif, mailbox # (transaction) gen2drv_mbox);
    this.drv_vif = drv_vif;
    this.gen2drv_mbox = gen2drv_mbox;
  endfunction
  
  task reset();
    drv_vif.drv_cb.rst_n <= 0;
    drv_vif.drv_cb.op <= 0;
    drv_vif.drv_cb.a <= 0;
    drv_vif.drv_cb.b <= 0;
   
    repeat(2) @(drv_vif.drv_cb );
     drv_vif.drv_cb.rst_n <= 1;
    $display("reset deasserted");
    
  endtask
                 
                
                task drive(transaction txn);
                  @(drv_vif.drv_cb);
                  drv_vif.drv_cb.op <= txn.op;
                  drv_vif.drv_cb.a <= txn.a;
                  drv_vif.drv_cb.b <= txn.b;
                  @(drv_vif.drv_cb);
                endtask
  
  task run();
    transaction txn;
    forever begin
      txn = new();
      gen2drv_mbox.get(txn);
      drive(txn);
    end
  endtask
endclass
                  
