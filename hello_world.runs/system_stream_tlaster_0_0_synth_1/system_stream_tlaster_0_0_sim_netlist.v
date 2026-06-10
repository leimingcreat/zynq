// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Jun 10 20:00:33 2026
// Host        : LAPTOP-EK7QUDN9 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ system_stream_tlaster_0_0_sim_netlist.v
// Design      : system_stream_tlaster_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* IDLE = "0" *) (* RUNNING = "1" *) (* WAIT_FOR_TREADY = "2" *) 
(* keep_hierarchy = "soft" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_stream_tlaster
   (clk,
    start,
    count,
    m_axis_tdata,
    m_axis_tvalid,
    m_axis_tlast,
    m_axis_tready,
    s_axis_tdata,
    s_axis_tvalid,
    s_axis_tready);
  input clk;
  (* mark_debug = "true" *) input start;
  (* mark_debug = "true" *) input [24:0]count;
  output [15:0]m_axis_tdata;
  output m_axis_tvalid;
  output m_axis_tlast;
  input m_axis_tready;
  input [15:0]s_axis_tdata;
  input s_axis_tvalid;
  output s_axis_tready;

  wire \<const0> ;
  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_1_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire \FSM_onehot_state_reg_n_0_[2] ;
  wire clk;
  (* MARK_DEBUG *) wire [24:0]count;
  wire [11:0]\^m_axis_tdata ;
  wire m_axis_tlast;
  wire m_axis_tlast0;
  wire [24:1]m_axis_tlast1;
  wire m_axis_tlast_i_10_n_0;
  wire m_axis_tlast_i_11_n_0;
  wire m_axis_tlast_i_13_n_0;
  wire m_axis_tlast_i_14_n_0;
  wire m_axis_tlast_i_15_n_0;
  wire m_axis_tlast_i_16_n_0;
  wire m_axis_tlast_i_1_n_0;
  wire m_axis_tlast_i_20_n_0;
  wire m_axis_tlast_i_21_n_0;
  wire m_axis_tlast_i_22_n_0;
  wire m_axis_tlast_i_23_n_0;
  wire m_axis_tlast_i_26_n_0;
  wire m_axis_tlast_i_27_n_0;
  wire m_axis_tlast_i_28_n_0;
  wire m_axis_tlast_i_29_n_0;
  wire m_axis_tlast_i_2_n_0;
  wire m_axis_tlast_i_30_n_0;
  wire m_axis_tlast_i_31_n_0;
  wire m_axis_tlast_i_32_n_0;
  wire m_axis_tlast_i_33_n_0;
  wire m_axis_tlast_i_34_n_0;
  wire m_axis_tlast_i_35_n_0;
  wire m_axis_tlast_i_36_n_0;
  wire m_axis_tlast_i_37_n_0;
  wire m_axis_tlast_i_38_n_0;
  wire m_axis_tlast_i_39_n_0;
  wire m_axis_tlast_i_40_n_0;
  wire m_axis_tlast_i_41_n_0;
  wire m_axis_tlast_i_42_n_0;
  wire m_axis_tlast_i_43_n_0;
  wire m_axis_tlast_i_44_n_0;
  wire m_axis_tlast_i_45_n_0;
  wire m_axis_tlast_i_6_n_0;
  wire m_axis_tlast_i_8_n_0;
  wire m_axis_tlast_i_9_n_0;
  wire m_axis_tlast_reg_i_12_n_0;
  wire m_axis_tlast_reg_i_12_n_1;
  wire m_axis_tlast_reg_i_12_n_2;
  wire m_axis_tlast_reg_i_12_n_3;
  wire m_axis_tlast_reg_i_17_n_0;
  wire m_axis_tlast_reg_i_17_n_1;
  wire m_axis_tlast_reg_i_17_n_2;
  wire m_axis_tlast_reg_i_17_n_3;
  wire m_axis_tlast_reg_i_18_n_0;
  wire m_axis_tlast_reg_i_18_n_1;
  wire m_axis_tlast_reg_i_18_n_2;
  wire m_axis_tlast_reg_i_18_n_3;
  wire m_axis_tlast_reg_i_19_n_0;
  wire m_axis_tlast_reg_i_19_n_1;
  wire m_axis_tlast_reg_i_19_n_2;
  wire m_axis_tlast_reg_i_19_n_3;
  wire m_axis_tlast_reg_i_24_n_0;
  wire m_axis_tlast_reg_i_24_n_1;
  wire m_axis_tlast_reg_i_24_n_2;
  wire m_axis_tlast_reg_i_24_n_3;
  wire m_axis_tlast_reg_i_25_n_0;
  wire m_axis_tlast_reg_i_25_n_1;
  wire m_axis_tlast_reg_i_25_n_2;
  wire m_axis_tlast_reg_i_25_n_3;
  wire m_axis_tlast_reg_i_3_n_2;
  wire m_axis_tlast_reg_i_3_n_3;
  wire m_axis_tlast_reg_i_4_n_0;
  wire m_axis_tlast_reg_i_4_n_1;
  wire m_axis_tlast_reg_i_4_n_2;
  wire m_axis_tlast_reg_i_4_n_3;
  wire m_axis_tlast_reg_i_5_n_3;
  wire m_axis_tlast_reg_i_7_n_0;
  wire m_axis_tlast_reg_i_7_n_1;
  wire m_axis_tlast_reg_i_7_n_2;
  wire m_axis_tlast_reg_i_7_n_3;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire m_axis_tvalid_i_1_n_0;
  wire [15:0]s_axis_tdata;
  wire s_axis_tready;
  wire s_axis_tvalid;
  (* MARK_DEBUG *) wire start;
  (* MARK_DEBUG *) wire [24:0]valid_count;
  wire [24:0]valid_count0_in;
  wire \valid_count[3]_i_2_n_0 ;
  wire valid_count_reg0;
  wire \valid_count_reg[11]_i_1_n_0 ;
  wire \valid_count_reg[11]_i_1_n_1 ;
  wire \valid_count_reg[11]_i_1_n_2 ;
  wire \valid_count_reg[11]_i_1_n_3 ;
  wire \valid_count_reg[15]_i_1_n_0 ;
  wire \valid_count_reg[15]_i_1_n_1 ;
  wire \valid_count_reg[15]_i_1_n_2 ;
  wire \valid_count_reg[15]_i_1_n_3 ;
  wire \valid_count_reg[19]_i_1_n_0 ;
  wire \valid_count_reg[19]_i_1_n_1 ;
  wire \valid_count_reg[19]_i_1_n_2 ;
  wire \valid_count_reg[19]_i_1_n_3 ;
  wire \valid_count_reg[23]_i_1_n_0 ;
  wire \valid_count_reg[23]_i_1_n_1 ;
  wire \valid_count_reg[23]_i_1_n_2 ;
  wire \valid_count_reg[23]_i_1_n_3 ;
  wire \valid_count_reg[3]_i_1_n_0 ;
  wire \valid_count_reg[3]_i_1_n_1 ;
  wire \valid_count_reg[3]_i_1_n_2 ;
  wire \valid_count_reg[3]_i_1_n_3 ;
  wire \valid_count_reg[7]_i_1_n_0 ;
  wire \valid_count_reg[7]_i_1_n_1 ;
  wire \valid_count_reg[7]_i_1_n_2 ;
  wire \valid_count_reg[7]_i_1_n_3 ;
  wire [3:3]NLW_m_axis_tlast_reg_i_3_CO_UNCONNECTED;
  wire [3:0]NLW_m_axis_tlast_reg_i_3_O_UNCONNECTED;
  wire [3:0]NLW_m_axis_tlast_reg_i_4_O_UNCONNECTED;
  wire [3:1]NLW_m_axis_tlast_reg_i_5_CO_UNCONNECTED;
  wire [3:0]NLW_m_axis_tlast_reg_i_5_O_UNCONNECTED;
  wire [3:0]NLW_m_axis_tlast_reg_i_7_O_UNCONNECTED;
  wire [3:0]\NLW_valid_count_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_valid_count_reg[24]_i_1_O_UNCONNECTED ;

  assign m_axis_tdata[15] = \<const0> ;
  assign m_axis_tdata[14] = \<const0> ;
  assign m_axis_tdata[13] = \<const0> ;
  assign m_axis_tdata[12] = \<const0> ;
  assign m_axis_tdata[11:0] = \^m_axis_tdata [11:0];
  LUT6 #(
    .INIT(64'hFF00FA22FA22FA22)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(valid_count_reg0),
        .I1(start),
        .I2(m_axis_tready),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(m_axis_tlast_i_2_n_0),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAFFFA888A888)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(valid_count_reg0),
        .I1(start),
        .I2(m_axis_tready),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(m_axis_tlast_i_2_n_0),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFF8807000700)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(valid_count_reg0),
        .I1(start),
        .I2(m_axis_tready),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(m_axis_tlast_i_2_n_0),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[2]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "IDLE:001,RUNNING:010,WAIT_FOR_TREADY:100," *) 
  FDRE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .Q(valid_count_reg0),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "IDLE:001,RUNNING:010,WAIT_FOR_TREADY:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[1] ),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "IDLE:001,RUNNING:010,WAIT_FOR_TREADY:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_onehot_state[2]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[2] ),
        .R(1'b0));
  GND GND
       (.G(\<const0> ));
  FDRE \m_axis_tdata_reg[0] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[4]),
        .Q(\^m_axis_tdata [0]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[10] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[14]),
        .Q(\^m_axis_tdata [10]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[11] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[15]),
        .Q(\^m_axis_tdata [11]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[1] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[5]),
        .Q(\^m_axis_tdata [1]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[2] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[6]),
        .Q(\^m_axis_tdata [2]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[3] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[7]),
        .Q(\^m_axis_tdata [3]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[4] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[8]),
        .Q(\^m_axis_tdata [4]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[5] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[9]),
        .Q(\^m_axis_tdata [5]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[6] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[10]),
        .Q(\^m_axis_tdata [6]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[7] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[11]),
        .Q(\^m_axis_tdata [7]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[8] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[12]),
        .Q(\^m_axis_tdata [8]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[9] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(s_axis_tdata[13]),
        .Q(\^m_axis_tdata [9]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h00000000FF2A002A)) 
    m_axis_tlast_i_1
       (.I0(m_axis_tlast),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(m_axis_tready),
        .I3(\FSM_onehot_state_reg_n_0_[1] ),
        .I4(m_axis_tlast_i_2_n_0),
        .I5(valid_count_reg0),
        .O(m_axis_tlast_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    m_axis_tlast_i_10
       (.I0(valid_count[15]),
        .I1(m_axis_tlast1[15]),
        .I2(m_axis_tlast1[17]),
        .I3(valid_count[17]),
        .I4(m_axis_tlast1[16]),
        .I5(valid_count[16]),
        .O(m_axis_tlast_i_10_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    m_axis_tlast_i_11
       (.I0(valid_count[12]),
        .I1(m_axis_tlast1[12]),
        .I2(m_axis_tlast1[14]),
        .I3(valid_count[14]),
        .I4(m_axis_tlast1[13]),
        .I5(valid_count[13]),
        .O(m_axis_tlast_i_11_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    m_axis_tlast_i_13
       (.I0(valid_count[9]),
        .I1(m_axis_tlast1[9]),
        .I2(m_axis_tlast1[11]),
        .I3(valid_count[11]),
        .I4(m_axis_tlast1[10]),
        .I5(valid_count[10]),
        .O(m_axis_tlast_i_13_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    m_axis_tlast_i_14
       (.I0(valid_count[6]),
        .I1(m_axis_tlast1[6]),
        .I2(m_axis_tlast1[8]),
        .I3(valid_count[8]),
        .I4(m_axis_tlast1[7]),
        .I5(valid_count[7]),
        .O(m_axis_tlast_i_14_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    m_axis_tlast_i_15
       (.I0(valid_count[3]),
        .I1(m_axis_tlast1[3]),
        .I2(m_axis_tlast1[5]),
        .I3(valid_count[5]),
        .I4(m_axis_tlast1[4]),
        .I5(valid_count[4]),
        .O(m_axis_tlast_i_15_n_0));
  LUT6 #(
    .INIT(64'h6006000000006006)) 
    m_axis_tlast_i_16
       (.I0(valid_count[0]),
        .I1(count[0]),
        .I2(m_axis_tlast1[2]),
        .I3(valid_count[2]),
        .I4(m_axis_tlast1[1]),
        .I5(valid_count[1]),
        .O(m_axis_tlast_i_16_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    m_axis_tlast_i_2
       (.I0(s_axis_tready),
        .I1(s_axis_tvalid),
        .I2(m_axis_tlast0),
        .O(m_axis_tlast_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_20
       (.I0(count[24]),
        .O(m_axis_tlast_i_20_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_21
       (.I0(count[23]),
        .O(m_axis_tlast_i_21_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_22
       (.I0(count[22]),
        .O(m_axis_tlast_i_22_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_23
       (.I0(count[21]),
        .O(m_axis_tlast_i_23_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_26
       (.I0(count[20]),
        .O(m_axis_tlast_i_26_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_27
       (.I0(count[19]),
        .O(m_axis_tlast_i_27_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_28
       (.I0(count[18]),
        .O(m_axis_tlast_i_28_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_29
       (.I0(count[17]),
        .O(m_axis_tlast_i_29_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_30
       (.I0(count[16]),
        .O(m_axis_tlast_i_30_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_31
       (.I0(count[15]),
        .O(m_axis_tlast_i_31_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_32
       (.I0(count[14]),
        .O(m_axis_tlast_i_32_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_33
       (.I0(count[13]),
        .O(m_axis_tlast_i_33_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_34
       (.I0(count[12]),
        .O(m_axis_tlast_i_34_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_35
       (.I0(count[11]),
        .O(m_axis_tlast_i_35_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_36
       (.I0(count[10]),
        .O(m_axis_tlast_i_36_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_37
       (.I0(count[9]),
        .O(m_axis_tlast_i_37_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_38
       (.I0(count[8]),
        .O(m_axis_tlast_i_38_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_39
       (.I0(count[7]),
        .O(m_axis_tlast_i_39_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_40
       (.I0(count[6]),
        .O(m_axis_tlast_i_40_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_41
       (.I0(count[5]),
        .O(m_axis_tlast_i_41_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_42
       (.I0(count[4]),
        .O(m_axis_tlast_i_42_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_43
       (.I0(count[3]),
        .O(m_axis_tlast_i_43_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_44
       (.I0(count[2]),
        .O(m_axis_tlast_i_44_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tlast_i_45
       (.I0(count[1]),
        .O(m_axis_tlast_i_45_n_0));
  LUT3 #(
    .INIT(8'h90)) 
    m_axis_tlast_i_6
       (.I0(valid_count[24]),
        .I1(m_axis_tlast1[24]),
        .I2(m_axis_tlast_reg_i_5_n_3),
        .O(m_axis_tlast_i_6_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    m_axis_tlast_i_8
       (.I0(valid_count[21]),
        .I1(m_axis_tlast1[21]),
        .I2(m_axis_tlast1[23]),
        .I3(valid_count[23]),
        .I4(m_axis_tlast1[22]),
        .I5(valid_count[22]),
        .O(m_axis_tlast_i_8_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    m_axis_tlast_i_9
       (.I0(valid_count[18]),
        .I1(m_axis_tlast1[18]),
        .I2(m_axis_tlast1[20]),
        .I3(valid_count[20]),
        .I4(m_axis_tlast1[19]),
        .I5(valid_count[19]),
        .O(m_axis_tlast_i_9_n_0));
  FDRE m_axis_tlast_reg
       (.C(clk),
        .CE(1'b1),
        .D(m_axis_tlast_i_1_n_0),
        .Q(m_axis_tlast),
        .R(1'b0));
  CARRY4 m_axis_tlast_reg_i_12
       (.CI(m_axis_tlast_reg_i_17_n_0),
        .CO({m_axis_tlast_reg_i_12_n_0,m_axis_tlast_reg_i_12_n_1,m_axis_tlast_reg_i_12_n_2,m_axis_tlast_reg_i_12_n_3}),
        .CYINIT(1'b0),
        .DI(count[24:21]),
        .O(m_axis_tlast1[24:21]),
        .S({m_axis_tlast_i_20_n_0,m_axis_tlast_i_21_n_0,m_axis_tlast_i_22_n_0,m_axis_tlast_i_23_n_0}));
  CARRY4 m_axis_tlast_reg_i_17
       (.CI(m_axis_tlast_reg_i_18_n_0),
        .CO({m_axis_tlast_reg_i_17_n_0,m_axis_tlast_reg_i_17_n_1,m_axis_tlast_reg_i_17_n_2,m_axis_tlast_reg_i_17_n_3}),
        .CYINIT(1'b0),
        .DI(count[20:17]),
        .O(m_axis_tlast1[20:17]),
        .S({m_axis_tlast_i_26_n_0,m_axis_tlast_i_27_n_0,m_axis_tlast_i_28_n_0,m_axis_tlast_i_29_n_0}));
  CARRY4 m_axis_tlast_reg_i_18
       (.CI(m_axis_tlast_reg_i_19_n_0),
        .CO({m_axis_tlast_reg_i_18_n_0,m_axis_tlast_reg_i_18_n_1,m_axis_tlast_reg_i_18_n_2,m_axis_tlast_reg_i_18_n_3}),
        .CYINIT(1'b0),
        .DI(count[16:13]),
        .O(m_axis_tlast1[16:13]),
        .S({m_axis_tlast_i_30_n_0,m_axis_tlast_i_31_n_0,m_axis_tlast_i_32_n_0,m_axis_tlast_i_33_n_0}));
  CARRY4 m_axis_tlast_reg_i_19
       (.CI(m_axis_tlast_reg_i_24_n_0),
        .CO({m_axis_tlast_reg_i_19_n_0,m_axis_tlast_reg_i_19_n_1,m_axis_tlast_reg_i_19_n_2,m_axis_tlast_reg_i_19_n_3}),
        .CYINIT(1'b0),
        .DI(count[12:9]),
        .O(m_axis_tlast1[12:9]),
        .S({m_axis_tlast_i_34_n_0,m_axis_tlast_i_35_n_0,m_axis_tlast_i_36_n_0,m_axis_tlast_i_37_n_0}));
  CARRY4 m_axis_tlast_reg_i_24
       (.CI(m_axis_tlast_reg_i_25_n_0),
        .CO({m_axis_tlast_reg_i_24_n_0,m_axis_tlast_reg_i_24_n_1,m_axis_tlast_reg_i_24_n_2,m_axis_tlast_reg_i_24_n_3}),
        .CYINIT(1'b0),
        .DI(count[8:5]),
        .O(m_axis_tlast1[8:5]),
        .S({m_axis_tlast_i_38_n_0,m_axis_tlast_i_39_n_0,m_axis_tlast_i_40_n_0,m_axis_tlast_i_41_n_0}));
  CARRY4 m_axis_tlast_reg_i_25
       (.CI(1'b0),
        .CO({m_axis_tlast_reg_i_25_n_0,m_axis_tlast_reg_i_25_n_1,m_axis_tlast_reg_i_25_n_2,m_axis_tlast_reg_i_25_n_3}),
        .CYINIT(count[0]),
        .DI(count[4:1]),
        .O(m_axis_tlast1[4:1]),
        .S({m_axis_tlast_i_42_n_0,m_axis_tlast_i_43_n_0,m_axis_tlast_i_44_n_0,m_axis_tlast_i_45_n_0}));
  CARRY4 m_axis_tlast_reg_i_3
       (.CI(m_axis_tlast_reg_i_4_n_0),
        .CO({NLW_m_axis_tlast_reg_i_3_CO_UNCONNECTED[3],m_axis_tlast0,m_axis_tlast_reg_i_3_n_2,m_axis_tlast_reg_i_3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_m_axis_tlast_reg_i_3_O_UNCONNECTED[3:0]),
        .S({1'b0,m_axis_tlast_reg_i_5_n_3,m_axis_tlast_reg_i_5_n_3,m_axis_tlast_i_6_n_0}));
  CARRY4 m_axis_tlast_reg_i_4
       (.CI(m_axis_tlast_reg_i_7_n_0),
        .CO({m_axis_tlast_reg_i_4_n_0,m_axis_tlast_reg_i_4_n_1,m_axis_tlast_reg_i_4_n_2,m_axis_tlast_reg_i_4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_m_axis_tlast_reg_i_4_O_UNCONNECTED[3:0]),
        .S({m_axis_tlast_i_8_n_0,m_axis_tlast_i_9_n_0,m_axis_tlast_i_10_n_0,m_axis_tlast_i_11_n_0}));
  CARRY4 m_axis_tlast_reg_i_5
       (.CI(m_axis_tlast_reg_i_12_n_0),
        .CO({NLW_m_axis_tlast_reg_i_5_CO_UNCONNECTED[3:1],m_axis_tlast_reg_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_m_axis_tlast_reg_i_5_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  CARRY4 m_axis_tlast_reg_i_7
       (.CI(1'b0),
        .CO({m_axis_tlast_reg_i_7_n_0,m_axis_tlast_reg_i_7_n_1,m_axis_tlast_reg_i_7_n_2,m_axis_tlast_reg_i_7_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_m_axis_tlast_reg_i_7_O_UNCONNECTED[3:0]),
        .S({m_axis_tlast_i_13_n_0,m_axis_tlast_i_14_n_0,m_axis_tlast_i_15_n_0,m_axis_tlast_i_16_n_0}));
  LUT6 #(
    .INIT(64'h00000000FF2A002A)) 
    m_axis_tvalid_i_1
       (.I0(m_axis_tvalid),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(m_axis_tready),
        .I3(\FSM_onehot_state_reg_n_0_[1] ),
        .I4(s_axis_tvalid),
        .I5(valid_count_reg0),
        .O(m_axis_tvalid_i_1_n_0));
  FDRE m_axis_tvalid_reg
       (.C(clk),
        .CE(1'b1),
        .D(m_axis_tvalid_i_1_n_0),
        .Q(m_axis_tvalid),
        .R(1'b0));
  FDSE s_axis_tready_reg
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(m_axis_tready),
        .Q(s_axis_tready),
        .S(valid_count_reg0));
  LUT3 #(
    .INIT(8'h6A)) 
    \valid_count[3]_i_2 
       (.I0(valid_count[0]),
        .I1(s_axis_tready),
        .I2(s_axis_tvalid),
        .O(\valid_count[3]_i_2_n_0 ));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[0] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[0]),
        .Q(valid_count[0]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[10] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[10]),
        .Q(valid_count[10]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[11] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[11]),
        .Q(valid_count[11]),
        .R(valid_count_reg0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \valid_count_reg[11]_i_1 
       (.CI(\valid_count_reg[7]_i_1_n_0 ),
        .CO({\valid_count_reg[11]_i_1_n_0 ,\valid_count_reg[11]_i_1_n_1 ,\valid_count_reg[11]_i_1_n_2 ,\valid_count_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(valid_count0_in[11:8]),
        .S(valid_count[11:8]));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[12] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[12]),
        .Q(valid_count[12]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[13] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[13]),
        .Q(valid_count[13]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[14] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[14]),
        .Q(valid_count[14]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[15] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[15]),
        .Q(valid_count[15]),
        .R(valid_count_reg0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \valid_count_reg[15]_i_1 
       (.CI(\valid_count_reg[11]_i_1_n_0 ),
        .CO({\valid_count_reg[15]_i_1_n_0 ,\valid_count_reg[15]_i_1_n_1 ,\valid_count_reg[15]_i_1_n_2 ,\valid_count_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(valid_count0_in[15:12]),
        .S(valid_count[15:12]));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[16] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[16]),
        .Q(valid_count[16]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[17] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[17]),
        .Q(valid_count[17]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[18] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[18]),
        .Q(valid_count[18]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[19] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[19]),
        .Q(valid_count[19]),
        .R(valid_count_reg0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \valid_count_reg[19]_i_1 
       (.CI(\valid_count_reg[15]_i_1_n_0 ),
        .CO({\valid_count_reg[19]_i_1_n_0 ,\valid_count_reg[19]_i_1_n_1 ,\valid_count_reg[19]_i_1_n_2 ,\valid_count_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(valid_count0_in[19:16]),
        .S(valid_count[19:16]));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[1] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[1]),
        .Q(valid_count[1]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[20] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[20]),
        .Q(valid_count[20]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[21] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[21]),
        .Q(valid_count[21]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[22] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[22]),
        .Q(valid_count[22]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[23] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[23]),
        .Q(valid_count[23]),
        .R(valid_count_reg0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \valid_count_reg[23]_i_1 
       (.CI(\valid_count_reg[19]_i_1_n_0 ),
        .CO({\valid_count_reg[23]_i_1_n_0 ,\valid_count_reg[23]_i_1_n_1 ,\valid_count_reg[23]_i_1_n_2 ,\valid_count_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(valid_count0_in[23:20]),
        .S(valid_count[23:20]));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[24] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[24]),
        .Q(valid_count[24]),
        .R(valid_count_reg0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \valid_count_reg[24]_i_1 
       (.CI(\valid_count_reg[23]_i_1_n_0 ),
        .CO(\NLW_valid_count_reg[24]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_valid_count_reg[24]_i_1_O_UNCONNECTED [3:1],valid_count0_in[24]}),
        .S({1'b0,1'b0,1'b0,valid_count[24]}));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[2] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[2]),
        .Q(valid_count[2]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[3] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[3]),
        .Q(valid_count[3]),
        .R(valid_count_reg0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \valid_count_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\valid_count_reg[3]_i_1_n_0 ,\valid_count_reg[3]_i_1_n_1 ,\valid_count_reg[3]_i_1_n_2 ,\valid_count_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,valid_count[0]}),
        .O(valid_count0_in[3:0]),
        .S({valid_count[3:1],\valid_count[3]_i_2_n_0 }));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[4] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[4]),
        .Q(valid_count[4]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[5] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[5]),
        .Q(valid_count[5]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[6] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[6]),
        .Q(valid_count[6]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[7] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[7]),
        .Q(valid_count[7]),
        .R(valid_count_reg0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \valid_count_reg[7]_i_1 
       (.CI(\valid_count_reg[3]_i_1_n_0 ),
        .CO({\valid_count_reg[7]_i_1_n_0 ,\valid_count_reg[7]_i_1_n_1 ,\valid_count_reg[7]_i_1_n_2 ,\valid_count_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(valid_count0_in[7:4]),
        .S(valid_count[7:4]));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[8] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[8]),
        .Q(valid_count[8]),
        .R(valid_count_reg0));
  (* KEEP = "yes" *) 
  (* mark_debug = "true" *) 
  FDRE \valid_count_reg[9] 
       (.C(clk),
        .CE(\FSM_onehot_state_reg_n_0_[1] ),
        .D(valid_count0_in[9]),
        .Q(valid_count[9]),
        .R(valid_count_reg0));
endmodule

(* CHECK_LICENSE_TYPE = "system_stream_tlaster_0_0,stream_tlaster,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "stream_tlaster,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clk,
    start,
    count,
    m_axis_tdata,
    m_axis_tvalid,
    m_axis_tlast,
    m_axis_tready,
    s_axis_tdata,
    s_axis_tvalid,
    s_axis_tready);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m_axis:s_axis, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  input start;
  input [24:0]count;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TDATA" *) output [15:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TVALID" *) output m_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TLAST" *) output m_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) input m_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TDATA" *) input [15:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TVALID" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) output s_axis_tready;

  wire \<const0> ;
  wire clk;
  wire [24:0]count;
  wire [11:0]\^m_axis_tdata ;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire [15:0]s_axis_tdata;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire start;
  wire [15:12]NLW_inst_m_axis_tdata_UNCONNECTED;

  assign m_axis_tdata[15] = \<const0> ;
  assign m_axis_tdata[14] = \<const0> ;
  assign m_axis_tdata[13] = \<const0> ;
  assign m_axis_tdata[12] = \<const0> ;
  assign m_axis_tdata[11:0] = \^m_axis_tdata [11:0];
  GND GND
       (.G(\<const0> ));
  (* IDLE = "0" *) 
  (* KEEP_HIERARCHY = "soft" *) 
  (* RUNNING = "1" *) 
  (* WAIT_FOR_TREADY = "2" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_stream_tlaster inst
       (.clk(clk),
        .count(count),
        .m_axis_tdata({NLW_inst_m_axis_tdata_UNCONNECTED[15:12],\^m_axis_tdata }),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid),
        .s_axis_tdata({s_axis_tdata[15:4],1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tready(s_axis_tready),
        .s_axis_tvalid(s_axis_tvalid),
        .start(start));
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
