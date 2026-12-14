module decoder_buffer (
    input wire [7:0] in,
    input wire operation, clk, rst,
    output reg [3:0] ones, tens, hundreds,
    output reg sign
);

wire [7:0] in_inv;

inverter_8bit inv (
    .in(in),
    .out(in_inv),
    .operation(operation & in[7])
);

wire [3:0] dabT, dabU, dabV, dabW, dabX, dabY, dabZ;
wire signw;

assign signw = in[7] & operation;

dabble T (
    .in({1'b0, in_inv[7:5]}),
    .out(dabT)
);

dabble U (
    .in({dabT[2:0], in_inv[4]}),
    .out(dabU)
);

dabble V (
    .in({dabU[2:0], in_inv[3]}),
    .out(dabV)
);

dabble W (
    .in({1'b0, dabT[3], dabU[3], dabV[3]}),
    .out(dabW)
);

dabble X (
    .in({dabV[2:0], in_inv[2]}),
    .out(dabX)
);

dabble Y (
    .in({dabW[2:0], dabX[3]}),
    .out(dabY)
);

dabble Z (
    .in({dabX[2:0], in_inv[1]}),
    .out(dabZ)
);

always @(posedge clk or posedge rst) begin
    if(rst) begin
        hundreds <= 4'b0000;
        tens <= 4'b0000;
        ones <= 4'b0000;
    end else begin
        hundreds <= {2'b00, dabW[3], dabY[3]};
        tens <= {dabY[2:0], dabZ[3]};
        ones <= {dabZ[2:0], in_inv[0]};
        sign <= (signw);
    end
end

endmodule