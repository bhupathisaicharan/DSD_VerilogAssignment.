module t_ff(
    input  logic clk,
    input  logic t,
    input  logic reset,    
    output logic q
);

    always @(posedge clk) begin
        if (reset)
            q <= 0;        
        else if (t)
            q <= ~q;        
        else
            q <= q;        
    end

endmodule