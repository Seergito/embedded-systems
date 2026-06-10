module shift_detector(
    input Clock, reset_n, w,
    output z
);
    reg [3:0] shift0, shift1;

    // Registros de desplazamiento para registrar historial
    always @(posedge Clock or negedge reset_n) begin
        if (!reset_n) begin
            shift0 <= 4'b0000;
            shift1 <= 4'b1111;
        end else begin
            shift0 <= {shift0[2:0], w};
            shift1 <= {shift1[2:0], w};
        end
    end

    // Comparadores lógicos de cadenas consecutivas
    wire all0 = (shift0 == 4'b0000);
    wire all1 = (shift1 == 4'b1111);
    assign z = all0 | all1;
endmodule
