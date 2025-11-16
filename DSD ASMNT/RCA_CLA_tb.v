module tb_adders;

    logic [3:0] a, b;
    logic cin;

    logic [3:0] sum_rca, sum_cla;
    logic cout_rca, cout_cla;

    rca_4bit rca(.a(a), .b(b), .cin(cin), .sum(sum_rca), .cout(cout_rca));
    cla_4bit cla(.a(a), .b(b), .cin(cin), .sum(sum_cla), .cout(cout_cla));

    initial begin
        $dumpfile("adders.vcd");
        $dumpvars(0, tb_adders);

        a = 4'b1101;    
        b = 4'b0111;   
        cin = 1;
        #20;

        a = 4'b1111;
        b = 4'b1111;
        cin = 0;

        #20;
        $finish;
    end

endmodule