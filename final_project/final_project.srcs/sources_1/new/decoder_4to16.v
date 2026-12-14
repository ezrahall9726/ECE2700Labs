module decoder_4to16 (
    input wire [3:0] d,
    input wire en,
    output wire [15:0] out
);

wire [3:0] dec_enable;

decoder_2to4 dec0 (
    .a(d[3:2]),
    .en(1'b1),
    .out(dec_enable)
);

decoder_2to4 dec1 (
    .a(d[1:0]),
    .en(dec_enable[0]),
    .out(out[3:0])
);
decoder_2to4 dec2 (
    .a(d[1:0]),
    .en(dec_enable[1]),
    .out(out[7:4])
);
decoder_2to4 dec3 (
    .a(d[1:0]),
    .en(dec_enable[2]),
    .out(out[11:8])
);
decoder_2to4 dec4 (
    .a(d[1:0]),
    .en(dec_enable[3]),
    .out(out[15:12])
);

endmodule