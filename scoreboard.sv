class scoreboard;
  mailbox # (transaction)mn2sb_mbox;
  mailbox # (transaction)rm2sb_mbox;
  int unsigned passed;
  int unsigned failed;
  
  function new(mailbox # (transaction)mn2sb_mbox,mailbox # (transaction)rm2sb_mbox);
    
    this.mn2sb_mbox = mn2sb_mbox;
    this.rm2sb_mbox = rm2sb_mbox;
    
  endfunction
  
  task run();
    transaction actuals,expected;
    forever begin
      
      mn2sb_mbox.get(actuals);
      rm2sb_mbox.get(expected);
      check(actuals,expected);
      
    end
  endtask
    
  function void check(transaction actuals , transaction expected);
    if(actuals.result === expected.result && actuals.valid === expected.valid)
      begin
        $display("PASS: op=%0s a=%0h  b=%0h result=%0h valid=%ob ",actuals.op.name(),actuals.a,actuals.b,actuals.result,actuals.valid);
        passed++;
      end
    
    else
      begin
        $display("failed: op=%0s a=%0h  b=%0h result=%0h valid=%0b ",actuals.op.name(),actuals.a,actuals.b,actuals.result,actuals.valid);
        failed++;
      end
  endfunction
        
  function void report();
    $display("==============================");
    $display(" --------ALU SCOREBOARD-------");
    $display("Total transaction:%0d",passed+failed);
    $display("Passed transaction:%0d",passed);
    $display("failed transaction:%0d",failed);
    $display("==============================");
  endfunction
endclass