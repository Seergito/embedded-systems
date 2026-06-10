module part2 (
    input Clock, Reset_n, w,
    output reg z
);
    reg [3:0] y_Q, Y_D; // y_Q estado actual, Y_D estado siguiente
    parameter A=4'b0000, B=4'b0001, C=4'b0010, D=4'b0011, E=4'b0100,
              F=4'b0101, G=4'b0110, H=4'b0111, I=4'b1000;

    // Lógica de transiciones de estado
    always @(w, y_Q) begin: state_table
        case (y_Q)
            A: if (!w) Y_D = B; else Y_D = F;
            // ... (completado secuencialmente en base al diagrama de transiciones)
            default: Y_D = 4'bxxxx;
        endcase
    end

    // Instanciación de los State Flip-Flops
    always @(posedge Clock or negedge Reset_n) begin: state_FFs
        if (!Reset_n) y_Q <= A;
        else y_Q <= Y_D;
    end

    // Salida z basada en los estados E e I
    always @(*) begin
        z = (y_Q == E || y_Q == I);
    end
endmodule
