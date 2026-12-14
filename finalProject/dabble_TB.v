module dabble_TB ();

reg [3:0] in;
wire [3:0] out;

dabble MUT (
    .in(in),
    .out(out)
);

initial begin
    $dumpfile("dabble_TB.vcd");
    $dumpvars(0, dabble_TB);

    in = 4'b0000; #5
    in = 4'b0001; #5
    in = 4'b0010; #5
    in = 4'b0011; #5
    in = 4'b0100; #5
    in = 4'b0101; #5
    in = 4'b0110; #5
    in = 4'b0111; #5
    in = 4'b1000; #5
    in = 4'b1001; #5

    $finish;
end
    
endmodule