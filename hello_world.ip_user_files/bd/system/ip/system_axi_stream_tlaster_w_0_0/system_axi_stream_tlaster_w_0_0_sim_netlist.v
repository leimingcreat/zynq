// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Sat Jun  6 17:34:53 2026
// Host        : LAPTOP-EK7QUDN9 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/Administrator/Desktop/1_hello_world/hello_world.srcs/sources_1/bd/system/ip/system_axi_stream_tlaster_w_0_0/system_axi_stream_tlaster_w_0_0_sim_netlist.v
// Design      : system_axi_stream_tlaster_w_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "system_axi_stream_tlaster_w_0_0,axi_stream_tlaster_wrapper,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "axi_stream_tlaster_wrapper,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module system_axi_stream_tlaster_w_0_0
   (aclk,
    areset_n,
    awvalid,
    awready,
    awaddr,
    awprot,
    wvalid,
    wready,
    wdata,
    wstrb,
    bvalid,
    bready,
    bresp,
    arvalid,
    arready,
    araddr,
    arprot,
    rvalid,
    rready,
    rdata,
    rresp,
    start_start_en_o,
    count_count_o);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF interface_aximm, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input aclk;
  input areset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm AWVALID" *) input awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm AWREADY" *) output awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm AWADDR" *) input [2:2]awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm AWPROT" *) input [2:0]awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WVALID" *) input wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WREADY" *) output wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WDATA" *) input [31:0]wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm WSTRB" *) input [3:0]wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm BVALID" *) output bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm BREADY" *) input bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm BRESP" *) output [1:0]bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm ARVALID" *) input arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm ARREADY" *) output arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm ARADDR" *) input [2:2]araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm ARPROT" *) input [2:0]arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RVALID" *) output rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RREADY" *) input rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RDATA" *) output [31:0]rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 interface_aximm RRESP" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME interface_aximm, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 1, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN system_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) output [1:0]rresp;
  output start_start_en_o;
  output [24:0]count_count_o;

  wire \<const0> ;
  wire aclk;
  wire [2:2]araddr;
  wire areset_n;
  wire arready;
  wire arvalid;
  wire [2:2]awaddr;
  wire awready;
  wire awvalid;
  wire bready;
  wire bvalid;
  wire [24:0]count_count_o;
  wire [24:0]\^rdata ;
  wire rready;
  wire rvalid;
  wire start_start_en_o;
  wire [31:0]wdata;
  wire wready;
  wire wvalid;

  assign bresp[1] = \<const0> ;
  assign bresp[0] = \<const0> ;
  assign rdata[31] = \<const0> ;
  assign rdata[30] = \<const0> ;
  assign rdata[29] = \<const0> ;
  assign rdata[28] = \<const0> ;
  assign rdata[27] = \<const0> ;
  assign rdata[26] = \<const0> ;
  assign rdata[25] = \<const0> ;
  assign rdata[24:0] = \^rdata [24:0];
  assign rresp[1] = \<const0> ;
  assign rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  system_axi_stream_tlaster_w_0_0_axi_stream_tlaster_wrapper inst
       (.aclk(aclk),
        .araddr(araddr),
        .areset_n(areset_n),
        .arready(arready),
        .arvalid(arvalid),
        .awaddr(awaddr),
        .awready(awready),
        .awvalid(awvalid),
        .axi_wdone_reg_0(bvalid),
        .bready(bready),
        .count_count_o(count_count_o),
        .rdata(\^rdata ),
        .rready(rready),
        .rvalid(rvalid),
        .start_start_en_o(start_start_en_o),
        .wdata(wdata[24:0]),
        .wready(wready),
        .wvalid(wvalid));
endmodule

(* ORIG_REF_NAME = "axi_stream_tlaster_wrapper" *) 
module system_axi_stream_tlaster_w_0_0_axi_stream_tlaster_wrapper
   (count_count_o,
    rdata,
    start_start_en_o,
    rvalid,
    awready,
    wready,
    arready,
    axi_wdone_reg_0,
    aclk,
    wdata,
    areset_n,
    wvalid,
    awvalid,
    arvalid,
    rready,
    bready,
    awaddr,
    araddr);
  output [24:0]count_count_o;
  output [24:0]rdata;
  output start_start_en_o;
  output rvalid;
  output awready;
  output wready;
  output arready;
  output axi_wdone_reg_0;
  input aclk;
  input [24:0]wdata;
  input areset_n;
  input wvalid;
  input awvalid;
  input arvalid;
  input rready;
  input bready;
  input [2:2]awaddr;
  input [2:2]araddr;

  wire aclk;
  wire [2:2]araddr;
  wire areset_n;
  wire arready;
  wire arvalid;
  wire [2:2]awaddr;
  wire awready;
  wire awvalid;
  wire axi_arset;
  wire axi_arset_i_1_n_0;
  wire axi_awset;
  wire axi_awset_i_1_n_0;
  wire axi_rdone_i_1_n_0;
  wire axi_wdone_i_2_n_0;
  wire axi_wdone_reg_0;
  wire axi_wset_i_1_n_0;
  wire axi_wset_reg_n_0;
  wire bready;
  wire [24:0]count_count_o;
  wire count_wack;
  wire p_0_in;
  wire rd_ack;
  wire \rd_addr[2]_i_1_n_0 ;
  wire \rd_addr_reg_n_0_[2] ;
  wire [0:0]rd_dat_d0__0;
  wire [24:24]rd_data;
  wire \rd_data_reg_n_0_[0] ;
  wire \rd_data_reg_n_0_[10] ;
  wire \rd_data_reg_n_0_[11] ;
  wire \rd_data_reg_n_0_[12] ;
  wire \rd_data_reg_n_0_[13] ;
  wire \rd_data_reg_n_0_[14] ;
  wire \rd_data_reg_n_0_[15] ;
  wire \rd_data_reg_n_0_[16] ;
  wire \rd_data_reg_n_0_[17] ;
  wire \rd_data_reg_n_0_[18] ;
  wire \rd_data_reg_n_0_[19] ;
  wire \rd_data_reg_n_0_[1] ;
  wire \rd_data_reg_n_0_[20] ;
  wire \rd_data_reg_n_0_[21] ;
  wire \rd_data_reg_n_0_[22] ;
  wire \rd_data_reg_n_0_[23] ;
  wire \rd_data_reg_n_0_[24] ;
  wire \rd_data_reg_n_0_[2] ;
  wire \rd_data_reg_n_0_[3] ;
  wire \rd_data_reg_n_0_[4] ;
  wire \rd_data_reg_n_0_[5] ;
  wire \rd_data_reg_n_0_[6] ;
  wire \rd_data_reg_n_0_[7] ;
  wire \rd_data_reg_n_0_[8] ;
  wire \rd_data_reg_n_0_[9] ;
  wire rd_req;
  wire rd_req0;
  wire [24:0]rdata;
  wire rready;
  wire rvalid;
  wire start_start_en_o;
  wire start_start_en_reg_i_1_n_0;
  wire [24:0]wdata;
  wire \wr_addr[2]_i_1_n_0 ;
  wire \wr_addr_reg_n_0_[2] ;
  wire wr_adr_d0;
  wire \wr_dat_d0_reg_n_0_[0] ;
  wire \wr_dat_d0_reg_n_0_[10] ;
  wire \wr_dat_d0_reg_n_0_[11] ;
  wire \wr_dat_d0_reg_n_0_[12] ;
  wire \wr_dat_d0_reg_n_0_[13] ;
  wire \wr_dat_d0_reg_n_0_[14] ;
  wire \wr_dat_d0_reg_n_0_[15] ;
  wire \wr_dat_d0_reg_n_0_[16] ;
  wire \wr_dat_d0_reg_n_0_[17] ;
  wire \wr_dat_d0_reg_n_0_[18] ;
  wire \wr_dat_d0_reg_n_0_[19] ;
  wire \wr_dat_d0_reg_n_0_[1] ;
  wire \wr_dat_d0_reg_n_0_[20] ;
  wire \wr_dat_d0_reg_n_0_[21] ;
  wire \wr_dat_d0_reg_n_0_[22] ;
  wire \wr_dat_d0_reg_n_0_[23] ;
  wire \wr_dat_d0_reg_n_0_[24] ;
  wire \wr_dat_d0_reg_n_0_[2] ;
  wire \wr_dat_d0_reg_n_0_[3] ;
  wire \wr_dat_d0_reg_n_0_[4] ;
  wire \wr_dat_d0_reg_n_0_[5] ;
  wire \wr_dat_d0_reg_n_0_[6] ;
  wire \wr_dat_d0_reg_n_0_[7] ;
  wire \wr_dat_d0_reg_n_0_[8] ;
  wire \wr_dat_d0_reg_n_0_[9] ;
  wire [24:0]wr_data;
  wire wr_data_0;
  wire wr_req;
  wire wr_req_d0;
  wire wr_req_i_1_n_0;
  wire wready;
  wire wvalid;

  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT1 #(
    .INIT(2'h1)) 
    arready_INST_0
       (.I0(axi_arset),
        .O(arready));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT1 #(
    .INIT(2'h1)) 
    awready_INST_0
       (.I0(axi_awset),
        .O(awready));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00E0E0E0)) 
    axi_arset_i_1
       (.I0(axi_arset),
        .I1(arvalid),
        .I2(areset_n),
        .I3(rvalid),
        .I4(rready),
        .O(axi_arset_i_1_n_0));
  FDRE axi_arset_reg
       (.C(aclk),
        .CE(1'b1),
        .D(axi_arset_i_1_n_0),
        .Q(axi_arset),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00E0E0E0)) 
    axi_awset_i_1
       (.I0(axi_awset),
        .I1(awvalid),
        .I2(areset_n),
        .I3(axi_wdone_reg_0),
        .I4(bready),
        .O(axi_awset_i_1_n_0));
  FDRE axi_awset_reg
       (.C(aclk),
        .CE(1'b1),
        .D(axi_awset_i_1_n_0),
        .Q(axi_awset),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hBA)) 
    axi_rdone_i_1
       (.I0(rd_ack),
        .I1(rready),
        .I2(rvalid),
        .O(axi_rdone_i_1_n_0));
  FDRE axi_rdone_reg
       (.C(aclk),
        .CE(1'b1),
        .D(axi_rdone_i_1_n_0),
        .Q(rvalid),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    axi_wdone_i_1
       (.I0(areset_n),
        .O(p_0_in));
  LUT3 #(
    .INIT(8'hBA)) 
    axi_wdone_i_2
       (.I0(wr_req_d0),
        .I1(bready),
        .I2(axi_wdone_reg_0),
        .O(axi_wdone_i_2_n_0));
  FDRE axi_wdone_reg
       (.C(aclk),
        .CE(1'b1),
        .D(axi_wdone_i_2_n_0),
        .Q(axi_wdone_reg_0),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'h00E0E0E0)) 
    axi_wset_i_1
       (.I0(axi_wset_reg_n_0),
        .I1(wvalid),
        .I2(areset_n),
        .I3(axi_wdone_reg_0),
        .I4(bready),
        .O(axi_wset_i_1_n_0));
  FDRE axi_wset_reg
       (.C(aclk),
        .CE(1'b1),
        .D(axi_wset_i_1_n_0),
        .Q(axi_wset_reg_n_0),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    \count_count_reg[24]_i_1 
       (.I0(wr_adr_d0),
        .I1(wr_req_d0),
        .O(count_wack));
  FDRE \count_count_reg_reg[0] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[0] ),
        .Q(count_count_o[0]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[10] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[10] ),
        .Q(count_count_o[10]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[11] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[11] ),
        .Q(count_count_o[11]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[12] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[12] ),
        .Q(count_count_o[12]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[13] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[13] ),
        .Q(count_count_o[13]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[14] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[14] ),
        .Q(count_count_o[14]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[15] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[15] ),
        .Q(count_count_o[15]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[16] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[16] ),
        .Q(count_count_o[16]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[17] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[17] ),
        .Q(count_count_o[17]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[18] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[18] ),
        .Q(count_count_o[18]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[19] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[19] ),
        .Q(count_count_o[19]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[1] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[1] ),
        .Q(count_count_o[1]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[20] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[20] ),
        .Q(count_count_o[20]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[21] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[21] ),
        .Q(count_count_o[21]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[22] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[22] ),
        .Q(count_count_o[22]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[23] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[23] ),
        .Q(count_count_o[23]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[24] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[24] ),
        .Q(count_count_o[24]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[2] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[2] ),
        .Q(count_count_o[2]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[3] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[3] ),
        .Q(count_count_o[3]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[4] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[4] ),
        .Q(count_count_o[4]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[5] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[5] ),
        .Q(count_count_o[5]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[6] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[6] ),
        .Q(count_count_o[6]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[7] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[7] ),
        .Q(count_count_o[7]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[8] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[8] ),
        .Q(count_count_o[8]),
        .R(p_0_in));
  FDRE \count_count_reg_reg[9] 
       (.C(aclk),
        .CE(count_wack),
        .D(\wr_dat_d0_reg_n_0_[9] ),
        .Q(count_count_o[9]),
        .R(p_0_in));
  FDRE rd_ack_reg
       (.C(aclk),
        .CE(1'b1),
        .D(rd_req),
        .Q(rd_ack),
        .R(p_0_in));
  LUT5 #(
    .INIT(32'hFBFF0800)) 
    \rd_addr[2]_i_1 
       (.I0(araddr),
        .I1(areset_n),
        .I2(axi_arset),
        .I3(arvalid),
        .I4(\rd_addr_reg_n_0_[2] ),
        .O(\rd_addr[2]_i_1_n_0 ));
  FDRE \rd_addr_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\rd_addr[2]_i_1_n_0 ),
        .Q(\rd_addr_reg_n_0_[2] ),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hAC)) 
    rd_dat_d0
       (.I0(count_count_o[0]),
        .I1(start_start_en_o),
        .I2(\rd_addr_reg_n_0_[2] ),
        .O(rd_dat_d0__0));
  LUT2 #(
    .INIT(4'h7)) 
    \rd_data[24]_i_1 
       (.I0(\rd_addr_reg_n_0_[2] ),
        .I1(areset_n),
        .O(rd_data));
  FDRE \rd_data_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(rd_dat_d0__0),
        .Q(\rd_data_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \rd_data_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[10]),
        .Q(\rd_data_reg_n_0_[10] ),
        .R(rd_data));
  FDRE \rd_data_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[11]),
        .Q(\rd_data_reg_n_0_[11] ),
        .R(rd_data));
  FDRE \rd_data_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[12]),
        .Q(\rd_data_reg_n_0_[12] ),
        .R(rd_data));
  FDRE \rd_data_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[13]),
        .Q(\rd_data_reg_n_0_[13] ),
        .R(rd_data));
  FDRE \rd_data_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[14]),
        .Q(\rd_data_reg_n_0_[14] ),
        .R(rd_data));
  FDRE \rd_data_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[15]),
        .Q(\rd_data_reg_n_0_[15] ),
        .R(rd_data));
  FDRE \rd_data_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[16]),
        .Q(\rd_data_reg_n_0_[16] ),
        .R(rd_data));
  FDRE \rd_data_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[17]),
        .Q(\rd_data_reg_n_0_[17] ),
        .R(rd_data));
  FDRE \rd_data_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[18]),
        .Q(\rd_data_reg_n_0_[18] ),
        .R(rd_data));
  FDRE \rd_data_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[19]),
        .Q(\rd_data_reg_n_0_[19] ),
        .R(rd_data));
  FDRE \rd_data_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[1]),
        .Q(\rd_data_reg_n_0_[1] ),
        .R(rd_data));
  FDRE \rd_data_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[20]),
        .Q(\rd_data_reg_n_0_[20] ),
        .R(rd_data));
  FDRE \rd_data_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[21]),
        .Q(\rd_data_reg_n_0_[21] ),
        .R(rd_data));
  FDRE \rd_data_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[22]),
        .Q(\rd_data_reg_n_0_[22] ),
        .R(rd_data));
  FDRE \rd_data_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[23]),
        .Q(\rd_data_reg_n_0_[23] ),
        .R(rd_data));
  FDRE \rd_data_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[24]),
        .Q(\rd_data_reg_n_0_[24] ),
        .R(rd_data));
  FDRE \rd_data_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[2]),
        .Q(\rd_data_reg_n_0_[2] ),
        .R(rd_data));
  FDRE \rd_data_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[3]),
        .Q(\rd_data_reg_n_0_[3] ),
        .R(rd_data));
  FDRE \rd_data_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[4]),
        .Q(\rd_data_reg_n_0_[4] ),
        .R(rd_data));
  FDRE \rd_data_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[5]),
        .Q(\rd_data_reg_n_0_[5] ),
        .R(rd_data));
  FDRE \rd_data_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[6]),
        .Q(\rd_data_reg_n_0_[6] ),
        .R(rd_data));
  FDRE \rd_data_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[7]),
        .Q(\rd_data_reg_n_0_[7] ),
        .R(rd_data));
  FDRE \rd_data_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[8]),
        .Q(\rd_data_reg_n_0_[8] ),
        .R(rd_data));
  FDRE \rd_data_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(count_count_o[9]),
        .Q(\rd_data_reg_n_0_[9] ),
        .R(rd_data));
  LUT2 #(
    .INIT(4'h2)) 
    rd_req_i_1
       (.I0(arvalid),
        .I1(axi_arset),
        .O(rd_req0));
  FDRE rd_req_reg
       (.C(aclk),
        .CE(1'b1),
        .D(rd_req0),
        .Q(rd_req),
        .R(p_0_in));
  FDRE \rdata_reg[0] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[0] ),
        .Q(rdata[0]),
        .R(p_0_in));
  FDRE \rdata_reg[10] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[10] ),
        .Q(rdata[10]),
        .R(p_0_in));
  FDRE \rdata_reg[11] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[11] ),
        .Q(rdata[11]),
        .R(p_0_in));
  FDRE \rdata_reg[12] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[12] ),
        .Q(rdata[12]),
        .R(p_0_in));
  FDRE \rdata_reg[13] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[13] ),
        .Q(rdata[13]),
        .R(p_0_in));
  FDRE \rdata_reg[14] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[14] ),
        .Q(rdata[14]),
        .R(p_0_in));
  FDRE \rdata_reg[15] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[15] ),
        .Q(rdata[15]),
        .R(p_0_in));
  FDRE \rdata_reg[16] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[16] ),
        .Q(rdata[16]),
        .R(p_0_in));
  FDRE \rdata_reg[17] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[17] ),
        .Q(rdata[17]),
        .R(p_0_in));
  FDRE \rdata_reg[18] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[18] ),
        .Q(rdata[18]),
        .R(p_0_in));
  FDRE \rdata_reg[19] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[19] ),
        .Q(rdata[19]),
        .R(p_0_in));
  FDRE \rdata_reg[1] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[1] ),
        .Q(rdata[1]),
        .R(p_0_in));
  FDRE \rdata_reg[20] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[20] ),
        .Q(rdata[20]),
        .R(p_0_in));
  FDRE \rdata_reg[21] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[21] ),
        .Q(rdata[21]),
        .R(p_0_in));
  FDRE \rdata_reg[22] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[22] ),
        .Q(rdata[22]),
        .R(p_0_in));
  FDRE \rdata_reg[23] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[23] ),
        .Q(rdata[23]),
        .R(p_0_in));
  FDRE \rdata_reg[24] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[24] ),
        .Q(rdata[24]),
        .R(p_0_in));
  FDRE \rdata_reg[2] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[2] ),
        .Q(rdata[2]),
        .R(p_0_in));
  FDRE \rdata_reg[3] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[3] ),
        .Q(rdata[3]),
        .R(p_0_in));
  FDRE \rdata_reg[4] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[4] ),
        .Q(rdata[4]),
        .R(p_0_in));
  FDRE \rdata_reg[5] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[5] ),
        .Q(rdata[5]),
        .R(p_0_in));
  FDRE \rdata_reg[6] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[6] ),
        .Q(rdata[6]),
        .R(p_0_in));
  FDRE \rdata_reg[7] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[7] ),
        .Q(rdata[7]),
        .R(p_0_in));
  FDRE \rdata_reg[8] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[8] ),
        .Q(rdata[8]),
        .R(p_0_in));
  FDRE \rdata_reg[9] 
       (.C(aclk),
        .CE(rd_ack),
        .D(\rd_data_reg_n_0_[9] ),
        .Q(rdata[9]),
        .R(p_0_in));
  LUT4 #(
    .INIT(16'hFB08)) 
    start_start_en_reg_i_1
       (.I0(\wr_dat_d0_reg_n_0_[0] ),
        .I1(wr_req_d0),
        .I2(wr_adr_d0),
        .I3(start_start_en_o),
        .O(start_start_en_reg_i_1_n_0));
  FDRE start_start_en_reg_reg
       (.C(aclk),
        .CE(1'b1),
        .D(start_start_en_reg_i_1_n_0),
        .Q(start_start_en_o),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFBFF0800)) 
    \wr_addr[2]_i_1 
       (.I0(awaddr),
        .I1(areset_n),
        .I2(axi_awset),
        .I3(awvalid),
        .I4(\wr_addr_reg_n_0_[2] ),
        .O(\wr_addr[2]_i_1_n_0 ));
  FDRE \wr_addr_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\wr_addr[2]_i_1_n_0 ),
        .Q(\wr_addr_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \wr_adr_d0_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\wr_addr_reg_n_0_[2] ),
        .Q(wr_adr_d0),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[0]),
        .Q(\wr_dat_d0_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[10]),
        .Q(\wr_dat_d0_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[11]),
        .Q(\wr_dat_d0_reg_n_0_[11] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[12]),
        .Q(\wr_dat_d0_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[13]),
        .Q(\wr_dat_d0_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[14]),
        .Q(\wr_dat_d0_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[15]),
        .Q(\wr_dat_d0_reg_n_0_[15] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[16]),
        .Q(\wr_dat_d0_reg_n_0_[16] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[17]),
        .Q(\wr_dat_d0_reg_n_0_[17] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[18]),
        .Q(\wr_dat_d0_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[19]),
        .Q(\wr_dat_d0_reg_n_0_[19] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[1]),
        .Q(\wr_dat_d0_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[20]),
        .Q(\wr_dat_d0_reg_n_0_[20] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[21]),
        .Q(\wr_dat_d0_reg_n_0_[21] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[22]),
        .Q(\wr_dat_d0_reg_n_0_[22] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[23]),
        .Q(\wr_dat_d0_reg_n_0_[23] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[24]),
        .Q(\wr_dat_d0_reg_n_0_[24] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[2]),
        .Q(\wr_dat_d0_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[3]),
        .Q(\wr_dat_d0_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[4]),
        .Q(\wr_dat_d0_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[5]),
        .Q(\wr_dat_d0_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[6]),
        .Q(\wr_dat_d0_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[7]),
        .Q(\wr_dat_d0_reg_n_0_[7] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[8]),
        .Q(\wr_dat_d0_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \wr_dat_d0_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(wr_data[9]),
        .Q(\wr_dat_d0_reg_n_0_[9] ),
        .R(p_0_in));
  LUT3 #(
    .INIT(8'h20)) 
    \wr_data[24]_i_1 
       (.I0(areset_n),
        .I1(axi_wset_reg_n_0),
        .I2(wvalid),
        .O(wr_data_0));
  FDRE \wr_data_reg[0] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[0]),
        .Q(wr_data[0]),
        .R(1'b0));
  FDRE \wr_data_reg[10] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[10]),
        .Q(wr_data[10]),
        .R(1'b0));
  FDRE \wr_data_reg[11] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[11]),
        .Q(wr_data[11]),
        .R(1'b0));
  FDRE \wr_data_reg[12] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[12]),
        .Q(wr_data[12]),
        .R(1'b0));
  FDRE \wr_data_reg[13] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[13]),
        .Q(wr_data[13]),
        .R(1'b0));
  FDRE \wr_data_reg[14] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[14]),
        .Q(wr_data[14]),
        .R(1'b0));
  FDRE \wr_data_reg[15] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[15]),
        .Q(wr_data[15]),
        .R(1'b0));
  FDRE \wr_data_reg[16] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[16]),
        .Q(wr_data[16]),
        .R(1'b0));
  FDRE \wr_data_reg[17] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[17]),
        .Q(wr_data[17]),
        .R(1'b0));
  FDRE \wr_data_reg[18] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[18]),
        .Q(wr_data[18]),
        .R(1'b0));
  FDRE \wr_data_reg[19] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[19]),
        .Q(wr_data[19]),
        .R(1'b0));
  FDRE \wr_data_reg[1] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[1]),
        .Q(wr_data[1]),
        .R(1'b0));
  FDRE \wr_data_reg[20] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[20]),
        .Q(wr_data[20]),
        .R(1'b0));
  FDRE \wr_data_reg[21] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[21]),
        .Q(wr_data[21]),
        .R(1'b0));
  FDRE \wr_data_reg[22] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[22]),
        .Q(wr_data[22]),
        .R(1'b0));
  FDRE \wr_data_reg[23] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[23]),
        .Q(wr_data[23]),
        .R(1'b0));
  FDRE \wr_data_reg[24] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[24]),
        .Q(wr_data[24]),
        .R(1'b0));
  FDRE \wr_data_reg[2] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[2]),
        .Q(wr_data[2]),
        .R(1'b0));
  FDRE \wr_data_reg[3] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[3]),
        .Q(wr_data[3]),
        .R(1'b0));
  FDRE \wr_data_reg[4] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[4]),
        .Q(wr_data[4]),
        .R(1'b0));
  FDRE \wr_data_reg[5] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[5]),
        .Q(wr_data[5]),
        .R(1'b0));
  FDRE \wr_data_reg[6] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[6]),
        .Q(wr_data[6]),
        .R(1'b0));
  FDRE \wr_data_reg[7] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[7]),
        .Q(wr_data[7]),
        .R(1'b0));
  FDRE \wr_data_reg[8] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[8]),
        .Q(wr_data[8]),
        .R(1'b0));
  FDRE \wr_data_reg[9] 
       (.C(aclk),
        .CE(wr_data_0),
        .D(wdata[9]),
        .Q(wr_data[9]),
        .R(1'b0));
  FDRE wr_req_d0_reg
       (.C(aclk),
        .CE(1'b1),
        .D(wr_req),
        .Q(wr_req_d0),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h20A82000)) 
    wr_req_i_1
       (.I0(areset_n),
        .I1(axi_wset_reg_n_0),
        .I2(wvalid),
        .I3(axi_awset),
        .I4(awvalid),
        .O(wr_req_i_1_n_0));
  FDRE wr_req_reg
       (.C(aclk),
        .CE(1'b1),
        .D(wr_req_i_1_n_0),
        .Q(wr_req),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT1 #(
    .INIT(2'h1)) 
    wready_INST_0
       (.I0(axi_wset_reg_n_0),
        .O(wready));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
