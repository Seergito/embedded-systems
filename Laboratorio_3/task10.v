module counter4( 
    input  wire Clk, Enable, Clr_n, 
    output reg [3:0] Q 
); 
    wire [3:0] t_in; 
    assign t_in[0] = Enable; 
    genvar i; 
    generate 
        for (i = 1; i < 4; i = i + 1) begin : gen_t_inputs 
            assign t_in[i] = Enable & (&Q[i-1:0]); 
        end 
    endgenerate

    // Lógica secuencial complementaria de los flip-flops tipo T
    always @(posedge Clk or negedge Clr_n) begin
        if (!Clr_n) Q <= 4'b0000;
        else Q <= Q ^ t_in;
    end
endmodule
