module dma_perf_top(

    input clk,
    input rst,

    input dma_start,

    output [31:0] cycle_count,
    output burst_done
);

wire [31:0] src_addr;
wire [31:0] dst_addr;

address_gen #(
    .BURST_LEN(8)
) u_addr(
    .clk(clk),
    .rst(rst),
    .start(dma_start),
    .src_base(32'h1000),
    .dst_base(32'h2000),
    .src_addr(src_addr),
    .dst_addr(dst_addr),
    .burst_done(burst_done)
);

perf_counter u_perf(
    .clk(clk),
    .rst(rst),
    .start(dma_start),
    .stop(burst_done),
    .cycle_count(cycle_count)
);

endmodule
