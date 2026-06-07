module dma_data_path_bidir(
    input clk,
    input rst,
    input start,

    input direction,

    output reg done,

    output [31:0] mem0,
    output [31:0] mem1,
    output [31:0] mem2,
    output [31:0] mem3,

    output [31:0] per0,
    output [31:0] per1,
    output [31:0] per2,
    output [31:0] per3
);

reg [31:0] memory [0:3];
reg [31:0] peripheral [0:3];

integer i;

assign mem0 = memory[0];
assign mem1 = memory[1];
assign mem2 = memory[2];
assign mem3 = memory[3];

assign per0 = peripheral[0];
assign per1 = peripheral[1];
assign per2 = peripheral[2];
assign per3 = peripheral[3];

always @(posedge clk or posedge rst)
begin

    if(rst)
    begin

        memory[0] <= 32'hAAAA0001;
        memory[1] <= 32'hAAAA0002;
        memory[2] <= 32'hAAAA0003;
        memory[3] <= 32'hAAAA0004;

        peripheral[0] <= 32'hBBBB0001;
        peripheral[1] <= 32'hBBBB0002;
        peripheral[2] <= 32'hBBBB0003;
        peripheral[3] <= 32'hBBBB0004;

        done <= 0;

    end

    else if(start)
    begin

        if(direction == 1'b0)
        begin
            for(i=0;i<4;i=i+1)
                peripheral[i] <= memory[i];
        end
        else
        begin
            for(i=0;i<4;i=i+1)
                memory[i] <= peripheral[i];
        end

        done <= 1;
    end

    else
    begin
        done <= 0;
    end

end

endmodule
