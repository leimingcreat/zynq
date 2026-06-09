#include "axi_dma.h"

#define DMA_DEV_ID             XPAR_AXIDMA_0_DEVICE_ID
#define DMA_BASE_ADDRESS       XPAR_AXIDMA_0_BASEADDR
#define DMA_RX_INTR_ID         XPAR_FABRIC_AXIDMA_0_VEC_ID   //62
//#define DDR_BASE_ADDR          XPAR_PS7_DDR_0_S_AXI_BASEADDR   //0x00100000
//#define RX_BUFFER_BASE         (DDR_BASE_ADDR + 0x1000000)     //0x01100000


#define DDR_BASE_ADDR          XPAR_PS7_DDR_0_S_AXI_BASEADDR   //0x00100000
#define MEM_BASE_ADDR          (DDR_BASE_ADDR + 0x1000000)     //0x01100000
#define RX_BUFFER_BASE         (MEM_BASE_ADDR + 0x00300000)    //0x01400000

//AXI DMA
XAxiDma  AxiDmaInstance;
volatile int error;        //传输出错标志
volatile int rx_done;      //接收完成标志
#define RESET_TIMEOUT_COUNTER  10000    //复位时间

//STREAM_TLAST模块
#define XADC_STREAM_CONT_ADDR      XPAR_AXI_STREAM_TLASTER_W_0_BASEADDR
#define STREAM_START_ADDR_OFFSET   0x00
#define STREAM_CNT_ADDR_OFFSET     0x04


int axi_dma_init()
{
    XAxiDma_Config *CfgPtr;
    int Status;

    CfgPtr = XAxiDma_LookupConfig(DMA_DEV_ID);
    if (!CfgPtr) {
        xil_printf("No config found for %d\r\n", DMA_DEV_ID);
        return XST_FAILURE;
    }

    Status = XAxiDma_CfgInitialize(&AxiDmaInstance, CfgPtr);
    if (Status != XST_SUCCESS) {
        xil_printf("Initialization failed %d\r\n", Status);
        return XST_FAILURE;
    }

    if(XAxiDma_HasSg(&AxiDmaInstance)){
        xil_printf("Device configured as SG mode \r\n");
        return XST_FAILURE;
    }

    xil_printf("AXI DMA initialized successfully\r\n");

    return XST_SUCCESS;
}

void xadc_stream_init(u32 length)
{
    //设置STREAM_TLAST模块的起始地址和传输长度
    Xil_Out32(XADC_STREAM_CONT_ADDR + STREAM_CNT_ADDR_OFFSET, length);

    u32 readback = Xil_In32(XADC_STREAM_CONT_ADDR + STREAM_CNT_ADDR_OFFSET);
    xil_printf("Count register readback: 0x%08x (expected 0x%08x)\r\n", readback);


}

void xadc_stream_start()
{
    //启动STREAM_TLAST模块
    Xil_Out32(XADC_STREAM_CONT_ADDR + STREAM_START_ADDR_OFFSET, 0x01);
    u32 start_rb = Xil_In32(XADC_STREAM_CONT_ADDR + STREAM_START_ADDR_OFFSET);
    xil_printf("Start register readback: 0x%08x\r\n", start_rb);
}

void xadc_stream_stop()
{
    //停止STREAM_TLAST模块
    Xil_Out32(XADC_STREAM_CONT_ADDR + STREAM_START_ADDR_OFFSET, 0x00);
}

void print_dma_status(XAxiDma *axidma_inst)
{
    u32 status_reg;
    u32 base_addr = (u32)axidma_inst->RegBase;
    
    // 读取 RX 通道状态寄存器（偏移 0x34）
    status_reg = Xil_In32(base_addr + 0x34);
    
    xil_printf("\n=== DMA RX Status Register: 0x%08x ===\r\n", status_reg);
    
    // 解析各个错误位
    if (status_reg & 0x00000001)
        xil_printf("  [0] Halted - DMA 已停止\r\n");
    if (status_reg & 0x00000002)
        xil_printf("  [1] Idle - DMA 空闲\r\n");
    if (status_reg & 0x00000004)
        xil_printf("  [2] SGIncld - SG 进行中\r\n");
    if (status_reg & 0x00000008)
        xil_printf("  [3] DMAIntErr - DMA 内部错误\r\n");
    if (status_reg & 0x00000010)
        xil_printf("  [4] DMASlvErr - DMA Slave 错误\r\n");
    if (status_reg & 0x00000020)
        xil_printf("  [5] DMADecErr - DMA 解码错误\r\n");
    if (status_reg & 0x00000040)
        xil_printf("  [6] SGIntErr - SG 内部错误\r\n");
    if (status_reg & 0x00000080)
        xil_printf("  [7] SGSlvErr - SG Slave 错误\r\n");
    if (status_reg & 0x00000100)
        xil_printf("  [8] SGDecErr - SG 解码错误\r\n");
    if (status_reg & 0x00001000)
        xil_printf("  [12] IOCIrq - 完成中断\r\n");
    if (status_reg & 0x00004000)
        xil_printf("  [14] DlyIrq - 延迟中断\r\n");
    if (status_reg & 0x00010000)
        xil_printf("  [16] ErrIrq - 错误中断\r\n");
    
    xil_printf("\r\n");
}

//DMA RX中断处理函数（改进版）
void rx_intr_handler(void *callback)
{
    u32 irq_status;
    int timeout;
    XAxiDma *axidma_inst = (XAxiDma *) callback;

    irq_status = XAxiDma_IntrGetIrq(axidma_inst, XAXIDMA_DEVICE_TO_DMA);
    XAxiDma_IntrAckIrq(axidma_inst, irq_status, XAXIDMA_DEVICE_TO_DMA);

    if ((irq_status & XAXIDMA_IRQ_ERROR_MASK)) {
        error = 1;
        xil_printf("irq_status: 0x%08x\r\n", irq_status);
        print_dma_status(axidma_inst);  // 打印详细状态信息
        xil_printf("XAxiDma error\r\n");
        XAxiDma_Reset(axidma_inst);
        timeout = RESET_TIMEOUT_COUNTER;
        while (timeout) {
            if (XAxiDma_ResetIsDone(axidma_inst))
                break;
            timeout -= 1;
        }
        return;
    }
    
    if ((irq_status & XAXIDMA_IRQ_IOC_MASK))
        rx_done = 1;
}
int axi_dma_start(u32 length)
{
    int Status;
    error = 0;
    Status = XAxiDma_SimpleTransfer(&AxiDmaInstance,(UINTPTR)RX_BUFFER_BASE, length, XAXIDMA_DEVICE_TO_DMA);
    if (Status != XST_SUCCESS) {
        xil_printf("Failed to start DMA transfer\r\n");
        return XST_FAILURE;
    }

    return XST_SUCCESS;
}


//DMA RX中断处理函数
//void rx_intr_handler(void *callback)
//{
//    u32 irq_status;
//    int timeout;
//    XAxiDma *axidma_inst = (XAxiDma *) callback;
//
//    irq_status = XAxiDma_IntrGetIrq(axidma_inst, XAXIDMA_DEVICE_TO_DMA);
//    XAxiDma_IntrAckIrq(axidma_inst, irq_status, XAXIDMA_DEVICE_TO_DMA);
//
//    //Rx出错               0x00004000 /**< Error interrupt */
//    if ((irq_status & XAXIDMA_IRQ_ERROR_MASK)) {
//        error = 1;
//        xil_printf("irq_status: 0x%08x\r\n", irq_status);
//        xil_printf("XAxiDma error\r\n");
//        XAxiDma_Reset(axidma_inst);
//        timeout = RESET_TIMEOUT_COUNTER;
//        while (timeout) {
//            if (XAxiDma_ResetIsDone(axidma_inst))
//                break;
//            timeout -= 1;
//        }
//        return;
//    }
//    //Rx完成     0x00001000 /**< Completion intr */
//    if ((irq_status & XAXIDMA_IRQ_IOC_MASK))
//        rx_done = 1;
//
//    //这行不要有啥影响？
//    //irq_status = XAxiDma_IntrGetIrq(axidma_inst, XAXIDMA_DEVICE_TO_DMA);
//}


//建立DMA中断系统
//  @param   int_ins_ptr是指向XScuGic实例的指针
//  @param   AxiDmaPtr是指向DMA引擎实例的指针
//  @param   rx_intr_id是RX通道中断ID
//  @return：成功返回XST_SUCCESS，否则返回XST_FAILURE
int dma_setup_intr_system(XScuGic * int_ins_ptr)
{
    int status;
    //设置优先级和触发类型
    XScuGic_SetPriorityTriggerType(int_ins_ptr, DMA_RX_INTR_ID, 0xA0, 0x3);

    //为中断设置中断处理函数
    status = XScuGic_Connect(int_ins_ptr, DMA_RX_INTR_ID,
            (Xil_InterruptHandler) rx_intr_handler, &AxiDmaInstance);
    if (status != XST_SUCCESS) {
        return status;
    }
    XScuGic_Enable(int_ins_ptr, DMA_RX_INTR_ID);

    //使能DMA中断
    XAxiDma_IntrEnable(&AxiDmaInstance,XAXIDMA_IRQ_ALL_MASK,XAXIDMA_DEVICE_TO_DMA);

    return XST_SUCCESS;
}


