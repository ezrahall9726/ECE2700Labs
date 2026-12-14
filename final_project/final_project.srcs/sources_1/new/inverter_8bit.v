module inverter_8bit (
    input [7:0] in,
    input operation,
    output wire [7:0] out
);

wire [7:0] inverse_in;
wire c0c1;

assign inverse_in = ({8{operation}} ^ in);

add_sub_4bit add0 (
    .a(inverse_in[3:0]),
    .b({3'b000, operation}),
    .operation(1'b0),
    .c_in(1'b0),
    .sum(out[3:0]),
    .c_out(c0c1)
);

add_sub_4bit add1 (
    .a(inverse_in[7:4]),
    .b({3'b000, c0c1}),
    .operation(1'b0),
    .c_in(1'b0),
    .sum(out[7:4])
);

endmodule