`timescale 1ns/1ps

module ASYNC_FIFO_tb;

    // Parameters
    parameter DATA_WIDTH = 8;
    parameter FIFO_DEPTH = 16;
    parameter WCLK_PERIOD = 10;  // 100 MHz
    parameter RCLK_PERIOD = 25;  // 40 MHz

    // DUT signals
    reg                   wclk, wrst_n, winc;
    reg  [DATA_WIDTH-1:0] wdata;
    wire                  wfull, wclken;
    wire [$clog2(FIFO_DEPTH)-1:0] waddr;

    reg                   rclk, rrst_n, rinc;
    wire [DATA_WIDTH-1:0] rdata;
    wire                  rempty, rclken;
    wire [$clog2(FIFO_DEPTH)-1:0] raddr;

    // DUT instantiation
    ASYNC_FIFO #(
        .DATA_WIDTH(DATA_WIDTH),
        .FIFO_DEPTH(FIFO_DEPTH)
    ) DUT (
        .wclk(wclk),
        .wrst_n(wrst_n),
        .winc(winc), 
        .wdata(wdata),
        .wfull(wfull), 
        .waddr(waddr), 
        .wclken(wclken),

        .rclk(rclk), 
        .rrst_n(rrst_n),
        .rinc(rinc), 
        .rdata(rdata),
        .rempty(rempty), 
        .raddr(raddr), 
        .rclken(rclken)
    );

    // Clock generation
    initial begin
        wclk = 0;
        forever #(WCLK_PERIOD/2) wclk = ~wclk;
    end

    initial begin
        rclk = 0;
        forever #(RCLK_PERIOD/2) rclk = ~rclk;
    end

    // Reset Test stimulus
    initial begin
        apply_reset();
    end

    // Write Test stimulus
    initial begin : WRITE_PROCESS

        // IDLE time
        #(25*WCLK_PERIOD);
        winc = 1;

        // write and read at the same time
        repeat(20) write_word($random);
        winc = 0; // Stop writing
        #(10*WCLK_PERIOD);


        // IDLE time
        #(30*WCLK_PERIOD);

        // write only
        winc = 1;   
        repeat(20) write_word($random);

        // IDLE time
        #(20*WCLK_PERIOD);

        // read only  
        winc = 0; // Stop writing  
        #(20*WCLK_PERIOD);

    end

    // Read Test stimulus
    initial begin : READ_PROCESS
        // IDLE time
        #(10*RCLK_PERIOD);
        rinc = 1;

        // write and read at the same time
        repeat(20) read_word();
        @(negedge rclk);
        rinc = 0; // Stop reading

        #(6*RCLK_PERIOD); 



        // IDLE time
        #(8*RCLK_PERIOD);
        rinc = 0; // Stop reading

        // Write only
        @(negedge rclk);
        rinc = 0; // Stop reading
        #(8*RCLK_PERIOD);

        
        // IDLE time
        #(3*RCLK_PERIOD);
        @(posedge rclk);

        // Read only
        rinc = 1;
        repeat(20) read_word();

        $stop;
    end

    // Tasks
    task apply_reset;
        begin
            wrst_n = 0;
            rrst_n = 0;
            winc   = 0;
            rinc   = 0;
            wdata  = 0;
            #(2*RCLK_PERIOD);
            wrst_n = 1;
            rrst_n = 1;
            rinc = 1;
        end
    endtask

    // Write one word into FIFO
    task write_word(input [DATA_WIDTH-1:0] din);
        begin
                winc  = 1;
                wdata = din;
                #WCLK_PERIOD;
        end
    endtask

    // Read one word from FIFO
    task read_word;
        begin
                #RCLK_PERIOD;
        end
    endtask

endmodule
