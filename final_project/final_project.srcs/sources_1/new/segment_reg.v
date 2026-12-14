`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 09:43:39 AM
// Design Name: 
// Module Name: segment_reg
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


module segment_reg(
    input wire [7:0] mux_in,
    input wire clk, rst, en,
    output wire [6:0] display
    );
    
    wire [6:0] mux_short;    
    reg [6:0] display_register;
    
    assign mux_short = mux_in[6:0];
    
    always @(posedge clk or posedge rst) begin 
        if(rst) begin
            display_register <= 7'b1111111;
        end else begin
            if(en) display_register <= mux_short;
            else display_register <= 7'b1111111;
        end
    end
    
    assign display = display_register;
    
endmodule
