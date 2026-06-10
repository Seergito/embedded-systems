module accumulator_8bit (
    input clk,
    input reset_n,
    input [7:0] A,
    output reg [7:0] S,
    output wire carry,
    output wire overflow
);
    wire [8:0] sum_ext;
    assign sum_ext = S + A;
    assign carry = sum_ext[8];
    assign overflow = sum_ext[7] ^ sum_ext[8];

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) S <= 8'd0;
        else S <= sum_ext[7:0];
    end
endmodule
