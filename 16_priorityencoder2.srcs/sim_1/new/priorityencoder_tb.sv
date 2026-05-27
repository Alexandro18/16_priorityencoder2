`timescale 1ns / 1ps

module priorityencoder_tb;

    logic [2:0] Y, Z;
    logic none;
    logic [7:0] A;
    
    priorityencoder priotityencoder1(.A(A), .Y(Y), .Z(Z), .none(none));
    
    initial begin
    
        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0; #10;
        assert (Y === 3'b000 & none === 1 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b000, none_ex = 1, Z_ex = 0", Y, none, Z); 

        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1; #10;
        assert (Y === 3'b000 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1;), Y = %b, none = %b, Z = %b, Yexpected = 3'b000, none_ex = 0, Z_ex = 0", Y, none, Z);    
    
        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b001 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b000, none_ex = 0, Z_ex = 0", Y, none, Z); 

        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 0; A[0] = 0; #10;
        assert (Y === 3'b010 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 0; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b000, none_ex = 0, Z_ex = 0", Y, none, Z);    
    
        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 0; A[1] = 0; A[0] = 0; #10;
        assert (Y === 3'b011 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 0; A[1] = 0; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b000, none_ex = 0, Z_ex = 0", Y, none, Z); 

        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 1; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0; #10;
        assert (Y === 3'b100 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b000, none_ex = 0, Z_ex = 0", Y, none, Z);    
    
        A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0; #10;
        assert (Y === 3'b101 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b000, none_ex = 0, Z_ex = 0", Y, none, Z); 

        A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0; #10;
        assert (Y === 3'b110 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b000, none_ex = 0, Z_ex = 0", Y, none, Z);    
    
        A[7] = 1; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0; #10;
        assert (Y === 3'b111 & none === 0 & Z === 3'b000) else $error ("(A[7] = 1; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b000, none_ex = 0, Z_ex = 0", Y, none, Z);
        
        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 1; #10;
        assert (Y === 3'b001 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 1;), Y = %b, none = %b, Z = %b, Yexpected = 3'b001, none_ex = 0, Z_ex = 0", Y, none, Z);
    
        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 0; A[0] = 1; #10;
        assert (Y === 3'b010 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 0; A[0] = 1;), Y = %b, none = %b, Z = %b, Yexpected = 3'b001, none_ex = 0, Z_ex = 0", Y, none, Z);    
   
        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 0; A[1] = 0; A[0] = 1; #10;
        assert (Y === 3'b011 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 0; A[1] = 0; A[0] = 1;), Y = %b, none = %b, Z = %b, Yexpected = 3'b011, none_ex = 0, Z_ex = 0", Y, none, Z);   
    
        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 1; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1; #10;
        assert (Y === 3'b100 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 1; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1;), Y = %b, none = %b, Z = %b, Yexpected = 3'b100, none_ex = 0, Z_ex = 0", Y, none, Z);    

        A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1; #10;
        assert (Y === 3'b101 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1;), Y = %b, none = %b, Z = %b, Yexpected = 3'b101, none_ex = 0, Z_ex = 0", Y, none, Z);
 
        A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1; #10;
        assert (Y === 3'b110 & none === 0 & Z === 3'b000) else $error ("(A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1;), Y = %b, none = %b, Z = %b, Yexpected = 3'b110, none_ex = 0, Z_ex = 0", Y, none, Z);

        A[7] = 1; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1; #10;
        assert (Y === 3'b111 & none === 0 & Z === 3'b000) else $error ("(A[7] = 1; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 0; A[0] = 1;), Y = %b, none = %b, Z = %b, Yexpected = 3'b111, none_ex = 0, Z_ex = 0", Y, none, Z);

        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b010 & none === 0 & Z === 3'b001) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b010, none_ex = 0, Z_ex = 3'b001", Y, none, Z);

        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 0; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b011 & none === 0 & Z === 3'b001) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 0; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b011, none_ex = 0, Z_ex = 3'b001", Y, none, Z);
 
        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 1; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b100 & none === 0 & Z === 3'b001) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 1; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b100, none_ex = 0, Z_ex = 3'b001", Y, none, Z);
 
        A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b101 & none === 0 & Z === 3'b001) else $error ("(A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b101, none_ex = 0, Z_ex = 3'b001", Y, none, Z);
 
        A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b110 & none === 0 & Z === 3'b001) else $error ("(A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b110, none_ex = 0, Z_ex = 3'b001", Y, none, Z);

        A[7] = 1; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b111 & none === 0 & Z === 3'b001) else $error ("(A[7] = 1; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 0; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b010, none_ex = 0, Z_ex = 3'b111", Y, none, Z);

        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b011 & none === 0 & Z === 3'b010) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b011, none_ex = 0, Z_ex = 3'b010", Y, none, Z);

        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 1; A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b100 & none === 0 & Z === 3'b010) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 1; A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b100, none_ex = 0, Z_ex = 3'b010", Y, none, Z);

        A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b101 & none === 0 & Z === 3'b010) else $error ("(A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b101, none_ex = 0, Z_ex = 3'b010", Y, none, Z);            
    
        A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b110 & none === 0 & Z === 3'b010) else $error ("(A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b110, none_ex = 0, Z_ex = 3'b010", Y, none, Z);    

        A[7] = 1; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b111 & none === 0 & Z === 3'b010) else $error ("(A[7] = 1; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 0; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b111, none_ex = 0, Z_ex = 3'b010", Y, none, Z);    
   
   
        A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b100 & none === 0 & Z === 3'b011) else $error ("(A[7] = 0; A[6] = 0; A[5] = 0; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b100, none_ex = 0, Z_ex = 3'b011", Y, none, Z);
    
    
        A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 0; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b101 & none === 0 & Z === 3'b011) else $error ("(A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 0; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b101, none_ex = 0, Z_ex = 3'b011", Y, none, Z);
    
    
        A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b110 & none === 0 & Z === 3'b011) else $error ("(A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b110, none_ex = 0, Z_ex = 3'b011", Y, none, Z);
    
    
        A[7] = 1; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b111 & none === 0 & Z === 3'b011) else $error ("(A[7] = 1; A[6] = 0; A[5] = 0; A[4] = 0; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b111, none_ex = 0, Z_ex = 3'b011", Y, none, Z);    
    
        A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b101 & none === 0 & Z === 3'b100) else $error ("(A[7] = 0; A[6] = 0; A[5] = 1; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b101, none_ex = 0, Z_ex = 3'b100", Y, none, Z);    
    
        A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b110 & none === 0 & Z === 3'b100) else $error ("(A[7] = 0; A[6] = 1; A[5] = 0; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b110, none_ex = 0, Z_ex = 3'b100", Y, none, Z);    
 
        A[7] = 1; A[6] = 0; A[5] = 1; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b111 & none === 0 & Z === 3'b100) else $error ("(A[7] = 1; A[6] = 0; A[5] = 0; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b111, none_ex = 0, Z_ex = 3'b100", Y, none, Z);   
    
        A[7] = 0; A[6] = 1; A[5] = 1; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b110 & none === 0 & Z === 3'b101) else $error ("(A[7] = 0; A[6] = 1; A[5] = 1; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b110, none_ex = 0, Z_ex = 3'b101", Y, none, Z);    

        A[7] = 1; A[6] = 0; A[5] = 1; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b111 & none === 0 & Z === 3'b100) else $error ("(A[7] = 1; A[6] = 0; A[5] = 1; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b111, none_ex = 0, Z_ex = 3'b101", Y, none, Z);    
    
        A[7] = 1; A[6] = 1; A[5] = 1; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0; #10;
        assert (Y === 3'b111 & none === 0 & Z === 3'b101) else $error ("(A[7] = 1; A[6] = 1; A[5] = 1; A[4] = 1; A[3] = 1; A[2] = 1; A[1] = 1; A[0] = 0;), Y = %b, none = %b, Z = %b, Yexpected = 3'b111, none_ex = 0, Z_ex = 3'b110", Y, none, Z);    
    
    end

endmodule
