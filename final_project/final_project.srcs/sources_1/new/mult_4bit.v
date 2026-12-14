module mult_4bit (
    input wire [3:0] a, b,
    output wire [7:0] product
);

wire [3:0] and0, and1, and2, and3;
wire [3:0] add0to1, add1to2;

assign and0 = (a & {4{b[0]}});
assign and1 = (a & {4{b[1]}});
assign and2 = (a & {4{b[2]}});
assign and3 = (a & {4{b[3]}});

assign product[0] = and0[0];

add_sub_4bit adder0 (
    .a(and1),
    .b({1'b0, and0[3:1]}),
    .operation(1'b0),
    .c_in(1'b0),
    .sum({add0to1[2:0], product[1]}),
    .c_out(add0to1[3])
);

add_sub_4bit adder1 (
    .a(and2),
    .b(add0to1),
    .operation(1'b0),
    .c_in(1'b0),
    .sum({add1to2[2:0], product[2]}),
    .c_out(add1to2[3])
);

add_sub_4bit adder2 (
    .a(and3),
    .b(add1to2),
    .operation(1'b0),
    .c_in(1'b0),
    .sum(product[6:3]),
    .c_out(product[7])
);

endmodule