-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Sat Dec 12 19:08:42 2026
-- Host        : CuestasStudio running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/SOC_Class/spi_sensor_soc_integration_rc/spi_sensor_soc_integration_rc.gen/sources_1/bd/spi_sensor_soc_bd_rc/ip/spi_sensor_soc_bd_rc_spi_controller_0_0/spi_sensor_soc_bd_rc_spi_controller_0_0_sim_netlist.vhdl
-- Design      : spi_sensor_soc_bd_rc_spi_controller_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity spi_sensor_soc_bd_rc_spi_controller_0_0_spi_clk_div is
  port (
    CO : out STD_LOGIC_VECTOR ( 0 to 0 );
    fall_pulse : out STD_LOGIC;
    rise_pulse_reg_0 : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    clk_div_en : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    phase_reg_0 : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_clk_div : entity is "spi_clk_div";
end spi_sensor_soc_bd_rc_spi_controller_0_0_spi_clk_div;

architecture STRUCTURE of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_clk_div is
  signal \^co\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \count0_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \count0_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \count0_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal \count[7]_i_3_n_0\ : STD_LOGIC;
  signal count_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal fall_pulse_i_1_n_0 : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal \i__carry_i_7_n_0\ : STD_LOGIC;
  signal \i__carry_i_8_n_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal phase : STD_LOGIC;
  signal phase_i_1_n_0 : STD_LOGIC;
  signal rise_pulse_i_1_n_0 : STD_LOGIC;
  signal \NLW_count0_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \count0_inferred__0/i__carry\ : label is 11;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \count[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \count[2]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \count[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \count[4]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \count[6]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \count[7]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of fall_pulse_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of phase_i_1 : label is "soft_lutpair0";
begin
  CO(0) <= \^co\(0);
\count0_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \^co\(0),
      CO(2) => \count0_inferred__0/i__carry_n_1\,
      CO(1) => \count0_inferred__0/i__carry_n_2\,
      CO(0) => \count0_inferred__0/i__carry_n_3\,
      CYINIT => '1',
      DI(3) => \i__carry_i_1_n_0\,
      DI(2) => \i__carry_i_2_n_0\,
      DI(1) => \i__carry_i_3_n_0\,
      DI(0) => \i__carry_i_4_n_0\,
      O(3 downto 0) => \NLW_count0_inferred__0/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_5_n_0\,
      S(2) => \i__carry_i_6_n_0\,
      S(1) => \i__carry_i_7_n_0\,
      S(0) => \i__carry_i_8_n_0\
    );
\count[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count_reg(0),
      O => p_0_in(0)
    );
\count[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => count_reg(0),
      I1 => count_reg(1),
      O => p_0_in(1)
    );
\count[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => count_reg(0),
      I1 => count_reg(1),
      I2 => count_reg(2),
      O => p_0_in(2)
    );
\count[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => count_reg(1),
      I1 => count_reg(0),
      I2 => count_reg(2),
      I3 => count_reg(3),
      O => p_0_in(3)
    );
\count[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => count_reg(2),
      I1 => count_reg(0),
      I2 => count_reg(1),
      I3 => count_reg(3),
      I4 => count_reg(4),
      O => p_0_in(4)
    );
\count[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => count_reg(3),
      I1 => count_reg(1),
      I2 => count_reg(0),
      I3 => count_reg(2),
      I4 => count_reg(4),
      I5 => count_reg(5),
      O => p_0_in(5)
    );
\count[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \count[7]_i_3_n_0\,
      I1 => count_reg(6),
      O => p_0_in(6)
    );
\count[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \count[7]_i_3_n_0\,
      I1 => count_reg(6),
      I2 => count_reg(7),
      O => p_0_in(7)
    );
\count[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => count_reg(5),
      I1 => count_reg(3),
      I2 => count_reg(1),
      I3 => count_reg(0),
      I4 => count_reg(2),
      I5 => count_reg(4),
      O => \count[7]_i_3_n_0\
    );
\count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_0_in(0),
      Q => count_reg(0),
      R => SR(0)
    );
\count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_0_in(1),
      Q => count_reg(1),
      R => SR(0)
    );
\count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_0_in(2),
      Q => count_reg(2),
      R => SR(0)
    );
\count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_0_in(3),
      Q => count_reg(3),
      R => SR(0)
    );
\count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_0_in(4),
      Q => count_reg(4),
      R => SR(0)
    );
\count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_0_in(5),
      Q => count_reg(5),
      R => SR(0)
    );
\count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_0_in(6),
      Q => count_reg(6),
      R => SR(0)
    );
\count_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_0_in(7),
      Q => count_reg(7),
      R => SR(0)
    );
fall_pulse_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04000000"
    )
        port map (
      I0 => phase,
      I1 => \^co\(0),
      I2 => phase_reg_0,
      I3 => s00_axi_aresetn,
      I4 => clk_div_en,
      O => fall_pulse_i_1_n_0
    );
fall_pulse_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => fall_pulse_i_1_n_0,
      Q => fall_pulse,
      R => '0'
    );
\i__carry_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => count_reg(6),
      I1 => Q(6),
      I2 => Q(7),
      I3 => count_reg(7),
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => count_reg(4),
      I1 => Q(4),
      I2 => Q(5),
      I3 => count_reg(5),
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => count_reg(2),
      I1 => Q(2),
      I2 => Q(3),
      I3 => count_reg(3),
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => count_reg(0),
      I1 => Q(0),
      I2 => Q(1),
      I3 => count_reg(1),
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => count_reg(6),
      I1 => Q(6),
      I2 => count_reg(7),
      I3 => Q(7),
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => count_reg(4),
      I1 => Q(4),
      I2 => count_reg(5),
      I3 => Q(5),
      O => \i__carry_i_6_n_0\
    );
\i__carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => count_reg(2),
      I1 => Q(2),
      I2 => count_reg(3),
      I3 => Q(3),
      O => \i__carry_i_7_n_0\
    );
\i__carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => count_reg(0),
      I1 => Q(0),
      I2 => count_reg(1),
      I3 => Q(1),
      O => \i__carry_i_8_n_0\
    );
phase_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00006000"
    )
        port map (
      I0 => phase,
      I1 => \^co\(0),
      I2 => clk_div_en,
      I3 => s00_axi_aresetn,
      I4 => phase_reg_0,
      O => phase_i_1_n_0
    );
phase_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => phase_i_1_n_0,
      Q => phase,
      R => '0'
    );
rise_pulse_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08000000"
    )
        port map (
      I0 => phase,
      I1 => \^co\(0),
      I2 => phase_reg_0,
      I3 => s00_axi_aresetn,
      I4 => clk_div_en,
      O => rise_pulse_i_1_n_0
    );
rise_pulse_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rise_pulse_i_1_n_0,
      Q => rise_pulse_reg_0,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity spi_sensor_soc_bd_rc_spi_controller_0_0_spi_cs_ctrl is
  port (
    cs_n : out STD_LOGIC;
    cs_n_reg_0 : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_cs_ctrl : entity is "spi_cs_ctrl";
end spi_sensor_soc_bd_rc_spi_controller_0_0_spi_cs_ctrl;

architecture STRUCTURE of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_cs_ctrl is
begin
cs_n_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => cs_n_reg_0,
      Q => cs_n,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity spi_sensor_soc_bd_rc_spi_controller_0_0_spi_fsm is
  port (
    assert_cs : out STD_LOGIC;
    sclk : out STD_LOGIC;
    clk_div_en : out STD_LOGIC;
    \FSM_onehot_state_reg[2]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    done : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    \FSM_onehot_state_reg[2]_1\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    load_reg_0 : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \axi_araddr_reg[4]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \FSM_onehot_state_reg[1]_0\ : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aresetn : in STD_LOGIC;
    cs_n_reg : in STD_LOGIC;
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    start : in STD_LOGIC;
    p_5_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    sclk_reg_0 : in STD_LOGIC;
    fall_pulse : in STD_LOGIC;
    cs_n : in STD_LOGIC;
    \tx_shift_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 14 downto 0 );
    \axi_rdata_reg[0]\ : in STD_LOGIC;
    axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_fsm : entity is "spi_fsm";
end spi_sensor_soc_bd_rc_spi_controller_0_0_spi_fsm;

architecture STRUCTURE of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_fsm is
  signal \FSM_onehot_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \^assert_cs\ : STD_LOGIC;
  signal bit_count : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \bit_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[3]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[4]_i_2_n_0\ : STD_LOGIC;
  signal bit_count_0 : STD_LOGIC;
  signal \^clk_div_en\ : STD_LOGIC;
  signal \^done\ : STD_LOGIC;
  signal load_i_1_n_0 : STD_LOGIC;
  signal \^sclk\ : STD_LOGIC;
  signal sclk_i_2_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_onehot_state[1]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \FSM_onehot_state[2]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \FSM_onehot_state[2]_i_4\ : label is "soft_lutpair6";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "IDLE:001,TRANSFER:100,DONE:010,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "IDLE:001,TRANSFER:100,DONE:010,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "IDLE:001,TRANSFER:100,DONE:010,";
  attribute SOFT_HLUTNM of \bit_count[0]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \bit_count[1]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \bit_count[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \bit_count[3]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \count[7]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of cs_n_i_1 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of done_d_i_1 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of load_i_1 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rx_shift[15]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \tx_shift[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \tx_shift[10]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \tx_shift[11]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \tx_shift[12]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \tx_shift[13]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \tx_shift[14]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \tx_shift[15]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \tx_shift[1]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \tx_shift[2]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \tx_shift[3]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \tx_shift[4]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \tx_shift[5]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \tx_shift[6]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \tx_shift[7]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \tx_shift[8]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \tx_shift[9]_i_1\ : label is "soft_lutpair14";
begin
  assert_cs <= \^assert_cs\;
  clk_div_en <= \^clk_div_en\;
  done <= \^done\;
  sclk <= \^sclk\;
\FSM_onehot_state[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \^done\,
      I1 => \FSM_onehot_state[2]_i_2_n_0\,
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \FSM_onehot_state[0]_i_1_n_0\
    );
\FSM_onehot_state[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => \FSM_onehot_state[2]_i_2_n_0\,
      I2 => \^done\,
      O => \FSM_onehot_state[1]_i_1_n_0\
    );
\FSM_onehot_state[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => \FSM_onehot_state[2]_i_2_n_0\,
      I2 => \^clk_div_en\,
      O => \FSM_onehot_state[2]_i_1_n_0\
    );
\FSM_onehot_state[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFAEAAAAAA"
    )
        port map (
      I0 => \^done\,
      I1 => \^clk_div_en\,
      I2 => fall_pulse,
      I3 => sclk_reg_0,
      I4 => \FSM_onehot_state[2]_i_3_n_0\,
      I5 => \FSM_onehot_state[2]_i_4_n_0\,
      O => \FSM_onehot_state[2]_i_2_n_0\
    );
\FSM_onehot_state[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40000000"
    )
        port map (
      I0 => bit_count(4),
      I1 => bit_count(3),
      I2 => bit_count(2),
      I3 => bit_count(0),
      I4 => bit_count(1),
      O => \FSM_onehot_state[2]_i_3_n_0\
    );
\FSM_onehot_state[2]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => p_5_in(0),
      I2 => start,
      O => \FSM_onehot_state[2]_i_4_n_0\
    );
\FSM_onehot_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[0]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[0]\,
      S => SR(0)
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[1]_i_1_n_0\,
      Q => \^done\,
      R => SR(0)
    );
\FSM_onehot_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[2]_i_1_n_0\,
      Q => \^clk_div_en\,
      R => SR(0)
    );
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88B88888"
    )
        port map (
      I0 => \axi_rdata_reg[0]\,
      I1 => axi_araddr(2),
      I2 => axi_araddr(1),
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      I4 => axi_araddr(0),
      O => \axi_araddr_reg[4]\(0)
    );
\bit_count[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => bit_count(0),
      O => \bit_count[0]_i_1_n_0\
    );
\bit_count[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => bit_count(1),
      I2 => bit_count(0),
      O => \bit_count[1]_i_1_n_0\
    );
\bit_count[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => bit_count(2),
      I2 => bit_count(0),
      I3 => bit_count(1),
      O => \bit_count[2]_i_1_n_0\
    );
\bit_count[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"28888888"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => bit_count(3),
      I2 => bit_count(2),
      I3 => bit_count(0),
      I4 => bit_count(1),
      O => \bit_count[3]_i_1_n_0\
    );
\bit_count[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8080FF8080808080"
    )
        port map (
      I0 => start,
      I1 => p_5_in(0),
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => sclk_reg_0,
      I4 => fall_pulse,
      I5 => \^clk_div_en\,
      O => bit_count_0
    );
\bit_count[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => bit_count(4),
      I2 => bit_count(3),
      I3 => bit_count(1),
      I4 => bit_count(0),
      I5 => bit_count(2),
      O => \bit_count[4]_i_2_n_0\
    );
\bit_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => bit_count_0,
      D => \bit_count[0]_i_1_n_0\,
      Q => bit_count(0),
      R => SR(0)
    );
\bit_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => bit_count_0,
      D => \bit_count[1]_i_1_n_0\,
      Q => bit_count(1),
      R => SR(0)
    );
\bit_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => bit_count_0,
      D => \bit_count[2]_i_1_n_0\,
      Q => bit_count(2),
      R => SR(0)
    );
\bit_count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => bit_count_0,
      D => \bit_count[3]_i_1_n_0\,
      Q => bit_count(3),
      R => SR(0)
    );
\bit_count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => bit_count_0,
      D => \bit_count[4]_i_2_n_0\,
      Q => bit_count(4),
      R => SR(0)
    );
\count[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFF7"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => s00_axi_aresetn,
      I2 => cs_n_reg,
      I3 => CO(0),
      O => \FSM_onehot_state_reg[2]_0\(0)
    );
cs_n_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFF4F"
    )
        port map (
      I0 => \^assert_cs\,
      I1 => cs_n,
      I2 => s00_axi_aresetn,
      I3 => cs_n_reg,
      I4 => \^done\,
      O => load_reg_0
    );
done_d_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^done\,
      I1 => s00_axi_aresetn,
      I2 => cs_n_reg,
      O => \FSM_onehot_state_reg[1]_0\
    );
load_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00008000"
    )
        port map (
      I0 => start,
      I1 => p_5_in(0),
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => s00_axi_aresetn,
      I4 => cs_n_reg,
      O => load_i_1_n_0
    );
load_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => load_i_1_n_0,
      Q => \^assert_cs\,
      R => '0'
    );
\rx_shift[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => sclk_reg_0,
      O => \FSM_onehot_state_reg[2]_1\(0)
    );
sclk_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBBFFFFFFAAEA"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => \^clk_div_en\,
      I2 => sclk_reg_0,
      I3 => fall_pulse,
      I4 => \^done\,
      I5 => \^sclk\,
      O => sclk_i_2_n_0
    );
sclk_reg: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => sclk_i_2_n_0,
      Q => \^sclk\,
      S => SR(0)
    );
\tx_shift[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^assert_cs\,
      I1 => \tx_shift_reg[15]\(0),
      O => D(0)
    );
\tx_shift[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(10),
      I1 => \^assert_cs\,
      I2 => Q(9),
      O => D(10)
    );
\tx_shift[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(11),
      I1 => \^assert_cs\,
      I2 => Q(10),
      O => D(11)
    );
\tx_shift[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(12),
      I1 => \^assert_cs\,
      I2 => Q(11),
      O => D(12)
    );
\tx_shift[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(13),
      I1 => \^assert_cs\,
      I2 => Q(12),
      O => D(13)
    );
\tx_shift[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(14),
      I1 => \^assert_cs\,
      I2 => Q(13),
      O => D(14)
    );
\tx_shift[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => \^assert_cs\,
      I1 => fall_pulse,
      I2 => \^clk_div_en\,
      O => E(0)
    );
\tx_shift[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(15),
      I1 => \^assert_cs\,
      I2 => Q(14),
      O => D(15)
    );
\tx_shift[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(1),
      I1 => \^assert_cs\,
      I2 => Q(0),
      O => D(1)
    );
\tx_shift[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(2),
      I1 => \^assert_cs\,
      I2 => Q(1),
      O => D(2)
    );
\tx_shift[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(3),
      I1 => \^assert_cs\,
      I2 => Q(2),
      O => D(3)
    );
\tx_shift[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(4),
      I1 => \^assert_cs\,
      I2 => Q(3),
      O => D(4)
    );
\tx_shift[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(5),
      I1 => \^assert_cs\,
      I2 => Q(4),
      O => D(5)
    );
\tx_shift[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(6),
      I1 => \^assert_cs\,
      I2 => Q(5),
      O => D(6)
    );
\tx_shift[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(7),
      I1 => \^assert_cs\,
      I2 => Q(6),
      O => D(7)
    );
\tx_shift[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(8),
      I1 => \^assert_cs\,
      I2 => Q(7),
      O => D(8)
    );
\tx_shift[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_shift_reg[15]\(9),
      I1 => \^assert_cs\,
      I2 => Q(8),
      O => D(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity spi_sensor_soc_bd_rc_spi_controller_0_0_spi_shift_reg is
  port (
    mosi : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    Q : out STD_LOGIC_VECTOR ( 14 downto 0 );
    \rx_data_reg[15]_0\ : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    \rx_shift_reg[0]_0\ : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    assert_cs : in STD_LOGIC;
    clk_div_en : in STD_LOGIC;
    fall_pulse : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    D : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \rx_shift_reg[15]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    miso : in STD_LOGIC;
    \rx_data_reg[15]_1\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_shift_reg : entity is "spi_shift_reg";
end spi_sensor_soc_bd_rc_spi_controller_0_0_spi_shift_reg;

architecture STRUCTURE of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_shift_reg is
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^mosi\ : STD_LOGIC;
  signal mosi_i_1_n_0 : STD_LOGIC;
  signal p_1_in : STD_LOGIC;
  signal rx_shift : STD_LOGIC_VECTOR ( 15 downto 0 );
begin
  SR(0) <= \^sr\(0);
  mosi <= \^mosi\;
mosi_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000BAAA8AAA"
    )
        port map (
      I0 => \^mosi\,
      I1 => assert_cs,
      I2 => clk_div_en,
      I3 => fall_pulse,
      I4 => p_1_in,
      I5 => \^sr\(0),
      O => mosi_i_1_n_0
    );
mosi_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => mosi_i_1_n_0,
      Q => \^mosi\,
      R => '0'
    );
\rx_data_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(0),
      Q => \rx_data_reg[15]_0\(0),
      R => \^sr\(0)
    );
\rx_data_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(10),
      Q => \rx_data_reg[15]_0\(10),
      R => \^sr\(0)
    );
\rx_data_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(11),
      Q => \rx_data_reg[15]_0\(11),
      R => \^sr\(0)
    );
\rx_data_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(12),
      Q => \rx_data_reg[15]_0\(12),
      R => \^sr\(0)
    );
\rx_data_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(13),
      Q => \rx_data_reg[15]_0\(13),
      R => \^sr\(0)
    );
\rx_data_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(14),
      Q => \rx_data_reg[15]_0\(14),
      R => \^sr\(0)
    );
\rx_data_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(15),
      Q => \rx_data_reg[15]_0\(15),
      R => \^sr\(0)
    );
\rx_data_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(1),
      Q => \rx_data_reg[15]_0\(1),
      R => \^sr\(0)
    );
\rx_data_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(2),
      Q => \rx_data_reg[15]_0\(2),
      R => \^sr\(0)
    );
\rx_data_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(3),
      Q => \rx_data_reg[15]_0\(3),
      R => \^sr\(0)
    );
\rx_data_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(4),
      Q => \rx_data_reg[15]_0\(4),
      R => \^sr\(0)
    );
\rx_data_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(5),
      Q => \rx_data_reg[15]_0\(5),
      R => \^sr\(0)
    );
\rx_data_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(6),
      Q => \rx_data_reg[15]_0\(6),
      R => \^sr\(0)
    );
\rx_data_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(7),
      Q => \rx_data_reg[15]_0\(7),
      R => \^sr\(0)
    );
\rx_data_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(8),
      Q => \rx_data_reg[15]_0\(8),
      R => \^sr\(0)
    );
\rx_data_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_reg[15]_1\(0),
      D => rx_shift(9),
      Q => \rx_data_reg[15]_0\(9),
      R => \^sr\(0)
    );
\rx_shift_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => miso,
      Q => rx_shift(0),
      R => \^sr\(0)
    );
\rx_shift_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(9),
      Q => rx_shift(10),
      R => \^sr\(0)
    );
\rx_shift_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(10),
      Q => rx_shift(11),
      R => \^sr\(0)
    );
\rx_shift_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(11),
      Q => rx_shift(12),
      R => \^sr\(0)
    );
\rx_shift_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(12),
      Q => rx_shift(13),
      R => \^sr\(0)
    );
\rx_shift_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(13),
      Q => rx_shift(14),
      R => \^sr\(0)
    );
\rx_shift_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(14),
      Q => rx_shift(15),
      R => \^sr\(0)
    );
\rx_shift_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(0),
      Q => rx_shift(1),
      R => \^sr\(0)
    );
\rx_shift_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(1),
      Q => rx_shift(2),
      R => \^sr\(0)
    );
\rx_shift_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(2),
      Q => rx_shift(3),
      R => \^sr\(0)
    );
\rx_shift_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(3),
      Q => rx_shift(4),
      R => \^sr\(0)
    );
\rx_shift_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(4),
      Q => rx_shift(5),
      R => \^sr\(0)
    );
\rx_shift_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(5),
      Q => rx_shift(6),
      R => \^sr\(0)
    );
\rx_shift_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(6),
      Q => rx_shift(7),
      R => \^sr\(0)
    );
\rx_shift_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(7),
      Q => rx_shift(8),
      R => \^sr\(0)
    );
\rx_shift_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_shift_reg[15]_0\(0),
      D => rx_shift(8),
      Q => rx_shift(9),
      R => \^sr\(0)
    );
sclk_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \rx_shift_reg[0]_0\,
      I1 => s00_axi_aresetn,
      O => \^sr\(0)
    );
\tx_shift_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(0),
      Q => Q(0),
      R => \^sr\(0)
    );
\tx_shift_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(10),
      Q => Q(10),
      R => \^sr\(0)
    );
\tx_shift_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(11),
      Q => Q(11),
      R => \^sr\(0)
    );
\tx_shift_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(12),
      Q => Q(12),
      R => \^sr\(0)
    );
\tx_shift_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(13),
      Q => Q(13),
      R => \^sr\(0)
    );
\tx_shift_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(14),
      Q => Q(14),
      R => \^sr\(0)
    );
\tx_shift_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(15),
      Q => p_1_in,
      R => \^sr\(0)
    );
\tx_shift_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(1),
      Q => Q(1),
      R => \^sr\(0)
    );
\tx_shift_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(2),
      Q => Q(2),
      R => \^sr\(0)
    );
\tx_shift_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(3),
      Q => Q(3),
      R => \^sr\(0)
    );
\tx_shift_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(4),
      Q => Q(4),
      R => \^sr\(0)
    );
\tx_shift_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(5),
      Q => Q(5),
      R => \^sr\(0)
    );
\tx_shift_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(6),
      Q => Q(6),
      R => \^sr\(0)
    );
\tx_shift_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(7),
      Q => Q(7),
      R => \^sr\(0)
    );
\tx_shift_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(8),
      Q => Q(8),
      R => \^sr\(0)
    );
\tx_shift_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(9),
      Q => Q(9),
      R => \^sr\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity spi_sensor_soc_bd_rc_spi_controller_0_0_spi_master is
  port (
    mosi : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    sclk : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    D : out STD_LOGIC_VECTOR ( 0 to 0 );
    \FSM_onehot_state_reg[1]\ : out STD_LOGIC;
    \rx_data_reg[15]\ : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    \rx_shift_reg[0]\ : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    start : in STD_LOGIC;
    p_5_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \tx_shift_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \axi_rdata_reg[0]\ : in STD_LOGIC;
    axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    miso : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_master : entity is "spi_master";
end spi_sensor_soc_bd_rc_spi_controller_0_0_spi_master;

architecture STRUCTURE of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_master is
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal assert_cs : STD_LOGIC;
  signal clk_div_en : STD_LOGIC;
  signal clk_div_inst_n_0 : STD_LOGIC;
  signal clk_div_inst_n_2 : STD_LOGIC;
  signal \^cs_n\ : STD_LOGIC;
  signal done : STD_LOGIC;
  signal fall_pulse : STD_LOGIC;
  signal fsm_inst_n_3 : STD_LOGIC;
  signal fsm_inst_n_5 : STD_LOGIC;
  signal fsm_inst_n_7 : STD_LOGIC;
  signal p_2_in : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal rise_en : STD_LOGIC;
  signal shift_reg_inst_n_10 : STD_LOGIC;
  signal shift_reg_inst_n_11 : STD_LOGIC;
  signal shift_reg_inst_n_12 : STD_LOGIC;
  signal shift_reg_inst_n_13 : STD_LOGIC;
  signal shift_reg_inst_n_14 : STD_LOGIC;
  signal shift_reg_inst_n_15 : STD_LOGIC;
  signal shift_reg_inst_n_16 : STD_LOGIC;
  signal shift_reg_inst_n_2 : STD_LOGIC;
  signal shift_reg_inst_n_3 : STD_LOGIC;
  signal shift_reg_inst_n_4 : STD_LOGIC;
  signal shift_reg_inst_n_5 : STD_LOGIC;
  signal shift_reg_inst_n_6 : STD_LOGIC;
  signal shift_reg_inst_n_7 : STD_LOGIC;
  signal shift_reg_inst_n_8 : STD_LOGIC;
  signal shift_reg_inst_n_9 : STD_LOGIC;
begin
  SR(0) <= \^sr\(0);
  cs_n <= \^cs_n\;
clk_div_inst: entity work.spi_sensor_soc_bd_rc_spi_controller_0_0_spi_clk_div
     port map (
      CO(0) => clk_div_inst_n_0,
      Q(7 downto 0) => Q(7 downto 0),
      SR(0) => fsm_inst_n_3,
      clk_div_en => clk_div_en,
      fall_pulse => fall_pulse,
      phase_reg_0 => \rx_shift_reg[0]\,
      rise_pulse_reg_0 => clk_div_inst_n_2,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn
    );
cs_ctrl_inst: entity work.spi_sensor_soc_bd_rc_spi_controller_0_0_spi_cs_ctrl
     port map (
      cs_n => \^cs_n\,
      cs_n_reg_0 => fsm_inst_n_7,
      s00_axi_aclk => s00_axi_aclk
    );
fsm_inst: entity work.spi_sensor_soc_bd_rc_spi_controller_0_0_spi_fsm
     port map (
      CO(0) => clk_div_inst_n_0,
      D(15 downto 0) => p_2_in(15 downto 0),
      E(0) => fsm_inst_n_5,
      \FSM_onehot_state_reg[1]_0\ => \FSM_onehot_state_reg[1]\,
      \FSM_onehot_state_reg[2]_0\(0) => fsm_inst_n_3,
      \FSM_onehot_state_reg[2]_1\(0) => rise_en,
      Q(14) => shift_reg_inst_n_2,
      Q(13) => shift_reg_inst_n_3,
      Q(12) => shift_reg_inst_n_4,
      Q(11) => shift_reg_inst_n_5,
      Q(10) => shift_reg_inst_n_6,
      Q(9) => shift_reg_inst_n_7,
      Q(8) => shift_reg_inst_n_8,
      Q(7) => shift_reg_inst_n_9,
      Q(6) => shift_reg_inst_n_10,
      Q(5) => shift_reg_inst_n_11,
      Q(4) => shift_reg_inst_n_12,
      Q(3) => shift_reg_inst_n_13,
      Q(2) => shift_reg_inst_n_14,
      Q(1) => shift_reg_inst_n_15,
      Q(0) => shift_reg_inst_n_16,
      SR(0) => \^sr\(0),
      assert_cs => assert_cs,
      axi_araddr(2 downto 0) => axi_araddr(2 downto 0),
      \axi_araddr_reg[4]\(0) => D(0),
      \axi_rdata_reg[0]\ => \axi_rdata_reg[0]\,
      clk_div_en => clk_div_en,
      cs_n => \^cs_n\,
      cs_n_reg => \rx_shift_reg[0]\,
      done => done,
      fall_pulse => fall_pulse,
      load_reg_0 => fsm_inst_n_7,
      p_5_in(0) => p_5_in(0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      sclk => sclk,
      sclk_reg_0 => clk_div_inst_n_2,
      start => start,
      \tx_shift_reg[15]\(15 downto 0) => \tx_shift_reg[15]\(15 downto 0)
    );
shift_reg_inst: entity work.spi_sensor_soc_bd_rc_spi_controller_0_0_spi_shift_reg
     port map (
      D(15 downto 0) => p_2_in(15 downto 0),
      E(0) => fsm_inst_n_5,
      Q(14) => shift_reg_inst_n_2,
      Q(13) => shift_reg_inst_n_3,
      Q(12) => shift_reg_inst_n_4,
      Q(11) => shift_reg_inst_n_5,
      Q(10) => shift_reg_inst_n_6,
      Q(9) => shift_reg_inst_n_7,
      Q(8) => shift_reg_inst_n_8,
      Q(7) => shift_reg_inst_n_9,
      Q(6) => shift_reg_inst_n_10,
      Q(5) => shift_reg_inst_n_11,
      Q(4) => shift_reg_inst_n_12,
      Q(3) => shift_reg_inst_n_13,
      Q(2) => shift_reg_inst_n_14,
      Q(1) => shift_reg_inst_n_15,
      Q(0) => shift_reg_inst_n_16,
      SR(0) => \^sr\(0),
      assert_cs => assert_cs,
      clk_div_en => clk_div_en,
      fall_pulse => fall_pulse,
      miso => miso,
      mosi => mosi,
      \rx_data_reg[15]_0\(15 downto 0) => \rx_data_reg[15]\(15 downto 0),
      \rx_data_reg[15]_1\(0) => done,
      \rx_shift_reg[0]_0\ => \rx_shift_reg[0]\,
      \rx_shift_reg[15]_0\(0) => rise_en,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0_S00_AXI is
  port (
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    axi_rvalid_reg_0 : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    cs_n : out STD_LOGIC;
    mosi : out STD_LOGIC;
    sclk : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    miso : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0_S00_AXI : entity is "spi_controller_v1_0_S00_AXI";
end spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0_S00_AXI;

architecture STRUCTURE of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0_S00_AXI is
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal axi_araddr : STD_LOGIC_VECTOR ( 4 downto 2 );
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal \axi_awaddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal axi_awready_i_1_n_0 : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal \axi_rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[30]_i_2_n_0\ : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^axi_rvalid_reg_0\ : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal clk_div : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal clk_div_1 : STD_LOGIC;
  signal data1 : STD_LOGIC_VECTOR ( 1 to 1 );
  signal done_d : STD_LOGIC;
  signal \done_latched0__2\ : STD_LOGIC;
  signal done_latched_i_1_n_0 : STD_LOGIC;
  signal p_0_in_0 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal p_5_in : STD_LOGIC_VECTOR ( 1 to 1 );
  signal reg_data_out : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal rx_data : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal rx_data_latched : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal slv_reg_rden : STD_LOGIC;
  signal \slv_reg_wren__2\ : STD_LOGIC;
  signal spi_en_i_1_n_0 : STD_LOGIC;
  signal spi_en_i_2_n_0 : STD_LOGIC;
  signal spi_master_inst_n_3 : STD_LOGIC;
  signal spi_master_inst_n_5 : STD_LOGIC;
  signal start : STD_LOGIC;
  signal start_i_1_n_0 : STD_LOGIC;
  signal sw_rst_i_1_n_0 : STD_LOGIC;
  signal sw_rst_i_2_n_0 : STD_LOGIC;
  signal sw_rst_reg_n_0 : STD_LOGIC;
  signal tx_data : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \tx_data[15]_i_1_n_0\ : STD_LOGIC;
  signal \tx_data[7]_i_1_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \axi_araddr[4]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of axi_awready_i_2 : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \axi_rdata[30]_i_2\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \axi_rdata[8]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \clk_div[7]_i_2\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of sw_rst_i_2 : label is "soft_lutpair18";
begin
  S_AXI_ARREADY <= \^s_axi_arready\;
  S_AXI_AWREADY <= \^s_axi_awready\;
  S_AXI_WREADY <= \^s_axi_wready\;
  axi_rvalid_reg_0 <= \^axi_rvalid_reg_0\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFF8CCC8CCC8CCC"
    )
        port map (
      I0 => \^s_axi_awready\,
      I1 => aw_en_reg_n_0,
      I2 => s00_axi_awvalid,
      I3 => s00_axi_wvalid,
      I4 => \^s00_axi_bvalid\,
      I5 => s00_axi_bready,
      O => aw_en_i_1_n_0
    );
aw_en_reg: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => aw_en_i_1_n_0,
      Q => aw_en_reg_n_0,
      S => axi_awready_i_1_n_0
    );
\axi_araddr[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEF0020"
    )
        port map (
      I0 => s00_axi_araddr(0),
      I1 => \^axi_rvalid_reg_0\,
      I2 => s00_axi_arvalid,
      I3 => \^s_axi_arready\,
      I4 => axi_araddr(2),
      O => \axi_araddr[2]_i_1_n_0\
    );
\axi_araddr[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEF0020"
    )
        port map (
      I0 => s00_axi_araddr(1),
      I1 => \^axi_rvalid_reg_0\,
      I2 => s00_axi_arvalid,
      I3 => \^s_axi_arready\,
      I4 => axi_araddr(3),
      O => \axi_araddr[3]_i_1_n_0\
    );
\axi_araddr[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEF0020"
    )
        port map (
      I0 => s00_axi_araddr(2),
      I1 => \^axi_rvalid_reg_0\,
      I2 => s00_axi_arvalid,
      I3 => \^s_axi_arready\,
      I4 => axi_araddr(4),
      O => \axi_araddr[4]_i_1_n_0\
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[2]_i_1_n_0\,
      Q => axi_araddr(2),
      R => axi_awready_i_1_n_0
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => axi_araddr(3),
      R => axi_awready_i_1_n_0
    );
\axi_araddr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[4]_i_1_n_0\,
      Q => axi_araddr(4),
      R => axi_awready_i_1_n_0
    );
axi_arready_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^axi_rvalid_reg_0\,
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_arready0,
      Q => \^s_axi_arready\,
      R => axi_awready_i_1_n_0
    );
\axi_awaddr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => aw_en_reg_n_0,
      I4 => \^s_axi_awready\,
      I5 => p_0_in_0(0),
      O => \axi_awaddr[2]_i_1_n_0\
    );
\axi_awaddr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => aw_en_reg_n_0,
      I4 => \^s_axi_awready\,
      I5 => p_0_in_0(1),
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(2),
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => aw_en_reg_n_0,
      I4 => \^s_axi_awready\,
      I5 => p_0_in_0(2),
      O => \axi_awaddr[4]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => p_0_in_0(0),
      R => axi_awready_i_1_n_0
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => p_0_in_0(1),
      R => axi_awready_i_1_n_0
    );
\axi_awaddr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[4]_i_1_n_0\,
      Q => p_0_in_0(2),
      R => axi_awready_i_1_n_0
    );
axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => axi_awready_i_1_n_0
    );
axi_awready_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_awvalid,
      I2 => aw_en_reg_n_0,
      I3 => \^s_axi_awready\,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready0,
      Q => \^s_axi_awready\,
      R => axi_awready_i_1_n_0
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00008000FFFF8000"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => \^s_axi_awready\,
      I2 => \^s_axi_wready\,
      I3 => s00_axi_awvalid,
      I4 => \^s00_axi_bvalid\,
      I5 => s00_axi_bready,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s00_axi_bvalid\,
      R => axi_awready_i_1_n_0
    );
\axi_rdata[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => clk_div(0),
      I1 => axi_araddr(3),
      I2 => rx_data_latched(0),
      I3 => axi_araddr(2),
      I4 => tx_data(0),
      O => \axi_rdata[0]_i_2_n_0\
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => axi_araddr(3),
      I2 => rx_data_latched(10),
      I3 => axi_araddr(2),
      I4 => tx_data(10),
      O => reg_data_out(10)
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => axi_araddr(3),
      I2 => rx_data_latched(11),
      I3 => axi_araddr(2),
      I4 => tx_data(11),
      O => reg_data_out(11)
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => axi_araddr(3),
      I2 => rx_data_latched(12),
      I3 => axi_araddr(2),
      I4 => tx_data(12),
      O => reg_data_out(12)
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => axi_araddr(3),
      I2 => rx_data_latched(13),
      I3 => axi_araddr(2),
      I4 => tx_data(13),
      O => reg_data_out(13)
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => axi_araddr(3),
      I2 => rx_data_latched(14),
      I3 => axi_araddr(2),
      I4 => tx_data(14),
      O => reg_data_out(14)
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => axi_araddr(3),
      I2 => rx_data_latched(15),
      I3 => axi_araddr(2),
      I4 => tx_data(15),
      O => reg_data_out(15)
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8B88888BB88BBBB"
    )
        port map (
      I0 => \axi_rdata[1]_i_2_n_0\,
      I1 => axi_araddr(4),
      I2 => data1(1),
      I3 => p_5_in(1),
      I4 => axi_araddr(3),
      I5 => axi_araddr(2),
      O => reg_data_out(1)
    );
\axi_rdata[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => clk_div(1),
      I1 => axi_araddr(3),
      I2 => rx_data_latched(1),
      I3 => axi_araddr(2),
      I4 => tx_data(1),
      O => \axi_rdata[1]_i_2_n_0\
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CC00AA00F0FF"
    )
        port map (
      I0 => clk_div(2),
      I1 => rx_data_latched(2),
      I2 => tx_data(2),
      I3 => axi_araddr(4),
      I4 => axi_araddr(3),
      I5 => axi_araddr(2),
      O => reg_data_out(2)
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => \^axi_rvalid_reg_0\,
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      O => slv_reg_rden
    );
\axi_rdata[30]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => axi_araddr(2),
      I1 => axi_araddr(3),
      I2 => axi_araddr(4),
      O => \axi_rdata[30]_i_2_n_0\
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A0AA8080000A808"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => tx_data(3),
      I2 => axi_araddr(2),
      I3 => rx_data_latched(3),
      I4 => axi_araddr(3),
      I5 => clk_div(3),
      O => reg_data_out(3)
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A0AA8080000A808"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => tx_data(4),
      I2 => axi_araddr(2),
      I3 => rx_data_latched(4),
      I4 => axi_araddr(3),
      I5 => clk_div(4),
      O => reg_data_out(4)
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A0AA8080000A808"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => tx_data(5),
      I2 => axi_araddr(2),
      I3 => rx_data_latched(5),
      I4 => axi_araddr(3),
      I5 => clk_div(5),
      O => reg_data_out(5)
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A0AA8080000A808"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => tx_data(6),
      I2 => axi_araddr(2),
      I3 => rx_data_latched(6),
      I4 => axi_araddr(3),
      I5 => clk_div(6),
      O => reg_data_out(6)
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A0AA8080000A808"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => tx_data(7),
      I2 => axi_araddr(2),
      I3 => rx_data_latched(7),
      I4 => axi_araddr(3),
      I5 => clk_div(7),
      O => reg_data_out(7)
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => axi_araddr(3),
      I2 => rx_data_latched(8),
      I3 => axi_araddr(2),
      I4 => tx_data(8),
      O => reg_data_out(8)
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20222000"
    )
        port map (
      I0 => axi_araddr(4),
      I1 => axi_araddr(3),
      I2 => rx_data_latched(9),
      I3 => axi_araddr(2),
      I4 => tx_data(9),
      O => reg_data_out(9)
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(0),
      Q => s00_axi_rdata(0),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(10),
      Q => s00_axi_rdata(10),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(11),
      Q => s00_axi_rdata(11),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(12),
      Q => s00_axi_rdata(12),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(13),
      Q => s00_axi_rdata(13),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(14),
      Q => s00_axi_rdata(14),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(15),
      Q => s00_axi_rdata(15),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(1),
      Q => s00_axi_rdata(1),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(2),
      Q => s00_axi_rdata(2),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => \axi_rdata[30]_i_2_n_0\,
      Q => s00_axi_rdata(16),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(3),
      Q => s00_axi_rdata(3),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(4),
      Q => s00_axi_rdata(4),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(5),
      Q => s00_axi_rdata(5),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(6),
      Q => s00_axi_rdata(6),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(7),
      Q => s00_axi_rdata(7),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(8),
      Q => s00_axi_rdata(8),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(9),
      Q => s00_axi_rdata(9),
      R => axi_awready_i_1_n_0
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F88"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => s00_axi_arvalid,
      I2 => s00_axi_rready,
      I3 => \^axi_rvalid_reg_0\,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^axi_rvalid_reg_0\,
      R => axi_awready_i_1_n_0
    );
axi_wready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_awvalid,
      I2 => aw_en_reg_n_0,
      I3 => \^s_axi_wready\,
      O => axi_wready0
    );
axi_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_wready0,
      Q => \^s_axi_wready\,
      R => axi_awready_i_1_n_0
    );
\clk_div[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in_0(1),
      I2 => s00_axi_wstrb(0),
      I3 => p_0_in_0(0),
      I4 => p_0_in_0(2),
      O => clk_div_1
    );
\clk_div[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => \^s_axi_awready\,
      I2 => \^s_axi_wready\,
      I3 => s00_axi_awvalid,
      O => \slv_reg_wren__2\
    );
\clk_div_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(0),
      Q => clk_div(0),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(1),
      Q => clk_div(1),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(2),
      Q => clk_div(2),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(3),
      Q => clk_div(3),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(4),
      Q => clk_div(4),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(5),
      Q => clk_div(5),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(6),
      Q => clk_div(6),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_1,
      D => s00_axi_wdata(7),
      Q => clk_div(7),
      R => axi_awready_i_1_n_0
    );
done_d_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => spi_master_inst_n_5,
      Q => done_d,
      R => '0'
    );
done_latched_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000F200"
    )
        port map (
      I0 => data1(1),
      I1 => \done_latched0__2\,
      I2 => done_d,
      I3 => s00_axi_aresetn,
      I4 => sw_rst_reg_n_0,
      O => done_latched_i_1_n_0
    );
done_latched_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000008000000"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => s00_axi_arvalid,
      I2 => \^axi_rvalid_reg_0\,
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => axi_araddr(4),
      O => \done_latched0__2\
    );
done_latched_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => done_latched_i_1_n_0,
      Q => data1(1),
      R => '0'
    );
\rx_data_latched_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(0),
      Q => rx_data_latched(0),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(10),
      Q => rx_data_latched(10),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(11),
      Q => rx_data_latched(11),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(12),
      Q => rx_data_latched(12),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(13),
      Q => rx_data_latched(13),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(14),
      Q => rx_data_latched(14),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(15),
      Q => rx_data_latched(15),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(1),
      Q => rx_data_latched(1),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(2),
      Q => rx_data_latched(2),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(3),
      Q => rx_data_latched(3),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(4),
      Q => rx_data_latched(4),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(5),
      Q => rx_data_latched(5),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(6),
      Q => rx_data_latched(6),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(7),
      Q => rx_data_latched(7),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(8),
      Q => rx_data_latched(8),
      R => spi_master_inst_n_3
    );
\rx_data_latched_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data(9),
      Q => rx_data_latched(9),
      R => spi_master_inst_n_3
    );
spi_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_wdata(1),
      I1 => \slv_reg_wren__2\,
      I2 => s00_axi_wstrb(0),
      I3 => p_0_in_0(1),
      I4 => spi_en_i_2_n_0,
      I5 => p_5_in(1),
      O => spi_en_i_1_n_0
    );
spi_en_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => p_0_in_0(2),
      I1 => p_0_in_0(0),
      O => spi_en_i_2_n_0
    );
spi_en_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => spi_en_i_1_n_0,
      Q => p_5_in(1),
      R => axi_awready_i_1_n_0
    );
spi_master_inst: entity work.spi_sensor_soc_bd_rc_spi_controller_0_0_spi_master
     port map (
      D(0) => reg_data_out(0),
      \FSM_onehot_state_reg[1]\ => spi_master_inst_n_5,
      Q(7 downto 0) => clk_div(7 downto 0),
      SR(0) => spi_master_inst_n_3,
      axi_araddr(2 downto 0) => axi_araddr(4 downto 2),
      \axi_rdata_reg[0]\ => \axi_rdata[0]_i_2_n_0\,
      cs_n => cs_n,
      miso => miso,
      mosi => mosi,
      p_5_in(0) => p_5_in(1),
      \rx_data_reg[15]\(15 downto 0) => rx_data(15 downto 0),
      \rx_shift_reg[0]\ => sw_rst_reg_n_0,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      sclk => sclk,
      start => start,
      \tx_shift_reg[15]\(15 downto 0) => tx_data(15 downto 0)
    );
start_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000080"
    )
        port map (
      I0 => s00_axi_wdata(0),
      I1 => s00_axi_wstrb(0),
      I2 => p_0_in_0(1),
      I3 => p_0_in_0(2),
      I4 => p_0_in_0(0),
      I5 => sw_rst_i_2_n_0,
      O => start_i_1_n_0
    );
start_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => start_i_1_n_0,
      Q => start,
      R => '0'
    );
sw_rst_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000080"
    )
        port map (
      I0 => s00_axi_wdata(0),
      I1 => s00_axi_wstrb(0),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => p_0_in_0(1),
      I5 => sw_rst_i_2_n_0,
      O => sw_rst_i_1_n_0
    );
sw_rst_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => s00_axi_aresetn,
      I1 => s00_axi_awvalid,
      I2 => \^s_axi_wready\,
      I3 => \^s_axi_awready\,
      I4 => s00_axi_wvalid,
      O => sw_rst_i_2_n_0
    );
sw_rst_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => sw_rst_i_1_n_0,
      Q => sw_rst_reg_n_0,
      R => '0'
    );
\tx_data[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => s00_axi_wstrb(1),
      O => \tx_data[15]_i_1_n_0\
    );
\tx_data[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in_0(1),
      I2 => p_0_in_0(0),
      I3 => p_0_in_0(2),
      I4 => s00_axi_wstrb(0),
      O => \tx_data[7]_i_1_n_0\
    );
\tx_data_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => tx_data(0),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => tx_data(10),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => tx_data(11),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => tx_data(12),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => tx_data(13),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => tx_data(14),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => tx_data(15),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => tx_data(1),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => tx_data(2),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => tx_data(3),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => tx_data(4),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => tx_data(5),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => tx_data(6),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => tx_data(7),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => tx_data(8),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => tx_data(9),
      R => axi_awready_i_1_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0 is
  port (
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    axi_rvalid_reg : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    cs_n : out STD_LOGIC;
    mosi : out STD_LOGIC;
    sclk : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    miso : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0 : entity is "spi_controller_v1_0";
end spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0;

architecture STRUCTURE of spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0 is
begin
spi_controller_v1_0_S00_AXI_inst: entity work.spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0_S00_AXI
     port map (
      S_AXI_ARREADY => S_AXI_ARREADY,
      S_AXI_AWREADY => S_AXI_AWREADY,
      S_AXI_WREADY => S_AXI_WREADY,
      axi_rvalid_reg_0 => axi_rvalid_reg,
      cs_n => cs_n,
      miso => miso,
      mosi => mosi,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(2 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(2 downto 0),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(16 downto 0) => s00_axi_rdata(16 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(15 downto 0) => s00_axi_wdata(15 downto 0),
      s00_axi_wstrb(1 downto 0) => s00_axi_wstrb(1 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity spi_sensor_soc_bd_rc_spi_controller_0_0 is
  port (
    miso : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC;
    sclk : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    mosi : out STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of spi_sensor_soc_bd_rc_spi_controller_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of spi_sensor_soc_bd_rc_spi_controller_0_0 : entity is "spi_sensor_soc_bd_rc_spi_controller_0_0,spi_controller_v1_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of spi_sensor_soc_bd_rc_spi_controller_0_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of spi_sensor_soc_bd_rc_spi_controller_0_0 : entity is "spi_controller_v1_0,Vivado 2023.1";
end spi_sensor_soc_bd_rc_spi_controller_0_0;

architecture STRUCTURE of spi_sensor_soc_bd_rc_spi_controller_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^s00_axi_rdata\ : STD_LOGIC_VECTOR ( 28 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of s00_axi_aclk : signal is "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN spi_sensor_soc_bd_rc_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXI_RST RST";
  attribute X_INTERFACE_PARAMETER of s00_axi_aresetn : signal is "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute X_INTERFACE_INFO of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute X_INTERFACE_INFO of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute X_INTERFACE_INFO of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute X_INTERFACE_INFO of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute X_INTERFACE_INFO of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute X_INTERFACE_INFO of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute X_INTERFACE_INFO of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute X_INTERFACE_PARAMETER of s00_axi_rvalid : signal is "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 7, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN spi_sensor_soc_bd_rc_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute X_INTERFACE_INFO of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute X_INTERFACE_INFO of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute X_INTERFACE_INFO of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute X_INTERFACE_INFO of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute X_INTERFACE_INFO of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute X_INTERFACE_INFO of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute X_INTERFACE_INFO of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute X_INTERFACE_INFO of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute X_INTERFACE_INFO of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute X_INTERFACE_INFO of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
begin
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rdata(31) <= \<const0>\;
  s00_axi_rdata(30) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(29) <= \<const0>\;
  s00_axi_rdata(28) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(27) <= \<const0>\;
  s00_axi_rdata(26) <= \<const0>\;
  s00_axi_rdata(25) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(24) <= \<const0>\;
  s00_axi_rdata(23) <= \<const0>\;
  s00_axi_rdata(22) <= \<const0>\;
  s00_axi_rdata(21) <= \<const0>\;
  s00_axi_rdata(20) <= \<const0>\;
  s00_axi_rdata(19) <= \<const0>\;
  s00_axi_rdata(18) <= \<const0>\;
  s00_axi_rdata(17) <= \<const0>\;
  s00_axi_rdata(16) <= \<const0>\;
  s00_axi_rdata(15 downto 0) <= \^s00_axi_rdata\(15 downto 0);
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.spi_sensor_soc_bd_rc_spi_controller_0_0_spi_controller_v1_0
     port map (
      S_AXI_ARREADY => s00_axi_arready,
      S_AXI_AWREADY => s00_axi_awready,
      S_AXI_WREADY => s00_axi_wready,
      axi_rvalid_reg => s00_axi_rvalid,
      cs_n => cs_n,
      miso => miso,
      mosi => mosi,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(4 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(4 downto 2),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(16) => \^s00_axi_rdata\(28),
      s00_axi_rdata(15 downto 0) => \^s00_axi_rdata\(15 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(15 downto 0) => s00_axi_wdata(15 downto 0),
      s00_axi_wstrb(1 downto 0) => s00_axi_wstrb(1 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk
    );
end STRUCTURE;
