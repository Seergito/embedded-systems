module top_storage(
    input wire D,
    input wire Clk,
    input wire En,
    output wire Q_latch,
    output wire Q_pos,
    output wire Q_neg
);
    gated_d_latch u0(D, En, Q_latch);
    pos_edge_dff u1(D, Clk, Q_pos);
    neg_edge_dff u2(D, Clk, Q_neg);
endmodule
