module top_TB ();

reg [3:0] a, b;
reg btnU, btnC, btnL, btnR;
reg clk, rst;
reg [1:0] sel;
wire [6:0] disp;
wire [6:0] ones_disp, tens_disp, hundreds_disp, sign_disp;

top MUT (
    .a(a),
    .b(b),
    .clk(clk),
    .rst(rst),
    .btnU(btnU),
    .btnC(btnC),
    .btnL(btnL),
    .btnR(btnR),
    .sel(sel),
    .ones_disp(ones_disp),
    .tens_disp(tens_disp),
    .hundreds_disp(hundreds_disp),
    .sign_disp(sign_disp),
    .disp(disp)
);

initial begin
//    $dumpfile("top_TB.vcd");
//    $dumpvars(0, top_TB);

    clk = 1'b0; rst = 1'b1; #1 rst = 1'b0;
    btnU = 1'b0; btnC = 1'b0; btnL = 1'b0; btnR = 1'b0;

    a = 4'b0000; b = 4'b0000; sel = 2'b00;
    #5

    a = 4'b0110; b = 4'b0111; 
    btnU = 1'b1;
    #10
    sel = 2'b00; #5
    sel = 2'b01; #5
    sel = 2'b10; #5
    sel = 2'b11; #5
    
    btnU = 1'b0; btnC = 1'b1;
    #10
    sel = 2'b00; #5
    sel = 2'b01; #5
    sel = 2'b10; #5
    sel = 2'b11; #5
    
    btnC = 1'b0; btnL = 1'b1;
    #10
    sel = 2'b00; #5
    sel = 2'b01; #5
    sel = 2'b10; #5
    sel = 2'b11; #5
    
    btnL = 1'b0; btnR = 1'b1;
    #10
    sel = 2'b00; #5
    sel = 2'b01; #5
    sel = 2'b10; #5
    sel = 2'b11; #5
    
    btnR = 1'b0;
    #10
    sel = 2'b00; #5
    sel = 2'b01; #5
    sel = 2'b10; #5
    sel = 2'b11; #5
    
    $finish;
end

always #2 clk = ~clk;

endmodule