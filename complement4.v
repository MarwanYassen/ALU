module complement4(
     input [3:0] A,
    output [3:0] A_comp
);
//Module to convert 4-bit signed number to two's complement equivalent
//Solved by Truth table

assign A_comp[0] = A[0];

assign A_comp[1] = A[1] ^ (A[3] & A[0]);

assign A_comp[2] = (A[3] ^ A[2]) | (A[2] & ~A[1] & ~A[0]);

assign A_comp[3] = A[3];

endmodule