module alu(input logic clk,
           input logic rst_n,
           input logic [1:0] op,
           input logic [7:0] a,
           input logic [7:0] b,
           output logic [7:0] result,
           output logic valid );
  
  always_ff @(posedge clk or negedge rst_n)
    begin
      
      if(!rst_n)
        begin
          result <= 8'h00;
          valid <= 1'b0;
        end
      
      else
        begin
          
          case(op)
            2'b00 : result <= a + b;
            2'b01 : result <= a - b;
            2'b10 : result <= a & b;
            2'b11 : result <= a ^ b;
          endcase
          valid <= 1'b1;

        end
    end
  
endmodule
