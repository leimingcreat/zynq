-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
-- Date        : Wed Jun 10 20:00:33 2026
-- Host        : LAPTOP-EK7QUDN9 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ system_stream_tlaster_0_0_sim_netlist.vhdl
-- Design      : system_stream_tlaster_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_stream_tlaster is
  port (
    clk : in STD_LOGIC;
    start : in STD_LOGIC;
    count : in STD_LOGIC_VECTOR ( 24 downto 0 );
    m_axis_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axis_tvalid : out STD_LOGIC;
    m_axis_tlast : out STD_LOGIC;
    m_axis_tready : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axis_tvalid : in STD_LOGIC;
    s_axis_tready : out STD_LOGIC
  );
  attribute IDLE : integer;
  attribute IDLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_stream_tlaster : entity is 0;
  attribute RUNNING : integer;
  attribute RUNNING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_stream_tlaster : entity is 1;
  attribute WAIT_FOR_TREADY : integer;
  attribute WAIT_FOR_TREADY of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_stream_tlaster : entity is 2;
  attribute keep_hierarchy : string;
  attribute keep_hierarchy of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_stream_tlaster : entity is "soft";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_stream_tlaster;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_stream_tlaster is
  signal \<const0>\ : STD_LOGIC;
  signal \FSM_onehot_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[2]\ : STD_LOGIC;
  signal \^m_axis_tdata\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \^m_axis_tlast\ : STD_LOGIC;
  signal m_axis_tlast0 : STD_LOGIC;
  signal m_axis_tlast1 : STD_LOGIC_VECTOR ( 24 downto 1 );
  signal m_axis_tlast_i_10_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_11_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_13_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_14_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_15_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_16_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_1_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_20_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_21_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_22_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_23_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_26_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_27_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_28_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_29_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_2_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_30_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_31_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_32_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_33_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_34_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_35_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_36_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_37_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_38_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_39_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_40_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_41_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_42_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_43_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_44_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_45_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_6_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_8_n_0 : STD_LOGIC;
  signal m_axis_tlast_i_9_n_0 : STD_LOGIC;
  signal m_axis_tlast_reg_i_12_n_0 : STD_LOGIC;
  signal m_axis_tlast_reg_i_12_n_1 : STD_LOGIC;
  signal m_axis_tlast_reg_i_12_n_2 : STD_LOGIC;
  signal m_axis_tlast_reg_i_12_n_3 : STD_LOGIC;
  signal m_axis_tlast_reg_i_17_n_0 : STD_LOGIC;
  signal m_axis_tlast_reg_i_17_n_1 : STD_LOGIC;
  signal m_axis_tlast_reg_i_17_n_2 : STD_LOGIC;
  signal m_axis_tlast_reg_i_17_n_3 : STD_LOGIC;
  signal m_axis_tlast_reg_i_18_n_0 : STD_LOGIC;
  signal m_axis_tlast_reg_i_18_n_1 : STD_LOGIC;
  signal m_axis_tlast_reg_i_18_n_2 : STD_LOGIC;
  signal m_axis_tlast_reg_i_18_n_3 : STD_LOGIC;
  signal m_axis_tlast_reg_i_19_n_0 : STD_LOGIC;
  signal m_axis_tlast_reg_i_19_n_1 : STD_LOGIC;
  signal m_axis_tlast_reg_i_19_n_2 : STD_LOGIC;
  signal m_axis_tlast_reg_i_19_n_3 : STD_LOGIC;
  signal m_axis_tlast_reg_i_24_n_0 : STD_LOGIC;
  signal m_axis_tlast_reg_i_24_n_1 : STD_LOGIC;
  signal m_axis_tlast_reg_i_24_n_2 : STD_LOGIC;
  signal m_axis_tlast_reg_i_24_n_3 : STD_LOGIC;
  signal m_axis_tlast_reg_i_25_n_0 : STD_LOGIC;
  signal m_axis_tlast_reg_i_25_n_1 : STD_LOGIC;
  signal m_axis_tlast_reg_i_25_n_2 : STD_LOGIC;
  signal m_axis_tlast_reg_i_25_n_3 : STD_LOGIC;
  signal m_axis_tlast_reg_i_3_n_2 : STD_LOGIC;
  signal m_axis_tlast_reg_i_3_n_3 : STD_LOGIC;
  signal m_axis_tlast_reg_i_4_n_0 : STD_LOGIC;
  signal m_axis_tlast_reg_i_4_n_1 : STD_LOGIC;
  signal m_axis_tlast_reg_i_4_n_2 : STD_LOGIC;
  signal m_axis_tlast_reg_i_4_n_3 : STD_LOGIC;
  signal m_axis_tlast_reg_i_5_n_3 : STD_LOGIC;
  signal m_axis_tlast_reg_i_7_n_0 : STD_LOGIC;
  signal m_axis_tlast_reg_i_7_n_1 : STD_LOGIC;
  signal m_axis_tlast_reg_i_7_n_2 : STD_LOGIC;
  signal m_axis_tlast_reg_i_7_n_3 : STD_LOGIC;
  signal \^m_axis_tvalid\ : STD_LOGIC;
  signal m_axis_tvalid_i_1_n_0 : STD_LOGIC;
  signal \^s_axis_tready\ : STD_LOGIC;
  signal valid_count : STD_LOGIC_VECTOR ( 24 downto 0 );
  attribute MARK_DEBUG : boolean;
  attribute MARK_DEBUG of valid_count : signal is std.standard.true;
  signal valid_count0_in : STD_LOGIC_VECTOR ( 24 downto 0 );
  signal \valid_count[3]_i_2_n_0\ : STD_LOGIC;
  signal valid_count_reg0 : STD_LOGIC;
  signal \valid_count_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \valid_count_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \valid_count_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \valid_count_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \valid_count_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \valid_count_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \valid_count_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \valid_count_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \valid_count_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \valid_count_reg[19]_i_1_n_1\ : STD_LOGIC;
  signal \valid_count_reg[19]_i_1_n_2\ : STD_LOGIC;
  signal \valid_count_reg[19]_i_1_n_3\ : STD_LOGIC;
  signal \valid_count_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \valid_count_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \valid_count_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \valid_count_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \valid_count_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \valid_count_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \valid_count_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \valid_count_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \valid_count_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \valid_count_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \valid_count_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \valid_count_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal NLW_m_axis_tlast_reg_i_3_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_m_axis_tlast_reg_i_3_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_m_axis_tlast_reg_i_4_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_m_axis_tlast_reg_i_5_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal NLW_m_axis_tlast_reg_i_5_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_m_axis_tlast_reg_i_7_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_valid_count_reg[24]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_valid_count_reg[24]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "IDLE:001,RUNNING:010,WAIT_FOR_TREADY:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "IDLE:001,RUNNING:010,WAIT_FOR_TREADY:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "IDLE:001,RUNNING:010,WAIT_FOR_TREADY:100,";
  attribute KEEP : string;
  attribute KEEP of \valid_count_reg[0]\ : label is "yes";
  attribute mark_debug_string : string;
  attribute mark_debug_string of \valid_count_reg[0]\ : label is "true";
  attribute KEEP of \valid_count_reg[10]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[10]\ : label is "true";
  attribute KEEP of \valid_count_reg[11]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[11]\ : label is "true";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \valid_count_reg[11]_i_1\ : label is 35;
  attribute KEEP of \valid_count_reg[12]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[12]\ : label is "true";
  attribute KEEP of \valid_count_reg[13]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[13]\ : label is "true";
  attribute KEEP of \valid_count_reg[14]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[14]\ : label is "true";
  attribute KEEP of \valid_count_reg[15]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[15]\ : label is "true";
  attribute ADDER_THRESHOLD of \valid_count_reg[15]_i_1\ : label is 35;
  attribute KEEP of \valid_count_reg[16]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[16]\ : label is "true";
  attribute KEEP of \valid_count_reg[17]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[17]\ : label is "true";
  attribute KEEP of \valid_count_reg[18]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[18]\ : label is "true";
  attribute KEEP of \valid_count_reg[19]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[19]\ : label is "true";
  attribute ADDER_THRESHOLD of \valid_count_reg[19]_i_1\ : label is 35;
  attribute KEEP of \valid_count_reg[1]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[1]\ : label is "true";
  attribute KEEP of \valid_count_reg[20]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[20]\ : label is "true";
  attribute KEEP of \valid_count_reg[21]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[21]\ : label is "true";
  attribute KEEP of \valid_count_reg[22]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[22]\ : label is "true";
  attribute KEEP of \valid_count_reg[23]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[23]\ : label is "true";
  attribute ADDER_THRESHOLD of \valid_count_reg[23]_i_1\ : label is 35;
  attribute KEEP of \valid_count_reg[24]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[24]\ : label is "true";
  attribute ADDER_THRESHOLD of \valid_count_reg[24]_i_1\ : label is 35;
  attribute KEEP of \valid_count_reg[2]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[2]\ : label is "true";
  attribute KEEP of \valid_count_reg[3]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[3]\ : label is "true";
  attribute ADDER_THRESHOLD of \valid_count_reg[3]_i_1\ : label is 35;
  attribute KEEP of \valid_count_reg[4]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[4]\ : label is "true";
  attribute KEEP of \valid_count_reg[5]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[5]\ : label is "true";
  attribute KEEP of \valid_count_reg[6]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[6]\ : label is "true";
  attribute KEEP of \valid_count_reg[7]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[7]\ : label is "true";
  attribute ADDER_THRESHOLD of \valid_count_reg[7]_i_1\ : label is 35;
  attribute KEEP of \valid_count_reg[8]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[8]\ : label is "true";
  attribute KEEP of \valid_count_reg[9]\ : label is "yes";
  attribute mark_debug_string of \valid_count_reg[9]\ : label is "true";
  attribute mark_debug_string of start : signal is "true";
  attribute mark_debug_string of count : signal is "true";
begin
  m_axis_tdata(15) <= \<const0>\;
  m_axis_tdata(14) <= \<const0>\;
  m_axis_tdata(13) <= \<const0>\;
  m_axis_tdata(12) <= \<const0>\;
  m_axis_tdata(11 downto 0) <= \^m_axis_tdata\(11 downto 0);
  m_axis_tlast <= \^m_axis_tlast\;
  m_axis_tvalid <= \^m_axis_tvalid\;
  s_axis_tready <= \^s_axis_tready\;
\FSM_onehot_state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF00FA22FA22FA22"
    )
        port map (
      I0 => valid_count_reg0,
      I1 => start,
      I2 => m_axis_tready,
      I3 => \FSM_onehot_state_reg_n_0_[2]\,
      I4 => m_axis_tlast_i_2_n_0,
      I5 => \FSM_onehot_state_reg_n_0_[1]\,
      O => \FSM_onehot_state[0]_i_1_n_0\
    );
\FSM_onehot_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAFFFA888A888"
    )
        port map (
      I0 => valid_count_reg0,
      I1 => start,
      I2 => m_axis_tready,
      I3 => \FSM_onehot_state_reg_n_0_[2]\,
      I4 => m_axis_tlast_i_2_n_0,
      I5 => \FSM_onehot_state_reg_n_0_[1]\,
      O => \FSM_onehot_state[1]_i_1_n_0\
    );
\FSM_onehot_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFF8807000700"
    )
        port map (
      I0 => valid_count_reg0,
      I1 => start,
      I2 => m_axis_tready,
      I3 => \FSM_onehot_state_reg_n_0_[2]\,
      I4 => m_axis_tlast_i_2_n_0,
      I5 => \FSM_onehot_state_reg_n_0_[1]\,
      O => \FSM_onehot_state[2]_i_1_n_0\
    );
\FSM_onehot_state_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => '1',
      D => \FSM_onehot_state[0]_i_1_n_0\,
      Q => valid_count_reg0,
      R => '0'
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \FSM_onehot_state[1]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[1]\,
      R => '0'
    );
\FSM_onehot_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \FSM_onehot_state[2]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[2]\,
      R => '0'
    );
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
\m_axis_tdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(4),
      Q => \^m_axis_tdata\(0),
      R => '0'
    );
\m_axis_tdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(14),
      Q => \^m_axis_tdata\(10),
      R => '0'
    );
\m_axis_tdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(15),
      Q => \^m_axis_tdata\(11),
      R => '0'
    );
\m_axis_tdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(5),
      Q => \^m_axis_tdata\(1),
      R => '0'
    );
\m_axis_tdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(6),
      Q => \^m_axis_tdata\(2),
      R => '0'
    );
\m_axis_tdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(7),
      Q => \^m_axis_tdata\(3),
      R => '0'
    );
\m_axis_tdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(8),
      Q => \^m_axis_tdata\(4),
      R => '0'
    );
\m_axis_tdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(9),
      Q => \^m_axis_tdata\(5),
      R => '0'
    );
\m_axis_tdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(10),
      Q => \^m_axis_tdata\(6),
      R => '0'
    );
\m_axis_tdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(11),
      Q => \^m_axis_tdata\(7),
      R => '0'
    );
\m_axis_tdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(12),
      Q => \^m_axis_tdata\(8),
      R => '0'
    );
\m_axis_tdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => s_axis_tdata(13),
      Q => \^m_axis_tdata\(9),
      R => '0'
    );
m_axis_tlast_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FF2A002A"
    )
        port map (
      I0 => \^m_axis_tlast\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => m_axis_tready,
      I3 => \FSM_onehot_state_reg_n_0_[1]\,
      I4 => m_axis_tlast_i_2_n_0,
      I5 => valid_count_reg0,
      O => m_axis_tlast_i_1_n_0
    );
m_axis_tlast_i_10: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => valid_count(15),
      I1 => m_axis_tlast1(15),
      I2 => m_axis_tlast1(17),
      I3 => valid_count(17),
      I4 => m_axis_tlast1(16),
      I5 => valid_count(16),
      O => m_axis_tlast_i_10_n_0
    );
m_axis_tlast_i_11: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => valid_count(12),
      I1 => m_axis_tlast1(12),
      I2 => m_axis_tlast1(14),
      I3 => valid_count(14),
      I4 => m_axis_tlast1(13),
      I5 => valid_count(13),
      O => m_axis_tlast_i_11_n_0
    );
m_axis_tlast_i_13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => valid_count(9),
      I1 => m_axis_tlast1(9),
      I2 => m_axis_tlast1(11),
      I3 => valid_count(11),
      I4 => m_axis_tlast1(10),
      I5 => valid_count(10),
      O => m_axis_tlast_i_13_n_0
    );
m_axis_tlast_i_14: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => valid_count(6),
      I1 => m_axis_tlast1(6),
      I2 => m_axis_tlast1(8),
      I3 => valid_count(8),
      I4 => m_axis_tlast1(7),
      I5 => valid_count(7),
      O => m_axis_tlast_i_14_n_0
    );
m_axis_tlast_i_15: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => valid_count(3),
      I1 => m_axis_tlast1(3),
      I2 => m_axis_tlast1(5),
      I3 => valid_count(5),
      I4 => m_axis_tlast1(4),
      I5 => valid_count(4),
      O => m_axis_tlast_i_15_n_0
    );
m_axis_tlast_i_16: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6006000000006006"
    )
        port map (
      I0 => valid_count(0),
      I1 => count(0),
      I2 => m_axis_tlast1(2),
      I3 => valid_count(2),
      I4 => m_axis_tlast1(1),
      I5 => valid_count(1),
      O => m_axis_tlast_i_16_n_0
    );
m_axis_tlast_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^s_axis_tready\,
      I1 => s_axis_tvalid,
      I2 => m_axis_tlast0,
      O => m_axis_tlast_i_2_n_0
    );
m_axis_tlast_i_20: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(24),
      O => m_axis_tlast_i_20_n_0
    );
m_axis_tlast_i_21: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(23),
      O => m_axis_tlast_i_21_n_0
    );
m_axis_tlast_i_22: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(22),
      O => m_axis_tlast_i_22_n_0
    );
m_axis_tlast_i_23: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(21),
      O => m_axis_tlast_i_23_n_0
    );
m_axis_tlast_i_26: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(20),
      O => m_axis_tlast_i_26_n_0
    );
m_axis_tlast_i_27: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(19),
      O => m_axis_tlast_i_27_n_0
    );
m_axis_tlast_i_28: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(18),
      O => m_axis_tlast_i_28_n_0
    );
m_axis_tlast_i_29: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(17),
      O => m_axis_tlast_i_29_n_0
    );
m_axis_tlast_i_30: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(16),
      O => m_axis_tlast_i_30_n_0
    );
m_axis_tlast_i_31: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(15),
      O => m_axis_tlast_i_31_n_0
    );
m_axis_tlast_i_32: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(14),
      O => m_axis_tlast_i_32_n_0
    );
m_axis_tlast_i_33: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(13),
      O => m_axis_tlast_i_33_n_0
    );
m_axis_tlast_i_34: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(12),
      O => m_axis_tlast_i_34_n_0
    );
m_axis_tlast_i_35: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(11),
      O => m_axis_tlast_i_35_n_0
    );
m_axis_tlast_i_36: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(10),
      O => m_axis_tlast_i_36_n_0
    );
m_axis_tlast_i_37: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(9),
      O => m_axis_tlast_i_37_n_0
    );
m_axis_tlast_i_38: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(8),
      O => m_axis_tlast_i_38_n_0
    );
m_axis_tlast_i_39: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(7),
      O => m_axis_tlast_i_39_n_0
    );
m_axis_tlast_i_40: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(6),
      O => m_axis_tlast_i_40_n_0
    );
m_axis_tlast_i_41: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(5),
      O => m_axis_tlast_i_41_n_0
    );
m_axis_tlast_i_42: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(4),
      O => m_axis_tlast_i_42_n_0
    );
m_axis_tlast_i_43: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(3),
      O => m_axis_tlast_i_43_n_0
    );
m_axis_tlast_i_44: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(2),
      O => m_axis_tlast_i_44_n_0
    );
m_axis_tlast_i_45: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(1),
      O => m_axis_tlast_i_45_n_0
    );
m_axis_tlast_i_6: unisim.vcomponents.LUT3
    generic map(
      INIT => X"90"
    )
        port map (
      I0 => valid_count(24),
      I1 => m_axis_tlast1(24),
      I2 => m_axis_tlast_reg_i_5_n_3,
      O => m_axis_tlast_i_6_n_0
    );
m_axis_tlast_i_8: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => valid_count(21),
      I1 => m_axis_tlast1(21),
      I2 => m_axis_tlast1(23),
      I3 => valid_count(23),
      I4 => m_axis_tlast1(22),
      I5 => valid_count(22),
      O => m_axis_tlast_i_8_n_0
    );
m_axis_tlast_i_9: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => valid_count(18),
      I1 => m_axis_tlast1(18),
      I2 => m_axis_tlast1(20),
      I3 => valid_count(20),
      I4 => m_axis_tlast1(19),
      I5 => valid_count(19),
      O => m_axis_tlast_i_9_n_0
    );
m_axis_tlast_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => m_axis_tlast_i_1_n_0,
      Q => \^m_axis_tlast\,
      R => '0'
    );
m_axis_tlast_reg_i_12: unisim.vcomponents.CARRY4
     port map (
      CI => m_axis_tlast_reg_i_17_n_0,
      CO(3) => m_axis_tlast_reg_i_12_n_0,
      CO(2) => m_axis_tlast_reg_i_12_n_1,
      CO(1) => m_axis_tlast_reg_i_12_n_2,
      CO(0) => m_axis_tlast_reg_i_12_n_3,
      CYINIT => '0',
      DI(3 downto 0) => count(24 downto 21),
      O(3 downto 0) => m_axis_tlast1(24 downto 21),
      S(3) => m_axis_tlast_i_20_n_0,
      S(2) => m_axis_tlast_i_21_n_0,
      S(1) => m_axis_tlast_i_22_n_0,
      S(0) => m_axis_tlast_i_23_n_0
    );
m_axis_tlast_reg_i_17: unisim.vcomponents.CARRY4
     port map (
      CI => m_axis_tlast_reg_i_18_n_0,
      CO(3) => m_axis_tlast_reg_i_17_n_0,
      CO(2) => m_axis_tlast_reg_i_17_n_1,
      CO(1) => m_axis_tlast_reg_i_17_n_2,
      CO(0) => m_axis_tlast_reg_i_17_n_3,
      CYINIT => '0',
      DI(3 downto 0) => count(20 downto 17),
      O(3 downto 0) => m_axis_tlast1(20 downto 17),
      S(3) => m_axis_tlast_i_26_n_0,
      S(2) => m_axis_tlast_i_27_n_0,
      S(1) => m_axis_tlast_i_28_n_0,
      S(0) => m_axis_tlast_i_29_n_0
    );
m_axis_tlast_reg_i_18: unisim.vcomponents.CARRY4
     port map (
      CI => m_axis_tlast_reg_i_19_n_0,
      CO(3) => m_axis_tlast_reg_i_18_n_0,
      CO(2) => m_axis_tlast_reg_i_18_n_1,
      CO(1) => m_axis_tlast_reg_i_18_n_2,
      CO(0) => m_axis_tlast_reg_i_18_n_3,
      CYINIT => '0',
      DI(3 downto 0) => count(16 downto 13),
      O(3 downto 0) => m_axis_tlast1(16 downto 13),
      S(3) => m_axis_tlast_i_30_n_0,
      S(2) => m_axis_tlast_i_31_n_0,
      S(1) => m_axis_tlast_i_32_n_0,
      S(0) => m_axis_tlast_i_33_n_0
    );
m_axis_tlast_reg_i_19: unisim.vcomponents.CARRY4
     port map (
      CI => m_axis_tlast_reg_i_24_n_0,
      CO(3) => m_axis_tlast_reg_i_19_n_0,
      CO(2) => m_axis_tlast_reg_i_19_n_1,
      CO(1) => m_axis_tlast_reg_i_19_n_2,
      CO(0) => m_axis_tlast_reg_i_19_n_3,
      CYINIT => '0',
      DI(3 downto 0) => count(12 downto 9),
      O(3 downto 0) => m_axis_tlast1(12 downto 9),
      S(3) => m_axis_tlast_i_34_n_0,
      S(2) => m_axis_tlast_i_35_n_0,
      S(1) => m_axis_tlast_i_36_n_0,
      S(0) => m_axis_tlast_i_37_n_0
    );
m_axis_tlast_reg_i_24: unisim.vcomponents.CARRY4
     port map (
      CI => m_axis_tlast_reg_i_25_n_0,
      CO(3) => m_axis_tlast_reg_i_24_n_0,
      CO(2) => m_axis_tlast_reg_i_24_n_1,
      CO(1) => m_axis_tlast_reg_i_24_n_2,
      CO(0) => m_axis_tlast_reg_i_24_n_3,
      CYINIT => '0',
      DI(3 downto 0) => count(8 downto 5),
      O(3 downto 0) => m_axis_tlast1(8 downto 5),
      S(3) => m_axis_tlast_i_38_n_0,
      S(2) => m_axis_tlast_i_39_n_0,
      S(1) => m_axis_tlast_i_40_n_0,
      S(0) => m_axis_tlast_i_41_n_0
    );
m_axis_tlast_reg_i_25: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => m_axis_tlast_reg_i_25_n_0,
      CO(2) => m_axis_tlast_reg_i_25_n_1,
      CO(1) => m_axis_tlast_reg_i_25_n_2,
      CO(0) => m_axis_tlast_reg_i_25_n_3,
      CYINIT => count(0),
      DI(3 downto 0) => count(4 downto 1),
      O(3 downto 0) => m_axis_tlast1(4 downto 1),
      S(3) => m_axis_tlast_i_42_n_0,
      S(2) => m_axis_tlast_i_43_n_0,
      S(1) => m_axis_tlast_i_44_n_0,
      S(0) => m_axis_tlast_i_45_n_0
    );
m_axis_tlast_reg_i_3: unisim.vcomponents.CARRY4
     port map (
      CI => m_axis_tlast_reg_i_4_n_0,
      CO(3) => NLW_m_axis_tlast_reg_i_3_CO_UNCONNECTED(3),
      CO(2) => m_axis_tlast0,
      CO(1) => m_axis_tlast_reg_i_3_n_2,
      CO(0) => m_axis_tlast_reg_i_3_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_m_axis_tlast_reg_i_3_O_UNCONNECTED(3 downto 0),
      S(3) => '0',
      S(2) => m_axis_tlast_reg_i_5_n_3,
      S(1) => m_axis_tlast_reg_i_5_n_3,
      S(0) => m_axis_tlast_i_6_n_0
    );
m_axis_tlast_reg_i_4: unisim.vcomponents.CARRY4
     port map (
      CI => m_axis_tlast_reg_i_7_n_0,
      CO(3) => m_axis_tlast_reg_i_4_n_0,
      CO(2) => m_axis_tlast_reg_i_4_n_1,
      CO(1) => m_axis_tlast_reg_i_4_n_2,
      CO(0) => m_axis_tlast_reg_i_4_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_m_axis_tlast_reg_i_4_O_UNCONNECTED(3 downto 0),
      S(3) => m_axis_tlast_i_8_n_0,
      S(2) => m_axis_tlast_i_9_n_0,
      S(1) => m_axis_tlast_i_10_n_0,
      S(0) => m_axis_tlast_i_11_n_0
    );
m_axis_tlast_reg_i_5: unisim.vcomponents.CARRY4
     port map (
      CI => m_axis_tlast_reg_i_12_n_0,
      CO(3 downto 1) => NLW_m_axis_tlast_reg_i_5_CO_UNCONNECTED(3 downto 1),
      CO(0) => m_axis_tlast_reg_i_5_n_3,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_m_axis_tlast_reg_i_5_O_UNCONNECTED(3 downto 0),
      S(3 downto 0) => B"0001"
    );
m_axis_tlast_reg_i_7: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => m_axis_tlast_reg_i_7_n_0,
      CO(2) => m_axis_tlast_reg_i_7_n_1,
      CO(1) => m_axis_tlast_reg_i_7_n_2,
      CO(0) => m_axis_tlast_reg_i_7_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_m_axis_tlast_reg_i_7_O_UNCONNECTED(3 downto 0),
      S(3) => m_axis_tlast_i_13_n_0,
      S(2) => m_axis_tlast_i_14_n_0,
      S(1) => m_axis_tlast_i_15_n_0,
      S(0) => m_axis_tlast_i_16_n_0
    );
m_axis_tvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FF2A002A"
    )
        port map (
      I0 => \^m_axis_tvalid\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => m_axis_tready,
      I3 => \FSM_onehot_state_reg_n_0_[1]\,
      I4 => s_axis_tvalid,
      I5 => valid_count_reg0,
      O => m_axis_tvalid_i_1_n_0
    );
m_axis_tvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => m_axis_tvalid_i_1_n_0,
      Q => \^m_axis_tvalid\,
      R => '0'
    );
s_axis_tready_reg: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => m_axis_tready,
      Q => \^s_axis_tready\,
      S => valid_count_reg0
    );
\valid_count[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => valid_count(0),
      I1 => \^s_axis_tready\,
      I2 => s_axis_tvalid,
      O => \valid_count[3]_i_2_n_0\
    );
\valid_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(0),
      Q => valid_count(0),
      R => valid_count_reg0
    );
\valid_count_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(10),
      Q => valid_count(10),
      R => valid_count_reg0
    );
\valid_count_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(11),
      Q => valid_count(11),
      R => valid_count_reg0
    );
\valid_count_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \valid_count_reg[7]_i_1_n_0\,
      CO(3) => \valid_count_reg[11]_i_1_n_0\,
      CO(2) => \valid_count_reg[11]_i_1_n_1\,
      CO(1) => \valid_count_reg[11]_i_1_n_2\,
      CO(0) => \valid_count_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => valid_count0_in(11 downto 8),
      S(3 downto 0) => valid_count(11 downto 8)
    );
\valid_count_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(12),
      Q => valid_count(12),
      R => valid_count_reg0
    );
\valid_count_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(13),
      Q => valid_count(13),
      R => valid_count_reg0
    );
\valid_count_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(14),
      Q => valid_count(14),
      R => valid_count_reg0
    );
\valid_count_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(15),
      Q => valid_count(15),
      R => valid_count_reg0
    );
\valid_count_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \valid_count_reg[11]_i_1_n_0\,
      CO(3) => \valid_count_reg[15]_i_1_n_0\,
      CO(2) => \valid_count_reg[15]_i_1_n_1\,
      CO(1) => \valid_count_reg[15]_i_1_n_2\,
      CO(0) => \valid_count_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => valid_count0_in(15 downto 12),
      S(3 downto 0) => valid_count(15 downto 12)
    );
\valid_count_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(16),
      Q => valid_count(16),
      R => valid_count_reg0
    );
\valid_count_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(17),
      Q => valid_count(17),
      R => valid_count_reg0
    );
\valid_count_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(18),
      Q => valid_count(18),
      R => valid_count_reg0
    );
\valid_count_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(19),
      Q => valid_count(19),
      R => valid_count_reg0
    );
\valid_count_reg[19]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \valid_count_reg[15]_i_1_n_0\,
      CO(3) => \valid_count_reg[19]_i_1_n_0\,
      CO(2) => \valid_count_reg[19]_i_1_n_1\,
      CO(1) => \valid_count_reg[19]_i_1_n_2\,
      CO(0) => \valid_count_reg[19]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => valid_count0_in(19 downto 16),
      S(3 downto 0) => valid_count(19 downto 16)
    );
\valid_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(1),
      Q => valid_count(1),
      R => valid_count_reg0
    );
\valid_count_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(20),
      Q => valid_count(20),
      R => valid_count_reg0
    );
\valid_count_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(21),
      Q => valid_count(21),
      R => valid_count_reg0
    );
\valid_count_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(22),
      Q => valid_count(22),
      R => valid_count_reg0
    );
\valid_count_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(23),
      Q => valid_count(23),
      R => valid_count_reg0
    );
\valid_count_reg[23]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \valid_count_reg[19]_i_1_n_0\,
      CO(3) => \valid_count_reg[23]_i_1_n_0\,
      CO(2) => \valid_count_reg[23]_i_1_n_1\,
      CO(1) => \valid_count_reg[23]_i_1_n_2\,
      CO(0) => \valid_count_reg[23]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => valid_count0_in(23 downto 20),
      S(3 downto 0) => valid_count(23 downto 20)
    );
\valid_count_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(24),
      Q => valid_count(24),
      R => valid_count_reg0
    );
\valid_count_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \valid_count_reg[23]_i_1_n_0\,
      CO(3 downto 0) => \NLW_valid_count_reg[24]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_valid_count_reg[24]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => valid_count0_in(24),
      S(3 downto 1) => B"000",
      S(0) => valid_count(24)
    );
\valid_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(2),
      Q => valid_count(2),
      R => valid_count_reg0
    );
\valid_count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(3),
      Q => valid_count(3),
      R => valid_count_reg0
    );
\valid_count_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \valid_count_reg[3]_i_1_n_0\,
      CO(2) => \valid_count_reg[3]_i_1_n_1\,
      CO(1) => \valid_count_reg[3]_i_1_n_2\,
      CO(0) => \valid_count_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => valid_count(0),
      O(3 downto 0) => valid_count0_in(3 downto 0),
      S(3 downto 1) => valid_count(3 downto 1),
      S(0) => \valid_count[3]_i_2_n_0\
    );
\valid_count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(4),
      Q => valid_count(4),
      R => valid_count_reg0
    );
\valid_count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(5),
      Q => valid_count(5),
      R => valid_count_reg0
    );
\valid_count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(6),
      Q => valid_count(6),
      R => valid_count_reg0
    );
\valid_count_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(7),
      Q => valid_count(7),
      R => valid_count_reg0
    );
\valid_count_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \valid_count_reg[3]_i_1_n_0\,
      CO(3) => \valid_count_reg[7]_i_1_n_0\,
      CO(2) => \valid_count_reg[7]_i_1_n_1\,
      CO(1) => \valid_count_reg[7]_i_1_n_2\,
      CO(0) => \valid_count_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => valid_count0_in(7 downto 4),
      S(3 downto 0) => valid_count(7 downto 4)
    );
\valid_count_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(8),
      Q => valid_count(8),
      R => valid_count_reg0
    );
\valid_count_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \FSM_onehot_state_reg_n_0_[1]\,
      D => valid_count0_in(9),
      Q => valid_count(9),
      R => valid_count_reg0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    clk : in STD_LOGIC;
    start : in STD_LOGIC;
    count : in STD_LOGIC_VECTOR ( 24 downto 0 );
    m_axis_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axis_tvalid : out STD_LOGIC;
    m_axis_tlast : out STD_LOGIC;
    m_axis_tready : in STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axis_tvalid : in STD_LOGIC;
    s_axis_tready : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "system_stream_tlaster_0_0,stream_tlaster,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "stream_tlaster,Vivado 2020.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  signal \^m_axis_tdata\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal NLW_inst_m_axis_tdata_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 12 );
  attribute IDLE : integer;
  attribute IDLE of inst : label is 0;
  attribute KEEP_HIERARCHY : string;
  attribute KEEP_HIERARCHY of inst : label is "soft";
  attribute RUNNING : integer;
  attribute RUNNING of inst : label is 1;
  attribute WAIT_FOR_TREADY : integer;
  attribute WAIT_FOR_TREADY of inst : label is 2;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m_axis:s_axis, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, CLK_DOMAIN system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tlast : signal is "xilinx.com:interface:axis:1.0 m_axis TLAST";
  attribute X_INTERFACE_INFO of m_axis_tready : signal is "xilinx.com:interface:axis:1.0 m_axis TREADY";
  attribute X_INTERFACE_PARAMETER of m_axis_tready : signal is "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis TVALID";
  attribute X_INTERFACE_INFO of s_axis_tready : signal is "xilinx.com:interface:axis:1.0 s_axis TREADY";
  attribute X_INTERFACE_PARAMETER of s_axis_tready : signal is "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.000, CLK_DOMAIN system_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis TVALID";
  attribute X_INTERFACE_INFO of m_axis_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis TDATA";
  attribute X_INTERFACE_INFO of s_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis TDATA";
begin
  m_axis_tdata(15) <= \<const0>\;
  m_axis_tdata(14) <= \<const0>\;
  m_axis_tdata(13) <= \<const0>\;
  m_axis_tdata(12) <= \<const0>\;
  m_axis_tdata(11 downto 0) <= \^m_axis_tdata\(11 downto 0);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_stream_tlaster
     port map (
      clk => clk,
      count(24 downto 0) => count(24 downto 0),
      m_axis_tdata(15 downto 12) => NLW_inst_m_axis_tdata_UNCONNECTED(15 downto 12),
      m_axis_tdata(11 downto 0) => \^m_axis_tdata\(11 downto 0),
      m_axis_tlast => m_axis_tlast,
      m_axis_tready => m_axis_tready,
      m_axis_tvalid => m_axis_tvalid,
      s_axis_tdata(15 downto 4) => s_axis_tdata(15 downto 4),
      s_axis_tdata(3 downto 0) => B"0000",
      s_axis_tready => s_axis_tready,
      s_axis_tvalid => s_axis_tvalid,
      start => start
    );
end STRUCTURE;
