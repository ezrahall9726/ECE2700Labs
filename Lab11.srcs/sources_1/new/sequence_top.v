`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 03:43:55 PM
// Design Name: 
// Module Name: sequence_top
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


module sequence_top(
    input wire clk, btnU, btnL, btnR,
    output wire [3:0] led
    );
    
    state_machine sequenceFSM (
        .clk(clk),
        .rst(btnU),
        .n_in(btnR),
        .g_clk(btnL),
        .out(led[3]),
        .next_state_value(led[2:0])    
    );
    
endmodule
