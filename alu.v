module alu (
    input [2:0] A,
    input [2:0] B,
    input [1:0] S,
    output [4:0] R,
    output SF,
    output ZF,
    output DZF
);

wire addsubSF, mulSF, remSF, addsubZF, mulZF, remZF, remDZF;
wire [3:0] addsubR;
wire [2:0] remR;
wire [4:0] mulR;

add_sub addsubmod(
    .A(A),
    .B(B),
    .S(S[0]),
    .R(addsubR),
    .SF(addsubSF),
    .ZF(addsubZF)
);

mul mulmod(
    .A(A),
    .B(B),
    .R(mulR),
    .SF(mulSF),
    .ZF(mulZF)
);

rem remmod(
    .A(A),
    .B(B),
    .SF(remSF),
    .DZF(remDZF),
    .ZF(remZF),
    .R(remR)
);

assign SF = (~S[1] & addsubSF) | (S[1] & ~S[0] & mulSF) | (S[1] & S[0] & remSF);
assign ZF = (~S[1] & addsubZF) | (S[1] & ~S[0] & mulZF) | (S[1] & S[0] & remZF);
assign DZF = (S[1] & S[0] & remDZF);
assign R[0] = (~S[1] & addsubR[0]) | (S[1] & ~S[0] & mulR[0]) | (S[1] & S[0] & remR[0]);
assign R[1] = (~S[1] & addsubR[1]) | (S[1] & ~S[0] & mulR[1]) | (S[1] & S[0] & remR[1]);
assign R[2] = (~S[1] & addsubR[2]) | (S[1] & ~S[0] & mulR[2]);
assign R[3] = (S[1] & ~S[0] & mulR[3]);
assign R[4] = SF;

endmodule