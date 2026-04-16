module FIFO_MEM_CNTRL #(
    parameter FIFO_DEPTH = 16,
    parameter FIFO_WIDTH = 8
)(
    input  wire                          wclk,
    input  wire                          wrst_n,
    input  wire                          wclken,
    input  wire                          rclken,
    input  wire [$clog2(FIFO_DEPTH)-1:0] waddr,
    input  wire [$clog2(FIFO_DEPTH)-1:0] raddr,
    input  wire [FIFO_WIDTH-1:0]         wdata,
    output wire [FIFO_WIDTH-1:0]         rdata
);

    integer i;

    // Register File (dual-port RAM)
    reg [FIFO_WIDTH-1:0] FIFO [FIFO_DEPTH-1:0];

    // WRITE logic
    always @(posedge wclk or negedge wrst_n) begin
        if (!wrst_n) begin
            for (i = 0; i < FIFO_DEPTH; i = i + 1)
                FIFO[i] <= 0;
        end else if (wclken) begin
            FIFO[waddr] <= wdata;
        end
    end

    // READ logic 
    assign rdata = (rclken) ? FIFO[raddr] : 0;

endmodule
