module inverter_8bit_TB ();

reg [7:0] in;
wire [7:0] out;
reg operation;


inverter_8bit MUT (
    .in(in),
    .out(out),
    .operation(operation)
);

initial begin
    $dumpfile("inverter_8bit_TB.vcd");
    $dumpvars(0, inverter_8bit_TB);

    in = 8'b00110101; operation = 1'b1; #5
    in = 8'b00110101; operation = 1'b0;

    #5

    $finish;
end

endmodule