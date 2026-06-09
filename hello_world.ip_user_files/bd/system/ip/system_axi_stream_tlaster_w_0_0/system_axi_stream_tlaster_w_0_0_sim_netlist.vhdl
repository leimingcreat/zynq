-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
-- Date        : Sat Jun  6 17:34:53 2026
-- Host        : LAPTOP-EK7QUDN9 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/Administrator/Desktop/1_hello_world/hello_world.srcs/sources_1/bd/system/ip/system_axi_stream_tlaster_w_0_0/system_axi_stream_tlaster_w_0_0_sim_netlist.vhdl
-- Design      : system_axi_stream_tlaster_w_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_axi_stream_tlaster_w_0_0_axi_stream_tlaster_wrapper is
  port (
    count_count_o : out STD_LOGIC_VECTOR ( 24 downto 0 );
    rdata : out STD_LOGIC_VECTOR ( 24 downto 0 );
    start_start_en_o : out STD_LOGIC;
    rvalid : out STD_LOGIC;
    awready : out STD_LOGIC;
    wready : out STD_LOGIC;
    arready : out STD_LOGIC;
    axi_wdone_reg_0 : out STD_LOGIC;
    aclk : in STD_LOGIC;
    wdata : in STD_LOGIC_VECTOR ( 24 downto 0 );
    areset_n : in STD_LOGIC;
    wvalid : in STD_LOGIC;
    awvalid : in STD_LOGIC;
    arvalid : in STD_LOGIC;
    rready : in STD_LOGIC;
    bready : in STD_LOGIC;
    awaddr : in STD_LOGIC_VECTOR ( 2 to 2 );
    araddr : in STD_LOGIC_VECTOR ( 2 to 2 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of system_axi_stream_tlaster_w_0_0_axi_stream_tlaster_wrapper : entity is "axi_stream_tlaster_wrapper";
end system_axi_stream_tlaster_w_0_0_axi_stream_tlaster_wrapper;

architecture STRUCTURE of system_axi_stream_tlaster_w_0_0_axi_stream_tlaster_wrapper is
  signal axi_arset : STD_LOGIC;
  signal axi_arset_i_1_n_0 : STD_LOGIC;
  signal axi_awset : STD_LOGIC;
  signal axi_awset_i_1_n_0 : STD_LOGIC;
  signal axi_rdone_i_1_n_0 : STD_LOGIC;
  signal axi_wdone_i_2_n_0 : STD_LOGIC;
  signal \^axi_wdone_reg_0\ : STD_LOGIC;
  signal axi_wset_i_1_n_0 : STD_LOGIC;
  signal axi_wset_reg_n_0 : STD_LOGIC;
  signal \^count_count_o\ : STD_LOGIC_VECTOR ( 24 downto 0 );
  signal count_wack : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal rd_ack : STD_LOGIC;
  signal \rd_addr[2]_i_1_n_0\ : STD_LOGIC;
  signal \rd_addr_reg_n_0_[2]\ : STD_LOGIC;
  signal \rd_dat_d0__0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal rd_data : STD_LOGIC_VECTOR ( 24 to 24 );
  signal \rd_data_reg_n_0_[0]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[10]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[11]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[12]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[13]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[14]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[15]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[16]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[17]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[18]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[19]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[1]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[20]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[21]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[22]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[23]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[24]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[2]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[3]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[4]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[5]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[6]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[7]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[8]\ : STD_LOGIC;
  signal \rd_data_reg_n_0_[9]\ : STD_LOGIC;
  signal rd_req : STD_LOGIC;
  signal rd_req0 : STD_LOGIC;
  signal \^rvalid\ : STD_LOGIC;
  signal \^start_start_en_o\ : STD_LOGIC;
  signal start_start_en_reg_i_1_n_0 : STD_LOGIC;
  signal \wr_addr[2]_i_1_n_0\ : STD_LOGIC;
  signal \wr_addr_reg_n_0_[2]\ : STD_LOGIC;
  signal wr_adr_d0 : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[0]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[10]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[11]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[12]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[13]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[14]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[15]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[16]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[17]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[18]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[19]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[1]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[20]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[21]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[22]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[23]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[24]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[2]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[3]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[4]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[5]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[6]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[7]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[8]\ : STD_LOGIC;
  signal \wr_dat_d0_reg_n_0_[9]\ : STD_LOGIC;
  signal wr_data : STD_LOGIC_VECTOR ( 24 downto 0 );
  signal wr_data_0 : STD_LOGIC;
  signal wr_req : STD_LOGIC;
  signal wr_req_d0 : STD_LOGIC;
  signal wr_req_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of arready_INST_0 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of awready_INST_0 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of axi_arset_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \wr_addr[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of wr_req_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of wready_INST_0 : label is "soft_lutpair0";
begin
  axi_wdone_reg_0 <= \^axi_wdone_reg_0\;
  count_count_o(24 downto 0) <= \^count_count_o\(24 downto 0);
  rvalid <= \^rvalid\;
  start_start_en_o <= \^start_start_en_o\;
arready_INST_0: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => axi_arset,
      O => arready
    );
awready_INST_0: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => axi_awset,
      O => awready
    );
axi_arset_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00E0E0E0"
    )
        port map (
      I0 => axi_arset,
      I1 => arvalid,
      I2 => areset_n,
      I3 => \^rvalid\,
      I4 => rready,
      O => axi_arset_i_1_n_0
    );
axi_arset_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => axi_arset_i_1_n_0,
      Q => axi_arset,
      R => '0'
    );
axi_awset_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00E0E0E0"
    )
        port map (
      I0 => axi_awset,
      I1 => awvalid,
      I2 => areset_n,
      I3 => \^axi_wdone_reg_0\,
      I4 => bready,
      O => axi_awset_i_1_n_0
    );
axi_awset_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => axi_awset_i_1_n_0,
      Q => axi_awset,
      R => '0'
    );
axi_rdone_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => rd_ack,
      I1 => rready,
      I2 => \^rvalid\,
      O => axi_rdone_i_1_n_0
    );
axi_rdone_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => axi_rdone_i_1_n_0,
      Q => \^rvalid\,
      R => p_0_in
    );
axi_wdone_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => areset_n,
      O => p_0_in
    );
axi_wdone_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => wr_req_d0,
      I1 => bready,
      I2 => \^axi_wdone_reg_0\,
      O => axi_wdone_i_2_n_0
    );
axi_wdone_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => axi_wdone_i_2_n_0,
      Q => \^axi_wdone_reg_0\,
      R => p_0_in
    );
axi_wset_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00E0E0E0"
    )
        port map (
      I0 => axi_wset_reg_n_0,
      I1 => wvalid,
      I2 => areset_n,
      I3 => \^axi_wdone_reg_0\,
      I4 => bready,
      O => axi_wset_i_1_n_0
    );
axi_wset_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => axi_wset_i_1_n_0,
      Q => axi_wset_reg_n_0,
      R => '0'
    );
\count_count_reg[24]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => wr_adr_d0,
      I1 => wr_req_d0,
      O => count_wack
    );
\count_count_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[0]\,
      Q => \^count_count_o\(0),
      R => p_0_in
    );
\count_count_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[10]\,
      Q => \^count_count_o\(10),
      R => p_0_in
    );
\count_count_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[11]\,
      Q => \^count_count_o\(11),
      R => p_0_in
    );
\count_count_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[12]\,
      Q => \^count_count_o\(12),
      R => p_0_in
    );
\count_count_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[13]\,
      Q => \^count_count_o\(13),
      R => p_0_in
    );
\count_count_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[14]\,
      Q => \^count_count_o\(14),
      R => p_0_in
    );
\count_count_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[15]\,
      Q => \^count_count_o\(15),
      R => p_0_in
    );
\count_count_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[16]\,
      Q => \^count_count_o\(16),
      R => p_0_in
    );
\count_count_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[17]\,
      Q => \^count_count_o\(17),
      R => p_0_in
    );
\count_count_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[18]\,
      Q => \^count_count_o\(18),
      R => p_0_in
    );
\count_count_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[19]\,
      Q => \^count_count_o\(19),
      R => p_0_in
    );
\count_count_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[1]\,
      Q => \^count_count_o\(1),
      R => p_0_in
    );
\count_count_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[20]\,
      Q => \^count_count_o\(20),
      R => p_0_in
    );
\count_count_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[21]\,
      Q => \^count_count_o\(21),
      R => p_0_in
    );
\count_count_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[22]\,
      Q => \^count_count_o\(22),
      R => p_0_in
    );
\count_count_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[23]\,
      Q => \^count_count_o\(23),
      R => p_0_in
    );
\count_count_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[24]\,
      Q => \^count_count_o\(24),
      R => p_0_in
    );
\count_count_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[2]\,
      Q => \^count_count_o\(2),
      R => p_0_in
    );
\count_count_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[3]\,
      Q => \^count_count_o\(3),
      R => p_0_in
    );
\count_count_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[4]\,
      Q => \^count_count_o\(4),
      R => p_0_in
    );
\count_count_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[5]\,
      Q => \^count_count_o\(5),
      R => p_0_in
    );
\count_count_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[6]\,
      Q => \^count_count_o\(6),
      R => p_0_in
    );
\count_count_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[7]\,
      Q => \^count_count_o\(7),
      R => p_0_in
    );
\count_count_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[8]\,
      Q => \^count_count_o\(8),
      R => p_0_in
    );
\count_count_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => count_wack,
      D => \wr_dat_d0_reg_n_0_[9]\,
      Q => \^count_count_o\(9),
      R => p_0_in
    );
rd_ack_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => rd_req,
      Q => rd_ack,
      R => p_0_in
    );
\rd_addr[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FBFF0800"
    )
        port map (
      I0 => araddr(2),
      I1 => areset_n,
      I2 => axi_arset,
      I3 => arvalid,
      I4 => \rd_addr_reg_n_0_[2]\,
      O => \rd_addr[2]_i_1_n_0\
    );
\rd_addr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \rd_addr[2]_i_1_n_0\,
      Q => \rd_addr_reg_n_0_[2]\,
      R => '0'
    );
rd_dat_d0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"AC"
    )
        port map (
      I0 => \^count_count_o\(0),
      I1 => \^start_start_en_o\,
      I2 => \rd_addr_reg_n_0_[2]\,
      O => \rd_dat_d0__0\(0)
    );
\rd_data[24]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \rd_addr_reg_n_0_[2]\,
      I1 => areset_n,
      O => rd_data(24)
    );
\rd_data_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \rd_dat_d0__0\(0),
      Q => \rd_data_reg_n_0_[0]\,
      R => p_0_in
    );
\rd_data_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(10),
      Q => \rd_data_reg_n_0_[10]\,
      R => rd_data(24)
    );
\rd_data_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(11),
      Q => \rd_data_reg_n_0_[11]\,
      R => rd_data(24)
    );
\rd_data_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(12),
      Q => \rd_data_reg_n_0_[12]\,
      R => rd_data(24)
    );
\rd_data_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(13),
      Q => \rd_data_reg_n_0_[13]\,
      R => rd_data(24)
    );
\rd_data_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(14),
      Q => \rd_data_reg_n_0_[14]\,
      R => rd_data(24)
    );
\rd_data_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(15),
      Q => \rd_data_reg_n_0_[15]\,
      R => rd_data(24)
    );
\rd_data_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(16),
      Q => \rd_data_reg_n_0_[16]\,
      R => rd_data(24)
    );
\rd_data_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(17),
      Q => \rd_data_reg_n_0_[17]\,
      R => rd_data(24)
    );
\rd_data_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(18),
      Q => \rd_data_reg_n_0_[18]\,
      R => rd_data(24)
    );
\rd_data_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(19),
      Q => \rd_data_reg_n_0_[19]\,
      R => rd_data(24)
    );
\rd_data_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(1),
      Q => \rd_data_reg_n_0_[1]\,
      R => rd_data(24)
    );
\rd_data_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(20),
      Q => \rd_data_reg_n_0_[20]\,
      R => rd_data(24)
    );
\rd_data_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(21),
      Q => \rd_data_reg_n_0_[21]\,
      R => rd_data(24)
    );
\rd_data_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(22),
      Q => \rd_data_reg_n_0_[22]\,
      R => rd_data(24)
    );
\rd_data_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(23),
      Q => \rd_data_reg_n_0_[23]\,
      R => rd_data(24)
    );
\rd_data_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(24),
      Q => \rd_data_reg_n_0_[24]\,
      R => rd_data(24)
    );
\rd_data_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(2),
      Q => \rd_data_reg_n_0_[2]\,
      R => rd_data(24)
    );
\rd_data_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(3),
      Q => \rd_data_reg_n_0_[3]\,
      R => rd_data(24)
    );
\rd_data_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(4),
      Q => \rd_data_reg_n_0_[4]\,
      R => rd_data(24)
    );
\rd_data_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(5),
      Q => \rd_data_reg_n_0_[5]\,
      R => rd_data(24)
    );
\rd_data_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(6),
      Q => \rd_data_reg_n_0_[6]\,
      R => rd_data(24)
    );
\rd_data_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(7),
      Q => \rd_data_reg_n_0_[7]\,
      R => rd_data(24)
    );
\rd_data_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(8),
      Q => \rd_data_reg_n_0_[8]\,
      R => rd_data(24)
    );
\rd_data_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \^count_count_o\(9),
      Q => \rd_data_reg_n_0_[9]\,
      R => rd_data(24)
    );
rd_req_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => arvalid,
      I1 => axi_arset,
      O => rd_req0
    );
rd_req_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => rd_req0,
      Q => rd_req,
      R => p_0_in
    );
\rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[0]\,
      Q => rdata(0),
      R => p_0_in
    );
\rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[10]\,
      Q => rdata(10),
      R => p_0_in
    );
\rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[11]\,
      Q => rdata(11),
      R => p_0_in
    );
\rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[12]\,
      Q => rdata(12),
      R => p_0_in
    );
\rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[13]\,
      Q => rdata(13),
      R => p_0_in
    );
\rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[14]\,
      Q => rdata(14),
      R => p_0_in
    );
\rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[15]\,
      Q => rdata(15),
      R => p_0_in
    );
\rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[16]\,
      Q => rdata(16),
      R => p_0_in
    );
\rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[17]\,
      Q => rdata(17),
      R => p_0_in
    );
\rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[18]\,
      Q => rdata(18),
      R => p_0_in
    );
\rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[19]\,
      Q => rdata(19),
      R => p_0_in
    );
\rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[1]\,
      Q => rdata(1),
      R => p_0_in
    );
\rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[20]\,
      Q => rdata(20),
      R => p_0_in
    );
\rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[21]\,
      Q => rdata(21),
      R => p_0_in
    );
\rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[22]\,
      Q => rdata(22),
      R => p_0_in
    );
\rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[23]\,
      Q => rdata(23),
      R => p_0_in
    );
\rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[24]\,
      Q => rdata(24),
      R => p_0_in
    );
\rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[2]\,
      Q => rdata(2),
      R => p_0_in
    );
\rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[3]\,
      Q => rdata(3),
      R => p_0_in
    );
\rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[4]\,
      Q => rdata(4),
      R => p_0_in
    );
\rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[5]\,
      Q => rdata(5),
      R => p_0_in
    );
\rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[6]\,
      Q => rdata(6),
      R => p_0_in
    );
\rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[7]\,
      Q => rdata(7),
      R => p_0_in
    );
\rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[8]\,
      Q => rdata(8),
      R => p_0_in
    );
\rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => rd_ack,
      D => \rd_data_reg_n_0_[9]\,
      Q => rdata(9),
      R => p_0_in
    );
start_start_en_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \wr_dat_d0_reg_n_0_[0]\,
      I1 => wr_req_d0,
      I2 => wr_adr_d0,
      I3 => \^start_start_en_o\,
      O => start_start_en_reg_i_1_n_0
    );
start_start_en_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => start_start_en_reg_i_1_n_0,
      Q => \^start_start_en_o\,
      R => p_0_in
    );
\wr_addr[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FBFF0800"
    )
        port map (
      I0 => awaddr(2),
      I1 => areset_n,
      I2 => axi_awset,
      I3 => awvalid,
      I4 => \wr_addr_reg_n_0_[2]\,
      O => \wr_addr[2]_i_1_n_0\
    );
\wr_addr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \wr_addr[2]_i_1_n_0\,
      Q => \wr_addr_reg_n_0_[2]\,
      R => '0'
    );
\wr_adr_d0_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \wr_addr_reg_n_0_[2]\,
      Q => wr_adr_d0,
      R => p_0_in
    );
\wr_dat_d0_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(0),
      Q => \wr_dat_d0_reg_n_0_[0]\,
      R => p_0_in
    );
\wr_dat_d0_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(10),
      Q => \wr_dat_d0_reg_n_0_[10]\,
      R => p_0_in
    );
\wr_dat_d0_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(11),
      Q => \wr_dat_d0_reg_n_0_[11]\,
      R => p_0_in
    );
\wr_dat_d0_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(12),
      Q => \wr_dat_d0_reg_n_0_[12]\,
      R => p_0_in
    );
\wr_dat_d0_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(13),
      Q => \wr_dat_d0_reg_n_0_[13]\,
      R => p_0_in
    );
\wr_dat_d0_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(14),
      Q => \wr_dat_d0_reg_n_0_[14]\,
      R => p_0_in
    );
\wr_dat_d0_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(15),
      Q => \wr_dat_d0_reg_n_0_[15]\,
      R => p_0_in
    );
\wr_dat_d0_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(16),
      Q => \wr_dat_d0_reg_n_0_[16]\,
      R => p_0_in
    );
\wr_dat_d0_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(17),
      Q => \wr_dat_d0_reg_n_0_[17]\,
      R => p_0_in
    );
\wr_dat_d0_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(18),
      Q => \wr_dat_d0_reg_n_0_[18]\,
      R => p_0_in
    );
\wr_dat_d0_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(19),
      Q => \wr_dat_d0_reg_n_0_[19]\,
      R => p_0_in
    );
\wr_dat_d0_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(1),
      Q => \wr_dat_d0_reg_n_0_[1]\,
      R => p_0_in
    );
\wr_dat_d0_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(20),
      Q => \wr_dat_d0_reg_n_0_[20]\,
      R => p_0_in
    );
\wr_dat_d0_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(21),
      Q => \wr_dat_d0_reg_n_0_[21]\,
      R => p_0_in
    );
\wr_dat_d0_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(22),
      Q => \wr_dat_d0_reg_n_0_[22]\,
      R => p_0_in
    );
\wr_dat_d0_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(23),
      Q => \wr_dat_d0_reg_n_0_[23]\,
      R => p_0_in
    );
\wr_dat_d0_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(24),
      Q => \wr_dat_d0_reg_n_0_[24]\,
      R => p_0_in
    );
\wr_dat_d0_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(2),
      Q => \wr_dat_d0_reg_n_0_[2]\,
      R => p_0_in
    );
\wr_dat_d0_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(3),
      Q => \wr_dat_d0_reg_n_0_[3]\,
      R => p_0_in
    );
\wr_dat_d0_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(4),
      Q => \wr_dat_d0_reg_n_0_[4]\,
      R => p_0_in
    );
\wr_dat_d0_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(5),
      Q => \wr_dat_d0_reg_n_0_[5]\,
      R => p_0_in
    );
\wr_dat_d0_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(6),
      Q => \wr_dat_d0_reg_n_0_[6]\,
      R => p_0_in
    );
\wr_dat_d0_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(7),
      Q => \wr_dat_d0_reg_n_0_[7]\,
      R => p_0_in
    );
\wr_dat_d0_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(8),
      Q => \wr_dat_d0_reg_n_0_[8]\,
      R => p_0_in
    );
\wr_dat_d0_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_data(9),
      Q => \wr_dat_d0_reg_n_0_[9]\,
      R => p_0_in
    );
\wr_data[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => areset_n,
      I1 => axi_wset_reg_n_0,
      I2 => wvalid,
      O => wr_data_0
    );
\wr_data_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(0),
      Q => wr_data(0),
      R => '0'
    );
\wr_data_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(10),
      Q => wr_data(10),
      R => '0'
    );
\wr_data_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(11),
      Q => wr_data(11),
      R => '0'
    );
\wr_data_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(12),
      Q => wr_data(12),
      R => '0'
    );
\wr_data_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(13),
      Q => wr_data(13),
      R => '0'
    );
\wr_data_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(14),
      Q => wr_data(14),
      R => '0'
    );
\wr_data_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(15),
      Q => wr_data(15),
      R => '0'
    );
\wr_data_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(16),
      Q => wr_data(16),
      R => '0'
    );
\wr_data_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(17),
      Q => wr_data(17),
      R => '0'
    );
\wr_data_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(18),
      Q => wr_data(18),
      R => '0'
    );
\wr_data_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(19),
      Q => wr_data(19),
      R => '0'
    );
\wr_data_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(1),
      Q => wr_data(1),
      R => '0'
    );
\wr_data_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(20),
      Q => wr_data(20),
      R => '0'
    );
\wr_data_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(21),
      Q => wr_data(21),
      R => '0'
    );
\wr_data_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(22),
      Q => wr_data(22),
      R => '0'
    );
\wr_data_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(23),
      Q => wr_data(23),
      R => '0'
    );
\wr_data_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(24),
      Q => wr_data(24),
      R => '0'
    );
\wr_data_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(2),
      Q => wr_data(2),
      R => '0'
    );
\wr_data_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(3),
      Q => wr_data(3),
      R => '0'
    );
\wr_data_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(4),
      Q => wr_data(4),
      R => '0'
    );
\wr_data_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(5),
      Q => wr_data(5),
      R => '0'
    );
\wr_data_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(6),
      Q => wr_data(6),
      R => '0'
    );
\wr_data_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(7),
      Q => wr_data(7),
      R => '0'
    );
\wr_data_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(8),
      Q => wr_data(8),
      R => '0'
    );
\wr_data_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => wr_data_0,
      D => wdata(9),
      Q => wr_data(9),
      R => '0'
    );
wr_req_d0_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_req,
      Q => wr_req_d0,
      R => p_0_in
    );
wr_req_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20A82000"
    )
        port map (
      I0 => areset_n,
      I1 => axi_wset_reg_n_0,
      I2 => wvalid,
      I3 => axi_awset,
      I4 => awvalid,
      O => wr_req_i_1_n_0
    );
wr_req_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => wr_req_i_1_n_0,
      Q => wr_req,
      R => '0'
    );
wready_INST_0: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => axi_wset_reg_n_0,
      O => wready
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity system_axi_stream_tlaster_w_0_0 is
  port (
    aclk : in STD_LOGIC;
    areset_n : in STD_LOGIC;
    awvalid : in STD_LOGIC;
    awready : out STD_LOGIC;
    awaddr : in STD_LOGIC_VECTOR ( 2 to 2 );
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
    araddr : in STD_LOGIC_VECTOR ( 2 to 2 );
    arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    rvalid : out STD_LOGIC;
    rready : in STD_LOGIC;
    rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    start_start_en_o : out STD_LOGIC;
    count_count_o : out STD_LOGIC_VECTOR ( 24 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of system_axi_stream_tlaster_w_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of system_axi_stream_tlaster_w_0_0 : entity is "system_axi_stream_tlaster_w_0_0,axi_stream_tlaster_wrapper,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of system_axi_stream_tlaster_w_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of system_axi_stream_tlaster_w_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of system_axi_stream_tlaster_w_0_0 : entity is "axi_stream_tlaster_wrapper,Vivado 2020.2";
end system_axi_stream_tlaster_w_0_0;

architecture STRUCTURE of system_axi_stream_tlaster_w_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^rdata\ : STD_LOGIC_VECTOR ( 24 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF interface_aximm, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of arready : signal is "xilinx.com:interface:aximm:1.0 interface_aximm ARREADY";
  attribute X_INTERFACE_INFO of arvalid : signal is "xilinx.com:interface:aximm:1.0 interface_aximm ARVALID";
  attribute X_INTERFACE_INFO of awready : signal is "xilinx.com:interface:aximm:1.0 interface_aximm AWREADY";
  attribute X_INTERFACE_INFO of awvalid : signal is "xilinx.com:interface:aximm:1.0 interface_aximm AWVALID";
  attribute X_INTERFACE_INFO of bready : signal is "xilinx.com:interface:aximm:1.0 interface_aximm BREADY";
  attribute X_INTERFACE_INFO of bvalid : signal is "xilinx.com:interface:aximm:1.0 interface_aximm BVALID";
  attribute X_INTERFACE_INFO of rready : signal is "xilinx.com:interface:aximm:1.0 interface_aximm RREADY";
  attribute X_INTERFACE_INFO of rvalid : signal is "xilinx.com:interface:aximm:1.0 interface_aximm RVALID";
  attribute X_INTERFACE_INFO of wready : signal is "xilinx.com:interface:aximm:1.0 interface_aximm WREADY";
  attribute X_INTERFACE_INFO of wvalid : signal is "xilinx.com:interface:aximm:1.0 interface_aximm WVALID";
  attribute X_INTERFACE_INFO of araddr : signal is "xilinx.com:interface:aximm:1.0 interface_aximm ARADDR";
  attribute X_INTERFACE_INFO of arprot : signal is "xilinx.com:interface:aximm:1.0 interface_aximm ARPROT";
  attribute X_INTERFACE_INFO of awaddr : signal is "xilinx.com:interface:aximm:1.0 interface_aximm AWADDR";
  attribute X_INTERFACE_INFO of awprot : signal is "xilinx.com:interface:aximm:1.0 interface_aximm AWPROT";
  attribute X_INTERFACE_INFO of bresp : signal is "xilinx.com:interface:aximm:1.0 interface_aximm BRESP";
  attribute X_INTERFACE_INFO of rdata : signal is "xilinx.com:interface:aximm:1.0 interface_aximm RDATA";
  attribute X_INTERFACE_INFO of rresp : signal is "xilinx.com:interface:aximm:1.0 interface_aximm RRESP";
  attribute X_INTERFACE_PARAMETER of rresp : signal is "XIL_INTERFACENAME interface_aximm, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 1, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN system_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of wdata : signal is "xilinx.com:interface:aximm:1.0 interface_aximm WDATA";
  attribute X_INTERFACE_INFO of wstrb : signal is "xilinx.com:interface:aximm:1.0 interface_aximm WSTRB";
begin
  bresp(1) <= \<const0>\;
  bresp(0) <= \<const0>\;
  rdata(31) <= \<const0>\;
  rdata(30) <= \<const0>\;
  rdata(29) <= \<const0>\;
  rdata(28) <= \<const0>\;
  rdata(27) <= \<const0>\;
  rdata(26) <= \<const0>\;
  rdata(25) <= \<const0>\;
  rdata(24 downto 0) <= \^rdata\(24 downto 0);
  rresp(1) <= \<const0>\;
  rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.system_axi_stream_tlaster_w_0_0_axi_stream_tlaster_wrapper
     port map (
      aclk => aclk,
      araddr(2) => araddr(2),
      areset_n => areset_n,
      arready => arready,
      arvalid => arvalid,
      awaddr(2) => awaddr(2),
      awready => awready,
      awvalid => awvalid,
      axi_wdone_reg_0 => bvalid,
      bready => bready,
      count_count_o(24 downto 0) => count_count_o(24 downto 0),
      rdata(24 downto 0) => \^rdata\(24 downto 0),
      rready => rready,
      rvalid => rvalid,
      start_start_en_o => start_start_en_o,
      wdata(24 downto 0) => wdata(24 downto 0),
      wready => wready,
      wvalid => wvalid
    );
end STRUCTURE;
