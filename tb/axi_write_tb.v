`timescale 1ns/1ps

module axi_write_tb;

reg clk;
reg rst;
reg start;

reg awready;
reg wready;
reg bvalid;

wire awvalid;
wire [31:0] awaddr;
wire wvalid;
wire wlast;

axi_write dut(
    .clk(clk),
    .rst(rst),
    .start(start),
    .awvalid(awvalid),
    .awaddr(awaddr),
    .wvalid(wvalid),
    .wlast(wlast),
    .awready(awready),
    .wready(wready),
    .bvalid(bvalid)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("waves/axi_write.vcd");
    $dumpvars(0,axi_write_tb);

    clk=0;
    rst=1;
    start=0;

    awready=0;
    wready=0;
    bvalid=0;

    #20 rst=0;

    #10 start=1;
    #10 start=0;

    #10 awready=1;
    #10 awready=0;

    #20 wready=1;

    #20 bvalid=1;

    #10 bvalid=0;

    #20 $finish;

end

endmodule
