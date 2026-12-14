module comparator_4bit_TB ();

reg [3:0] a, b;
wire equal, aGb, bGa;

comparator_4bit MUT (
    .a(a),
    .b(b),
    .equal(equal),
    .aGb(aGb),
    .bGa(bGa)
);

initial begin
    $dumpfile("comparator_4bit_TB.vcd");
    $dumpvars(0, comparator_4bit_TB);

    a = 4'b0000; b = 4'b0000; #5
    a = 4'b1000;  #5
    a = 4'b0000; b = 4'b1000; #5
    
    $finish;
end


endmodule