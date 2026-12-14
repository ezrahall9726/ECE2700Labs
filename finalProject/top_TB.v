module top_TB ();

reg [3:0] a, b, state;
reg clk, rst;
wire [7:0] ones, tens, hundreds;
wire sign;

top MUT (
    .a(a),
    .b(b),
    .clk(clk),
    .rst(rst),
    .state(state),
    .ones_mux(ones),
    .tens_mux(tens),
    .hundreds_mux(hundreds),
    .sign(sign)
);

initial begin
    $dumpfile("top_TB.vcd");
    $dumpvars(0, top_TB);

    clk = 1'b0; rst = 1'b1; #1 rst = 1'b0;

    a = 4'b0000; b = 4'b0000; state = 4'b0001;
    #5

    a = 4'b0110; b = 4'b0111; 
    state = 4'b0001; #5 
    state = 4'b0010; #5 
    state = 4'b0100; #10
    state = 4'b1000; #20

    $finish;
end

always #3 clk = ~clk;

endmodule