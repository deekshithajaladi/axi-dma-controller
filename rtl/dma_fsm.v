module dma_fsm(
    input clk,
    input rst,
    input start,

    input arready,
    input rlast,

    input awready,
    input bvalid,

    output reg [2:0] state,
    output reg done
);

localparam IDLE       = 3'd0;
localparam READ_REQ   = 3'd1;
localparam READ_WAIT  = 3'd2;
localparam WRITE_REQ  = 3'd3;
localparam WRITE_WAIT = 3'd4;
localparam DONE       = 3'd5;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        state <= IDLE;
        done  <= 1'b0;
    end
    else
    begin
        done <= 1'b0;

        case(state)

            IDLE:
            begin
                if(start)
                    state <= READ_REQ;
            end

            READ_REQ:
            begin
                if(arready)
                    state <= READ_WAIT;
            end

            READ_WAIT:
            begin
                if(rlast)
                    state <= WRITE_REQ;
            end

            WRITE_REQ:
            begin
                if(awready)
                    state <= WRITE_WAIT;
            end

            WRITE_WAIT:
            begin
                if(bvalid)
                    state <= DONE;
            end

            DONE:
            begin
                done  <= 1'b1;
                state <= IDLE;
            end

        endcase
    end
end

endmodule
