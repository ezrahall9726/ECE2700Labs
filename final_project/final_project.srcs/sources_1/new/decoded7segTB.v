module decoded7segTB();

    reg [3:0] code_input;
    wire [6:0] display_test;
    wire [15:0] decoder_test;
    
    decoder_4to16 dec (
        .d(code_input),
        .en(1'b1),
        .out(decoder_test)
    );
    
    seven_seg_decoder decoded7 (
        .code(code_input),
        .display(display_test)     
    );
    
    
    initial begin
        $dumpfile("decoded7segTB.vcd");
        $dumpvars(0, decoded7segTB);

        code_input = 4'b0001; # 10;
        code_input = 4'b0101; # 10;
        code_input = 4'b1010; # 10;
        code_input = 4'b0110; # 10;
        
        $finish;
    end
    
endmodule
