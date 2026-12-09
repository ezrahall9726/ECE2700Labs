`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 01:11:15 PM
// Design Name: 
// Module Name: state_machine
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


module state_machine(
    input wire clk, rst, n_in, g_clk,
    output reg out,
    output reg [2:0] next_state_value
    );
    
    reg [2:0] state, next_state;
    reg next_out;
    
    wire n_in_deb, g_clk_deb, g_clk_pulse;
    
    mealy_debounce n_in_debouncer (
        .clk(clk),
        .rst(rst),
        .btn(n_in),
        .btn_deb(n_in_deb)    
    );
    
    mealy_debounce g_clk_debouncer (
        .clk(clk),
        .rst(rst),
        .btn(g_clk),
        .btn_deb(g_clk_deb)
    );
    
    pulse Pulse (
        .clk(clk),
        .rst(rst),
        .load(g_clk_deb),
        .pulse_g(g_clk_pulse)
    );
    
    localparam [6:0] sequence_reg = 7'b1010110;
    
    localparam [2:0] S0 = 3'b000;
    localparam [2:0] S1 = 3'b001;
    localparam [2:0] S2 = 3'b010;
    localparam [2:0] S3 = 3'b011;
    localparam [2:0] S4 = 3'b100;
    localparam [2:0] S5 = 3'b101;
    localparam [2:0] S6 = 3'b110;
    localparam [2:0] S7 = 3'b111;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= S0;
            out <= 1'b0;
        end else begin
            state <= next_state;
            out <= next_out;
        end
    end
    
    always @(*) begin
        next_state = state;
        next_out = out;
        next_state_value = next_state;
        
        if (g_clk_pulse) begin
            case (state) 
                S0: begin
                    next_out = 1'b0;
                    next_state = (n_in_deb == sequence_reg[0]) ? S1 : S0;
                end
                S1: begin
                    next_out = 1'b0;
                    next_state = (n_in_deb == sequence_reg[1]) ? S2 : S0;
                end
                S2: begin
                    next_out = 1'b0;
                    next_state = (n_in_deb == sequence_reg[2]) ? S3 : S0;
                end
                S3: begin
                    next_out = 1'b0;
                    next_state = (n_in_deb == sequence_reg[3]) ? S4 : S0;
                end
                S4: begin
                    next_out = 1'b0;
                    next_state = (n_in_deb == sequence_reg[4]) ? S5 : S0;
                end
                S5: begin
                    next_out = 1'b0;
                    next_state = (n_in_deb == sequence_reg[5]) ? S6 : S0;
                end
                S6: begin
                    next_out = 1'b0;
                    next_state = (n_in_deb == sequence_reg[6]) ? S7 : S0;
                end
                
                default: next_state = S0;
            endcase
            
            if (next_state == S7) next_out = 1'b1;
        end
    end
    
endmodule
