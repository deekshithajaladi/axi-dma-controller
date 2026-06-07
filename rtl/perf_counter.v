module perf_counter(
    input clk,
    input rst,

    input start,
    input stop,

    output reg [31:0] cycle_count
);

reg counting;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        cycle_count <= 0;
        counting <= 0;
    end
    else
    begin

        if(start)
            counting <= 1;

        if(stop)
            counting <= 0;

        if(counting)
            cycle_count <= cycle_count + 1;

    end
end

endmodule
