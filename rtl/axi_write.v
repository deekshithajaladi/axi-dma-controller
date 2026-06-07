module axi_write(
    input clk,
    input rst,
    input start,

    output reg awvalid,
    output reg [31:0] awaddr,

    output reg wvalid,
    output reg wlast,

    input awready,
    input wready,
    input bvalid
);

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        awvalid <= 0;
        awaddr  <= 32'h2000;
        wvalid  <= 0;
        wlast   <= 0;
    end
    else
    begin

        if(start)
            awvalid <= 1;

        if(awvalid && awready)
        begin
            awvalid <= 0;
            wvalid  <= 1;
        end

        if(wvalid && wready)
        begin
            wlast <= 1;
        end

        if(bvalid)
        begin
            wvalid <= 0;
            wlast  <= 0;
        end

    end
end

endmodule
