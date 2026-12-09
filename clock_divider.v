module clock_divider (
    input wire  clkin,
    output reg  clkout
);
    reg [20:0] count;
    
    initial begin
        count = 0;
        clkout = 0;
    end
    always @( posedge clkin ) begin 
        if ( count == 1_000_000 ) begin
            count <= 0; // reset the count
            clkout = ~clkout; // toggle the output clock
        end else begin
            count <= count + 1; // leave the output clock alone and keep counting
        end
    end
endmodule
