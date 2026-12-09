`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 02:58:30 PM
// Design Name: 
// Module Name: pulse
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


module pulse(
    input clk, rst, load,
    output pulse_g
    );
    
        // Synchronize the button to clk and make a one-cycle pulse
    // on each low-to-high transition.
    reg load_meta; // Meta-signal
    reg load_sync; // Synchronized signal (to posedge clk)
    reg load_prev; // Previous signal (to create single pulse)

    always @(posedge clk) begin
        if (rst) begin
            load_meta <= 1'b0;
            load_sync <= 1'b0;
            load_prev <= 1'b0;
        end else begin
            load_meta <= load;
            load_sync <= load_meta;
            load_prev <= load_sync;
        end
    end

    assign pulse_g = load_sync & ~load_prev;
    
endmodule
