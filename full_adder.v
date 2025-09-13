module full_adder(
    input A, B, Cin,
    output C, S
);

wire half1_sum, half1_carry;
half_adder half1(
    .A(A),
    .B(B),
    .S(half1_sum),
    .C(half1_carry)
);

wire half2_caryy;

half_adder half2(
    .A(half1_sum),
    .B(Cin),
    .S(S),
    .C(half2_carry)
);

or or1(C, half2_carry, half1_carry); 

endmodule