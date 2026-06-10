// Gated D Latch
module gated_d_latch(
    input wire D,
    input wire En,
    output reg Q
);
    always @(*) begin
        if (En) Q <= D;
    end
endmodule

// Pos-edge D FF
module pos_edge_dff(
    input wire D,
    input wire Clk,
    output reg Q
);
    always @(posedge Clk) Q <= D;
endmodule

// Neg-edge D FF
module neg_edge_dff(
    input wire D,
    input wire Clk,
    output reg Q
);
    always @(negedge Clk) Q <= D;
endmodule
