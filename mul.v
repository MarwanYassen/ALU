module mul(
    input [2:0] A,
    input [2:0] B,
    output[4:0] R,
    output SF,
    output ZF
);
   wire[3:0] W;
   
   assign R[0]= A[0] & B[0];
   assign W[0]= A[0] & B[1];
   assign W[1]= A[1] & B[1];
   assign W[2]= A[1] & B[0];

 half_adder H1(
       .A(W[0]),
       .B(W[2]),
       .S(R[1]),
       .C(W[3])

   );

 half_adder H2(
       .A(W[3]),
       .B(W[1]),
       .S(R[2]),
       .C(R[3])

   );

assign ZF = ~(R[0] | R[1] | R[2] | R[3]);
assign SF=((A[2]^B[2]) & ~(ZF));
assign R[4]= SF;

endmodule
