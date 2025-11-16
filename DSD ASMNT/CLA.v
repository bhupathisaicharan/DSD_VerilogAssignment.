module cla_4bit(
    input  [3:0] a, b,
    input        cin,
    output [3:0] sum,
    output       cout
);

    wire [3:0] p, g;  
    wire c1, c2, c3;

    assign p = a ^ b;
    assign g = a & b;

    assign #1 c1 = g[0] | (p[0] & cin);
    assign #1 c2 = g[1] | (p[1] & c1);
    assign #1 c3 = g[2] | (p[2] & c2);
    assign #1 cout = g[3] | (p[3] & c3);

    assign #1 sum = p ^ {c3, c2, c1, cin};

endmodule