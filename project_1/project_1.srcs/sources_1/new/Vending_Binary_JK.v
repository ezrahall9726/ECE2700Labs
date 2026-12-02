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


module Vending_Binary_JK(
        input wire clk, reset, nickel, dime,
        output reg dispense,
        output reg [3:0] value
    );
    
    reg [1:0] state;
    reg next_out;
    reg [1:0] J, K;
    
    localparam [1:0] S_0    = 2'b00;
    localparam [1:0] S_5    = 2'b01;
    localparam [1:0] S_10   = 2'b10;
    localparam [1:0] S_15   = 2'b11;
    
    always @(posedge clk or posedge reset) begin
        if (reset) state <= S_0;
        else begin
              state <= (J & ~state) | (~K & state);
              dispense <= next_out;
        end
    end 
    
    always @(*) begin
        //nextstate logic
        J[0] = (nickel | state[1]);
        K[0] = ~(state[1] | dime);
        
        J[1] = (dime | state[0]);
        K[1] = 0;
        
        //output logic
        if(state == S_15) next_out = 1'b1;
        else next_out = 1'b0;   
        
        //value output LUT
        case (state)
            S_0: value = 4'b0000;
            S_5: value = 4'b0101;
            S_10: value = 4'b1010;
            S_15: value = 4'b1111;
        endcase
    end
    
    
endmodule
