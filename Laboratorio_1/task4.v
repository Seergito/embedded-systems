module add_4 (input CIN, input [3:0] A, B, output [3:0] S, output COUT); 
    wire [2:0] C; // Conexiones internas 
    add_1_1 sum0 (CIN, A[0], B[0], S[0], C[0]); 
    add_1_1 sum1 (C[0], A[1], B[1], S[1], C[1]); 
    add_1_1 sum2 (C[1], A[2], B[2], S[2], C[2]); 
    add_1_1 sum3 (C[2], A[3], B[3], S[3], COUT); 
endmodule
