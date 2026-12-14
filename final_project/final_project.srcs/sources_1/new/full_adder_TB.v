module full_adder_TB();

reg a, b, c_in;
wire s, c_out;

full_adder MUT (
    .a(a),
    .b(b),
    .c_in(c_in),
    .c_out(c_out),
    .s(s)
);

initial begin
    $dumpfile("full_adder_TB.vcd");
    $dumpvars(0, full_adder_TB);

    a = 1'b0; b = 1'b0; c_in = 1'b0; #5
    a = 1'b1; b = 1'b1; #5
    a = 1'b0; c_in = 1'b1; #5
    c_in = 1'b0; #5

    $finish;
end

endmodule