
module logic_gates_tb;

reg A, B;

wire [6:0] gate_out;
wire [6:0] data_out;
wire [6:0] behavior_out;

// Gate-level implementation
logic_gates_gate G1(
    A, B,
    gate_out[6], gate_out[5], gate_out[4],
    gate_out[3], gate_out[2], gate_out[1], gate_out[0]
);

// Dataflow implementation
logic_gates_dataflow D1(
    A, B,
    data_out[6], data_out[5], data_out[4],
    data_out[3], data_out[2], data_out[1], data_out[0]
);

// Behavioral implementation
logic_gates_behavioral B1(
    A, B,
    behavior_out[6], behavior_out[5], behavior_out[4],
    behavior_out[3], behavior_out[2], behavior_out[1], behavior_out[0]
);

integer i;
integer errors;

initial begin

    $dumpfile("01_Logic_Gates/simulation/logic_gates.vcd");
    $dumpvars(0, logic_gates_tb);

    errors = 0;

    $display("A B | AND OR NOT NAND NOR XOR XNOR");
    $display("-----------------------------------");

    for (i = 0; i < 4; i = i + 1) begin

        {A, B} = i;
        #10;

        $display("%b %b | %b %b %b %b %b %b %b",
            A, B,
            data_out[6], data_out[5], data_out[4],
            data_out[3], data_out[2], data_out[1], data_out[0]
        );

        if ((gate_out !== data_out) ||
            (behavior_out !== data_out)) begin

            errors = errors + 1;
            $display("ERROR: Outputs do not match!");

        end

    end

    $display("-----------------------------------");

    if (errors == 0)
        $display("SUCCESS: All three designs match!");
    else
        $display("FAILED: %0d mismatches found.", errors);

    $finish;

end

endmodule
