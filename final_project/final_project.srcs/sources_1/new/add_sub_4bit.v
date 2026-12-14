module add_sub_4bit (
    input wire [3:0] a, b,
    input wire operation, c_in,
    output wire [3:0] sum,
    output wire c_out
);

wire carry_0to1;
wire carry_1to2;
wire carry_2to3;

wire [3:0] b_modified;

assign b_modified = (b ^ {4{operation}});

full_adder FA_0 (
    .a(a[0]),
    .b(b_modified[0]),
    .c_in(operation | c_in),
    .s(sum[0]),
    .c_out(carry_0to1)
);

full_adder FA_1 (
    .a(a[1]),
    .b(b_modified[1]),
    .c_in(carry_0to1),
    .s(sum[1]),
    .c_out(carry_1to2)
);

full_adder FA_2 (
    .a(a[2]),
    .b(b_modified[2]),
    .c_in(carry_1to2),
    .s(sum[2]),
    .c_out(carry_2to3)
);

full_adder FA_3 (
    .a(a[3]),
    .b(b_modified[3]),
    .c_in(carry_2to3),
    .s(sum[3]),
    .c_out(c_out)
);


endmodule