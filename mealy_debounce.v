module mealy_debounce (
    input wire clk, rst, btn,
    output reg btn_deb,
    output reg [1:0] state_value,
    output reg m_value
);

reg [1:0] state, next_state;
reg next_out;

wire M;

clock_divider M_divider (
    .clkin(clk),
    .clkout(M)
);

localparam [1:0] idle = 2'b00;
localparam [1:0] wait_0 = 2'b01;
localparam [1:0] active = 2'b10;
localparam [1:0] wait_1 = 2'b11;

always @(posedge clk or posedge rst) begin
    if(rst) begin
        state <= idle;
        btn_deb <= 1'b0;
    end
    else begin
        state <= next_state;
        btn_deb <= next_out;
    end
end

always @(*) begin
    next_state = state;

    //output and nextstate logic
    case (state)
        idle: begin
            if (btn) next_state = wait_0;
            else begin
                next_state = idle;
                next_out = 1'b0;
            end
        end
        wait_0: begin
            if (btn) next_state = M ? active : wait_0;
            else next_state = idle;
        end
        active: begin
            if(btn) begin
                next_state = active;
                next_out = 1'b1;
            end else next_state = wait_1;
        end
        wait_1: begin
            if (btn) begin 
                next_state = active;
                next_out = 1'b1;
            end
            else next_state = M ? wait_1 : idle;
        end
        default: next_state = idle;
    endcase

    state_value = next_state;
    m_value = M;
end

endmodule