// lvds_rx_decode_fifo.v
// LVDS 接收后端模块
// - i_lvds_parallel_clk 域：5bit → 10bit 拼接、comma 对齐、8b10b 解码、写 FIFO
// - clk 域：读 FIFO 输出到 PS 侧
// - ko==0 的数据字节写入 FIFO，K 码（训练码）不写入

module lvds_rx_decode_fifo (
    input               clk,
    input               rst_n,
    input               i_data_rd_en,        // reserved
    input               i_lvds_parallel_clk,
    input       [4:0]   i_lvds_rx_data,
    output      [7:0]   o_data,
    output              o_data_dv
);

    // K28.5 encoded values produced by encode_8b10b
    // encode_8b10b outputs {j,h,g,f,i,e,d,c,b,a}
localparam [9:0] COMMA_A = 10'b0101111100;  // 对应网上 0011111010
localparam [9:0] COMMA_B = 10'b1010000011;  // 对应网上 1100000101

    // ============================================================
    // LVDS clock domain: 5-bit → 10-bit assembly
    // ============================================================
    reg [4:0]  rx_data_reg;
    reg        byte_sel;          // 0: first 5-bit half, 1: second 5-bit half
    reg [9:0]  rx_10b_word;

    always @(posedge i_lvds_parallel_clk or negedge rst_n) begin
        if (!rst_n) begin
            byte_sel     <= 1'b0;
            rx_data_reg  <= 5'd0;
            rx_10b_word  <= 10'd0;
        end else begin
            byte_sel    <= ~byte_sel;
            rx_data_reg <= i_lvds_rx_data;
                // Sender sends low 5 bits first, then high 5 bits.
                // rx_data_reg holds the low half from previous cycle.
            rx_10b_word <= {rx_data_reg, rx_10b_word[9:5]};
        end
    end

    // ============================================================
    // LVDS clock domain: 20-bit sliding window for comma alignment
    // Only update when a fresh 10-bit word is assembled (byte_sel==1)
    // ============================================================
    reg [19:0] shift_reg;

    always @(posedge i_lvds_parallel_clk or negedge rst_n) begin
        if (!rst_n)
            shift_reg <= 20'd0;


        else
            shift_reg <= {i_lvds_rx_data, shift_reg[19:5]};   // 每拍推进 5bit, 记录到达顺序
    end

    // ============================================================
    // LVDS clock domain: comma detection & alignment
    // All actions gated by byte_sel: one 10-bit word per 2 clocks
    // ============================================================
    reg        aligned;
    reg [3:0]  align_offset;
    reg [9:0]  lvds_rx_data;

    always @(posedge i_lvds_parallel_clk or negedge rst_n) begin
        if (!rst_n) begin
            aligned      <= 1'b0;
            align_offset <= 4'd0;
            lvds_rx_data <= 10'd0;
        end else if (byte_sel) begin
            if (!aligned) begin
                // Search comma in 20-bit window
                     if (shift_reg[19:10] == COMMA_A || shift_reg[19:10] == COMMA_B) begin align_offset <= 4'd10; aligned <= 1'b1; end
                else if (shift_reg[18:9]  == COMMA_A || shift_reg[18:9]  == COMMA_B) begin align_offset <= 4'd9;  aligned <= 1'b1; end
                else if (shift_reg[17:8]  == COMMA_A || shift_reg[17:8]  == COMMA_B) begin align_offset <= 4'd8;  aligned <= 1'b1; end
                else if (shift_reg[16:7]  == COMMA_A || shift_reg[16:7]  == COMMA_B) begin align_offset <= 4'd7;  aligned <= 1'b1; end
                else if (shift_reg[15:6]  == COMMA_A || shift_reg[15:6]  == COMMA_B) begin align_offset <= 4'd6;  aligned <= 1'b1; end
                else if (shift_reg[14:5]  == COMMA_A || shift_reg[14:5]  == COMMA_B) begin align_offset <= 4'd5;  aligned <= 1'b1; end
                else if (shift_reg[13:4]  == COMMA_A || shift_reg[13:4]  == COMMA_B) begin align_offset <= 4'd4;  aligned <= 1'b1; end
                else if (shift_reg[12:3]  == COMMA_A || shift_reg[12:3]  == COMMA_B) begin align_offset <= 4'd3;  aligned <= 1'b1; end
                else if (shift_reg[11:2]  == COMMA_A || shift_reg[11:2]  == COMMA_B) begin align_offset <= 4'd2;  aligned <= 1'b1; end
                else if (shift_reg[10:1]  == COMMA_A || shift_reg[10:1]  == COMMA_B) begin align_offset <= 4'd1;  aligned <= 1'b1; end
                else if (shift_reg[9:0]   == COMMA_A || shift_reg[9:0]   == COMMA_B) begin align_offset <= 4'd0;  aligned <= 1'b1; end
                else begin
                    aligned      <= 1'b0;
                    align_offset <= 4'd0;
                end
            end

            // Extract aligned 10-bit word once locked
            if (aligned) begin
                case (align_offset)
                    4'd10: lvds_rx_data <= shift_reg[19:10];
                    4'd9:  lvds_rx_data <= shift_reg[18:9];
                    4'd8:  lvds_rx_data <= shift_reg[17:8];
                    4'd7:  lvds_rx_data <= shift_reg[16:7];
                    4'd6:  lvds_rx_data <= shift_reg[15:6];
                    4'd5:  lvds_rx_data <= shift_reg[14:5];
                    4'd4:  lvds_rx_data <= shift_reg[13:4];
                    4'd3:  lvds_rx_data <= shift_reg[12:3];
                    4'd2:  lvds_rx_data <= shift_reg[11:2];
                    4'd1:  lvds_rx_data <= shift_reg[10:1];
                    4'd0:  lvds_rx_data <= shift_reg[9:0];
                    default: lvds_rx_data <= shift_reg[19:10];
                endcase
            end
        end
    end

    // ============================================================
    // LVDS clock domain: 8b10b decode
    // ============================================================
    wire [8:0] decode_dataout;
    wire       decode_dispout;
    reg        dispin;

    // Running disparity: dispout of current cycle → dispin of next cycle
    // 极性必须和 lvds_rx_data 在同一条沿上递进(每字一次)。若每拍都更新,
    // 每个字的第二拍会用该字自己的输出极性去解码同一个字。
    always @(posedge i_lvds_parallel_clk or negedge rst_n) begin
        if (!rst_n)
            dispin <= 1'b0;
        else if (byte_sel)
            dispin <= decode_dispout;
    end

    decode_8b10b decode_8b10b_inst0 (
        .datain   (lvds_rx_data),
        .dispin   (dispin),
        .dataout  (decode_dataout),
        .dispout  (decode_dispout),
        .code_err (),
        .disp_err ()
    );

    wire       ko           = decode_dataout[8];
    wire [7:0] decoded_byte = decode_dataout[7:0];

    // ============================================================
    // LVDS clock domain: write valid data bytes into FIFO
    // Only evaluate when a new 10-bit word is ready (byte_sel==1)
    // ============================================================
    reg        wr_en;
    reg [7:0]  wr_fifo_data;

    always @(posedge i_lvds_parallel_clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_en        <= 1'b0;
            wr_fifo_data <= 8'd0;
        end else begin
            // Only write when aligned, new word available, and current word is a data word (ko==0)
            wr_en        <= byte_sel && aligned && !ko;
            wr_fifo_data <= decoded_byte;
        end
    end

    // ============================================================
    // PS clock domain: read FIFO
    // ============================================================
    wire [7:0] rd_fifo_data;
    wire       empty;
    reg        rd_en;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            rd_en <= 1'b0;
        else
            rd_en <= !empty;   // continuously read when data available
    end

    assign o_data    = rd_fifo_data;
    assign o_data_dv = rd_en;

    // ============================================================
    // FIFO instance
    // ============================================================
    fifo_generator_0 lvds_rx_fifo_inst (
        .rst         (~rst_n),
        .wr_clk      (i_lvds_parallel_clk),
        .rd_clk      (clk),
        .din         (wr_fifo_data),
        .wr_en       (wr_en),
        .rd_en       (rd_en),
        .dout        (rd_fifo_data),
        .full        (),
        .empty       (empty),
        .wr_rst_busy (),
        .rd_rst_busy ()
    );

endmodule
