
module logic_gates_gate(
    input A, B,
    output Y_AND, Y_OR, Y_NOT,
    output Y_NAND, Y_NOR, Y_XOR, Y_XNOR
);

and  g1(Y_AND, A, B);
or   g2(Y_OR, A, B);
not  g3(Y_NOT, A);
nand g4(Y_NAND, A, B);
nor  g5(Y_NOR, A, B);
xor  g6(Y_XOR, A, B);
xnor g7(Y_XNOR, A, B);

endmodule
