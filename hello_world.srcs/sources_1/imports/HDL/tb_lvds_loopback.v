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

    // ---- DEBUG 统计量 (必须声明在最后汇总打印之前) ----
    integer st_words   = 0;   // 对齐后组装的字数
    integer st_comma   = 0;   // 其中等于 COMMA_A/B 的字数
    integer st_ko      = 0;   // 解出 K 码的字数
    integer st_wr      = 0;   // 写 FIFO 次数
    integer st_codeerr = 0;   // code_err 拍数
    integer st_disperr = 0;   // disp_err 拍数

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

    // 1. �����ӳٺ��ʱ���ź�
    wire lvds_clk_p_dly;
    wire lvds_clk_n_dly;

    // 2. ���������ӳ� (���� 100MHz ������ 10ns���ӳ� 2.5ns �൱������ 90 ��)
    // ����ʱ���ؾͻ��������ݵ����м�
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
        $timeformat(-9, 3, "ns", 12);   // 时间统一按 ns 打印, 便于和波形对齐
        rst_n = 1'b0;
        start = 1'b0;
        io_reset_rx = 1'b0;
        io_reset_tx = 1'b0;

        // Hold reset for 1ns
        //�ӣ�lvds��ip�˹����ڽ���ģʽ��io-rest�źű�����rst_n�ź�֮���ͷţ���Ȼģ��û�����������������������
        #1000;
        rst_n = 1'b1;
        #1000;
        io_reset_tx = 1'b1;
        #6000;
        //�ȴ�txģ������ȶ���ʱ���ź�����rxģ�鸴λ���֮�����ͷ�rx��io_reset�źţ���Ȼrxģ��û����������
        io_reset_rx = 1'b1;
        // Wait for TX to output training pattern and RX to align
        //����ʱ��ͦ������Ҫ20us����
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
        $display("---- RX 内部统计 (仅统计 aligned 之后) ----");
        $display("组装字数         : %0d", st_words);
        $display("其中 COMMA_A/B   : %0d", st_comma);
        $display("解码出 K 码字数  : %0d", st_ko);
        $display("写 FIFO 次数     : %0d", st_wr);
        $display("code_err 拍数    : %0d", st_codeerr);
        $display("disp_err 拍数    : %0d", st_disperr);
        $display("-------------------------------------------");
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
                $display("ERROR at %0t: #%0d expected 0x%02X (%0d), got 0x%02X (%0d)",
                         $time, rx_cnt, exp_data, exp_data, o_data, o_data);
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


    // ================================================================
    // ============== DEBUG: 收发链路定位用打印 =======================
    // 仅仿真有效。全部通过层次引用观测 DUT 内部信号, 不改动任何逻辑。
    //
    // 阅读说明:
    //   1) always @(posedge clk) 里 $display 打印的是"本拍时钟沿之前"的值,
    //      也就是这一拍逻辑真正拿去做判断的值。
    //   2) [TXW] 发送端"装载新字"的时刻; 从这一拍起依次发出 low5, high5。
    //   3) [ALIGN] 对齐锁定瞬间的 16 拍历史回放, 用来判定 5bit 分组相位。
    //   4) [RXW] 对齐后逐字追踪: 前 8 个字是训练码, start 之后是数据字。
    //
    // 三段判据(从上游到下游逐级二分):
    //   判据1 rx_10b_word 拼出来的字, 对齐前是否为 COMMA_A/B;
    //   判据2 lvds_rx_data 提取出的字, 与 shift_reg 在 align_offset 处的切片是否一致;
    //   判据3 lvds_rx_data 正确但 dec/wr_dat 不对 -> 8b10b 解码或 dispin 极性链。
    // ================================================================
    localparam DBG_HIST       = 16;   // 对齐瞬间回放的历史拍数
    localparam DBG_LOCK_WORDS = 8;    // 对齐后立即追踪的字数(应全是 COMMA)
    localparam DBG_DATA_WORDS = 48;   // start 之后追踪的字数
    localparam DBG_TX_WORDS   = 48;   // 发送端追踪的装载次数

    localparam [9:0] D_COMM_A = 10'b0101111100;
    localparam [9:0] D_COMM_B = 10'b1010000011;

    wire        d_bsel    = u_rx.byte_sel;
    wire        d_aligned = u_rx.aligned;
    wire [3:0]  d_offset  = u_rx.align_offset;
    wire [4:0]  d_chunk_r = u_rx.rx_data_reg;
    wire [9:0]  d_word10  = u_rx.rx_10b_word;
    wire [19:0] d_shift   = u_rx.shift_reg;
    wire [9:0]  d_rxword  = u_rx.lvds_rx_data;
    wire [8:0]  d_dec     = u_rx.decode_dataout;
    wire        d_ko      = u_rx.ko;
    wire        d_dispin  = u_rx.dispin;
    wire        d_wr_en   = u_rx.wr_en;
    wire [7:0]  d_wr_data = u_rx.wr_fifo_data;
    wire        d_codeerr = u_rx.decode_8b10b_inst0.code_err;
    wire        d_disperr = u_rx.decode_8b10b_inst0.disp_err;
    wire        d_iscomma = (d_rxword == D_COMM_A) || (d_rxword == D_COMM_B);

    reg [4:0]  h_chunk   [0:DBG_HIST-1];
    reg [4:0]  h_chunk_r [0:DBG_HIST-1];
    reg        h_bsel    [0:DBG_HIST-1];
    reg [9:0]  h_word10  [0:DBG_HIST-1];
    reg [19:0] h_shift   [0:DBG_HIST-1];

    reg     dbg_locked   = 1'b0;
    reg     dbg_started  = 1'b0;
    integer dbg_lock_cnt = 0;
    integer dbg_data_cnt = 0;
    integer i;

    reg start_seen = 1'b0;
    always @(posedge clk) if (start) start_seen <= 1'b1;

    // ---------------- RX 侧: 对齐回放 + 逐字追踪 ----------------
    always @(posedge rx_clk_div_out) begin
        // 1) 历史采样 (阻塞赋值, 单块内保证先后顺序)
        for (i = DBG_HIST-1; i > 0; i = i - 1) begin
            h_chunk  [i] = h_chunk  [i-1];
            h_chunk_r[i] = h_chunk_r[i-1];
            h_bsel   [i] = h_bsel   [i-1];
            h_word10 [i] = h_word10 [i-1];
            h_shift  [i] = h_shift  [i-1];
        end
        h_chunk  [0] = rx_raw_data;
        h_chunk_r[0] = d_chunk_r;
        h_bsel   [0] = d_bsel;
        h_word10 [0] = d_word10;
        h_shift  [0] = d_shift;

        // 2) 对齐锁定瞬间: 回放历史 + 判据提示
        if (d_aligned && !dbg_locked) begin
            dbg_locked   = 1'b1;
            dbg_lock_cnt = DBG_LOCK_WORDS;
            $display("");
            $display("########## [ALIGN] t=%0t  align_offset=%0d ##########", $time, d_offset);
            $display("  [0]=最新一拍, 编号越大越早; chunk=sent5, chunk_r=prev5");
            $display("  [i]  bsel  chunk  chunk_r   rx_10b_word   shift_reg[19:0]");
            for (i = DBG_HIST-1; i >= 0; i = i - 1)
                $display("  [%2d]   %b   %b   %b    %b    %b", i, h_bsel[i],
                         h_chunk[i], h_chunk_r[i], h_word10[i], h_shift[i]);
            $display("  判据1: bsel=1 拍的 rx_10b_word 应等于 COMMA_A=%b / COMMA_B=%b",
                     D_COMM_A, D_COMM_B);
            $display("         若始终不等于 -> 5bit 分组相位错: 每个 10bit 的两半来自不同的字,");
            $display("         此时 shift_reg 不是连续比特流, 任何切片都拼不出正确字(需 bitslip)");
            $display("  判据2: rx_10b_word 正确而 lvds_rx_data 不对 -> align_offset 切片/提取路径问题");
            $display("  判据3: lvds_rx_data 正确而 dec/wr_dat 不对 -> 8b10b 解码或 dispin 极性链问题");
            $display("###############################################################");
            $display("");
        end

        // 3) start 触发后切换到数据阶段追踪
        if (start_seen && !dbg_started && d_aligned) begin
            dbg_started  = 1'b1;
            dbg_lock_cnt = 0;
            dbg_data_cnt = DBG_DATA_WORDS;
            $display("########## [DBG] start 已触发, 开始追踪数据字 ##########");
        end

        // 4) 逐字追踪
        if (d_aligned && d_bsel && (dbg_lock_cnt > 0 || dbg_data_cnt > 0)) begin
            if (dbg_lock_cnt > 0) dbg_lock_cnt = dbg_lock_cnt - 1;
            else                  dbg_data_cnt = dbg_data_cnt - 1;
            $display("[RXW] t=%0t off=%0d rxword=%b(%h)%s dec=%h ko=%b dispin=%b code_err=%b wr_en=%b wr_dat=%h",
                     $time, d_offset, d_rxword, d_rxword,
                     d_iscomma ? " COMMA" : "      ",
                     d_dec, d_ko, d_dispin, d_codeerr, d_wr_en, d_wr_data);
        end
    end

    // ---------------- 统计: 对齐之后的字级质量 ----------------
    always @(posedge rx_clk_div_out) begin
        if (d_aligned && d_bsel) begin
            st_words = st_words + 1;
            if (d_iscomma) st_comma = st_comma + 1;
            if (d_ko)      st_ko    = st_ko    + 1;
        end
        if (d_wr_en)   st_wr      = st_wr      + 1;
        if (d_codeerr) st_codeerr = st_codeerr + 1;
        if (d_disperr) st_disperr = st_disperr + 1;
    end

    // ---------------- TX 侧: 装载顺序追踪(与 RX 对照) ----------------
    reg [9:0] tx_eo_q = 10'd0;
    integer   tx_left = DBG_TX_WORDS;

    always @(posedge clk_20m) begin
        if ((u_tx.encode_data_out !== tx_eo_q) && (tx_left > 0) && (u_tx.state == 3'b010)) begin
            tx_left = tx_left - 1;
            $display("[TXW] t=%0t 装载新字 enc=%b(%h)  先发low5=%b 后发high5=%b",
                     $time, u_tx.encode_data_out, u_tx.encode_data_out,
                     u_tx.encode_data_out[4:0], u_tx.encode_data_out[9:5]);
        end
        tx_eo_q = u_tx.encode_data_out;
    end

endmodule
