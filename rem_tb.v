`timescale 1ns/100ps

module rem_tb;
    reg [2:0] A;
    reg [2:0] B;
    wire SF;
    wire DZF;
    wire ZF;
    wire [2:0] R;

    rem uut (
        .A(A),
        .B(B),
        .SF(SF),
        .DZF(DZF),
        .ZF(ZF),
        .R(R)
    );

    integer file;
    integer i, j;

    initial begin
        file = $fopen("rem.txt", "w");
        for (i = -3; i <= 3; i = i + 1) begin
            for (j = -3; j <= 3; j = j + 1) begin
                A = (i == -3) ? 3'b111 :
                    (i == -2) ? 3'b110 :
                    (i == -1) ? 3'b101 :
                    (i ==  0) ? 3'b000 :
                    (i ==  1) ? 3'b001 :
                    (i ==  2) ? 3'b010 : 3'b011;

                B = (j == -3) ? 3'b111 :
                    (j == -2) ? 3'b110 :
                    (j == -1) ? 3'b101 :
                    (j ==  0) ? 3'b000 :
                    (j ==  1) ? 3'b001 :
                    (j ==  2) ? 3'b010 : 3'b011;

                #10;
                if (B == 3'b000) begin
                    $fwrite(file, "A = %b, B = %b, R = undefined, SF = %b, DZF = %b, ZF = %b\n", A, B, SF, DZF, ZF);
                end else begin
                    $fwrite(file, "A = %b, B = %b, R = %b, SF = %b, DZF = %b, ZF = %b\n", A, B, R, SF, DZF, ZF);
                end
            end
        end
        $fclose(file);
        $stop;
    end
endmodule
