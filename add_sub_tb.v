`timescale 1ns/100ps

module add_sub_tb; 
    reg [2:0] A;
    reg [2:0] B;
    reg S;
    wire [3:0] R; 
    wire SF;      
    wire ZF;       

    
    add_sub uut (
        .A(A),
        .B(B),
        .S(S),
        .R(R),
        .SF(SF),
        .ZF(ZF)
    );
integer file;
 integer i, j, k; 
 initial begin
   file = $fopen("add_sub.txt", "w");
   for (k = 0; k <= 1; k = k + 1) begin
     for (i = -3; i <= 3; i = i + 1) begin
        for (j = -3; j <= 3; j = j + 1) begin
            
            S = k;
            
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
            $fwrite(file, "A = %b, B = %b, S = %b, R = %b, SF = %b, ZF = %b\n", A, B, S, R, SF, ZF);
        end
    end
   end
     $fclose(file);
    $stop; 
end

endmodule