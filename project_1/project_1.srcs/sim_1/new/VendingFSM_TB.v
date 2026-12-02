`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/02/2026 12:37:06 PM
// Design Name: 
// Module Name: VendingFSM_TB
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module VendingFSM_TB();

    reg clk;
    reg reset;
    reg nickel;
    reg dime;
    
    wire dispense;
    wire [3:0] value;
    //wire [3:0] state_out;
    
    Vending_OneHot_JK mut (
        .clk(clk),
        .reset(reset),
        .nickel(nickel),
        .dime(dime),
        .dispense(dispense),
        .value(value)
        //.state_out(state_out)
    );
    
    
    initial begin
        clk = 1'b0;
        nickel = 1'b0; dime = 1'b0;
        reset = 1'b1; #5 reset = 1'b0;
        
        // 5 + 5 + 5
        #8 nickel = 1'b1; #4 nickel = 1'b0;
        #2 nickel = 1'b1; #4 nickel = 1'b0;
        #2 nickel = 1'b1; #4 nickel = 1'b0;
        
        #10       
        reset = 1'b1; #5 reset = 1'b0;
        
        
        // 5 + 10
        #6 nickel = 1'b1; #4 nickel = 1'b0;
        #2 dime = 1'b1; #4 dime = 1'b0;
        
        #10       
        reset = 1'b1; #5 reset = 1'b0;
        
        
        // 10 + 5
        #4 dime = 1'b1; #4 dime = 1'b0;
        #2 nickel = 1'b1; #4 nickel = 1'b0;

        #10       
        reset = 1'b1; #5 reset = 1'b0;
        
        
        // 10 + 10
        #6 dime = 1'b1; #4 dime = 1'b0;
        #2 dime = 1'b1; #4 dime = 1'b0;
        
        #50
        
        $finish;
    end
    
    always #3 clk = ~clk;

endmodule
