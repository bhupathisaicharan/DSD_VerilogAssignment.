module tb;

    reg s, r, clk;
    wire q;

    sr_ff dut(s, r, clk, q);

    initial begin
        $dumpfile("srff.vcd");
        $dumpvars(0, tb);

        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        s=0; r=0;
        #10 s=1; r=0;  
        #10 s=0; r=0;
        #10 s=0; r=1;  
        #10 s=0; r=0;
        #10 s=1; r=1; 
        #10 $finish;
    end
endmodule