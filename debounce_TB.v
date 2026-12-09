`timescale 1ms/1us

module debounce_TB();

    reg clk;
    reg rst;
    reg btn;

    wire btn_deb;
    wire [1:0] state_value;
    wire m_value;

    mealy_debounce mut (
        .clk(clk),
        .rst(rst),
        .btn(btn),
        .btn_deb(btn_deb),
        .m_value(m_value),
        .state_value(state_value)
    );

    // integer i;
    // initial begin
    //     $dumpfile("testbench.vcd");
    //     $dumpvars(0, debounce_TB);

    //     clk = 1'b0; btn = 1'b0;
    //     rst = 1'b1; #2 rst = 1'b0;
    //     #70

    //     //testvectors
    //     for (i = 0; i < 25; i = i+1) begin
    //         #2 btn = ~btn;
    //     end

    //     btn = 1'b1;
    //     #180

    //     for (i = 0; i < 15; i = i+1) begin
    //         #2 btn = ~btn;
    //     end

    //     btn = 1'b0;
    //     #150

    //     $finish;
    // end

    // always #3 clk = ~clk;

endmodule