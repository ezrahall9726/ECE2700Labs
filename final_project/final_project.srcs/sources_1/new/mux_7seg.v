`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 10:50:58 AM
// Design Name: 
// Module Name: mux_7seg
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


module mux_7seg(
    input wire [6:0] a, b, c, d,
    input wire clk, 
    output reg [6:0] out,
    output reg [3:0] an
    );
    
    reg [1:0] sel;
    wire clk_slow;
    
    initial begin
        sel = 2'b00;
    end
    
    clockDivider clk_div (
        .clkin(clk),
        .clkout(clk_slow)
    );
    
    always @(posedge clk_slow) begin
        if (sel[0]) sel[1] <= ~sel[1];
        sel[0] <= ~sel[0];
    end
    
    always @(*) begin
        case(sel)
            2'b00: begin
                an = 4'b0111;
                out = a;
            end
            2'b01: begin 
                an = 4'b1011;
                out = b;
            end
            2'b10: begin 
                an = 4'b1101;
                out = c;
            end
            2'b11: begin 
                an = 4'b1110;
                out = d;
            end
            default: begin 
                an = 4'b0111;
                out = a;
            end
        endcase
    end
    
    
endmodule
