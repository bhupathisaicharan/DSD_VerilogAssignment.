module priority_encoder(
    input  logic d3, d2, d1, d0,
    output logic y1, y0,
    output logic valid
);
    always_comb begin
        if (d3) begin
            y1 = 1; y0 = 1; valid = 1;
        end else if (d2) begin
            y1 = 1; y0 = 0; valid = 1;
        end else if (d1) begin
            y1 = 0; y0 = 1; valid = 1;
        end else if (d0) begin
            y1 = 0; y0 = 0; valid = 1;
        end else begin
            y1 = 0; y0 = 0; valid = 0;  
        end
    end
endmodule