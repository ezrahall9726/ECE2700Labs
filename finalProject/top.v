module top (
    input [3:0] a, b,
    input [3:0] state,
    input clk, rst,
    output wire [7:0] hundreds_mux, tens_mux, ones_mux,
    output wire sign
);

wire [7:0] mult_out, add_sub_out, mux_out;

mult_4bit multiplier (
    .a(a),
    .b(b),
    .product(mult_out)
);

wire aGb, bGa;
comparator_4bit comp (
    .a(a),
    .b(b),
    .aGb(aGb),
    .bGa(bGa)
);

wire adder_helper;
add_sub_4bit adder0 (
    .a(a),
    .b(b),
    .c_in(1'b0),
    .sum(add_sub_out[3:0]),
    .operation(state[1]),
    .c_out(adder_helper)
);
add_sub_4bit adder1 (
    .a({4{state[1]}}),
    .b(4'b0000),
    .c_in(adder_helper),
    .sum(add_sub_out[7:4]),
    .operation(1'b0)
);

mux_8bit mux (
    .A(add_sub_out),
    .B(mult_out),
    .C(mux_out),
    .sel(state[2])
);

wire [3:0] ones_pre, tens_pre, hundreds_pre;
decoder_buffer decoder (
    .in(mux_out),
    .clk(clk),
    .rst(rst),
    .operation(state[1]),
    .ones(ones_pre),
    .tens(tens_pre),
    .hundreds(hundreds_pre),
    .sign(sign)
);

wire [6:0] hundreds, tens, ones;
seven_seg_decoder decoder_ones (
    .code(ones_pre),
    .display(ones)
);
seven_seg_decoder decoder_tens (
    .code(tens_pre),
    .display(tens)
);
seven_seg_decoder decoder_hundreds (
    .code(hundreds_pre),
    .display(hundreds)
);

mux_8bit mux_hundreds (
    .A({1'b0, hundreds}),
    .B(8'b00001000),
    .C(hundreds_mux),
    .sel(state[3])
);
mux_8bit mux_tens (
    .A({1'b0, tens}),
    .B({3'b101, ~bGa, 1'b0, ~aGb, 2'b11}),
    .C(tens_mux),
    .sel(state[3])
);
mux_8bit mux_ones (
    .A({1'b0, ones}),
    .B({8'b00000011}),
    .C(ones_mux),
    .sel(state[3])
);

endmodule