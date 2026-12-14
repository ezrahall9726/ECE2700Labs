module comparator_1bit (
    input wire a, b,
    output wire equal, aGb, bGa
);

assign equal = ~(a ^ b);
assign aGb = (a & ~b);
assign bGa = ~(equal | aGb);

endmodule