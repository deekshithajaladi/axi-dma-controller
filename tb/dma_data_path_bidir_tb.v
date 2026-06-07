`timescale 1ns/1ps

module dma_data_path_bidir_tb;

reg clk;
reg rst;
reg start;
reg direction;

wire done;

wire [31:0] mem0;
wire [31:0] mem1;
wire [31:0] mem2;
wire [31:0] mem3;

wire [31:0] per0;
wire [31:0] per1;
wire [31:0] per2;
wire [31:0] per3;

dma_data_path_bidir dut(
    .clk(clk),
    .rst(rst),
    .start(start),
    .direction(direction),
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

    $dumpfile("waves/dma_data_path_bidir.vcd");
    $dumpvars(0,dma_data_path_bidir_tb);

    clk = 0;
    rst = 1;
    start = 0;
    direction = 0;

    #20;
    rst = 0;

    //--------------------------------
    // Memory -> Peripheral
    //--------------------------------

    #10;
    direction = 0;
    start = 1;

    #10;
    start = 0;

    //--------------------------------
    // Peripheral -> Memory
    //--------------------------------

    #50;

    direction = 1;
    start = 1;

    #10;
    start = 0;

    #100;

    $finish;

end

endmodule
