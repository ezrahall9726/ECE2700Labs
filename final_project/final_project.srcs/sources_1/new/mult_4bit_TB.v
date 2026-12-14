module mult_4bit_TB();

reg [3:0] a, b;
wire [7:0] product;

mult_4bit MUT (
    .a(a),
    .b(b),
    .product(product)
);

initial begin
    $dumpfile("mult_4bit_TB.vcd");
    $dumpvars(0, mult_4bit_TB);

    a = 4'b0101; b = 4'b0011; #5
    a = 4'b1011; b = 4'b0111; #5
    a = 4'b1001; b = 4'b1010; #5

    $finish;
end

endmodule