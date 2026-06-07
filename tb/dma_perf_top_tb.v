`timescale 1ns/1ps

module dma_perf_top_tb;

reg clk;
reg rst;
reg dma_start;

wire [31:0] cycle_count;
wire burst_done;

dma_perf_top dut(
    .clk(clk),
    .rst(rst),
    .dma_start(dma_start),
    .cycle_count(cycle_count),
    .burst_done(burst_done)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("waves/dma_perf_top.vcd");
    $dumpvars(0,dma_perf_top_tb);

    clk = 0;
    rst = 1;
    dma_start = 0;

    #20;
    rst = 0;

    #10;
    dma_start = 1;

    #100;
    dma_start = 0;

    #50;

    $finish;

end

endmodule
