`timescale 1ns/1ps

module address_gen_tb;

reg clk;
reg rst;
reg start;

reg [31:0] src_base;
reg [31:0] dst_base;

wire [31:0] src_addr;
wire [31:0] dst_addr;
wire burst_done;

address_gen #(
    .BURST_LEN(8)
) dut (
    .clk(clk),
    .rst(rst),
    .start(start),
    .src_base(src_base),
    .dst_base(dst_base),
    .src_addr(src_addr),
    .dst_addr(dst_addr),
    .burst_done(burst_done)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("waves/address_gen.vcd");
    $dumpvars(0,address_gen_tb);

    clk = 0;
    rst = 1;
    start = 0;

    src_base = 32'h1000;
    dst_base = 32'h2000;

    #20;
    rst = 0;

    #10;
    start = 1;

    // keep transfer active for entire burst
    #100;

    start = 0;

    #20;

    $finish;

end

endmodule
