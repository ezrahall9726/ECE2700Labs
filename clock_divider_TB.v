module clock_divider_TB();
    reg board_clk;
    wire slow_clk;
    
    clock_divider DUT(
        .clkin(board_clk), 
        .clkout(slow_clk)
    );
    
    integer i;
    initial begin
        $dumpfile("testbench.vcd");
        $dumpvars(0, clock_divider_TB);

        for (i = 0; i < 20; i = i+1) begin
            #10 board_clk = 1'b0; #10 board_clk = 1'b1;
        end
    end
endmodule