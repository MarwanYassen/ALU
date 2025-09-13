module add_sub(
input [2:0] A,
input [2:0] B,
input S,
output [3:0] R,
output SF,
output ZF 
);

wire [2:0] Bnew; // Array of wires that store B's value in addition and inverts its sign in subtraction
assign Bnew [1:0] = B[1:0];
assign Bnew [2] = (S & ~B[2]) | (~S & B[2]);

wire [2:0] A_comp, B_comp;

//calculate complement to change to value to two's compelement format (positive are unchanged)
complement3 incomp1(A, A_comp);
complement3 incomp2(Bnew, B_comp);

wire [3:0] R_comp;

adder add(
    .in1(A_comp),
    .in2(B_comp),
    .out(R_comp)
);

complement4 outcomp(R_comp, R);

assign SF = R[3];
assign ZF = ~(R[0] | R[1] | R[2]);

endmodule
