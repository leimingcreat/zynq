-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
-- Date        : Sat Jun  6 17:31:47 2026
-- Host        : LAPTOP-EK7QUDN9 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/Administrator/Desktop/1_hello_world/hello_world.srcs/sources_1/bd/system/ip/system_led_blink_0_0/system_led_blink_0_0_stub.vhdl
-- Design      : system_led_blink_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_led_blink_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    led : out STD_LOGIC
  );

end system_led_blink_0_0;

architecture stub of system_led_blink_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,rst_n,led";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "led_blink,Vivado 2020.2";
begin
end;
