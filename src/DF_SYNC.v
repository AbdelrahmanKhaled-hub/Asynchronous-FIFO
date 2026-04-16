module DF_SYNC #(
    parameter NUM_STAGES = 2,
    parameter WIDTH      = 4
)(
    input  wire             clk,
    input  wire             rst_n,
    input  wire [WIDTH-1:0] unsync_bus,
    output wire [WIDTH-1:0] sync_bus
);

    // Multi-stage synchronizer registers for bus
    reg [WIDTH-1:0] Dff_Q [NUM_STAGES-1:0];

    integer i;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (i = 0; i < NUM_STAGES; i = i + 1)
                Dff_Q[i] <= {WIDTH{1'b0}};
        end else begin
            Dff_Q[0] <= unsync_bus; // First stage samples async bus
            for (i = 1; i < NUM_STAGES; i = i + 1)
                Dff_Q[i] <= Dff_Q[i-1];
        end
    end

    // Last stage output
    assign sync_bus = Dff_Q[NUM_STAGES-1];

endmodule
