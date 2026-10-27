

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "xil_types.h"
#include "xparameters.h"
#include "axi_dma/axi_dma.h"
#include "sys_intr/sys_intr.h"
#include "xgpiops.h"
#include "udp_perf_server.h"
#include "netif/xadapter.h"
#include "platform.h"
#include "platform_config.h"
#include "xil_printf.h"
#include "lwip/tcp.h"
#include "lwip/apps/lwiperf.h"
#include "sleep.h"
#include "lwip/priv/tcp_priv.h"
#include "lwip/init.h"
#include "lwip/inet.h"
#include "xil_cache.h"
#include "xil_io.h"


extern volatile int TcpFastTmrFlag;
extern volatile int TcpSlowTmrFlag;

#define DEFAULT_IP_ADDRESS  "192.168.5.10"
#define DEFAULT_IP_MASK     "255.255.255.0"
#define DEFAULT_GW_ADDRESS  "192.168.5.1"

#define KEY_INTR_ID XPAR_PS7_GPIO_0_INTR
#define EMIO_KEY  54


#define DMA_TRANSFER_LENGTH  8190  //定义DMA传输长度


void start_application(void);
void print_app_header(void);
int lwip_udp_init();
#define MAX_PKT_LEN     4096*11      //发送包长度


//函数声明
XGpioPs gpio;                     //GPIO实例
struct netif *netif;
extern u8 *rx_buffer_ptr;
u32 fifo_count = 0;
u8 dma_start_flag = 0;       

struct netif server_netif;

extern volatile int rx_done;
extern volatile int error;
static XScuGic Intc;              //GIC
extern void* lwiperf_start_tcp_server_default(lwiperf_report_fn report_fn, void* report_arg);
static void lwiperf_report(void *arg, enum lwiperf_report_type report_type,
		  const ip_addr_t* local_addr, u16_t local_port, const ip_addr_t* remote_addr, u16_t remote_port,
		  u32_t bytes_transferred, u32_t ms_duration, u32_t bandwidth_kbitpsec)
{
    xil_printf("Report type: %d\n", report_type);
    xil_printf("Local address: %s:%d\n", ipaddr_ntoa(local_addr), local_port);
    xil_printf("Remote address: %s:%d\n", ipaddr_ntoa(remote_addr), remote_port);
    xil_printf("Bytes transferred: %u\n", bytes_transferred);
    xil_printf("Duration (ms): %u\n", ms_duration);
    xil_printf("Bandwidth (kbit/s): %u\n", bandwidth_kbitpsec);
}

int main()
{

    print("Hello World\n\r");
    axi_dma_init();
    Init_Intr_System(&Intc);       // 初始化中断控制器
    Setup_Intr_Exception(&Intc);   // 启用来自硬件的中断
    dma_setup_intr_system(&Intc);  //建立DMA中断系统
    key_gpio_init();
    lwip_udp_init();               // UDP通信配置

    //lwiperf_start_tcp_server_default(&lwiperf_report, NULL);  //启动TCP服务器，使用默认端口5001，并指定报告回调函数
    while(1) {
        xemacif_input(netif);
        if(dma_start_flag == 0) {
            axi_dma_start(DMA_TRANSFER_LENGTH * 2);  //启动DMA传输，传输长度为
            xadc_stream_init(DMA_TRANSFER_LENGTH);  //初始化XADC流式传输，传输长度为DMA_TRANSFER_LENGTH
            xadc_stream_start();
            dma_start_flag = 1;  //设置DMA启动标志，防止重复启动
        }

        if (rx_done) {
            Xil_DCacheFlushRange((UINTPTR) 0x01400000, DMA_TRANSFER_LENGTH * 2);  //刷新数据缓存，确保CPU能看到最新的数据
            //check_data((u8*)0x01400000, DMA_TRANSFER_LENGTH * 2);  //检查接收到的数据，长度为DMA_TRANSFER_LENGTH * 2
            //print("DMA transfer completed successfully\n\r");
            rx_done = 0;  //重置接收完成标志，准备下一次DMA传输
            dma_start_flag = 0;  //重置DMA启动标志，允许下一次DMA传输
            udp_tx_data(0x01400000, DMA_TRANSFER_LENGTH *2 );  //通过UDP发送接收到的数据，数据地址为0x01400000，长度为DMA_TRANSFER_LENGTH * 2

        }
        if (error) {
            print("DMA transfer error occurred\n\r");
            
        }
    }
}


void key_intr_handler(void *callback) {
    //处理中断事件，例如读取按键状态或执行相应的操作
    print("Key interrupt occurred\n\r");
    if(dma_start_flag == 0) {
        axi_dma_start(DMA_TRANSFER_LENGTH * 2);  //启动DMA传输，传输长度为
        xadc_stream_init(DMA_TRANSFER_LENGTH);  //初始化XADC流式传输，传输长度为DMA_TRANSFER_LENGTH
        xadc_stream_start();
        dma_start_flag = 1;  //设置DMA启动标志，防止重复启动
    }
    //清除中断标志
    XGpioPs_IntrClearPin(&gpio, EMIO_KEY);
}


int key_gpio_init(){
    XGpioPs_Config *gpio_config;
    gpio_config = XGpioPs_LookupConfig(XPAR_XGPIOPS_0_DEVICE_ID);
    if( gpio_config == NULL) {
        print("GPIO configuration not found\n\r");
        return;
    }
    int status = XGpioPs_CfgInitialize(&gpio, gpio_config, gpio_config->BaseAddr);
    if( status != XST_SUCCESS) {
        print("GPIO initialization failed\n\r");
        return;
    }
    XGpioPs_SetDirectionPin(&gpio, EMIO_KEY, 0);  //设置EMIO_KEY引脚为输入
    XGpioPs_IntrEnablePin(&gpio, EMIO_KEY);  //使能EMIO_KEY引脚的中断
    XGpioPs_SetIntrTypePin(&gpio, EMIO_KEY, 1);  //设置EMIO_KEY引脚的中断类型为上升沿触发


    //设置优先级和触发类型
    XScuGic_SetPriorityTriggerType(&Intc, XPAR_PS7_GPIO_0_INTR, 0xA0, 0x3);
    //为中断设置中断处理函数
    status = XScuGic_Connect(&Intc, XPAR_PS7_GPIO_0_INTR,
            (Xil_InterruptHandler) key_intr_handler, &gpio);
    if (status != XST_SUCCESS) {
        return status;
    }
    XScuGic_Enable(&Intc, KEY_INTR_ID);
}



static void print_ip(char *msg, ip_addr_t *ip)
{
    print(msg);
    xil_printf("%d.%d.%d.%d\r\n", ip4_addr1(ip), ip4_addr2(ip),
            ip4_addr3(ip), ip4_addr4(ip));
}

static void print_ip_settings(ip_addr_t *ip, ip_addr_t *mask, ip_addr_t *gw)
{
    print_ip("Board IP:       ", ip);
    print_ip("Netmask :       ", mask);
    print_ip("Gateway :       ", gw);
}

//设置静态IP地址
static void assign_default_ip(ip_addr_t *ip, ip_addr_t *mask, ip_addr_t *gw)
{
    int err;

    xil_printf("Configuring default IP %s \r\n", DEFAULT_IP_ADDRESS);

    err = inet_aton(DEFAULT_IP_ADDRESS, ip);
    if (!err)
        xil_printf("Invalid default IP address: %d\r\n", err);

    err = inet_aton(DEFAULT_IP_MASK, mask);
    if (!err)
        xil_printf("Invalid default IP MASK: %d\r\n", err);

    err = inet_aton(DEFAULT_GW_ADDRESS, gw);
    if (!err)
        xil_printf("Invalid default gateway address: %d\r\n", err);
}


int lwip_udp_init()
{
    /*设置领航者开发板的MAC地址 */
    unsigned char mac_ethernet_address[] = {
        0x00, 0x0a, 0x35, 0x00, 0x01, 0x02 };

    netif = &server_netif;

    xil_printf("\r\n\r\n");
    xil_printf("-----lwIP RAW Mode UDP Server Application-----\r\n");

    /* 初始化lwIP*/
    lwip_init();

    /* 将网络接口添加到netif_list，并将其设置为默认网络接口 （用于输出未找到特定路由的所有数据包） */
    if (!xemac_add(netif, NULL, NULL, NULL, mac_ethernet_address,
                PLATFORM_EMAC_BASEADDR)) {
        xil_printf("Error adding N/W interface\r\n");
        return -1;
    }
    netif_set_default(netif);

    /* 指定网络是否已启动*/
    netif_set_up(netif);

    //设置静态IP地址
    assign_default_ip(&(netif->ip_addr), &(netif->netmask), &(netif->gw));

    //打印IP设置
    print_ip_settings(&(netif->ip_addr), &(netif->netmask), &(netif->gw));

    xil_printf("\r\n");

    /* 打印应用程序标题 */
    print_app_header();

    /* 启动应用程序*/
    start_application();
    xil_printf("\r\n");
    return 0;
}

