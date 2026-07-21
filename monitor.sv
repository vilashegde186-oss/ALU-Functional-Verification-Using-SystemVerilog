class monitor;
  virtual alu_if.mon_mp vif;
  mailbox # (transaction) mn2sb_mbox;
  mailbox # (transaction) mn2rm_mbox;
  
  function new(virtual alu_if.mon_mp vif,mailbox # (transaction) mn2sb_mbox,mailbox # (transaction)  mn2rm_mbox);
   
    this.vif = vif;
    this. mn2sb_mbox = mn2sb_mbox;
    this.mn2rm_mbox = mn2rm_mbox;
    
   endfunction
  
  task run();
    transaction actual,req;
    forever begin
      
    @(vif.mon_cb);
      
      req = new();
      req.op = transaction::op_t'(vif.mon_cb.op);
      req.a = vif.mon_cb.a;
      req.b = vif.mon_cb.b;
      
       
     @(vif.mon_cb);
      actual = new();
      actual.op = req.op;
      actual.a = req.a;
      actual.b = req.b;
      actual.result = vif.mon_cb.result;
      actual.valid = vif.mon_cb.valid;
      
      actual.print("MON");
      
      mn2rm_mbox.put(req);
      mn2sb_mbox.put(actual);
    
    end 
  endtask
endclass
    
