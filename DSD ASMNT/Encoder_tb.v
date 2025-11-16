module tb_priority_encoder;

    logic d3, d2, d1, d0;
    logic y1, y0, valid;

    priority_encoder DUT(d3, d2, d1, d0, y1, y0, valid);

    initial begin
        $dumpfile("priority_encoder.vcd");
        $dumpvars(0, tb_priority_encoder);

        $display("time  d3 d2 d1 d0 | y1 y0 valid");

        d3=0; d2=0; d1=0; d0=0; #10;
        $display("%0t   %0b  %0b  %0b  %0b |  %0b  %0b   %0b", 
            $time,d3,d2,d1,d0,y1,y0,valid);

        d0=1; #10;
        $display("%0t   %0b  %0b  %0b  %0b |  %0b  %0b   %0b",
            $time,d3,d2,d1,d0,y1,y0,valid);

        d0=0; d1=1; #10;
        $display("%0t   %0b  %0b  %0b  %0b |  %0b  %0b   %0b",
            $time,d3,d2,d1,d0,y1,y0,valid);

        d1=0; d2=1; #10;
        $display("%0t   %0b  %0b  %0b  %0b |  %0b  %0b   %0b",
            $time,d3,d2,d1,d0,y1,y0,valid);

        d2=0; d3=1; #10;
        $display("%0t   %0b  %0b  %0b  %0b |  %0b  %0b   %0b",
            $time,d3,d2,d1,d0,y1,y0,valid);

        $finish;
    end

endmodule