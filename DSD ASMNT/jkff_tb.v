module tb_jk_ff;

    logic clk, j, k, reset;
    logic q;

    jk_ff dut(.clk(clk), .j(j), .k(k), .reset(reset), .q(q));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("jkff.vcd");
        $dumpvars(0, tb_jk_ff);

        clk = 0;
        reset = 1; j = 0; k = 0;
        #10;

        reset = 0;
        j = 0; k = 0; #10; 
        j = 1; k = 0; #10;   
        j = 0; k = 1; #10;   
        j = 1; k = 1; #10;   
        j = 1; k = 1; #10;   

        reset = 1; #10;     
        reset = 0; j = 1; k = 0; #10;  

        $finish;
    end

endmodule