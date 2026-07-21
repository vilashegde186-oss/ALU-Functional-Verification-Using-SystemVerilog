class genarator;
  mailbox # (transaction) gen2drv_mbox;
  int unsigned n_txns = 20;
  
  function new(mailbox # (transaction) gen2drv_mbox);
    this.gen2drv_mbox = gen2drv_mbox;
  endfunction
  
  task run();
    transaction txn;
    
    for(int i=0; i<n_txns; i++)
      begin
        txn = new();
        if(!txn.randomize())
          begin
            $fatal(1,"randomization failed after transaction %0d",n_txns);
          end
        gen2drv_mbox.put(txn);
        txn.print("GEN");
      end
    $display("all %0d transactions are done",n_txns);
  endtask
endclass