module decoder3to8(
    input  logic a2, a1, a0,
    input  logic en,
    output logic [7:0] y
);

    always_comb begin
        if (en) begin
            case ({a2,a1,a0})
                3'b000: y = 8'b00000001;
                3'b001: y = 8'b00000010;
                3'b010: y = 8'b00000100;
                3'b011: y = 8'b00001000;
                3'b100: y = 8'b00010000;
                3'b101: y = 8'b00100000;
                3'b110: y = 8'b01000000;
                3'b111: y = 8'b10000000;
            endcase
        end else begin
            y = 8'b00000000;  
        end
    end
endmodule