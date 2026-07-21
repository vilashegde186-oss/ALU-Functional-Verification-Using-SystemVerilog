import alu_pkg::*;
module tb_top;
  
  logic clk = 0;
  always #5 clk = ~clk;
  
  alu_if inif(.clk(clk));
  
  alu dut(.clk(inif.clk),
          .rst_n(inif.rst_n),
          .op(inif.op),
          .a(inif.a),
          .b(inif.b),
          .result(inif.result),
          .valid(inif.valid)
         );
  
  environment evn;
  initial 
    begin
      evn = new(inif. drv_mp  , inif.mon_mp );
      evn.build();
      evn.run();
      
    end
  
  initial
    begin
      
      $dumpfile("alu_tb.vcd");
      $dumpvars(0,tb_top);
      
    end
endmodule
  
