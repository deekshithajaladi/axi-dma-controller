`timescale 1ns/1ps

module dma_data_path_tb;

reg clk;
reg rst;
reg start;

wire done;

wire [31:0] mem0;
wire [31:0] mem1;
wire [31:0] mem2;
wire [31:0] mem3;

wire [31:0] per0;
wire [31:0] per1;
wire [31:0] per2;
wire [31:0] per3;

dma_data_path dut(
    .clk(clk),
    .rst(rst),
    .start(start),
    .done(done),

    .mem0(mem0),
    .mem1(mem1),
    .mem2(mem2),
    .mem3(mem3),

    .per0(per0),
    .per1(per1),
    .per2(per2),
    .per3(per3)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("waves/dma_data_path.vcd");
    $dumpvars(0,dma_data_path_tb);

    clk = 0;
    rst = 1;
    start = 0;

    #20;
    rst = 0;

    #10;
    start = 1;

    #20;
    start = 0;

    #50;

    $finish;

end

endmodule
