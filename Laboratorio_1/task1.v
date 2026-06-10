module task1 (input cin, a, b, output s, cout); 
    assign s = a ^ b ^ cin;             // Función suma 
    assign cout = a & b | (a ^ b) & cin;  // Función acarreo 
endmodule


