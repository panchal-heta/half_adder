// Code your testbench here
// or browse Examples
module half_adder_tb;
  reg a_tb;
  reg b_tb;
  wire sum_tb;
  wire carry_tb;
  
  half_adder half_adder_u0(.a(a_tb),
                         .b(b_tb),
                         .carry(carry_tb),
                         .sum(sum_tb)
                        );
  
  initial begin
    a_tb = 0; b_tb = 0; #10; 
    if(sum_tb !== 0 || carry_tb !== 0) $display("FAIL: a = 0, b = 0");
    else $display("PASS: a = 0, b = 0");
    
    a_tb = 0; b_tb = 1; #10;
    if(sum_tb !== 1 || carry_tb !== 0) $display("FAIL: a = 0, b = 1");
    else $display("PASS: a = 0, b = 1");
    
    a_tb = 1; b_tb = 0; #10;
    if(sum_tb !== 1 || carry_tb !== 0) $display("FAIL: a = 1, b = 0");
    else $display("PASS: a = 1, b = 0");
    
    a_tb = 1; b_tb = 1; #10;
    if(sum_tb !== 0 || carry_tb !== 1) $display("FAIL: a = 1, b = 1");
    else $display("PASS: a = 1, b = 1");
      
    #10;
    $finish;    
  end
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars();  
  end
  

endmodule