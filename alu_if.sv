interface alu_if(input logic clk);
  logic rst_n;
  logic [1:0] op;
  logic [7:0] a;
  logic [7:0] b;
  logic [7:0] result;
  logic valid;
  
  clocking drv_cb @(posedge clk);
    
    default input #1 output #1;
    output rst_n;
    output op;
    output a;
    output b;
    input result;
    input valid;
    
  endclocking
  
  clocking mon_cb @(posedge clk);
    
    default input #1 output #1;
    
    input op;
    input a;
    input b;
    input result;
    input valid;
    
  endclocking
  
  
  modport drv_mp(clocking drv_cb,input clk);
  modport mon_mp(clocking mon_cb,input clk);
    
endinterface
