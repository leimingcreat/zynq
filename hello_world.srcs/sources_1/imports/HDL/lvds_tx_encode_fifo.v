// lvds_tx_encode_fifo.v
// LVDS发送数据准备模块
// - 检测start上升沿, 在clk域生成0-255顺序数据写入FIFO
// - 读端FSM在i_lvds_parallel_clk域: IDLE发K28.5训练码, FIFO非空后按需读数据编码发送
// - FIFO读空后进入DONE（一个周期K28.5分隔符）, 再回IDLE
// - FIFO需配置为First-Word Fall-Through模式

module lvds_tx_encode_fifo (
    input               clk,
    input               rst_n,
    input               start,
    input               i_lvds_parallel_clk,
    output  [4:0]       lvds_tx_data
);

`include "base.vh"
    // K28.5: data=8'hBC, ki=1 → 9'h1BC
    localparam K28_5 = `K28_5;

    // One-hot state encoding
    localparam IDLE         = 3'b001;
    localparam ST_DATA_SEND = 3'b010;
    localparam DONE         = 3'b100;

    // ============================================================
    // Write side (clk domain) — 数据生成 0~255 → FIFO
    // ============================================================
    reg         start_d;
    wire        start_rise = start && !start_d;
    reg         wr_active;
    reg  [7:0]  wr_data_cnt;
    reg         wr_en;
    reg  [7:0]  wr_fifo_data;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            start_d      <= 1'b0;
            wr_active    <= 1'b0;
            wr_data_cnt  <= 8'd0;
            wr_en        <= 1'b0;
            wr_fifo_data <= 8'd0;
        end else begin
            start_d <= start;
            wr_en   <= 1'b0;

            if (start_rise) begin
                wr_active    <= 1'b1;
                wr_data_cnt  <= 8'd1;
                wr_en        <= 1'b1;
                wr_fifo_data <= 8'd0;
            end else if (wr_active) begin
                if (!full) begin
                    wr_en        <= 1'b1;
                    wr_fifo_data <= wr_data_cnt;
                    if (wr_data_cnt == 8'd255)
                        wr_active <= 1'b0;
                    else
                        wr_data_cnt <= wr_data_cnt + 1'b1;
                end
            end
        end
    end

    // ============================================================
    // Read side (i_lvds_parallel_clk domain) — 三段式FSM
    // ============================================================
    reg [2:0]   state, next_state;
    reg         rd_en;
    reg [8:0]   encode_data_in;
    reg         byte_sel;       // 0: 低5位, 1: 高5位
    reg [4:0]   lvds_tx_data_r;
    wire [9:0]  encode_data_out;

    wire [7:0]  rd_fifo_data;
    wire        empty;
    wire        full;

    // ------ Block 1: State register ------
    always @(posedge i_lvds_parallel_clk or negedge rst_n) begin
        if (!rst_n)
            state <= IDLE;
        else
            state <= next_state;
    end

    // ------ Block 2: Next state logic (combinational) ------
    always @(*) begin
        next_state = state;
        case (state)
            IDLE:         if (!empty)                       next_state = ST_DATA_SEND;
            ST_DATA_SEND: if (byte_sel && empty)            next_state = DONE;
            DONE:                                           next_state = IDLE;
            default:                                        next_state = IDLE;
        endcase
    end

    // ------ Block 3: Output logic (sequential, glitch-free) ------
    //先发低5位
    // 10-bit encoded data split into 2 cycles of 5-bit per word: lower half first, upper half second.
    // encode_data_in must stay stable across both halves of a data word.
    always @(posedge i_lvds_parallel_clk or negedge rst_n) begin
        if (!rst_n) begin
            rd_en           <= 1'b0;
            encode_data_in  <= K28_5;
            byte_sel        <= 1'b0;
            lvds_tx_data_r  <= 5'd0;
        end else begin
            rd_en           <= 1'b0;
            byte_sel        <= ~byte_sel;

            // Output cadence shared by all states
            lvds_tx_data_r  <= byte_sel ? encode_data_out[9:5] : encode_data_out[4:0];

            case (state)
                IDLE, DONE: begin
                    // Continuous K28.5 training pattern
                    encode_data_in <= K28_5;
                end

                ST_DATA_SEND: begin
                    if (!byte_sel) begin
                        // First half of the 10-bit word: read FIFO and latch new data.
                        // encode_data_in stays unchanged in the second half, so the same
                        // encoded word drives both low and high 5-bit halves.
                        rd_en          <= 1'b1;
                        encode_data_in <= {1'b0, rd_fifo_data};
                    end
                end
            endcase
        end
    end

    assign lvds_tx_data = lvds_tx_data_r;
    //   -----------------RD状态传递----------------
    reg  dispin;
    wire dispin_next;
    always @(posedge i_lvds_parallel_clk or negedge rst_n) begin
        if (!rst_n) begin
            dispin <= 1'b0;
        end else begin
            //之前没加判断，导致极性的每个并行时钟都变，但是encode_data_in在两个并行时钟周期内保持不变，导致编码器的极性在两个并行时钟周期内不一致
            if(!byte_sel) begin
                dispin <= dispin_next;
            end
            else begin
                dispin <= dispin;
            end
        end
    end
    // ============================================================
    // Sub-modules
    // ============================================================
    encode_8b10b encode_8b10b_inst0 (
        .datain  (encode_data_in),
        .dispin  (dispin),
        .dataout (encode_data_out),
        .dispout (dispin_next)
    );

    
    fifo_generator_0 lvds_tx_fifo_inst (
        .rst         (~rst_n),
        .wr_clk      (clk),
        .rd_clk      (i_lvds_parallel_clk),
        .din         (wr_fifo_data),
        .wr_en       (wr_en),
        .rd_en       (rd_en),
        .dout        (rd_fifo_data),
        .full        (full),
        .empty       (empty),
        .wr_rst_busy (),
        .rd_rst_busy ()
    );

endmodule
