#ifndef _AXI_DMA_H_
#define _AXI_DMA_H_

#include "xparameters.h"
#include "xscugic.h"
#include "xil_printf.h"
#include "xaxidma.h"


int axi_dma_init();
int axi_dma_start(u32 length);
void rx_intr_handler(void *callback);
int dma_setup_intr_system(XScuGic * IntcInstancePtr);

void check_data();

void xadc_stream_init(u32 length);
void xadc_stream_start();
void xadc_stream_stop();

#endif /* _AXI_DMA_H_ */
