// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Sat Jun  6 17:31:47 2026
// Host        : LAPTOP-EK7QUDN9 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ system_led_blink_0_0_sim_netlist.v
// Design      : system_led_blink_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_led_blink
   (led,
    rst_n,
    clk);
  output led;
  input rst_n;
  input clk;

  wire clk;
  wire \counter[0]_i_2_n_0 ;
  wire \counter[0]_i_3_n_0 ;
  wire \counter[0]_i_4_n_0 ;
  wire \counter[0]_i_5_n_0 ;
  wire \counter[0]_i_6_n_0 ;
  wire \counter[12]_i_2_n_0 ;
  wire \counter[12]_i_3_n_0 ;
  wire \counter[12]_i_4_n_0 ;
  wire \counter[12]_i_5_n_0 ;
  wire \counter[16]_i_2_n_0 ;
  wire \counter[16]_i_3_n_0 ;
  wire \counter[16]_i_4_n_0 ;
  wire \counter[16]_i_5_n_0 ;
  wire \counter[20]_i_2_n_0 ;
  wire \counter[20]_i_3_n_0 ;
  wire \counter[20]_i_4_n_0 ;
  wire \counter[20]_i_5_n_0 ;
  wire \counter[24]_i_2_n_0 ;
  wire \counter[24]_i_3_n_0 ;
  wire \counter[4]_i_2_n_0 ;
  wire \counter[4]_i_3_n_0 ;
  wire \counter[4]_i_4_n_0 ;
  wire \counter[4]_i_5_n_0 ;
  wire \counter[8]_i_2_n_0 ;
  wire \counter[8]_i_3_n_0 ;
  wire \counter[8]_i_4_n_0 ;
  wire \counter[8]_i_5_n_0 ;
  wire [25:0]counter_reg;
  wire \counter_reg[0]_i_1_n_0 ;
  wire \counter_reg[0]_i_1_n_1 ;
  wire \counter_reg[0]_i_1_n_2 ;
  wire \counter_reg[0]_i_1_n_3 ;
  wire \counter_reg[0]_i_1_n_4 ;
  wire \counter_reg[0]_i_1_n_5 ;
  wire \counter_reg[0]_i_1_n_6 ;
  wire \counter_reg[0]_i_1_n_7 ;
  wire \counter_reg[12]_i_1_n_0 ;
  wire \counter_reg[12]_i_1_n_1 ;
  wire \counter_reg[12]_i_1_n_2 ;
  wire \counter_reg[12]_i_1_n_3 ;
  wire \counter_reg[12]_i_1_n_4 ;
  wire \counter_reg[12]_i_1_n_5 ;
  wire \counter_reg[12]_i_1_n_6 ;
  wire \counter_reg[12]_i_1_n_7 ;
  wire \counter_reg[16]_i_1_n_0 ;
  wire \counter_reg[16]_i_1_n_1 ;
  wire \counter_reg[16]_i_1_n_2 ;
  wire \counter_reg[16]_i_1_n_3 ;
  wire \counter_reg[16]_i_1_n_4 ;
  wire \counter_reg[16]_i_1_n_5 ;
  wire \counter_reg[16]_i_1_n_6 ;
  wire \counter_reg[16]_i_1_n_7 ;
  wire \counter_reg[20]_i_1_n_0 ;
  wire \counter_reg[20]_i_1_n_1 ;
  wire \counter_reg[20]_i_1_n_2 ;
  wire \counter_reg[20]_i_1_n_3 ;
  wire \counter_reg[20]_i_1_n_4 ;
  wire \counter_reg[20]_i_1_n_5 ;
  wire \counter_reg[20]_i_1_n_6 ;
  wire \counter_reg[20]_i_1_n_7 ;
  wire \counter_reg[24]_i_1_n_3 ;
  wire \counter_reg[24]_i_1_n_6 ;
  wire \counter_reg[24]_i_1_n_7 ;
  wire \counter_reg[4]_i_1_n_0 ;
  wire \counter_reg[4]_i_1_n_1 ;
  wire \counter_reg[4]_i_1_n_2 ;
  wire \counter_reg[4]_i_1_n_3 ;
  wire \counter_reg[4]_i_1_n_4 ;
  wire \counter_reg[4]_i_1_n_5 ;
  wire \counter_reg[4]_i_1_n_6 ;
  wire \counter_reg[4]_i_1_n_7 ;
  wire \counter_reg[8]_i_1_n_0 ;
  wire \counter_reg[8]_i_1_n_1 ;
  wire \counter_reg[8]_i_1_n_2 ;
  wire \counter_reg[8]_i_1_n_3 ;
  wire \counter_reg[8]_i_1_n_4 ;
  wire \counter_reg[8]_i_1_n_5 ;
  wire \counter_reg[8]_i_1_n_6 ;
  wire \counter_reg[8]_i_1_n_7 ;
  wire led;
  wire led_i_10_n_0;
  wire led_i_11_n_0;
  wire led_i_1_n_0;
  wire led_i_2_n_0;
  wire led_i_3_n_0;
  wire led_i_4_n_0;
  wire led_i_5_n_0;
  wire led_i_6_n_0;
  wire led_i_7_n_0;
  wire led_i_8_n_0;
  wire led_i_9_n_0;
  wire rst_n;
  wire [3:1]\NLW_counter_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_counter_reg[24]_i_1_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[0]_i_2 
       (.I0(counter_reg[0]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[0]_i_3 
       (.I0(counter_reg[3]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[0]_i_4 
       (.I0(counter_reg[2]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[0]_i_5 
       (.I0(counter_reg[1]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0001111155555555)) 
    \counter[0]_i_6 
       (.I0(counter_reg[0]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[12]_i_2 
       (.I0(counter_reg[15]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[12]_i_3 
       (.I0(counter_reg[14]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[12]_i_4 
       (.I0(counter_reg[13]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[12]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[12]_i_5 
       (.I0(counter_reg[12]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[12]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h01005500FF00FF00)) 
    \counter[16]_i_2 
       (.I0(led_i_3_n_0),
        .I1(led_i_4_n_0),
        .I2(led_i_5_n_0),
        .I3(counter_reg[19]),
        .I4(counter_reg[20]),
        .I5(led_i_7_n_0),
        .O(\counter[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[16]_i_3 
       (.I0(counter_reg[18]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[16]_i_4 
       (.I0(counter_reg[17]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[16]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[16]_i_5 
       (.I0(counter_reg[16]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[16]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[20]_i_2 
       (.I0(counter_reg[23]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[20]_i_3 
       (.I0(counter_reg[22]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[20]_i_4 
       (.I0(counter_reg[21]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[20]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h01550000FFFF0000)) 
    \counter[20]_i_5 
       (.I0(led_i_3_n_0),
        .I1(led_i_4_n_0),
        .I2(led_i_5_n_0),
        .I3(counter_reg[19]),
        .I4(counter_reg[20]),
        .I5(led_i_7_n_0),
        .O(\counter[20]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0155FFFF00000000)) 
    \counter[24]_i_2 
       (.I0(led_i_3_n_0),
        .I1(led_i_4_n_0),
        .I2(led_i_5_n_0),
        .I3(led_i_6_n_0),
        .I4(counter_reg[24]),
        .I5(counter_reg[25]),
        .O(\counter[24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h01550000FFFF0000)) 
    \counter[24]_i_3 
       (.I0(led_i_3_n_0),
        .I1(led_i_4_n_0),
        .I2(led_i_5_n_0),
        .I3(led_i_6_n_0),
        .I4(counter_reg[24]),
        .I5(counter_reg[25]),
        .O(\counter[24]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[4]_i_2 
       (.I0(counter_reg[7]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[4]_i_3 
       (.I0(counter_reg[6]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[4]_i_4 
       (.I0(counter_reg[5]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[4]_i_5 
       (.I0(counter_reg[4]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[8]_i_2 
       (.I0(counter_reg[11]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[8]_i_3 
       (.I0(counter_reg[10]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[8]_i_4 
       (.I0(counter_reg[9]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00022222AAAAAAAA)) 
    \counter[8]_i_5 
       (.I0(counter_reg[8]),
        .I1(led_i_3_n_0),
        .I2(led_i_4_n_0),
        .I3(led_i_5_n_0),
        .I4(led_i_6_n_0),
        .I5(led_i_7_n_0),
        .O(\counter[8]_i_5_n_0 ));
  FDCE \counter_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[0]_i_1_n_7 ),
        .Q(counter_reg[0]));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[0]_i_1 
       (.CI(1'b0),
        .CO({\counter_reg[0]_i_1_n_0 ,\counter_reg[0]_i_1_n_1 ,\counter_reg[0]_i_1_n_2 ,\counter_reg[0]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\counter[0]_i_2_n_0 }),
        .O({\counter_reg[0]_i_1_n_4 ,\counter_reg[0]_i_1_n_5 ,\counter_reg[0]_i_1_n_6 ,\counter_reg[0]_i_1_n_7 }),
        .S({\counter[0]_i_3_n_0 ,\counter[0]_i_4_n_0 ,\counter[0]_i_5_n_0 ,\counter[0]_i_6_n_0 }));
  FDCE \counter_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[8]_i_1_n_5 ),
        .Q(counter_reg[10]));
  FDCE \counter_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[8]_i_1_n_4 ),
        .Q(counter_reg[11]));
  FDCE \counter_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[12]_i_1_n_7 ),
        .Q(counter_reg[12]));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[12]_i_1 
       (.CI(\counter_reg[8]_i_1_n_0 ),
        .CO({\counter_reg[12]_i_1_n_0 ,\counter_reg[12]_i_1_n_1 ,\counter_reg[12]_i_1_n_2 ,\counter_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[12]_i_1_n_4 ,\counter_reg[12]_i_1_n_5 ,\counter_reg[12]_i_1_n_6 ,\counter_reg[12]_i_1_n_7 }),
        .S({\counter[12]_i_2_n_0 ,\counter[12]_i_3_n_0 ,\counter[12]_i_4_n_0 ,\counter[12]_i_5_n_0 }));
  FDCE \counter_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[12]_i_1_n_6 ),
        .Q(counter_reg[13]));
  FDCE \counter_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[12]_i_1_n_5 ),
        .Q(counter_reg[14]));
  FDCE \counter_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[12]_i_1_n_4 ),
        .Q(counter_reg[15]));
  FDCE \counter_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[16]_i_1_n_7 ),
        .Q(counter_reg[16]));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[16]_i_1 
       (.CI(\counter_reg[12]_i_1_n_0 ),
        .CO({\counter_reg[16]_i_1_n_0 ,\counter_reg[16]_i_1_n_1 ,\counter_reg[16]_i_1_n_2 ,\counter_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[16]_i_1_n_4 ,\counter_reg[16]_i_1_n_5 ,\counter_reg[16]_i_1_n_6 ,\counter_reg[16]_i_1_n_7 }),
        .S({\counter[16]_i_2_n_0 ,\counter[16]_i_3_n_0 ,\counter[16]_i_4_n_0 ,\counter[16]_i_5_n_0 }));
  FDCE \counter_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[16]_i_1_n_6 ),
        .Q(counter_reg[17]));
  FDCE \counter_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[16]_i_1_n_5 ),
        .Q(counter_reg[18]));
  FDCE \counter_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[16]_i_1_n_4 ),
        .Q(counter_reg[19]));
  FDCE \counter_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[0]_i_1_n_6 ),
        .Q(counter_reg[1]));
  FDCE \counter_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[20]_i_1_n_7 ),
        .Q(counter_reg[20]));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[20]_i_1 
       (.CI(\counter_reg[16]_i_1_n_0 ),
        .CO({\counter_reg[20]_i_1_n_0 ,\counter_reg[20]_i_1_n_1 ,\counter_reg[20]_i_1_n_2 ,\counter_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[20]_i_1_n_4 ,\counter_reg[20]_i_1_n_5 ,\counter_reg[20]_i_1_n_6 ,\counter_reg[20]_i_1_n_7 }),
        .S({\counter[20]_i_2_n_0 ,\counter[20]_i_3_n_0 ,\counter[20]_i_4_n_0 ,\counter[20]_i_5_n_0 }));
  FDCE \counter_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[20]_i_1_n_6 ),
        .Q(counter_reg[21]));
  FDCE \counter_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[20]_i_1_n_5 ),
        .Q(counter_reg[22]));
  FDCE \counter_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[20]_i_1_n_4 ),
        .Q(counter_reg[23]));
  FDCE \counter_reg[24] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[24]_i_1_n_7 ),
        .Q(counter_reg[24]));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[24]_i_1 
       (.CI(\counter_reg[20]_i_1_n_0 ),
        .CO({\NLW_counter_reg[24]_i_1_CO_UNCONNECTED [3:1],\counter_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_counter_reg[24]_i_1_O_UNCONNECTED [3:2],\counter_reg[24]_i_1_n_6 ,\counter_reg[24]_i_1_n_7 }),
        .S({1'b0,1'b0,\counter[24]_i_2_n_0 ,\counter[24]_i_3_n_0 }));
  FDCE \counter_reg[25] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[24]_i_1_n_6 ),
        .Q(counter_reg[25]));
  FDCE \counter_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[0]_i_1_n_5 ),
        .Q(counter_reg[2]));
  FDCE \counter_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[0]_i_1_n_4 ),
        .Q(counter_reg[3]));
  FDCE \counter_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[4]_i_1_n_7 ),
        .Q(counter_reg[4]));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[4]_i_1 
       (.CI(\counter_reg[0]_i_1_n_0 ),
        .CO({\counter_reg[4]_i_1_n_0 ,\counter_reg[4]_i_1_n_1 ,\counter_reg[4]_i_1_n_2 ,\counter_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[4]_i_1_n_4 ,\counter_reg[4]_i_1_n_5 ,\counter_reg[4]_i_1_n_6 ,\counter_reg[4]_i_1_n_7 }),
        .S({\counter[4]_i_2_n_0 ,\counter[4]_i_3_n_0 ,\counter[4]_i_4_n_0 ,\counter[4]_i_5_n_0 }));
  FDCE \counter_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[4]_i_1_n_6 ),
        .Q(counter_reg[5]));
  FDCE \counter_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[4]_i_1_n_5 ),
        .Q(counter_reg[6]));
  FDCE \counter_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[4]_i_1_n_4 ),
        .Q(counter_reg[7]));
  FDCE \counter_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[8]_i_1_n_7 ),
        .Q(counter_reg[8]));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[8]_i_1 
       (.CI(\counter_reg[4]_i_1_n_0 ),
        .CO({\counter_reg[8]_i_1_n_0 ,\counter_reg[8]_i_1_n_1 ,\counter_reg[8]_i_1_n_2 ,\counter_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[8]_i_1_n_4 ,\counter_reg[8]_i_1_n_5 ,\counter_reg[8]_i_1_n_6 ,\counter_reg[8]_i_1_n_7 }),
        .S({\counter[8]_i_2_n_0 ,\counter[8]_i_3_n_0 ,\counter[8]_i_4_n_0 ,\counter[8]_i_5_n_0 }));
  FDCE \counter_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(\counter_reg[8]_i_1_n_6 ),
        .Q(counter_reg[9]));
  LUT6 #(
    .INIT(64'h0155FFFFFEAA0000)) 
    led_i_1
       (.I0(led_i_3_n_0),
        .I1(led_i_4_n_0),
        .I2(led_i_5_n_0),
        .I3(led_i_6_n_0),
        .I4(led_i_7_n_0),
        .I5(led),
        .O(led_i_1_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    led_i_10
       (.I0(counter_reg[1]),
        .I1(counter_reg[0]),
        .I2(counter_reg[3]),
        .I3(counter_reg[2]),
        .O(led_i_10_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    led_i_11
       (.I0(counter_reg[8]),
        .I1(counter_reg[9]),
        .O(led_i_11_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    led_i_2
       (.I0(rst_n),
        .O(led_i_2_n_0));
  LUT3 #(
    .INIT(8'hFE)) 
    led_i_3
       (.I0(counter_reg[22]),
        .I1(counter_reg[21]),
        .I2(counter_reg[23]),
        .O(led_i_3_n_0));
  LUT4 #(
    .INIT(16'hFEEE)) 
    led_i_4
       (.I0(counter_reg[18]),
        .I1(counter_reg[17]),
        .I2(counter_reg[15]),
        .I3(counter_reg[16]),
        .O(led_i_4_n_0));
  LUT6 #(
    .INIT(64'hA8A8A8A8A8888888)) 
    led_i_5
       (.I0(led_i_8_n_0),
        .I1(counter_reg[11]),
        .I2(counter_reg[10]),
        .I3(led_i_9_n_0),
        .I4(led_i_10_n_0),
        .I5(led_i_11_n_0),
        .O(led_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    led_i_6
       (.I0(counter_reg[19]),
        .I1(counter_reg[20]),
        .O(led_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    led_i_7
       (.I0(counter_reg[24]),
        .I1(counter_reg[25]),
        .O(led_i_7_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    led_i_8
       (.I0(counter_reg[12]),
        .I1(counter_reg[16]),
        .I2(counter_reg[14]),
        .I3(counter_reg[13]),
        .O(led_i_8_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    led_i_9
       (.I0(counter_reg[7]),
        .I1(counter_reg[6]),
        .I2(counter_reg[5]),
        .I3(counter_reg[4]),
        .O(led_i_9_n_0));
  FDCE led_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(led_i_2_n_0),
        .D(led_i_1_n_0),
        .Q(led));
endmodule

(* CHECK_LICENSE_TYPE = "system_led_blink_0_0,led_blink,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "led_blink,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clk,
    rst_n,
    led);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  output led;

  wire clk;
  wire led;
  wire rst_n;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_led_blink inst
       (.clk(clk),
        .led(led),
        .rst_n(rst_n));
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
