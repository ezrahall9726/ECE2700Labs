module mux_8bit (
    input wire [7:0] A, B,
    input wire sel,
    output wire [7:0] C
);

assign C = ({8{~sel}} & A) | ({8{sel}} & B);

endmodule