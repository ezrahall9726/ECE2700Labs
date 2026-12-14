module add_sub_TB();

reg [3:0] a, b;
reg operation;
wire [3:0] sum;
wire c_out;

add_sub_4bit MUT (
    .a(a),
    .b(b),
    .operation(operation),
    .c_in(1'b0),
    .sum(sum),
    .c_out(c_out)
);

initial begin
    $dumpfile("add_sub_TB.vcd");
    $dumpvars(0, add_sub_TB);

    a = 4'b0101; b = 4'b0001; operation = 1'b0; #5
    a = 4'b0111; b = 4'b0001; operation = 1'b1; #5
    a = 4'b0011; b = 4'b1011; operation = 1'b1; #5
    a = 4'b1011; b = 4'b0111; operation = 1'b0; #5

    $finish;
end

endmodule