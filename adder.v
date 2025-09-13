module adder(
    input [2:0] in1,
    input [2:0] in2,
    output [3:0] out
);

wire c1, c2, c3;
wire diff_sign;
assign diff_sign = in1[2] ^ in2[2];

full_adder full1(
    .A(in1[0]),
    .B(in2[0]),
    .Cin(1'b0),
    .S(out[0]),
    .C(c1)
);

full_adder full2(
    .A(in1[1]),
    .B(in2[1]),
    .Cin(c1),
    .S(out[1]),
    .C(c2)
);

full_adder full3(
    .A(in1[2]),
    .B(in2[2]),
    .Cin(c2),
    .S(out[2]),
    .C(c3)
);

assign out[3] = diff_sign ^ c3;

endmodule