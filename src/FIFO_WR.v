module FIFO_WR #(
    parameter FIFO_DEPTH = 16
)(
    input  wire                          wclk,
    input  wire                          wrst_n,
    input  wire                          winc,
    input  wire [$clog2(FIFO_DEPTH):0]   wq2_rptr,
    output wire [$clog2(FIFO_DEPTH):0]   wptr,
    output reg  [$clog2(FIFO_DEPTH)-1:0] waddr,
    output reg                           wfull,
    output wire                          wclken
);

reg [$clog2(FIFO_DEPTH):0] wptr_bin;

always @(posedge wclk, negedge wrst_n) begin
    if(~wrst_n) begin
        waddr     <= 0;
        wptr_bin  <= 0;
    end else if(winc && !wfull) begin
        waddr     <= waddr + 1;
        wptr_bin  <= wptr_bin + 1;
    end
end

always @(*) begin
    if((wptr[$clog2(FIFO_DEPTH)] != wq2_rptr[$clog2(FIFO_DEPTH)]) && 
       (wptr[$clog2(FIFO_DEPTH)-1] != wq2_rptr[$clog2(FIFO_DEPTH)-1]) &&
       (wptr[$clog2(FIFO_DEPTH)-2:0] == wq2_rptr[$clog2(FIFO_DEPTH)-2:0]))
        wfull = 1'b1;
    else
        wfull = 1'b0;
end

// Binary to grey encoding
assign wptr = (wptr_bin >> 1) ^ wptr_bin;

// wclken logic
assign wclken = winc & (~wfull);

endmodule
