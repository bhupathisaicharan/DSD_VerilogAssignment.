module tb_boolean_expr;
    reg A, B, C;
    wire Y;

    boolean_expr dut(Y, A, B, C);

    initial begin
        $dumpfile("boolean_expr.vcd");
        $dumpvars(0, tb_boolean_expr);
        
        $display("Time  A B C | Y");
        
        A=0; B=0; C=0; #10;
        $display("%0t   %b %b %b | %b", $time, A, B, C, Y);
        
        A=0; B=1; C=0; #10;
        $display("%0t   %b %b %b | %b", $time, A, B, C, Y);
        
        A=1; B=0; C=1; #10;
        $display("%0t   %b %b %b | %b", $time, A, B, C, Y);
        
        A=1; B=1; C=1; #10;
        $display("%0t   %b %b %b | %b", $time, A, B, C, Y);
        
        A=1; B=1; C=0; #10;
        $display("%0t   %b %b %b | %b", $time, A, B, C, Y);
        
        #10 $finish;
    end
endmodule