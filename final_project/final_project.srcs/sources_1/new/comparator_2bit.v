module comparator_2bit (
    input wire [1:0] a, b,
    output wire equal, aGb, bGa
);

wire eq0, eq1;
wire aGb0, aGb1;

comparator_1bit comp0 (
    .a(a[0]),
    .b(b[0]),
    .equal(eq0),
    .aGb(aGb0)
    // bGa is a don't care
);

comparator_1bit comp1 (
    .a(a[1]),
    .b(b[1]),
    .equal(eq1),
    .aGb(aGb1)
    // bGa is a don't care
);

assign equal = eq0 & eq1;
assign aGb = (aGb1 | (eq1 & aGb0));
assign bGa = ~(equal ^ aGb);

endmodule