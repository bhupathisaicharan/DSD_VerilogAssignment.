module tb_mux2to1;

    logic a, b, sel;
    logic y;

    mux2to1 DUT(a, b, sel, y);

    initial begin
        $display("time   sel a b | y");
        $dumpfile("mux.vcd");
        $dumpvars(0, tb_mux2to1);

        a = 0; b = 0; sel = 0; #10;
        $display("%0t    %0b   %0b %0b | %0b", $time, sel, a, b, y);

        a = 0; b = 1; sel = 0; #10;
        $display("%0t    %0b   %0b %0b | %0b", $time, sel, a, b, y);

        a = 1; b = 0; sel = 1; #10;
        $display("%0t    %0b   %0b %0b | %0b", $time, sel, a, b, y);

        a = 1; b = 1; sel = 1; #10;
        $display("%0t    %0b   %0b %0b | %0b", $time, sel, a, b, y);

        $finish;
    end

endmodule