module counter16 (
    input wire Clk,
    input wire Rst_n,
    output reg [15:0] Q
);
    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) Q <= 16'd0;
        else Q <= Q + 1;
endmodule
