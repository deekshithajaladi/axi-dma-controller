`timescale 1ns/1ps

module perf_counter_tb;

reg clk;
reg rst;

reg start;
reg stop;

wire [31:0] cycle_count;

perf_counter dut(
    .clk(clk),
    .rst(rst),
    .start(start),
    .stop(stop),
    .cycle_count(cycle_count)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("waves/perf_counter.vcd");
    $dumpvars(0,perf_counter_tb);

    clk = 0;
    rst = 1;

    start = 0;
    stop = 0;

    #20;
    rst = 0;

    #10;
    start = 1;

    #10;
    start = 0;

    #100;

    stop = 1;

    #10;
    stop = 0;

    #30;

    $finish;

end

endmodule
