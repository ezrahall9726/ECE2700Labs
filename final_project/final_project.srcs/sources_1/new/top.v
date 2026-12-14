module top (
    input [7:0] sw,
    input btnU, btnC, btnL, btnR,
    input clk,
    // input [1:0] sel,
    //output wire [6:0] hundreds_disp, tens_disp, ones_disp, sign_disp, 
    output wire [6:0] seg,
    output wire [3:0] an
);

wire rst;
wire [3:0] a, b;
wire [3:0] state;
wire [6:0] hundreds_disp, tens_disp, ones_disp, sign_disp;

assign a = sw[3:0]; 
assign b = sw[7:4];
assign rst = 1'b0;

fsm state_machine (
    .clk(clk),
    .rst(rst),
    .btnU(btnU),
    .btnC(btnC),
    .btnL(btnL),
    .btnR(btnR),
    .state(state)
); 

wire [7:0] mult_out, add_sub_out, mux_out;
wire [7:0] hundreds_mux, tens_mux, ones_mux;
wire sign;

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

segment_reg hundreds_reg (
    .clk(clk),
    .rst(rst),
    .en(1'b1),
    .mux_in(hundreds_mux),
    .display(hundreds_disp)
);
segment_reg tens_reg (
    .clk(clk),
    .rst(rst),
    .en(1'b1),
    .mux_in(tens_mux),
    .display(tens_disp)
);
segment_reg ones_reg (
    .clk(clk),
    .rst(rst),
    .en(1'b1),
    .mux_in(ones_mux),
    .display(ones_disp)
);
segment_reg sign_reg (
    .clk(clk),
    .rst(rst),
    .en(1'b1),
    .mux_in({1'b1, ~sign, 6'b111111}),
    .display(sign_disp)
);

mux_7seg mux_display (
    .a(sign_disp),
    .b(hundreds_disp),
    .c(tens_disp),
    .d(ones_disp),
    .clk(clk),
    .out(seg),
    .an(an)
);

endmodule