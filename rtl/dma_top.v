module dma_top(

    input clk,
    input rst,
    input start,

    input arready,
    input rlast,

    input awready,
    input bvalid,

    output [31:0] src_addr,
    output [31:0] dst_addr,

    output [2:0] state,
    output done
);

address_gen u_addr (
    .clk(clk),
    .rst(rst),
    .start(start),
    .src_base(32'h1000),
    .dst_base(32'h2000),
    .src_addr(src_addr),
    .dst_addr(dst_addr)
);

dma_fsm u_fsm (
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

endmodule
