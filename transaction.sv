class transaction;
  typedef   enum logic[1:0] {ADD,SUB,AND_OP,XOR_OP}op_t;
  rand op_t op;
  rand logic [7:0] a;
  rand logic [7:0] b;
  logic [7:0] result;
  logic valid;
  
  
  function new();
    op = ADD;
    a = 8'h00;
    b = 8'h00;
    result = 8'h00;
    valid = 1'b0;
  endfunction
  
  function void print(string tag="");
    $display("[%0t] %-8s op:%s a=%0h b=%0h result=%0h valid:%0b ", $time,tag,op.name(),a,b,result,valid);
  endfunction
endclass
  
