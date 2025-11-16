module tb_counter_shiftreg;
reg clk;
reg reset;
reg serial_in;
wire [3:0] count;
wire [3:0] q;

counter_4bit counter_uut (
    .clk(clk),
    .reset(reset),
    .count(count)
);

shift_register_4bit shiftreg_uut (
    .clk(clk),
    .reset(reset),
    .serial_in(serial_in),
    .q(q)
);

initial clk = 0;
always #5 clk = ~clk;  
initial begin
    $dumpfile("counter_shiftreg_wave.vcd");
    $dumpvars(0, tb_counter_shiftreg);

    reset = 1; serial_in = 0;
    #10 reset = 0;

    #10 serial_in = 1;
    #10 serial_in = 0;
    #10 serial_in = 1;
    #10 serial_in = 1;
    #10 serial_in = 0;

    #100 $finish;
end

initial begin
    $monitor("Time=%0t | Counter=%b | ShiftReg=%b", $time, count, q);
end

endmodule