module FIFO_RD #(
    parameter FIFO_DEPTH = 16
)(
    input  wire                          rclk,
    input  wire                          rrst_n,
    input  wire                          rinc,
    input  wire [$clog2(FIFO_DEPTH):0]   rq2_wptr,
    output wire [$clog2(FIFO_DEPTH):0]   rptr,
    output reg  [$clog2(FIFO_DEPTH)-1:0] raddr,
    output reg                           rempty,
    output wire                          rclken
);

reg [$clog2(FIFO_DEPTH):0] rptr_bin;

always @(posedge rclk, negedge rrst_n) begin
    if(!rrst_n) begin
        raddr     <= 0;
        rptr_bin  <= 0;
    end else if(rinc && !rempty) begin
        raddr     <= raddr + 1;
        rptr_bin  <= rptr_bin + 1;
    end
end

always @(*) begin
    if(!rrst_n || (rptr[$clog2(FIFO_DEPTH):0] == rq2_wptr[$clog2(FIFO_DEPTH):0]))
        rempty = 1'b1;
    else
        rempty = 1'b0;
end

// Binary to grey encoding
assign rptr = (rptr_bin >> 1) ^ rptr_bin;

// rclken logic
assign rclken = rinc & (!rempty);

endmodule