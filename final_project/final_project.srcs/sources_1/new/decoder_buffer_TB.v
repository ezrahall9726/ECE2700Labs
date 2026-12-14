module decoder_buffer_TB ();

reg [7:0] in;
reg clk, rst, operation;
wire [3:0] ones, tens, hundreds;
wire sign;

decoder_buffer MUT (
    .in(in),
    .clk(clk),
    .rst(rst),
    .operation(operation),
    .ones(ones),
    .tens(tens),
    .hundreds(hundreds),
    .sign(sign)
);

initial begin
    $dumpfile("decoder_buffer_TB.vcd");
    $dumpvars(0, decoder_buffer_TB);
    rst = 1'b1; clk = 1'b0; operation = 1'b0;
    
    in = 8'b00000000;
    #1 rst = 1'b0; #10

    in = 8'b10001110; operation = 1'b1; #15
    in = 8'b10001110; operation = 1'b0; #15

    $finish;
end

always #3 clk = ~clk;

endmodule