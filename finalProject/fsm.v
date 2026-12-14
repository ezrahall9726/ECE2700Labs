module fsm (
    input wire clk, rst, 
    input wire btnU, btnC, btnL, btnR,
    output reg [3:0] state // use onehot encoding
);

localparam S0 = 4'b0001;
localparam S1 = 4'b0010;
localparam S2 = 4'b0100;
localparam S3 = 4'b1000;

reg [3:0] next_state;

wire btnC_deb, btnL_deb, btnR_deb, btnU_deb;

// mealy_debounce c_debouncer (
//     .clk(clk),
//     .rst(rst),
//     .btn(btnC),
//     .btn_deb(btnC_deb)
// );

// mealy_debounce u_debouncer (
//     .clk(clk),
//     .rst(rst),
//     .btn(btnU),
//     .btn_deb(btnU_deb)
// );

// mealy_debounce l_debouncer (
//     .clk(clk),
//     .rst(rst),
//     .btn(btnL),
//     .btn_deb(btnL_deb)
// );

// mealy_debounce r_debouncer (
//     .clk(clk),
//     .rst(rst),
//     .btn(btnR),
//     .btn_deb(btnR_deb)
// );


// FIXME remove after testbench
assign btnU_deb = btnU;
assign btnC_deb = btnC;
assign btnL_deb = btnL;
assign btnR_deb = btnR;


always @(posedge clk or posedge rst) begin
    if(rst) state <= S0;
    else state <= next_state;
end

always @(*) begin
    next_state = state;

    if ((btnU | btnC | btnL | btnR)) begin
        next_state[0] = btnU_deb;  // add
        next_state[1] = btnC_deb;  // subtract
        next_state[2] = btnL_deb;  // multiply
        next_state[3] = btnR_deb;  // compare
    end
end

endmodule