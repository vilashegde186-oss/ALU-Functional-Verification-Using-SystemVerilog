class reference_model;
  mailbox # (transaction)mn2rm_mbox;
  mailbox # (transaction)rm2sb_mbox;
  
  function new( mailbox # (transaction)mn2rm_mbox,mailbox # (transaction)rm2sb_mbox);
    
    this.mn2rm_mbox = mn2rm_mbox;
    this.rm2sb_mbox = rm2sb_mbox;
    
  endfunction
  
  task run();
    transaction txn;
    forever begin
      txn = new();
      mn2rm_mbox.get(txn);
      case(txn.op)
        transaction::ADD : txn.result = txn.a + txn.b;
        transaction::SUB : txn.result = txn.a - txn.b;
        transaction::AND_OP : txn.result = txn.a & txn.b;
        transaction::XOR_OP : txn.result = txn.a ^ txn.b;
        endcase
        txn.valid = 1'b1;
      rm2sb_mbox.put(txn);
    end
  endtask
endclass
  
  
  