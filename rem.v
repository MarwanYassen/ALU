module rem(
    input [2:0] A,
    input [2:0] B,
    output SF, 
    output DZF,
    output ZF, 
    output [2:0] R
);

   wire A2, A1, A0, B2, B1, B0;
   assign A2 = A[2];
   assign A1 = A[1];
   assign A0 = A[0];
   assign B2 = B[2];
   assign B1 = B[1];
   assign B0 = B[0];

   assign SF = A2;

   assign DZF = ~B1 & ~B0;

   assign ZF = (~B1) | (A1 & A0 & B0) | (~A0 & B1 & ~B0) | (~A1 & ~A0 & B1);

   assign R[1] = A1 & (~A0) & B1 & B0;

   assign R[0] = A0 & B1 & (~(A1 & B0));

   assign R[2] = SF;

endmodule

