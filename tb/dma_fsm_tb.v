`timescale 1ns/1ps

module dma_fsm_tb;

reg clk;
reg rst;
reg start;

reg arready;
reg rlast;
reg awready;
reg bvalid;

wire [2:0] state;
wire done;

dma_fsm dut(
    .clk(clk),
    .rst(rst),
    .start(start),

    .arready(arready),
    .rlast(rlast),
    .awready(awready),
    .bvalid(bvalid),

    .state(state),
    .done(done)
);

always #5 clk = ~clk;

initial
begin

    $dumpfile("waves/dma_fsm.vcd");
    $dumpvars(0,dma_fsm_tb);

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

    // FSM should stay in READ_REQ
    #30;
    arready = 1;

    #10;
    arready = 0;

    // FSM should stay in READ_WAIT
    #30;
    rlast = 1;

    #10;
    rlast = 0;

    // FSM should stay in WRITE_REQ
    #30;
    awready = 1;

    #10;
    awready = 0;

    // FSM should stay in WRITE_WAIT
    #30;
    bvalid = 1;

    #10;
    bvalid = 0;

    #50;

    $finish;

end

endmodule
