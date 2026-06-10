module partII (
    input wire Clk, Rst_n,
    input wire [7:0] SW,
    output wire [6:0] HEX5, HEX4, // Suma S
    output wire [6:0] HEX3, HEX2, // Registro A
    output wire [6:0] HEX1, HEX0, // Entrada B
    output wire Carry
);
    reg [7:0] A_reg;
    always @(posedge Clk or negedge Rst_n) begin
        if (!Rst_n) A_reg <= 8'd0;
        else A_reg <= SW;
    end

    wire [7:0] B = SW;
    wire [8:0] sum_ext = {1'b0, A_reg} + {1'b0, B};
    assign Carry = sum_ext[8];

    hex7seg hiA (A_reg[7:4], HEX3);
    hex7seg loA (A_reg[3:0], HEX2);
    hex7seg hiB (B[7:4], HEX1);
    hex7seg loB (B[3:0], HEX0);
    hex7seg his (sum_ext[7:4], HEX5);
    hex7seg loS (sum_ext[3:0], HEX4);
endmodule
