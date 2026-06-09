// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Tue Jun  9 20:49:30 2026
// Host        : LAPTOP-EK7QUDN9 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/Administrator/Desktop/1_hello_world/hello_world.srcs/sources_1/bd/system/ip/system_axi_stream_tlaster_w_0_0/system_axi_stream_tlaster_w_0_0_stub.v
// Design      : system_axi_stream_tlaster_w_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "axi_stream_tlaster_wrapper,Vivado 2020.2" *)
module system_axi_stream_tlaster_w_0_0(aclk, areset_n, awvalid, awready, awaddr, awprot, 
  wvalid, wready, wdata, wstrb, bvalid, bready, bresp, arvalid, arready, araddr, arprot, rvalid, rready, 
  rdata, rresp, start_start_en_o, count_count_o)
/* synthesis syn_black_box black_box_pad_pin="aclk,areset_n,awvalid,awready,awaddr[2:0],awprot[2:0],wvalid,wready,wdata[31:0],wstrb[3:0],bvalid,bready,bresp[1:0],arvalid,arready,araddr[2:0],arprot[2:0],rvalid,rready,rdata[31:0],rresp[1:0],start_start_en_o,count_count_o[24:0]" */;
  input aclk;
  input areset_n;
  input awvalid;
  output awready;
  input [2:0]awaddr;
  input [2:0]awprot;
  input wvalid;
  output wready;
  input [31:0]wdata;
  input [3:0]wstrb;
  output bvalid;
  input bready;
  output [1:0]bresp;
  input arvalid;
  output arready;
  input [2:0]araddr;
  input [2:0]arprot;
  output rvalid;
  input rready;
  output [31:0]rdata;
  output [1:0]rresp;
  output start_start_en_o;
  output [24:0]count_count_o;
endmodule
