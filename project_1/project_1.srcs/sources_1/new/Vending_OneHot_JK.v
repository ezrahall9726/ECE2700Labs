`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/18/2026 01:48:12 PM
// Design Name: 
// Module Name: Vending_Binary_JK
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


module Vending_OneHot_JK(
        input wire clk, reset, nickel, dime,
        output reg dispense,
        output reg [3:0] value
    );
    
    localparam [3:0] S_0    = 4'b0001;
    localparam [3:0] S_5    = 4'b0010;
    localparam [3:0] S_10   = 4'b0100;
    localparam [3:0] S_15   = 4'b1000;
    
    reg [3:0] state;
    reg next_out;
    reg [3:0] J, K;
    
    always @(posedge clk or posedge reset) begin
        if (reset) state <= S_0;
        else begin
              state <= (J & ~state) | (~K & state);
              dispense <= next_out;
        end
    end 
    
    always @(*) begin
        //nextstate
        
        K[0] = (nickel | dime);
        K[1] = (nickel | dime);
        K[2] = (nickel | dime);
        K[3] = (nickel | dime);
      
        
        //value output LUT
        case (state)
            S_0: value = 4'b0000;
            S_5: value = 4'b0101;
            S_10: value = 4'b1010;
            S_15: value = 4'b1111;
        endcase
        
        // output
        next_out = state[3];
    end
    
    
endmodule