module tb_d_ff;

    logic clk, d, reset;
    logic q;

    d_ff dut(.clk(clk), .d(d), .reset(reset), .q(q));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dff.vcd");
        $dumpvars(0, tb_d_ff);

        clk = 0;
        reset = 1; d = 0;
        #10;

        reset = 0;
        d = 0; #10;
        d = 1; #10; 
        d = 0; #10; 
        d = 1; #10; 

        reset = 1; #10; 
        reset = 0; d = 1; #10;

        $finish;
    end

endmodule