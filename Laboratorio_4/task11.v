module counter_modulo_k #(parameter K=8) (
    input clk, aclr, enable,
    output reg [N-1:0] Q,
    output reg rollover
);
    localparam N = clogb2(K-1);

    function integer clogb2 (input [31:0] v);
        for (clogb2 = 0; v > 0; clogb2 = clogb2 + 1)
            v = v >> 1;
    endfunction

    always @(posedge clk or negedge aclr) begin
        if (!aclr)
            Q <= {N{1'b0}};
        else if (Q >= K-1)
            Q <= {N{1'b0}};
        else if (enable)
            Q <= Q + 1'b1;
    end

    always @(*) begin
        if (Q == K-1) rollover = 1'b1;
        else rollover = 1'b0;
    end
endmodule
