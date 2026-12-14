module comparator_1bit_TB ();

reg a, b;
wire equal, aGb, bGa;

comparator_1bit comp (
    .a(a),
    .b(b),
    .equal(equal),
    .aGb(aGb),
    .bGa(bGa)
);

initial begin
    $dumpfile("comparator_1bit_TB.vcd");
    $dumpvars(0, comparator_1bit_TB);

    a = 1'b0; b = 1'b0; #5
    a = 1'b1; #5
    b = 1'b1; #5
    a = 1'b0; #5

    $finish;
end

endmodule