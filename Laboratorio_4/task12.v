timescale 1ns/1ps
module top_mod20(
    input wire KEY0,
    input wire KEY1,
    output wire [4:0] LEDR,
    output wire ROL
);
    wire aclr = KEY0;
    wire clk = KEY1;
    wire enable = 1'b1;
    wire [4:0] Q;
    wire rollover_flag;

    counter_modulo_k #(.K(20)) U0 (
        .clk(clk),
        .aclr(aclr),
        .enable(enable),
        .Q(Q),
        .rollover(rollover_flag)
    );

    assign LEDR[4:0] = Q;
    assign ROL = rollover_flag;
endmodule
