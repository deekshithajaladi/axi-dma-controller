module axi_read(
    input clk,
    input rst,
    input start,

    output reg arvalid,
    output reg [31:0] araddr,

    output reg rready,

    input arready,
    input rvalid,
    input rlast
);

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        arvalid <= 0;
        araddr  <= 32'h1000;
        rready  <= 0;
    end
    else
    begin

        if(start)
        begin
            arvalid <= 1;
        end

        if(arvalid && arready)
        begin
            arvalid <= 0;
            rready  <= 1;
        end

        if(rvalid && rlast)
        begin
            rready <= 0;
        end

    end
end

endmodule
