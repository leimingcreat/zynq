// GPIO反转模块 - LED闪烁控制
// 主时钟: 104MHz, 闪烁频率: 1Hz (每0.5s翻转一次)
module led_blink (
    input  wire clk,      // 104MHz 主时钟
    input  wire rst_n,    // 异步复位, 低有效
    output reg  led       // LED输出
);

    // 104MHz / 2 = 52,000,000 个周期为半个闪烁周期
    // 26位计数器足够 (2^26 = 67,108,864 > 52,000,000)
    localparam HALF_PERIOD = 26'd52_000_000;

    reg [25:0] counter;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            counter <= 26'd0;
            led     <= 1'b0;
        end else begin
            if (counter >= HALF_PERIOD - 1) begin
                counter <= 26'd0;
                led     <= ~led;
            end else begin
                counter <= counter + 26'd1;
            end
        end
    end

endmodule
