module logic_gates_behavioral(
    input A, B,
    output reg Y_AND, Y_OR, Y_NOT,
    output reg Y_NAND, Y_NOR, Y_XOR, Y_XNOR
);

always @(*) begin

    Y_AND  = A & B;
    Y_OR   = A | B;
    Y_NOT  = ~A;
    Y_NAND = ~(A & B);
    Y_NOR  = ~(A | B);
    Y_XOR  = A ^ B;
    Y_XNOR = ~(A ^ B);

end

endmodule