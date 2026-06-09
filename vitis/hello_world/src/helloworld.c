
#include "axi_dma/axi_dma.h"
#include "xil_exception.h"
#include "xscugic.h"
#include <stdio.h>
#include "platform.h"
#include "xil_printf.h"
#include "sys_intr/sys_intr.h"
#include "xil_io.h"
#define DMA_TRANSFER_LENGTH 1024  //定义DMA传输长度


extern volatile int rx_done;
extern volatile int error;
static XScuGic Intc;              //GIC

int main()
{

    print("Hello World\n\r");
    axi_dma_init();
    Init_Intr_System(&Intc);       // 初始化中断控制器
    Setup_Intr_Exception(&Intc);   // 启用来自硬件的中断
    dma_setup_intr_system(&Intc);  //建立DMA中断系统

    axi_dma_start(DMA_TRANSFER_LENGTH * 2);  //启动DMA传输，传输长度为

    xadc_stream_init(DMA_TRANSFER_LENGTH);  //初始化XADC流式传输，传输长度为DMA_TRANSFER_LENGTH

    xadc_stream_start();

    while(1) {
        if (rx_done) {
            print("DMA transfer completed successfully\n\r");
            break;
        }
        if (error) {
            print("DMA transfer error occurred\n\r");
            break;
        }
    }
}
