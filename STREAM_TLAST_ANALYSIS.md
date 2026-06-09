# Stream TLAST 模块工作异常分析报告

## 问题现象

- PS 端通过 AXI-Lite 写 `start` 寄存器（偏移 `0x00`）值为 `1` → 有效，stream 能启动
- PS 端通过 AXI-Lite 写 `count` 寄存器（偏移 `0x04`）值为 `1024` → **无效**，ILA 抓取 `count_count_o` 信号始终为 `0`
- 软件读回验证：`Xil_In32(base + 0x04)` 返回 `0x00000000`（期望 `0x00000400`）

## 系统架构

```
PS (ARM Cortex-A9)                 PL (FPGA)
┌──────────────┐     AXI-Lite      ┌─────────────────────────┐
│  Xil_Out32() ├──────────────────►│ axi_stream_tlaster_     │
│              │   base=0x43C00000 │ wrapper                 │
│  Xil_In32()  │                   │                         │
└──────────────┘                   │ ┌─ start_reg (offset 0) │
                                   │ ├─ count_reg (offset 4) │
                                   │ └───────────────────────┤
                                   │   start_start_en_o ────►│
                                   │   count_count_o[24:0] ─►│
                                   └───────────┬─────────────┘
                                               │
                                   ┌───────────▼─────────────┐
                                   │ stream_tlaster          │
                                   │  start ──► FSM trigger  │
                                   │  count ──► TLAST compare│
                                   └─────────────────────────┘
```

两个 IP 在 Block Design 中独立存在：
- `axi_stream_tlaster_w_0`：AXI-Lite → 寄存器 的封装
- `stream_tlaster_0`：AXI-Stream 流控状态机

`start_start_en_o` 和 `count_count_o` 通过 Block Design 连线传递。

---

## 根因：AXI 地址位映射错误

### 原始代码（有问题）

```verilog
// axi_stream_tlaster_wrapper.v（原始）
input   wire [2:2] awaddr,    // ⚠️ 只有 1 bit（地址位 2）
input   wire [2:2] araddr,

// 写解码
case (wr_adr_d0[2:2])
1'b0:  // → start 寄存器
1'b1:  // → count 寄存器
endcase
```

ADDR_WIDTH = 1，地址总线宽度仅 1 bit（bit 2）。

### 问题机制

Vivado AXI Interconnect 将 PS 发出的 32-bit 字节地址映射到 slave 的 1-bit 地址端口时，**实际映射到该端口上的地址位是不确定的**——取决于 Vivado 版本和 smartconnect 的实现：

| PS 写地址 | 字节偏移 | 期望 awaddr[2] | 如果 interconnect 映射的是 bit 0 |
|-----------|----------|:---:|:---:|
| `0x43C00000` | `0x00` | `0` | **`0`** |
| `0x43C00004` | `0x04` | `1` | **`0`** ← 错误！ |

如果 interconnect 将**字节地址 bit 0**（而非 bit 2）连接到 wrapper 的 `awaddr[2]` 端口，则两次写操作的地址对 wrapper 来说完全相同（都是 `0`），全部被路由到 **start 寄存器**。

### 为什么 start 看起来"有效"而 count "无效"

两次 AXI 写都进入了 `start` 寄存器的处理路径：

```verilog
// start 寄存器：只捕获 wr_dat_d0[0]
start_start_en_reg <= wr_dat_d0[0];
```

| C 代码调用 | 写入值（32-bit） | 实际目标 | `data[0]` | 效果 |
|---|---|---|---|---|
| `xadc_stream_init(1024)` | `0x00000400` | **start**（错） | `0` | start 保持 0，无脉冲，无可见效果 |
| `xadc_stream_start()` | `0x00000001` | start（对） | `1` | start 产生 1 周期脉冲，触发 FSM ✅ |

因为 `1024` 的 bit 0 是 `0`，所以写 1024 到 start 寄存器等价于写 0，没有任何可观察的效果。

**count 寄存器从未被实际写入**，始终保持复位值 `0`，ILA 抓到的自然也是 `0`。

---

## 修复方案：扩展地址总线到 2 bits

### 修改后的代码

```verilog
// axi_stream_tlaster_wrapper.v（修复后）
input   wire [3:2] awaddr,    // 2 bits（地址位 [3:2]）
input   wire [3:2] araddr,

// 写解码
case (wr_adr_d0[3:2])
2'b00:  // → start 寄存器（偏移 0x00）
2'b01:  // → count 寄存器（偏移 0x04）
default: // → 无操作
endcase
```

ADDR_WIDTH 从 1 改为 2。

### 为什么 2 bits 能彻底解决

偏移 `0x00` 和 `0x04` 的差值是 4，无论 Vivado 传过来的是**字节地址**还是**字地址**，`bits[3:2]` 的值一定不同：

| 偏移 | 字节地址 bits[3:2] | 字地址 bits[1:0] | 解码 |
|---|---|---|---|
| `0x00` | `00` | `00` | `2'b00` → start |
| `0x04` | `01` | `01` | `2'b01` → count |

2 bits 下，增量 4 必然改变 `[3:2]` 中至少一位，寄存器区分 100% 可靠。

---

## 修改的文件清单

| 文件 | 改动内容 |
|---|---|
| `hello_world.srcs/sources_1/imports/Desktop/axi_stream_tvalid_wrapper.v` | 地址端口 `[2:2]`→`[3:2]`（6处），初始化 `1'b0`→`2'b00`，case 值 `1'b0/1'b1`→`2'b00/2'b01` |
| `hello_world.srcs/.../synth/system_axi_stream_tlaster_w_0_0.v` | 同上 + `ADDR_WIDTH 1`→`ADDR_WIDTH 2` |
| `hello_world.srcs/.../sim/system_axi_stream_tlaster_w_0_0.v` | 同上 + `ADDR_WIDTH 1`→`ADDR_WIDTH 2` |

---

## 附：C 代码建议优化

`vitis/hello_world/src/helloworld.c` 中的调用顺序存在问题：

```c
// ❌ 原代码
xadc_stream_init(DMA_TRANSFER_LENGTH);
xadc_stream_start();
xadc_stream_stop();                          // 多余——start 会自动清零，且 FSM 无 stop 机制
axi_dma_start(DMA_TRANSFER_LENGTH * 2);      // 顺序错误——DMA 应在 stream 之前启动

// ✅ 建议改为
axi_dma_start(DMA_TRANSFER_LENGTH * 2);      // ① DMA 先准备好
xadc_stream_init(DMA_TRANSFER_LENGTH);       // ② 配 count
xadc_stream_start();                         // ③ 最后触发
// xadc_stream_stop() 删除
```

---

## 两个寄存器的关键行为差异（备忘）

| 特性 | start 寄存器 | count 寄存器 |
|---|---|---|
| 偏移 | `0x00` | `0x04` |
| 捕获位 | `wr_dat_d0[0]` | `wr_dat_d0[24:0]` |
| 保持行为 | **自动清零**（非写入周期强制归 0） | **锁存保持**（无 else 分支） |
| 实质 | 单周期脉冲（trigger） | 持久配置值 |
| 用途 | 触发 FSM IDLE→RUNNING | 控制 TLAST 产生时机 |

---

## 验证步骤

1. Vivado 中 Reset Output Products → Generate Output Products → Generate Bitstream
2. Export Hardware（含 bitstream）到 Vitis
3. Vitis 中更新 BSP，重新编译
4. 运行后通过 `Xil_In32` 读回 count 寄存器，确认值正确
5. 用 ILA 观察 `count_count_o[24:0]` 和 `valid_count[24:0]`，确认 TLAST 在预期位置产生
