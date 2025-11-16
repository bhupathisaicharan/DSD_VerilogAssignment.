module tb_t_ff;

    logic clk, t, reset;
    logic q;

    
    t_ff dut(.clk(clk), .t(t), .reset(reset), .q(q));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("tff.vcd");
        $dumpvars(0, tb_t_ff);

        clk = 0;
        reset = 1; t = 0;
        #10;        

        reset = 0;
        t = 1; #10; 
        t = 1; #10; 
        t = 0; #10; 
        t = 1; #10; 

        reset = 1; #10; 
        reset = 0; t = 1; #10; 

        $finish;
    end

endmodule