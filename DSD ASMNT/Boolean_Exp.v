module boolean_expr(output Y, input A, B, C);
    assign Y = (A & B) | (~C);
endmodule