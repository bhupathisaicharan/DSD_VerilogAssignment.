module tb_decoder3to8;

    logic a2, a1, a0;
    logic en;
    logic [7:0] y;

    decoder3to8 DUT(a2, a1, a0, en, y);

    initial begin
        $dumpfile("decoder3to8.vcd");
        $dumpvars(0, tb_decoder3to8);

        $display("time  en a2 a1 a0 | y7 y6 y5 y4 y3 y2 y1 y0");

        en = 1;

        a2=0; a1=0; a0=0; #10;
        $display("%0t  %0b  %0b  %0b  %0b | %b", $time,en,a2,a1,a0,y);

        a0=1;          #10;
        $display("%0t  %0b  %0b  %0b  %0b | %b", $time,en,a2,a1,a0,y);

        a1=1; a0=0;    #10;
        $display("%0t  %0b  %0b  %0b  %0b | %b", $time,en,a2,a1,a0,y);

        a0=1;          #10;
        $display("%0t  %0b  %0b  %0b  %0b | %b", $time,en,a2,a1,a0,y);

        a2=1; a1=0; a0=0; #10;
        $display("%0t  %0b  %0b  %0b  %0b | %b", $time,en,a2,a1,a0,y);

        a0=1;               #10;
        $display("%0t  %0b  %0b  %0b  %0b | %b", $time,en,a2,a1,a0,y);

        a1=1; a0=0;         #10;
        $display("%0t  %0b  %0b  %0b  %0b | %b", $time,en,a2,a1,a0,y);

        a0=1;               #10;
        $display("%0t  %0b  %0b  %0b  %0b | %b", $time,en,a2,a1,a0,y);

        $finish;
    end

endmodule