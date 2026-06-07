module address_gen #(
    parameter BURST_LEN = 8
)(
    input clk,
    input rst,

    input start,

    input [31:0] src_base,
    input [31:0] dst_base,

    output reg [31:0] src_addr,
    output reg [31:0] dst_addr,

    output reg burst_done
);

reg [3:0] beat_count;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        src_addr   <= 0;
        dst_addr   <= 0;
        beat_count <= 0;
        burst_done <= 0;
    end
    else if(start)
    begin

        if(beat_count == 0)
        begin
            src_addr <= src_base;
            dst_addr <= dst_base;
        end
        else
        begin
            src_addr <= src_addr + 4;
            dst_addr <= dst_addr + 4;
        end

        if(beat_count == BURST_LEN-1)
        begin
            burst_done <= 1;
            beat_count <= 0;
        end
        else
        begin
            burst_done <= 0;
            beat_count <= beat_count + 1;
        end

    end
    else
    begin
        burst_done <= 0;
    end
end

endmodule
