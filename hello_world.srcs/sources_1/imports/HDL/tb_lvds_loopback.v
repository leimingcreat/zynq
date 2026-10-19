// tb_lvds_loopback.v
// Top-level testbench for LVDS encode/decode loopback test with real LVDS IP
//
// Clocks:
//   clk                   : 50MHz  (PS side / FIFO read clock)
//   clk_100m              : 100MHz (LVDS serial bit clock)
//   clk_20m               : 20MHz  (LVDS parallel clock, generated in TB)
//   lvds_rx.clk_div_out   : 20MHz  (LVDS parallel clock, recovered by RX IP)
//
// Data path:
//   u_tx.lvds_tx_data[4:0]
//      -> lvds_tx.data_out_from_device[4:0]
//      -> lvds_tx.data_out_to_pins_p/n  (loopback)
//      -> lvds_rx.data_in_from_pins_p/n
//      -> lvds_rx.data_in_to_device[4:0]
//      -> u_rx.i_lvds_rx_data[4:0]

`timescale 1ns / 1ps

module tb_lvds_loopback;

    // ----------------------------------------------------------------
    // Clock parameters
    // ----------------------------------------------------------------
    localparam CLK_PERIOD_NS              = 20;    // 50MHz
    localparam LVDS_FAST_PERIOD_NS        = 10;    // 100MHz
    localparam LVDS_PARALLEL_PERIOD_NS    = 50;    // 20MHz

    // ----------------------------------------------------------------
    // Signals
    // ----------------------------------------------------------------
    reg              clk;
    reg              clk_100m;
    reg              clk_20m;
    reg              rst_n; 
    reg              io_reset_tx; 
    reg              io_reset_rx;
    reg              start;

    wire [4:0]       tx_raw_data;
    wire [4:0]       rx_raw_data;

    wire [0:0]       lvds_data_p;
    wire [0:0]       lvds_data_n;
    wire             lvds_clk_p;
    wire             lvds_clk_n;

    wire             rx_clk_div_out;

    wire [7:0]       o_data;
    wire             o_data_dv;

    // ----------------------------------------------------------------
    // DUT: data prepare + encode
    // ----------------------------------------------------------------
    lvds_tx_encode_fifo u_tx (
        .clk                 (clk),
        .rst_n               (rst_n),
        .start               (start),
        .i_lvds_parallel_clk (clk_20m),
        .lvds_tx_data        (tx_raw_data)
    );

    // ----------------------------------------------------------------
    // DUT: LVDS TX IP (OSERDES)
    // ----------------------------------------------------------------
    lvds_tx u_lvds_tx (
        .data_out_from_device (tx_raw_data),
        .data_out_to_pins_p   (lvds_data_p),
        .data_out_to_pins_n   (lvds_data_n),
        .clk_to_pins_p        (lvds_clk_p),
        .clk_to_pins_n        (lvds_clk_n),
        .clk_in               (clk_100m),
        .clk_div_in           (clk_20m),
        .clk_reset            (~rst_n),
        .io_reset             (~io_reset_tx)
    );

    // ----------------------------------------------------------------
    // DUT: LVDS RX IP (ISERDES)
    // ----------------------------------------------------------------

    // 1. 定义延迟后的时钟信号
    wire lvds_clk_p_dly;
    wire lvds_clk_n_dly;

    // 2. 加上相移延迟 (假设 100MHz 周期是 10ns，延迟 2.5ns 相当于相移 90 度)
    // 这样时钟沿就会落在数据的正中间
    assign #2.5 lvds_clk_p_dly = lvds_clk_p;
    assign #2.5 lvds_clk_n_dly = lvds_clk_n;
    
    lvds_rx u_lvds_rx (
        .data_in_from_pins_p  (lvds_data_p),
        .data_in_from_pins_n  (lvds_data_n),
        .data_in_to_device    (rx_raw_data),
        .bitslip              (1'b0),
        .clk_in_p             (lvds_clk_p_dly ),
        .clk_in_n             (lvds_clk_n_dly),
        .clk_div_out          (rx_clk_div_out),
        .clk_reset            (~rst_n),
        .io_reset             (~io_reset_rx)
    );

    // ----------------------------------------------------------------
    // DUT: decode + FIFO
    // ----------------------------------------------------------------
    lvds_rx_decode_fifo u_rx (
        .clk                 (clk),
        .rst_n               (rst_n),
        .i_data_rd_en        (1'b1),
        .i_lvds_parallel_clk (rx_clk_div_out),
        .i_lvds_rx_data      (rx_raw_data),
        .o_data              (o_data),
        .o_data_dv           (o_data_dv)
    );

    // ----------------------------------------------------------------
    // Clock generation
    // ----------------------------------------------------------------
    initial begin
        clk = 1'b0;
        forever #(CLK_PERIOD_NS / 2) clk = ~clk;
    end

    initial begin
        clk_100m = 1'b0;
        forever #(LVDS_FAST_PERIOD_NS / 2) clk_100m = ~clk_100m;
    end

    initial begin
        clk_20m = 1'b0;
        forever #(LVDS_PARALLEL_PERIOD_NS / 2) clk_20m = ~clk_20m;
    end

    // ----------------------------------------------------------------
    // Stimulus
    // ----------------------------------------------------------------
    initial begin
        rst_n = 1'b0;
        start = 1'b0;
        io_reset_rx = 1'b0;
        io_reset_tx = 1'b0;

        // Hold reset for 1ns
        //坑：lvds的ip核工作在接收模式，io-rest信号必须在rst_n信号之后释放，不然模块没法正常工作，不会输出数据
        #1000;
        rst_n = 1'b1;
        #1000;
        io_reset_tx = 1'b1;
        #6000;
        //等待tx模块产生稳定的时钟信号驱动rx模块复位完成之后再释放rx的io_reset信号，不然rx模块没法正常工作
        io_reset_rx = 1'b1;
        // Wait for TX to output training pattern and RX to align
        //对齐时间挺长的需要20us好像
        repeat(3000) @(posedge clk);

        // Pulse start to trigger TX sending 0~255
        @(posedge clk);
        start <= 1'b1;
        @(posedge clk);
        start <= 1'b0;

        // Wait enough time for 256 bytes to be transmitted and read back
        // 256 data words * 2 parallel clocks * 50ns = 25.6us, plus alignment/FIFO latency
        #80000;

        // Test summary
        $display("================================================");
        $display("Test finished at time %0t", $time);
        $display("Total received bytes : %0d", rx_cnt);
        $display("Total errors         : %0d", error_cnt);
        if (error_cnt == 0 && rx_cnt == 256)
            $display("RESULT : PASSED");
        else
            $display("RESULT : FAILED");
        $display("================================================");

        $finish;
    end

    // ----------------------------------------------------------------
    // Checker
    // ----------------------------------------------------------------
    reg [7:0]  exp_data;
    reg [8:0]  rx_cnt;
    reg [8:0]  error_cnt;

    initial begin
        exp_data   = 8'd0;
        rx_cnt     = 9'd0;
        error_cnt  = 9'd0;
    end

    always @(posedge clk) begin
        if (o_data_dv) begin
            if (o_data !== exp_data) begin
                $display("ERROR at %0t: expected 0x%02X (%0d), got 0x%02X (%0d)",
                         $time, exp_data, exp_data, o_data, o_data);
                error_cnt <= error_cnt + 1'b1;
            end
            rx_cnt    <= rx_cnt + 1'b1;
            exp_data  <= exp_data + 1'b1;
        end
    end

    // Optional: timeout watchdog
    initial begin
        #300000;
        $display("TIMEOUT: simulation did not finish in expected time.");
        $finish;
    end

endmodule
