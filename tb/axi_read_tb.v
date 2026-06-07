`timescale 1ns/1ps

module axi_read_tb;

reg clk;
reg rst;
reg start;

reg arready;
reg rvalid;
reg rlast;

wire arvalid;
wire [31:0] araddr;
wire rready;

axi_read dut(
    .clk(clk),
    .rst(rst),
    .start(start),
    .arvalid(arvalid),
    .araddr(araddr),
    .rready(rready),
    .arready(arready),
    .rvalid(rvalid),
    .rlast(rlast)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("waves/axi_read.vcd");
    $dumpvars(0,axi_read_tb);

    clk=0;
    rst=1;
    start=0;
    arready=0;
    rvalid=0;
    rlast=0;

    #20 rst=0;

    #10 start=1;
    #10 start=0;

    #10 arready=1;
    #10 arready=0;

    #20 rvalid=1;

    #20 rlast=1;

    #10 rvalid=0;
    #10 rlast=0;

    #30 $finish;

end

endmodule
