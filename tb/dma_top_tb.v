`timescale 1ns/1ps

module dma_top_tb;

reg clk;
reg rst;
reg start;

reg arready;
reg rlast;
reg awready;
reg bvalid;

wire [31:0] src_addr;
wire [31:0] dst_addr;

wire [2:0] state;
wire done;

dma_top dut(
    .clk(clk),
    .rst(rst),
    .start(start),

    .arready(arready),
    .rlast(rlast),
    .awready(awready),
    .bvalid(bvalid),

    .src_addr(src_addr),
    .dst_addr(dst_addr),

    .state(state),
    .done(done)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("waves/dma_top.vcd");
    $dumpvars(0,dma_top_tb);

    clk = 0;
    rst = 1;
    start = 0;

    arready = 0;
    rlast   = 0;
    awready = 0;
    bvalid  = 0;

    #20;
    rst = 0;

    #10;
    start = 1;

    #10;
    start = 0;

    #40;
    arready = 1;

    #10;
    arready = 0;

    #40;
    rlast = 1;

    #10;
    rlast = 0;

    #40;
    awready = 1;

    #10;
    awready = 0;

    #40;
    bvalid = 1;

    #10;
    bvalid = 0;

    #100;

    $finish;

end

endmodule
