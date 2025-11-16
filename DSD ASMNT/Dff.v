module d_ff(
    input  logic clk,
    input  logic d,
    input  logic reset, 
    output logic q
);

    always @(posedge clk) begin
        if (reset)
            q <= 0;
        else
            q <= d;
    end

endmodule