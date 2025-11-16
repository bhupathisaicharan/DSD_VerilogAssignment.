module tb_basic_gates;
    reg a, b;
    wire and_y, or_y, not_y, nand_y, nor_y, xor_y, xnor_y;

    and_gate u_and(.y(and_y), .a(a), .b(b));
    or_gate  u_or (.y(or_y),  .a(a), .b(b));
    not_gate u_not(.y(not_y), .a(a));
    nand_gate u_nand(.y(nand_y), .a(a), .b(b));
    nor_gate u_nor(.y(nor_y), .a(a), .b(b));
    xor_gate u_xor(.y(xor_y), .a(a), .b(b));
    xnor_gate u_xnor(.y(xnor_y), .a(a), .b(b));

    initial begin
        $display("time a b | AND OR NOT NAND NOR XOR XNOR");
        $dumpfile("basic_gates.vcd");
        $dumpvars(0, tb_basic_gates);

        {a,b} = 2'b00; #10;
        $display("%0t %b %b |  %b   %b   %b   %b    %b   %b   %b", $time, a, b, and_y, or_y, not_y, nand_y, nor_y, xor_y, xnor_y);

        {a,b} = 2'b01; #10;
        $display("%0t %b %b |  %b   %b   %b   %b    %b   %b   %b", $time, a, b, and_y, or_y, not_y, nand_y, nor_y, xor_y, xnor_y);

        {a,b} = 2'b10; #10;
        $display("%0t %b %b |  %b   %b   %b   %b    %b   %b   %b", $time, a, b, and_y, or_y, not_y, nand_y, nor_y, xor_y, xnor_y);

        {a,b} = 2'b11; #10;
        $display("%0t %b %b |  %b   %b   %b   %b    %b   %b   %b", $time, a, b, and_y, or_y, not_y, nand_y, nor_y, xor_y, xnor_y);
        #10 $finish;
    end
endmodule