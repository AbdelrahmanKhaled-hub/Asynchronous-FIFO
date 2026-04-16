module ASYNC_FIFO #(
    parameter DATA_WIDTH = 8,
    parameter FIFO_DEPTH = 16
)(
    input  wire                          wclk,
    input  wire                          wrst_n,
    input  wire                          winc,
    input  wire [DATA_WIDTH-1:0]         wdata,
    output wire                          wfull,
    output wire [$clog2(FIFO_DEPTH)-1:0] waddr,
    output wire                          wclken,

    input  wire                          rclk,
    input  wire                          rrst_n,
    input  wire                          rinc,
    output wire [DATA_WIDTH-1:0]         rdata,
    output wire                          rempty,
    output wire [$clog2(FIFO_DEPTH)-1:0] raddr,
    output wire                          rclken
);

    wire [$clog2(FIFO_DEPTH):0] wq2_rptr;
    wire [$clog2(FIFO_DEPTH):0] rq2_wptr;
    wire [$clog2(FIFO_DEPTH):0] wptr;
    wire [$clog2(FIFO_DEPTH):0] rptr;

    FIFO_WR #(
        .FIFO_DEPTH(FIFO_DEPTH)
    ) fifo_wr_inst (
        .wclk(wclk),
        .wrst_n(wrst_n),
        .winc(winc),
        .wq2_rptr(rq2_wptr),
        .wptr(wptr),
        .waddr(waddr),
        .wfull(wfull),
        .wclken(wclken)
    );

    FIFO_RD #(
        .FIFO_DEPTH(FIFO_DEPTH)
    ) fifo_rd_inst (
        .rclk(rclk),
        .rrst_n(rrst_n),
        .rinc(rinc),
        .rq2_wptr(wq2_rptr),
        .rptr(rptr),
        .raddr(raddr),
        .rempty(rempty),
        .rclken(rclken)
    );

    FIFO_MEM_CNTRL #(
        .FIFO_DEPTH(FIFO_DEPTH),
        .FIFO_WIDTH(DATA_WIDTH)
    ) fifo_memory_inst (
        .wclk(wclk),
        .wrst_n(wrst_n),
        .wclken(wclken),
        .waddr(waddr),
        .wdata(wdata),
        .rclken(rclken),
        .raddr(raddr),
        .rdata(rdata)
    );

    DF_SYNC #(
        .NUM_STAGES(2),
        .WIDTH($clog2(FIFO_DEPTH)+1)
    ) df_sync_w2r_inst (
        .clk(rclk),
        .rst_n(rrst_n),
        .unsync_bus(wptr),
        .sync_bus(wq2_rptr)
    );

    DF_SYNC #(
        .NUM_STAGES(2),
        .WIDTH($clog2(FIFO_DEPTH)+1)
    ) df_sync_r2w_inst (
        .clk(wclk),
        .rst_n(wrst_n),
        .unsync_bus(rptr),
        .sync_bus(rq2_wptr)
    );

endmodule
