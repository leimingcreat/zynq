-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
-- Date        : Tue Jun  9 20:49:30 2026
-- Host        : LAPTOP-EK7QUDN9 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ system_axi_stream_tlaster_w_0_0_stub.vhdl
-- Design      : system_axi_stream_tlaster_w_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    aclk : in STD_LOGIC;
    areset_n : in STD_LOGIC;
    awvalid : in STD_LOGIC;
    awready : out STD_LOGIC;
    awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    wvalid : in STD_LOGIC;
    wready : out STD_LOGIC;
    wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    bvalid : out STD_LOGIC;
    bready : in STD_LOGIC;
    bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    arvalid : in STD_LOGIC;
    arready : out STD_LOGIC;
    araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    rvalid : out STD_LOGIC;
    rready : in STD_LOGIC;
    rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    start_start_en_o : out STD_LOGIC;
    count_count_o : out STD_LOGIC_VECTOR ( 24 downto 0 )
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "aclk,areset_n,awvalid,awready,awaddr[2:0],awprot[2:0],wvalid,wready,wdata[31:0],wstrb[3:0],bvalid,bready,bresp[1:0],arvalid,arready,araddr[2:0],arprot[2:0],rvalid,rready,rdata[31:0],rresp[1:0],start_start_en_o,count_count_o[24:0]";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "axi_stream_tlaster_wrapper,Vivado 2020.2";
begin
end;
