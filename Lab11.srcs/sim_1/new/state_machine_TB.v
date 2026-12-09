`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 01:38:06 PM
// Design Name: 
// Module Name: state_machine_TB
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


module state_machine_TB();

reg clk, rst, g_in, n_in;
wire out, g_new;
wire [2:0] next_state_value;

state_machine MUT (
    .clk(clk),
    .rst(rst),
    .g_clk(g_in),
    .n_in(n_in), 
    .out(out),
    .next_state_value(next_state_value) 
//    .state_value(state_value),
//    .g_new(g_new)
);


initial begin
rst = 1'b1; clk = 1'b0; n_in = 1'b0; g_in = 1'b0;
#2 rst = 1'b0;
#23

g_in = 1'b1; #50 g_in = 1'b0;

#30

n_in = 1'b1; #5 g_in = 1'b1; #45  n_in = 1'b0; g_in = 1'b0;

#30

n_in = 1'b1; #5 g_in = 1'b1; #45  n_in = 1'b0; g_in = 1'b0;

#30

g_in = 1'b1; #50 g_in = 1'b0;

#30

n_in = 1'b1; #5 g_in = 1'b1; #45  n_in = 1'b0; g_in = 1'b0;

#30

g_in = 1'b1; #50 g_in = 1'b0;

#30

n_in = 1'b1; #5 g_in = 1'b1; #45  n_in = 1'b0; g_in = 1'b0;

#55

$finish;
end

always #1 clk = ~clk;

endmodule
