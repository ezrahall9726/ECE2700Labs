module fsm_TB();
    reg clk, rst;
    reg btnU, btnC, btnL, btnR;
    wire [3:0] state;


    fsm MUT (
        .clk(clk),
        .rst(rst),
        .btnU(btnU),
        .btnC(btnC),
        .btnL(btnL),
        .btnR(btnR),
        .state(state)
    );

    initial begin
        $dumpfile("fsm_TB.vcd");
        $dumpvars(0, fsm_TB);

        clk = 1'b0;
        btnC = 1'b0; btnU = 1'b0; btnL = 1'b0; btnR = 1'b0;
        rst = 1'b1; #2 rst = 1'b0; #10

        btnU = 1'b1; #10 btnU = 1'b0; #10
        btnL = 1'b1; #10 btnL = 1'b0; #10
        btnC = 1'b1; #10 btnC = 1'b0; #10
        btnR = 1'b1; #10 btnR = 1'b0; #10

        $finish;
    end

    always #3 clk = ~clk;

endmodule