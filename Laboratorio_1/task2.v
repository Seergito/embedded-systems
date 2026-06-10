module add_1_1 (input cin, a, b, output s, cout); 
    wire g1_o, g2_o, g3_o; 
    and g1 (g1_o, a, b);          // Instancia de la compuerta AND 
    xor g2 (g2_o, a, b);          // Instancia de la compuerta XOR 
    and g3 (g3_o, g2_o, cin);     // Segunda compuerta AND 
    or  g4 (cout, g1_o, g3_o);     // Instancia de la compuerta OR 
    xor g5 (s, g2_o, cin);         // Segunda compuerta XOR 
endmodule
