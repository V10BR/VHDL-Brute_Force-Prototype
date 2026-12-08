-- Copyright (C) 2020  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 20.1.0 Build 711 06/05/2020 SJ Lite Edition"

-- DATE "12/07/2026 11:45:48"

-- 
-- Device: Altera 10M50DAF484C7G Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hard_block IS
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic
	);
END hard_block;

-- Design Ports Information
-- ~ALTERA_TMS~	=>  Location: PIN_H2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TCK~	=>  Location: PIN_G2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDI~	=>  Location: PIN_L4,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDO~	=>  Location: PIN_M5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_CONFIG_SEL~	=>  Location: PIN_H10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_nCONFIG~	=>  Location: PIN_H9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_nSTATUS~	=>  Location: PIN_G9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_CONF_DONE~	=>  Location: PIN_F8,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default


ARCHITECTURE structure OF hard_block IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL \~ALTERA_TMS~~padout\ : std_logic;
SIGNAL \~ALTERA_TCK~~padout\ : std_logic;
SIGNAL \~ALTERA_TDI~~padout\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~padout\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~padout\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~padout\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~padout\ : std_logic;
SIGNAL \~ALTERA_TMS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TCK~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TDI~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~ibuf_o\ : std_logic;

BEGIN

ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
END structure;


LIBRARY ALTERA;
LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	de10_top IS
    PORT (
	MAX10_CLK1_50 : IN std_logic;
	KEY : IN std_logic_vector(1 DOWNTO 0);
	SW : IN std_logic_vector(9 DOWNTO 0);
	LEDR : OUT std_logic_vector(9 DOWNTO 0);
	HEX0 : OUT std_logic_vector(6 DOWNTO 0);
	HEX1 : OUT std_logic_vector(6 DOWNTO 0);
	HEX2 : OUT std_logic_vector(6 DOWNTO 0);
	HEX3 : OUT std_logic_vector(6 DOWNTO 0);
	HEX4 : OUT std_logic_vector(6 DOWNTO 0);
	HEX5 : OUT std_logic_vector(6 DOWNTO 0)
	);
END de10_top;

-- Design Ports Information
-- KEY[1]	=>  Location: PIN_A7,	 I/O Standard: 3.3 V Schmitt Trigger,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_C12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_A12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_B12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_A13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_A14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- LEDR[0]	=>  Location: PIN_A8,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- LEDR[1]	=>  Location: PIN_A9,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- LEDR[2]	=>  Location: PIN_A10,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- LEDR[3]	=>  Location: PIN_B10,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- LEDR[4]	=>  Location: PIN_D13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- LEDR[5]	=>  Location: PIN_C13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- LEDR[6]	=>  Location: PIN_E14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- LEDR[7]	=>  Location: PIN_D14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- LEDR[8]	=>  Location: PIN_A11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- LEDR[9]	=>  Location: PIN_B11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX0[0]	=>  Location: PIN_C14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX0[1]	=>  Location: PIN_E15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX0[2]	=>  Location: PIN_C15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX0[3]	=>  Location: PIN_C16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX0[4]	=>  Location: PIN_E16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX0[5]	=>  Location: PIN_D17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX0[6]	=>  Location: PIN_C17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX1[0]	=>  Location: PIN_C18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX1[1]	=>  Location: PIN_D18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX1[2]	=>  Location: PIN_E18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX1[3]	=>  Location: PIN_B16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX1[4]	=>  Location: PIN_A17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX1[5]	=>  Location: PIN_A18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX1[6]	=>  Location: PIN_B17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX2[0]	=>  Location: PIN_B20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX2[1]	=>  Location: PIN_A20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX2[2]	=>  Location: PIN_B19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX2[3]	=>  Location: PIN_A21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX2[4]	=>  Location: PIN_B21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX2[5]	=>  Location: PIN_C22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX2[6]	=>  Location: PIN_B22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX3[0]	=>  Location: PIN_F21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX3[1]	=>  Location: PIN_E22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX3[2]	=>  Location: PIN_E21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX3[3]	=>  Location: PIN_C19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX3[4]	=>  Location: PIN_C20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX3[5]	=>  Location: PIN_D19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX3[6]	=>  Location: PIN_E17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX4[0]	=>  Location: PIN_F18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX4[1]	=>  Location: PIN_E20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX4[2]	=>  Location: PIN_E19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX4[3]	=>  Location: PIN_J18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX4[4]	=>  Location: PIN_H19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX4[5]	=>  Location: PIN_F19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX4[6]	=>  Location: PIN_F20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX5[0]	=>  Location: PIN_J20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX5[1]	=>  Location: PIN_K20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX5[2]	=>  Location: PIN_L18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX5[3]	=>  Location: PIN_N18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX5[4]	=>  Location: PIN_M20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX5[5]	=>  Location: PIN_N19,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- HEX5[6]	=>  Location: PIN_N20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- SW[1]	=>  Location: PIN_C11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_D12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_C10,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- MAX10_CLK1_50	=>  Location: PIN_P11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_B8,	 I/O Standard: 3.3 V Schmitt Trigger,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_F15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_B14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default


ARCHITECTURE structure OF de10_top IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_MAX10_CLK1_50 : std_logic;
SIGNAL ww_KEY : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_SW : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_LEDR : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX4 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX5 : std_logic_vector(6 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC1~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC2~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \MAX10_CLK1_50~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \~QUARTUS_CREATED_UNVM~~busy\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC1~~eoc\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC2~~eoc\ : std_logic;
SIGNAL \LEDR[0]~output_o\ : std_logic;
SIGNAL \LEDR[1]~output_o\ : std_logic;
SIGNAL \LEDR[2]~output_o\ : std_logic;
SIGNAL \LEDR[3]~output_o\ : std_logic;
SIGNAL \LEDR[4]~output_o\ : std_logic;
SIGNAL \LEDR[5]~output_o\ : std_logic;
SIGNAL \LEDR[6]~output_o\ : std_logic;
SIGNAL \LEDR[7]~output_o\ : std_logic;
SIGNAL \LEDR[8]~output_o\ : std_logic;
SIGNAL \LEDR[9]~output_o\ : std_logic;
SIGNAL \HEX0[0]~output_o\ : std_logic;
SIGNAL \HEX0[1]~output_o\ : std_logic;
SIGNAL \HEX0[2]~output_o\ : std_logic;
SIGNAL \HEX0[3]~output_o\ : std_logic;
SIGNAL \HEX0[4]~output_o\ : std_logic;
SIGNAL \HEX0[5]~output_o\ : std_logic;
SIGNAL \HEX0[6]~output_o\ : std_logic;
SIGNAL \HEX1[0]~output_o\ : std_logic;
SIGNAL \HEX1[1]~output_o\ : std_logic;
SIGNAL \HEX1[2]~output_o\ : std_logic;
SIGNAL \HEX1[3]~output_o\ : std_logic;
SIGNAL \HEX1[4]~output_o\ : std_logic;
SIGNAL \HEX1[5]~output_o\ : std_logic;
SIGNAL \HEX1[6]~output_o\ : std_logic;
SIGNAL \HEX2[0]~output_o\ : std_logic;
SIGNAL \HEX2[1]~output_o\ : std_logic;
SIGNAL \HEX2[2]~output_o\ : std_logic;
SIGNAL \HEX2[3]~output_o\ : std_logic;
SIGNAL \HEX2[4]~output_o\ : std_logic;
SIGNAL \HEX2[5]~output_o\ : std_logic;
SIGNAL \HEX2[6]~output_o\ : std_logic;
SIGNAL \HEX3[0]~output_o\ : std_logic;
SIGNAL \HEX3[1]~output_o\ : std_logic;
SIGNAL \HEX3[2]~output_o\ : std_logic;
SIGNAL \HEX3[3]~output_o\ : std_logic;
SIGNAL \HEX3[4]~output_o\ : std_logic;
SIGNAL \HEX3[5]~output_o\ : std_logic;
SIGNAL \HEX3[6]~output_o\ : std_logic;
SIGNAL \HEX4[0]~output_o\ : std_logic;
SIGNAL \HEX4[1]~output_o\ : std_logic;
SIGNAL \HEX4[2]~output_o\ : std_logic;
SIGNAL \HEX4[3]~output_o\ : std_logic;
SIGNAL \HEX4[4]~output_o\ : std_logic;
SIGNAL \HEX4[5]~output_o\ : std_logic;
SIGNAL \HEX4[6]~output_o\ : std_logic;
SIGNAL \HEX5[0]~output_o\ : std_logic;
SIGNAL \HEX5[1]~output_o\ : std_logic;
SIGNAL \HEX5[2]~output_o\ : std_logic;
SIGNAL \HEX5[3]~output_o\ : std_logic;
SIGNAL \HEX5[4]~output_o\ : std_logic;
SIGNAL \HEX5[5]~output_o\ : std_logic;
SIGNAL \HEX5[6]~output_o\ : std_logic;
SIGNAL \MAX10_CLK1_50~input_o\ : std_logic;
SIGNAL \MAX10_CLK1_50~inputclkctrl_outclk\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|sync[0]~0_combout\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|sync[1]~feeder_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[0]~19_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[1]~21_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[0]~20\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[1]~22_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[1]~23\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[2]~24_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[2]~25\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[3]~26_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[3]~27\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[4]~28_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[4]~29\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[5]~30_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[5]~31\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[6]~32_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[6]~33\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[7]~34_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[7]~35\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[8]~36_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[8]~37\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[9]~38_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[9]~39\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[10]~40_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[10]~41\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[11]~42_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[11]~43\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[12]~44_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[12]~45\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[13]~46_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[13]~47\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[14]~48_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[14]~49\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[15]~50_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|Equal0~3_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|Equal0~2_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|Equal0~1_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|Equal0~0_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|Equal0~4_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[15]~51\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[16]~52_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[16]~53\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[17]~54_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[17]~55\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|cnt[18]~56_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|Equal0~5_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|stable~0_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|stable~q\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|sync[0]~0_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[0]~19_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[0]~20\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[1]~22_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[1]~23\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[2]~24_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[2]~25\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[3]~26_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[3]~27\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[4]~28_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[4]~29\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[5]~30_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[5]~31\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[6]~32_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[6]~33\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[7]~34_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[7]~35\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[8]~36_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[8]~37\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[9]~38_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[9]~39\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[10]~40_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[10]~41\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[11]~42_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[11]~43\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[12]~44_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[12]~45\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[13]~46_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[13]~47\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[14]~48_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[14]~49\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[15]~50_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[15]~51\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[16]~52_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[16]~53\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[17]~54_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[17]~55\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|cnt[18]~56_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|Equal0~0_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|Equal0~1_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|Equal0~3_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|Equal0~2_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|Equal0~4_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|Equal0~5_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|stable~0_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|stable~q\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|stable_d~q\ : std_logic;
SIGNAL \U_CORE|U_BTN_PAUSE|PULSE~combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[0]~25_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[5]~27_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[0]~26\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[1]~28_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[1]~29\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[2]~30_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[2]~31\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[3]~32_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[3]~33\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[4]~34_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[4]~35\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[5]~36_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[5]~37\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[6]~38_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[6]~39\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[7]~40_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[7]~41\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[8]~42_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[8]~43\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[9]~44_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[9]~45\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[10]~46_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[10]~47\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[11]~48_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[11]~49\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[12]~50_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[12]~51\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[13]~52_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[13]~53\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[14]~54_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[14]~55\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[15]~56_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[15]~57\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[16]~58_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[16]~59\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[17]~60_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[17]~61\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[18]~62_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[18]~63\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[19]~64_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[19]~65\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[20]~66_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[20]~67\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[21]~68_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[21]~69\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[22]~70_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[22]~71\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[23]~72_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|Equal0~6_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|Equal0~5_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[23]~73\ : std_logic;
SIGNAL \U_CORE|U_TIMER|cnt[24]~74_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|Equal0~1_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|Equal0~3_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|Equal0~0_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|Equal0~2_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|Equal0~4_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|Equal0~7_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|tick_r~0_combout\ : std_logic;
SIGNAL \U_CORE|U_TIMER|tick_r~q\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~0_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|idx~16_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|lfsr[6]~feeder_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|lfsr~0_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|lfsr[1]~1_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|lfsr[2]~feeder_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|lfsr[3]~feeder_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|lfsr[4]~feeder_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|lfsr[5]~feeder_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[1]~7_cout\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[1]~9\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[2]~11\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[3]~13\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[4]~15\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[5]~16_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|process_0~1_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|CFG_EN~combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|process_0~0_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|process_0~2_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[5]~17\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[6]~18_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[4]~14_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[2]~10_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[3]~12_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux4~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|LessThan0~0_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[1]~8_combout\ : std_logic;
SIGNAL \U_CORE|U_RNG|ref_reg[0]~20_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux0~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~9_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~10_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux0~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux0~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux0~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux0~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~11_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux0~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux0~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux0~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux0~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux0~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux0~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux4~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|LessThan0~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux0~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~49_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~43_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~50_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~51_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~52_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~40_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~39_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux3~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~38_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~41_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux3~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux3~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux3~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux3~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux3~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux3~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~42_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux4~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux4~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux4~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux4~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux4~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux3~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux3~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux3~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux3~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux3~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux3~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~35_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux4~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux4~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~36_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux4~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux4~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux4~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux4~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux4~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux4~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~37_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|MATCH~0_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|MATCH~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux2~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux2~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~24_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~16_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux2~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux2~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux2~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux2~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux2~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux2~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~25_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~9_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~10_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux12~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux12~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux12~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux12~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~13_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~12_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~14_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux12~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux12~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux12~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux12~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~15_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux15~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux15~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux15~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux15~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux15~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux15~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux15~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux15~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux15~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux15~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux15~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux15~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux15~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux15~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux15~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux15~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~17_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~18_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|MATCH~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux2~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux2~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~44_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~45_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux2~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux2~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux2~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux2~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux2~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux2~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~53_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~19_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux14~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux14~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~22_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux14~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux14~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux14~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux14~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux14~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux14~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~23_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux14~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux14~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux14~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux14~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux14~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux14~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux14~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux14~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux13~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux13~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~20_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux13~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux13~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux13~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux13~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux13~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux13~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~21_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux13~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux13~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux13~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux13~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux13~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux13~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux13~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux13~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~7_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|MATCH~3_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|MATCH~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux11~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux11~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux11~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~26_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~27_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux11~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux11~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux11~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux11~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux11~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux11~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~28_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux11~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux11~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux11~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~12_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~13_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux11~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux11~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux11~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux11~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux11~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux11~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~14_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|MATCH~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux10~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux10~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux10~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux10~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux10~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux10~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux10~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux10~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux10~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~37_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~38_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~39_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux10~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux10~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux10~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~15_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~16_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux10~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux10~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux10~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux10~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux10~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux10~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~17_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux8~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux8~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux8~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~29_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~30_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~31_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~32_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~33_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux9~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux9~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~35_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux9~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux9~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux9~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux9~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux9~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux9~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~34_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~36_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~19_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux9~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux9~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~18_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux9~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux9~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux9~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux9~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux9~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux9~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~20_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~21_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~23_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~25_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~22_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~24_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~54_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~55_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|MATCH~6_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|MATCH~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux7~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux7~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux7~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux7~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux7~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux7~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux7~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux7~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux7~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~46_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~47_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~48_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux7~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux7~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux7~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux7~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux7~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux7~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux7~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux7~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~26_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux7~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~27_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~28_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux1~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux1~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux1~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~46_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~47_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux1~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux1~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux1~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux1~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux1~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux1~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~48_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux5~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux5~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux5~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~32_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~33_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux5~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux5~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux5~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux5~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux5~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux5~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~34_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux5~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux5~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux5~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~43_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~44_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux5~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux5~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux5~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux5~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux5~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux5~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~45_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux1~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux1~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux1~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~40_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~41_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux1~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux1~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux1~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux1~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux1~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux1~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~42_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|MATCH~8_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~50_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~49_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|DATA_OUT~51_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux6~6_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux6~7_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~29_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~30_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux6~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux6~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux6~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux6~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux6~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|Mux6~5_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_CUR|DATA_OUT~31_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux6~0_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux6~4_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux6~1_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux6~2_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux6~3_combout\ : std_logic;
SIGNAL \U_CORE|U_ROM_REF|Mux6~5_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|Equal0~0_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|MATCH~9_combout\ : std_logic;
SIGNAL \U_CORE|U_VER|MATCH~combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|idx[6]~17_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~1\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~2_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|idx~18_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~3\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~4_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|idx~21_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~5\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~6_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|idx~22_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~7\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~8_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|idx~20_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~9\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~10_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|idx~19_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~11\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~12_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|idx~23_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~13\ : std_logic;
SIGNAL \U_CORE|U_CNT|Add0~14_combout\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \U_SEL_DISP|Mux0~0_combout\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \U_SEL_DISP|Mux1~0_combout\ : std_logic;
SIGNAL \U_SEL_DISP|Mux2~0_combout\ : std_logic;
SIGNAL \U_SEL_DISP|Mux3~1_combout\ : std_logic;
SIGNAL \U_SEL_DISP|Mux4~1_combout\ : std_logic;
SIGNAL \U_SEL_DISP|Mux5~0_combout\ : std_logic;
SIGNAL \U_CORE|U_CNT|LessThan0~1_cout\ : std_logic;
SIGNAL \U_CORE|U_CNT|LessThan0~3_cout\ : std_logic;
SIGNAL \U_CORE|U_CNT|LessThan0~5_cout\ : std_logic;
SIGNAL \U_CORE|U_CNT|LessThan0~7_cout\ : std_logic;
SIGNAL \U_CORE|U_CNT|LessThan0~9_cout\ : std_logic;
SIGNAL \U_CORE|U_CNT|LessThan0~10_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|Selector0~1_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|Selector0~2_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|Selector4~0_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|estado.FINALIZADO~q\ : std_logic;
SIGNAL \U_CORE|U_FSM|Selector3~0_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|estado.PAUSA~q\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|stable_d~q\ : std_logic;
SIGNAL \U_CORE|U_FSM|Selector0~0_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|Selector0~3_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|estado.ESPERA~0_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|estado.ESPERA~q\ : std_logic;
SIGNAL \U_CORE|U_FSM|Selector1~0_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|Selector1~2_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|estado.PREPARO~q\ : std_logic;
SIGNAL \U_CORE|U_FSM|Selector1~1_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|Selector2~0_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|estado.EXECUCAO~q\ : std_logic;
SIGNAL \U_CORE|U_FSM|found_reg~0_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|found_reg~1_combout\ : std_logic;
SIGNAL \U_CORE|U_FSM|found_reg~q\ : std_logic;
SIGNAL \U_H0|Mux6~0_combout\ : std_logic;
SIGNAL \U_H0|Mux2~0_combout\ : std_logic;
SIGNAL \U_H0|Mux1~0_combout\ : std_logic;
SIGNAL \U_H0|Mux0~0_combout\ : std_logic;
SIGNAL \U_H1|Mux6~0_combout\ : std_logic;
SIGNAL \U_H1|Mux6~1_combout\ : std_logic;
SIGNAL \U_H1|Mux5~0_combout\ : std_logic;
SIGNAL \U_H1|Mux5~1_combout\ : std_logic;
SIGNAL \U_H1|Mux4~0_combout\ : std_logic;
SIGNAL \U_H1|Mux4~1_combout\ : std_logic;
SIGNAL \U_H1|Mux3~0_combout\ : std_logic;
SIGNAL \U_H1|Mux3~1_combout\ : std_logic;
SIGNAL \U_H1|Mux2~0_combout\ : std_logic;
SIGNAL \U_H1|Mux2~1_combout\ : std_logic;
SIGNAL \U_H1|Mux1~0_combout\ : std_logic;
SIGNAL \U_H1|Mux1~1_combout\ : std_logic;
SIGNAL \U_H1|Mux0~0_combout\ : std_logic;
SIGNAL \U_H1|Mux0~1_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[24]~28_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[24]~29_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[23]~44_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[23]~30_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[22]~45_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[22]~31_combout\ : std_logic;
SIGNAL \U_SEL_DISP|Mux3~0_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[21]~32_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[21]~46_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\ : std_logic;
SIGNAL \U_SEL_DISP|Mux4~0_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[32]~47_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[32]~33_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[31]~48_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[31]~34_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[30]~35_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[30]~49_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[29]~36_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[28]~37_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[36]~57_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[36]~43_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[35]~38_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[35]~52_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|op_5~1\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|op_5~2_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[40]~53_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[40]~39_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[39]~54_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[39]~40_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[38]~55_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[38]~41_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[37]~42_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|StageOut[37]~56_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|op_5~3\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|op_5~5\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|op_5~7_cout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|op_5~9_cout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|op_5~11_cout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|op_5~12_combout\ : std_logic;
SIGNAL \d2[2]~3_combout\ : std_logic;
SIGNAL \d2[1]~4_combout\ : std_logic;
SIGNAL \d2[2]~5_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|op_5~0_combout\ : std_logic;
SIGNAL \d2[1]~1_combout\ : std_logic;
SIGNAL \d2[1]~2_combout\ : std_logic;
SIGNAL \Mod0|auto_generated|divider|divider|op_5~4_combout\ : std_logic;
SIGNAL \d2[3]~6_combout\ : std_logic;
SIGNAL \d2[3]~7_combout\ : std_logic;
SIGNAL \d2[0]~0_combout\ : std_logic;
SIGNAL \U_H2|Mux6~0_combout\ : std_logic;
SIGNAL \U_H2|Mux5~0_combout\ : std_logic;
SIGNAL \U_H2|Mux4~0_combout\ : std_logic;
SIGNAL \U_H2|Mux3~0_combout\ : std_logic;
SIGNAL \U_H2|Mux2~0_combout\ : std_logic;
SIGNAL \U_H2|Mux1~0_combout\ : std_logic;
SIGNAL \U_H2|Mux0~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[18]~23_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[18]~22_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[17]~35_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[17]~24_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[16]~36_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[16]~25_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[15]~37_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[15]~26_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[23]~27_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[23]~38_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[22]~39_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[22]~28_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[21]~40_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[21]~29_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[20]~30_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[20]~41_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ : std_logic;
SIGNAL \Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ : std_logic;
SIGNAL \Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ : std_logic;
SIGNAL \Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ : std_logic;
SIGNAL \Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~9_cout\ : std_logic;
SIGNAL \Mod1|auto_generated|divider|divider|add_sub_6_result_int[6]~11_cout\ : std_logic;
SIGNAL \Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ : std_logic;
SIGNAL \Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ : std_logic;
SIGNAL \d3[1]~2_combout\ : std_logic;
SIGNAL \d3[1]~3_combout\ : std_logic;
SIGNAL \Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ : std_logic;
SIGNAL \d3[2]~4_combout\ : std_logic;
SIGNAL \d3[2]~5_combout\ : std_logic;
SIGNAL \Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ : std_logic;
SIGNAL \d3[3]~6_combout\ : std_logic;
SIGNAL \d3[3]~7_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[28]~31_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[28]~42_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[27]~32_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[27]~43_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[26]~44_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[26]~33_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[25]~34_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|StageOut[25]~45_combout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~1_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~3_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~5_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~7_cout\ : std_logic;
SIGNAL \Div0|auto_generated|divider|divider|op_5~8_combout\ : std_logic;
SIGNAL \Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~14_combout\ : std_logic;
SIGNAL \d3[0]~0_combout\ : std_logic;
SIGNAL \d3[0]~1_combout\ : std_logic;
SIGNAL \U_H3|Mux6~0_combout\ : std_logic;
SIGNAL \U_H3|Mux5~0_combout\ : std_logic;
SIGNAL \U_H3|Mux4~0_combout\ : std_logic;
SIGNAL \U_H3|Mux3~0_combout\ : std_logic;
SIGNAL \U_H3|Mux2~0_combout\ : std_logic;
SIGNAL \U_H3|Mux1~0_combout\ : std_logic;
SIGNAL \U_H3|Mux0~0_combout\ : std_logic;
SIGNAL \Div1|auto_generated|divider|divider|op_5~1_cout\ : std_logic;
SIGNAL \Div1|auto_generated|divider|divider|op_5~3_cout\ : std_logic;
SIGNAL \Div1|auto_generated|divider|divider|op_5~5_cout\ : std_logic;
SIGNAL \Div1|auto_generated|divider|divider|op_5~7_cout\ : std_logic;
SIGNAL \Div1|auto_generated|divider|divider|op_5~9_cout\ : std_logic;
SIGNAL \Div1|auto_generated|divider|divider|op_5~10_combout\ : std_logic;
SIGNAL \d4[0]~0_combout\ : std_logic;
SIGNAL \d4[2]~2_combout\ : std_logic;
SIGNAL \d4[1]~1_combout\ : std_logic;
SIGNAL \d4[3]~3_combout\ : std_logic;
SIGNAL \U_H4|Mux6~0_combout\ : std_logic;
SIGNAL \U_H4|Mux6~1_combout\ : std_logic;
SIGNAL \U_H4|Mux5~0_combout\ : std_logic;
SIGNAL \U_H4|Mux5~1_combout\ : std_logic;
SIGNAL \U_H4|Mux4~0_combout\ : std_logic;
SIGNAL \U_H4|Mux4~1_combout\ : std_logic;
SIGNAL \U_H4|Mux3~0_combout\ : std_logic;
SIGNAL \U_H4|Mux3~1_combout\ : std_logic;
SIGNAL \U_H4|Mux2~0_combout\ : std_logic;
SIGNAL \U_H4|Mux2~1_combout\ : std_logic;
SIGNAL \U_H4|Mux1~0_combout\ : std_logic;
SIGNAL \U_H4|Mux1~1_combout\ : std_logic;
SIGNAL \U_H4|Mux0~0_combout\ : std_logic;
SIGNAL \U_H4|Mux0~1_combout\ : std_logic;
SIGNAL \U_CORE|U_BTN_START|sync\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \U_CORE|U_BTN_PAUSE|sync\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \U_CORE|U_RNG|lfsr\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \U_CORE|U_CNT|limit\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \U_CORE|U_FSM|STATE_OUT\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \U_CORE|U_CNT|idx\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \U_CORE|U_BTN_PAUSE|cnt\ : std_logic_vector(18 DOWNTO 0);
SIGNAL \U_CORE|U_RNG|ref_reg\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \U_CORE|U_TIMER|cnt\ : std_logic_vector(24 DOWNTO 0);
SIGNAL \U_CORE|U_BTN_START|cnt\ : std_logic_vector(18 DOWNTO 0);
SIGNAL \U_H0|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \U_H3|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \U_H2|ALT_INV_Mux0~0_combout\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_MAX10_CLK1_50 <= MAX10_CLK1_50;
ww_KEY <= KEY;
ww_SW <= SW;
LEDR <= ww_LEDR;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
HEX4 <= ww_HEX4;
HEX5 <= ww_HEX5;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\~QUARTUS_CREATED_ADC1~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\~QUARTUS_CREATED_ADC2~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\MAX10_CLK1_50~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \MAX10_CLK1_50~input_o\);
\U_H0|ALT_INV_Mux0~0_combout\ <= NOT \U_H0|Mux0~0_combout\;
\U_H3|ALT_INV_Mux0~0_combout\ <= NOT \U_H3|Mux0~0_combout\;
\U_H2|ALT_INV_Mux0~0_combout\ <= NOT \U_H2|Mux0~0_combout\;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: LCCOMB_X44_Y43_N16
\~QUARTUS_CREATED_GND~I\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \~QUARTUS_CREATED_GND~I_combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~QUARTUS_CREATED_GND~I_combout\);

-- Location: IOOBUF_X46_Y54_N2
\LEDR[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_CORE|U_FSM|found_reg~q\,
	devoe => ww_devoe,
	o => \LEDR[0]~output_o\);

-- Location: IOOBUF_X46_Y54_N23
\LEDR[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDR[1]~output_o\);

-- Location: IOOBUF_X51_Y54_N16
\LEDR[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDR[2]~output_o\);

-- Location: IOOBUF_X46_Y54_N9
\LEDR[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDR[3]~output_o\);

-- Location: IOOBUF_X56_Y54_N30
\LEDR[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDR[4]~output_o\);

-- Location: IOOBUF_X58_Y54_N23
\LEDR[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDR[5]~output_o\);

-- Location: IOOBUF_X66_Y54_N23
\LEDR[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDR[6]~output_o\);

-- Location: IOOBUF_X56_Y54_N9
\LEDR[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_CORE|U_FSM|STATE_OUT\(0),
	devoe => ww_devoe,
	o => \LEDR[7]~output_o\);

-- Location: IOOBUF_X51_Y54_N9
\LEDR[8]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_CORE|U_FSM|STATE_OUT\(1),
	devoe => ww_devoe,
	o => \LEDR[8]~output_o\);

-- Location: IOOBUF_X49_Y54_N9
\LEDR[9]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_CORE|U_FSM|estado.FINALIZADO~q\,
	devoe => ww_devoe,
	o => \LEDR[9]~output_o\);

-- Location: IOOBUF_X58_Y54_N16
\HEX0[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H0|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[0]~output_o\);

-- Location: IOOBUF_X74_Y54_N9
\HEX0[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX0[1]~output_o\);

-- Location: IOOBUF_X60_Y54_N2
\HEX0[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_CORE|U_FSM|estado.EXECUCAO~q\,
	devoe => ww_devoe,
	o => \HEX0[2]~output_o\);

-- Location: IOOBUF_X62_Y54_N30
\HEX0[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H0|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[3]~output_o\);

-- Location: IOOBUF_X74_Y54_N2
\HEX0[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H0|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[4]~output_o\);

-- Location: IOOBUF_X74_Y54_N16
\HEX0[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H0|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[5]~output_o\);

-- Location: IOOBUF_X74_Y54_N23
\HEX0[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H0|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[6]~output_o\);

-- Location: IOOBUF_X69_Y54_N23
\HEX1[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H1|Mux6~1_combout\,
	devoe => ww_devoe,
	o => \HEX1[0]~output_o\);

-- Location: IOOBUF_X78_Y49_N9
\HEX1[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H1|Mux5~1_combout\,
	devoe => ww_devoe,
	o => \HEX1[1]~output_o\);

-- Location: IOOBUF_X78_Y49_N2
\HEX1[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H1|Mux4~1_combout\,
	devoe => ww_devoe,
	o => \HEX1[2]~output_o\);

-- Location: IOOBUF_X60_Y54_N9
\HEX1[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H1|Mux3~1_combout\,
	devoe => ww_devoe,
	o => \HEX1[3]~output_o\);

-- Location: IOOBUF_X64_Y54_N2
\HEX1[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H1|Mux2~1_combout\,
	devoe => ww_devoe,
	o => \HEX1[4]~output_o\);

-- Location: IOOBUF_X66_Y54_N30
\HEX1[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H1|Mux1~1_combout\,
	devoe => ww_devoe,
	o => \HEX1[5]~output_o\);

-- Location: IOOBUF_X69_Y54_N30
\HEX1[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H1|Mux0~1_combout\,
	devoe => ww_devoe,
	o => \HEX1[6]~output_o\);

-- Location: IOOBUF_X78_Y44_N9
\HEX2[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H2|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[0]~output_o\);

-- Location: IOOBUF_X66_Y54_N2
\HEX2[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H2|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[1]~output_o\);

-- Location: IOOBUF_X69_Y54_N16
\HEX2[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H2|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[2]~output_o\);

-- Location: IOOBUF_X78_Y44_N2
\HEX2[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H2|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[3]~output_o\);

-- Location: IOOBUF_X78_Y43_N2
\HEX2[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H2|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[4]~output_o\);

-- Location: IOOBUF_X78_Y35_N2
\HEX2[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H2|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[5]~output_o\);

-- Location: IOOBUF_X78_Y43_N9
\HEX2[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H2|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[6]~output_o\);

-- Location: IOOBUF_X78_Y35_N23
\HEX3[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H3|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[0]~output_o\);

-- Location: IOOBUF_X78_Y33_N9
\HEX3[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H3|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[1]~output_o\);

-- Location: IOOBUF_X78_Y33_N2
\HEX3[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H3|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[2]~output_o\);

-- Location: IOOBUF_X69_Y54_N9
\HEX3[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H3|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[3]~output_o\);

-- Location: IOOBUF_X78_Y41_N9
\HEX3[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H3|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[4]~output_o\);

-- Location: IOOBUF_X78_Y41_N2
\HEX3[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H3|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[5]~output_o\);

-- Location: IOOBUF_X78_Y43_N16
\HEX3[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H3|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[6]~output_o\);

-- Location: IOOBUF_X78_Y40_N16
\HEX4[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H4|Mux6~1_combout\,
	devoe => ww_devoe,
	o => \HEX4[0]~output_o\);

-- Location: IOOBUF_X78_Y40_N2
\HEX4[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H4|Mux5~1_combout\,
	devoe => ww_devoe,
	o => \HEX4[1]~output_o\);

-- Location: IOOBUF_X78_Y40_N23
\HEX4[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H4|Mux4~1_combout\,
	devoe => ww_devoe,
	o => \HEX4[2]~output_o\);

-- Location: IOOBUF_X78_Y42_N16
\HEX4[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H4|Mux3~1_combout\,
	devoe => ww_devoe,
	o => \HEX4[3]~output_o\);

-- Location: IOOBUF_X78_Y45_N23
\HEX4[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H4|Mux2~1_combout\,
	devoe => ww_devoe,
	o => \HEX4[4]~output_o\);

-- Location: IOOBUF_X78_Y40_N9
\HEX4[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H4|Mux1~1_combout\,
	devoe => ww_devoe,
	o => \HEX4[5]~output_o\);

-- Location: IOOBUF_X78_Y35_N16
\HEX4[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_H4|Mux0~1_combout\,
	devoe => ww_devoe,
	o => \HEX4[6]~output_o\);

-- Location: IOOBUF_X78_Y45_N9
\HEX5[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \HEX5[0]~output_o\);

-- Location: IOOBUF_X78_Y42_N2
\HEX5[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \HEX5[1]~output_o\);

-- Location: IOOBUF_X78_Y37_N16
\HEX5[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \HEX5[2]~output_o\);

-- Location: IOOBUF_X78_Y34_N24
\HEX5[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \HEX5[3]~output_o\);

-- Location: IOOBUF_X78_Y34_N9
\HEX5[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \HEX5[4]~output_o\);

-- Location: IOOBUF_X78_Y34_N16
\HEX5[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \HEX5[5]~output_o\);

-- Location: IOOBUF_X78_Y34_N2
\HEX5[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \HEX5[6]~output_o\);

-- Location: IOIBUF_X34_Y0_N29
\MAX10_CLK1_50~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MAX10_CLK1_50,
	o => \MAX10_CLK1_50~input_o\);

-- Location: CLKCTRL_G19
\MAX10_CLK1_50~inputclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \MAX10_CLK1_50~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \MAX10_CLK1_50~inputclkctrl_outclk\);

-- Location: IOIBUF_X56_Y54_N1
\SW[8]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(8),
	o => \SW[8]~input_o\);

-- Location: LCCOMB_X56_Y44_N28
\U_CORE|U_BTN_START|sync[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|sync[0]~0_combout\ = !\SW[8]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \SW[8]~input_o\,
	combout => \U_CORE|U_BTN_START|sync[0]~0_combout\);

-- Location: IOIBUF_X46_Y54_N29
\KEY[0]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(0),
	o => \KEY[0]~input_o\);

-- Location: FF_X56_Y44_N29
\U_CORE|U_BTN_START|sync[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|sync[0]~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|sync\(0));

-- Location: LCCOMB_X57_Y44_N10
\U_CORE|U_BTN_START|sync[1]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|sync[1]~feeder_combout\ = \U_CORE|U_BTN_START|sync\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_CORE|U_BTN_START|sync\(0),
	combout => \U_CORE|U_BTN_START|sync[1]~feeder_combout\);

-- Location: FF_X57_Y44_N11
\U_CORE|U_BTN_START|sync[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|sync[1]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|sync\(1));

-- Location: LCCOMB_X55_Y45_N14
\U_CORE|U_BTN_START|cnt[0]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[0]~19_combout\ = \U_CORE|U_BTN_START|cnt\(0) $ (VCC)
-- \U_CORE|U_BTN_START|cnt[0]~20\ = CARRY(\U_CORE|U_BTN_START|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(0),
	datad => VCC,
	combout => \U_CORE|U_BTN_START|cnt[0]~19_combout\,
	cout => \U_CORE|U_BTN_START|cnt[0]~20\);

-- Location: LCCOMB_X56_Y44_N22
\U_CORE|U_BTN_START|cnt[1]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[1]~21_combout\ = (\U_CORE|U_BTN_START|stable~q\ $ (!\U_CORE|U_BTN_START|sync\(1))) # (!\U_CORE|U_BTN_START|Equal0~5_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|stable~q\,
	datac => \U_CORE|U_BTN_START|sync\(1),
	datad => \U_CORE|U_BTN_START|Equal0~5_combout\,
	combout => \U_CORE|U_BTN_START|cnt[1]~21_combout\);

-- Location: FF_X55_Y45_N15
\U_CORE|U_BTN_START|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[0]~19_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(0));

-- Location: LCCOMB_X55_Y45_N16
\U_CORE|U_BTN_START|cnt[1]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[1]~22_combout\ = (\U_CORE|U_BTN_START|cnt\(1) & (!\U_CORE|U_BTN_START|cnt[0]~20\)) # (!\U_CORE|U_BTN_START|cnt\(1) & ((\U_CORE|U_BTN_START|cnt[0]~20\) # (GND)))
-- \U_CORE|U_BTN_START|cnt[1]~23\ = CARRY((!\U_CORE|U_BTN_START|cnt[0]~20\) # (!\U_CORE|U_BTN_START|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(1),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[0]~20\,
	combout => \U_CORE|U_BTN_START|cnt[1]~22_combout\,
	cout => \U_CORE|U_BTN_START|cnt[1]~23\);

-- Location: FF_X55_Y45_N17
\U_CORE|U_BTN_START|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[1]~22_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(1));

-- Location: LCCOMB_X55_Y45_N18
\U_CORE|U_BTN_START|cnt[2]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[2]~24_combout\ = (\U_CORE|U_BTN_START|cnt\(2) & (\U_CORE|U_BTN_START|cnt[1]~23\ $ (GND))) # (!\U_CORE|U_BTN_START|cnt\(2) & (!\U_CORE|U_BTN_START|cnt[1]~23\ & VCC))
-- \U_CORE|U_BTN_START|cnt[2]~25\ = CARRY((\U_CORE|U_BTN_START|cnt\(2) & !\U_CORE|U_BTN_START|cnt[1]~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(2),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[1]~23\,
	combout => \U_CORE|U_BTN_START|cnt[2]~24_combout\,
	cout => \U_CORE|U_BTN_START|cnt[2]~25\);

-- Location: FF_X55_Y45_N19
\U_CORE|U_BTN_START|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[2]~24_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(2));

-- Location: LCCOMB_X55_Y45_N20
\U_CORE|U_BTN_START|cnt[3]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[3]~26_combout\ = (\U_CORE|U_BTN_START|cnt\(3) & (!\U_CORE|U_BTN_START|cnt[2]~25\)) # (!\U_CORE|U_BTN_START|cnt\(3) & ((\U_CORE|U_BTN_START|cnt[2]~25\) # (GND)))
-- \U_CORE|U_BTN_START|cnt[3]~27\ = CARRY((!\U_CORE|U_BTN_START|cnt[2]~25\) # (!\U_CORE|U_BTN_START|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(3),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[2]~25\,
	combout => \U_CORE|U_BTN_START|cnt[3]~26_combout\,
	cout => \U_CORE|U_BTN_START|cnt[3]~27\);

-- Location: FF_X55_Y45_N21
\U_CORE|U_BTN_START|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[3]~26_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(3));

-- Location: LCCOMB_X55_Y45_N22
\U_CORE|U_BTN_START|cnt[4]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[4]~28_combout\ = (\U_CORE|U_BTN_START|cnt\(4) & (\U_CORE|U_BTN_START|cnt[3]~27\ $ (GND))) # (!\U_CORE|U_BTN_START|cnt\(4) & (!\U_CORE|U_BTN_START|cnt[3]~27\ & VCC))
-- \U_CORE|U_BTN_START|cnt[4]~29\ = CARRY((\U_CORE|U_BTN_START|cnt\(4) & !\U_CORE|U_BTN_START|cnt[3]~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|cnt\(4),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[3]~27\,
	combout => \U_CORE|U_BTN_START|cnt[4]~28_combout\,
	cout => \U_CORE|U_BTN_START|cnt[4]~29\);

-- Location: FF_X55_Y45_N23
\U_CORE|U_BTN_START|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[4]~28_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(4));

-- Location: LCCOMB_X55_Y45_N24
\U_CORE|U_BTN_START|cnt[5]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[5]~30_combout\ = (\U_CORE|U_BTN_START|cnt\(5) & (!\U_CORE|U_BTN_START|cnt[4]~29\)) # (!\U_CORE|U_BTN_START|cnt\(5) & ((\U_CORE|U_BTN_START|cnt[4]~29\) # (GND)))
-- \U_CORE|U_BTN_START|cnt[5]~31\ = CARRY((!\U_CORE|U_BTN_START|cnt[4]~29\) # (!\U_CORE|U_BTN_START|cnt\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(5),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[4]~29\,
	combout => \U_CORE|U_BTN_START|cnt[5]~30_combout\,
	cout => \U_CORE|U_BTN_START|cnt[5]~31\);

-- Location: FF_X55_Y45_N25
\U_CORE|U_BTN_START|cnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[5]~30_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(5));

-- Location: LCCOMB_X55_Y45_N26
\U_CORE|U_BTN_START|cnt[6]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[6]~32_combout\ = (\U_CORE|U_BTN_START|cnt\(6) & (\U_CORE|U_BTN_START|cnt[5]~31\ $ (GND))) # (!\U_CORE|U_BTN_START|cnt\(6) & (!\U_CORE|U_BTN_START|cnt[5]~31\ & VCC))
-- \U_CORE|U_BTN_START|cnt[6]~33\ = CARRY((\U_CORE|U_BTN_START|cnt\(6) & !\U_CORE|U_BTN_START|cnt[5]~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|cnt\(6),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[5]~31\,
	combout => \U_CORE|U_BTN_START|cnt[6]~32_combout\,
	cout => \U_CORE|U_BTN_START|cnt[6]~33\);

-- Location: FF_X55_Y45_N27
\U_CORE|U_BTN_START|cnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[6]~32_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(6));

-- Location: LCCOMB_X55_Y45_N28
\U_CORE|U_BTN_START|cnt[7]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[7]~34_combout\ = (\U_CORE|U_BTN_START|cnt\(7) & (!\U_CORE|U_BTN_START|cnt[6]~33\)) # (!\U_CORE|U_BTN_START|cnt\(7) & ((\U_CORE|U_BTN_START|cnt[6]~33\) # (GND)))
-- \U_CORE|U_BTN_START|cnt[7]~35\ = CARRY((!\U_CORE|U_BTN_START|cnt[6]~33\) # (!\U_CORE|U_BTN_START|cnt\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(7),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[6]~33\,
	combout => \U_CORE|U_BTN_START|cnt[7]~34_combout\,
	cout => \U_CORE|U_BTN_START|cnt[7]~35\);

-- Location: FF_X55_Y45_N29
\U_CORE|U_BTN_START|cnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[7]~34_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(7));

-- Location: LCCOMB_X55_Y45_N30
\U_CORE|U_BTN_START|cnt[8]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[8]~36_combout\ = (\U_CORE|U_BTN_START|cnt\(8) & (\U_CORE|U_BTN_START|cnt[7]~35\ $ (GND))) # (!\U_CORE|U_BTN_START|cnt\(8) & (!\U_CORE|U_BTN_START|cnt[7]~35\ & VCC))
-- \U_CORE|U_BTN_START|cnt[8]~37\ = CARRY((\U_CORE|U_BTN_START|cnt\(8) & !\U_CORE|U_BTN_START|cnt[7]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|cnt\(8),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[7]~35\,
	combout => \U_CORE|U_BTN_START|cnt[8]~36_combout\,
	cout => \U_CORE|U_BTN_START|cnt[8]~37\);

-- Location: FF_X55_Y45_N31
\U_CORE|U_BTN_START|cnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[8]~36_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(8));

-- Location: LCCOMB_X55_Y44_N0
\U_CORE|U_BTN_START|cnt[9]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[9]~38_combout\ = (\U_CORE|U_BTN_START|cnt\(9) & (!\U_CORE|U_BTN_START|cnt[8]~37\)) # (!\U_CORE|U_BTN_START|cnt\(9) & ((\U_CORE|U_BTN_START|cnt[8]~37\) # (GND)))
-- \U_CORE|U_BTN_START|cnt[9]~39\ = CARRY((!\U_CORE|U_BTN_START|cnt[8]~37\) # (!\U_CORE|U_BTN_START|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(9),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[8]~37\,
	combout => \U_CORE|U_BTN_START|cnt[9]~38_combout\,
	cout => \U_CORE|U_BTN_START|cnt[9]~39\);

-- Location: FF_X55_Y44_N1
\U_CORE|U_BTN_START|cnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[9]~38_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(9));

-- Location: LCCOMB_X55_Y44_N2
\U_CORE|U_BTN_START|cnt[10]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[10]~40_combout\ = (\U_CORE|U_BTN_START|cnt\(10) & (\U_CORE|U_BTN_START|cnt[9]~39\ $ (GND))) # (!\U_CORE|U_BTN_START|cnt\(10) & (!\U_CORE|U_BTN_START|cnt[9]~39\ & VCC))
-- \U_CORE|U_BTN_START|cnt[10]~41\ = CARRY((\U_CORE|U_BTN_START|cnt\(10) & !\U_CORE|U_BTN_START|cnt[9]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(10),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[9]~39\,
	combout => \U_CORE|U_BTN_START|cnt[10]~40_combout\,
	cout => \U_CORE|U_BTN_START|cnt[10]~41\);

-- Location: FF_X55_Y44_N3
\U_CORE|U_BTN_START|cnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[10]~40_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(10));

-- Location: LCCOMB_X55_Y44_N4
\U_CORE|U_BTN_START|cnt[11]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[11]~42_combout\ = (\U_CORE|U_BTN_START|cnt\(11) & (!\U_CORE|U_BTN_START|cnt[10]~41\)) # (!\U_CORE|U_BTN_START|cnt\(11) & ((\U_CORE|U_BTN_START|cnt[10]~41\) # (GND)))
-- \U_CORE|U_BTN_START|cnt[11]~43\ = CARRY((!\U_CORE|U_BTN_START|cnt[10]~41\) # (!\U_CORE|U_BTN_START|cnt\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(11),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[10]~41\,
	combout => \U_CORE|U_BTN_START|cnt[11]~42_combout\,
	cout => \U_CORE|U_BTN_START|cnt[11]~43\);

-- Location: FF_X55_Y44_N5
\U_CORE|U_BTN_START|cnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[11]~42_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(11));

-- Location: LCCOMB_X55_Y44_N6
\U_CORE|U_BTN_START|cnt[12]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[12]~44_combout\ = (\U_CORE|U_BTN_START|cnt\(12) & (\U_CORE|U_BTN_START|cnt[11]~43\ $ (GND))) # (!\U_CORE|U_BTN_START|cnt\(12) & (!\U_CORE|U_BTN_START|cnt[11]~43\ & VCC))
-- \U_CORE|U_BTN_START|cnt[12]~45\ = CARRY((\U_CORE|U_BTN_START|cnt\(12) & !\U_CORE|U_BTN_START|cnt[11]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|cnt\(12),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[11]~43\,
	combout => \U_CORE|U_BTN_START|cnt[12]~44_combout\,
	cout => \U_CORE|U_BTN_START|cnt[12]~45\);

-- Location: FF_X55_Y44_N7
\U_CORE|U_BTN_START|cnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[12]~44_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(12));

-- Location: LCCOMB_X55_Y44_N8
\U_CORE|U_BTN_START|cnt[13]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[13]~46_combout\ = (\U_CORE|U_BTN_START|cnt\(13) & (!\U_CORE|U_BTN_START|cnt[12]~45\)) # (!\U_CORE|U_BTN_START|cnt\(13) & ((\U_CORE|U_BTN_START|cnt[12]~45\) # (GND)))
-- \U_CORE|U_BTN_START|cnt[13]~47\ = CARRY((!\U_CORE|U_BTN_START|cnt[12]~45\) # (!\U_CORE|U_BTN_START|cnt\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(13),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[12]~45\,
	combout => \U_CORE|U_BTN_START|cnt[13]~46_combout\,
	cout => \U_CORE|U_BTN_START|cnt[13]~47\);

-- Location: FF_X55_Y44_N9
\U_CORE|U_BTN_START|cnt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[13]~46_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(13));

-- Location: LCCOMB_X55_Y44_N10
\U_CORE|U_BTN_START|cnt[14]~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[14]~48_combout\ = (\U_CORE|U_BTN_START|cnt\(14) & (\U_CORE|U_BTN_START|cnt[13]~47\ $ (GND))) # (!\U_CORE|U_BTN_START|cnt\(14) & (!\U_CORE|U_BTN_START|cnt[13]~47\ & VCC))
-- \U_CORE|U_BTN_START|cnt[14]~49\ = CARRY((\U_CORE|U_BTN_START|cnt\(14) & !\U_CORE|U_BTN_START|cnt[13]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|cnt\(14),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[13]~47\,
	combout => \U_CORE|U_BTN_START|cnt[14]~48_combout\,
	cout => \U_CORE|U_BTN_START|cnt[14]~49\);

-- Location: FF_X55_Y44_N11
\U_CORE|U_BTN_START|cnt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[14]~48_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(14));

-- Location: LCCOMB_X55_Y44_N12
\U_CORE|U_BTN_START|cnt[15]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[15]~50_combout\ = (\U_CORE|U_BTN_START|cnt\(15) & (!\U_CORE|U_BTN_START|cnt[14]~49\)) # (!\U_CORE|U_BTN_START|cnt\(15) & ((\U_CORE|U_BTN_START|cnt[14]~49\) # (GND)))
-- \U_CORE|U_BTN_START|cnt[15]~51\ = CARRY((!\U_CORE|U_BTN_START|cnt[14]~49\) # (!\U_CORE|U_BTN_START|cnt\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(15),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[14]~49\,
	combout => \U_CORE|U_BTN_START|cnt[15]~50_combout\,
	cout => \U_CORE|U_BTN_START|cnt[15]~51\);

-- Location: FF_X55_Y44_N13
\U_CORE|U_BTN_START|cnt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[15]~50_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(15));

-- Location: LCCOMB_X55_Y44_N26
\U_CORE|U_BTN_START|Equal0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|Equal0~3_combout\ = (\U_CORE|U_BTN_START|cnt\(14)) # (((\U_CORE|U_BTN_START|cnt\(12)) # (!\U_CORE|U_BTN_START|cnt\(13))) # (!\U_CORE|U_BTN_START|cnt\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|cnt\(14),
	datab => \U_CORE|U_BTN_START|cnt\(15),
	datac => \U_CORE|U_BTN_START|cnt\(13),
	datad => \U_CORE|U_BTN_START|cnt\(12),
	combout => \U_CORE|U_BTN_START|Equal0~3_combout\);

-- Location: LCCOMB_X55_Y44_N24
\U_CORE|U_BTN_START|Equal0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|Equal0~2_combout\ = ((\U_CORE|U_BTN_START|cnt\(9)) # ((\U_CORE|U_BTN_START|cnt\(11)) # (\U_CORE|U_BTN_START|cnt\(10)))) # (!\U_CORE|U_BTN_START|cnt\(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|cnt\(8),
	datab => \U_CORE|U_BTN_START|cnt\(9),
	datac => \U_CORE|U_BTN_START|cnt\(11),
	datad => \U_CORE|U_BTN_START|cnt\(10),
	combout => \U_CORE|U_BTN_START|Equal0~2_combout\);

-- Location: LCCOMB_X55_Y45_N10
\U_CORE|U_BTN_START|Equal0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|Equal0~1_combout\ = (\U_CORE|U_BTN_START|cnt\(6)) # ((\U_CORE|U_BTN_START|cnt\(7)) # ((\U_CORE|U_BTN_START|cnt\(5)) # (!\U_CORE|U_BTN_START|cnt\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|cnt\(6),
	datab => \U_CORE|U_BTN_START|cnt\(7),
	datac => \U_CORE|U_BTN_START|cnt\(4),
	datad => \U_CORE|U_BTN_START|cnt\(5),
	combout => \U_CORE|U_BTN_START|Equal0~1_combout\);

-- Location: LCCOMB_X55_Y45_N12
\U_CORE|U_BTN_START|Equal0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|Equal0~0_combout\ = (((!\U_CORE|U_BTN_START|cnt\(1)) # (!\U_CORE|U_BTN_START|cnt\(0))) # (!\U_CORE|U_BTN_START|cnt\(2))) # (!\U_CORE|U_BTN_START|cnt\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|cnt\(3),
	datab => \U_CORE|U_BTN_START|cnt\(2),
	datac => \U_CORE|U_BTN_START|cnt\(0),
	datad => \U_CORE|U_BTN_START|cnt\(1),
	combout => \U_CORE|U_BTN_START|Equal0~0_combout\);

-- Location: LCCOMB_X55_Y44_N28
\U_CORE|U_BTN_START|Equal0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|Equal0~4_combout\ = (\U_CORE|U_BTN_START|Equal0~3_combout\) # ((\U_CORE|U_BTN_START|Equal0~2_combout\) # ((\U_CORE|U_BTN_START|Equal0~1_combout\) # (\U_CORE|U_BTN_START|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|Equal0~3_combout\,
	datab => \U_CORE|U_BTN_START|Equal0~2_combout\,
	datac => \U_CORE|U_BTN_START|Equal0~1_combout\,
	datad => \U_CORE|U_BTN_START|Equal0~0_combout\,
	combout => \U_CORE|U_BTN_START|Equal0~4_combout\);

-- Location: LCCOMB_X55_Y44_N14
\U_CORE|U_BTN_START|cnt[16]~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[16]~52_combout\ = (\U_CORE|U_BTN_START|cnt\(16) & (\U_CORE|U_BTN_START|cnt[15]~51\ $ (GND))) # (!\U_CORE|U_BTN_START|cnt\(16) & (!\U_CORE|U_BTN_START|cnt[15]~51\ & VCC))
-- \U_CORE|U_BTN_START|cnt[16]~53\ = CARRY((\U_CORE|U_BTN_START|cnt\(16) & !\U_CORE|U_BTN_START|cnt[15]~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(16),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[15]~51\,
	combout => \U_CORE|U_BTN_START|cnt[16]~52_combout\,
	cout => \U_CORE|U_BTN_START|cnt[16]~53\);

-- Location: FF_X55_Y44_N15
\U_CORE|U_BTN_START|cnt[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[16]~52_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(16));

-- Location: LCCOMB_X55_Y44_N16
\U_CORE|U_BTN_START|cnt[17]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[17]~54_combout\ = (\U_CORE|U_BTN_START|cnt\(17) & (!\U_CORE|U_BTN_START|cnt[16]~53\)) # (!\U_CORE|U_BTN_START|cnt\(17) & ((\U_CORE|U_BTN_START|cnt[16]~53\) # (GND)))
-- \U_CORE|U_BTN_START|cnt[17]~55\ = CARRY((!\U_CORE|U_BTN_START|cnt[16]~53\) # (!\U_CORE|U_BTN_START|cnt\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|cnt\(17),
	datad => VCC,
	cin => \U_CORE|U_BTN_START|cnt[16]~53\,
	combout => \U_CORE|U_BTN_START|cnt[17]~54_combout\,
	cout => \U_CORE|U_BTN_START|cnt[17]~55\);

-- Location: FF_X55_Y44_N17
\U_CORE|U_BTN_START|cnt[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[17]~54_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(17));

-- Location: LCCOMB_X55_Y44_N18
\U_CORE|U_BTN_START|cnt[18]~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|cnt[18]~56_combout\ = \U_CORE|U_BTN_START|cnt[17]~55\ $ (!\U_CORE|U_BTN_START|cnt\(18))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \U_CORE|U_BTN_START|cnt\(18),
	cin => \U_CORE|U_BTN_START|cnt[17]~55\,
	combout => \U_CORE|U_BTN_START|cnt[18]~56_combout\);

-- Location: FF_X55_Y44_N19
\U_CORE|U_BTN_START|cnt[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|cnt[18]~56_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_START|cnt[1]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|cnt\(18));

-- Location: LCCOMB_X55_Y44_N22
\U_CORE|U_BTN_START|Equal0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|Equal0~5_combout\ = (\U_CORE|U_BTN_START|Equal0~4_combout\) # (((!\U_CORE|U_BTN_START|cnt\(18)) # (!\U_CORE|U_BTN_START|cnt\(16))) # (!\U_CORE|U_BTN_START|cnt\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|Equal0~4_combout\,
	datab => \U_CORE|U_BTN_START|cnt\(17),
	datac => \U_CORE|U_BTN_START|cnt\(16),
	datad => \U_CORE|U_BTN_START|cnt\(18),
	combout => \U_CORE|U_BTN_START|Equal0~5_combout\);

-- Location: LCCOMB_X56_Y44_N20
\U_CORE|U_BTN_START|stable~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_START|stable~0_combout\ = (\U_CORE|U_BTN_START|Equal0~5_combout\ & ((\U_CORE|U_BTN_START|stable~q\))) # (!\U_CORE|U_BTN_START|Equal0~5_combout\ & (\U_CORE|U_BTN_START|sync\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_START|sync\(1),
	datac => \U_CORE|U_BTN_START|stable~q\,
	datad => \U_CORE|U_BTN_START|Equal0~5_combout\,
	combout => \U_CORE|U_BTN_START|stable~0_combout\);

-- Location: FF_X56_Y44_N21
\U_CORE|U_BTN_START|stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_START|stable~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|stable~q\);

-- Location: IOIBUF_X69_Y54_N1
\SW[9]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(9),
	o => \SW[9]~input_o\);

-- Location: LCCOMB_X57_Y44_N4
\U_CORE|U_BTN_PAUSE|sync[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|sync[0]~0_combout\ = !\SW[9]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \SW[9]~input_o\,
	combout => \U_CORE|U_BTN_PAUSE|sync[0]~0_combout\);

-- Location: FF_X57_Y44_N5
\U_CORE|U_BTN_PAUSE|sync[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|sync[0]~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|sync\(0));

-- Location: FF_X57_Y44_N23
\U_CORE|U_BTN_PAUSE|sync[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	asdata => \U_CORE|U_BTN_PAUSE|sync\(0),
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|sync\(1));

-- Location: LCCOMB_X56_Y45_N14
\U_CORE|U_BTN_PAUSE|cnt[0]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[0]~19_combout\ = \U_CORE|U_BTN_PAUSE|cnt\(0) $ (VCC)
-- \U_CORE|U_BTN_PAUSE|cnt[0]~20\ = CARRY(\U_CORE|U_BTN_PAUSE|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(0),
	datad => VCC,
	combout => \U_CORE|U_BTN_PAUSE|cnt[0]~19_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[0]~20\);

-- Location: LCCOMB_X57_Y44_N22
\U_CORE|U_BTN_PAUSE|cnt[17]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\ = (\U_CORE|U_BTN_PAUSE|stable~q\ $ (!\U_CORE|U_BTN_PAUSE|sync\(1))) # (!\U_CORE|U_BTN_PAUSE|Equal0~5_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|stable~q\,
	datac => \U_CORE|U_BTN_PAUSE|sync\(1),
	datad => \U_CORE|U_BTN_PAUSE|Equal0~5_combout\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\);

-- Location: FF_X56_Y45_N15
\U_CORE|U_BTN_PAUSE|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[0]~19_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(0));

-- Location: LCCOMB_X56_Y45_N16
\U_CORE|U_BTN_PAUSE|cnt[1]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[1]~22_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(1) & (!\U_CORE|U_BTN_PAUSE|cnt[0]~20\)) # (!\U_CORE|U_BTN_PAUSE|cnt\(1) & ((\U_CORE|U_BTN_PAUSE|cnt[0]~20\) # (GND)))
-- \U_CORE|U_BTN_PAUSE|cnt[1]~23\ = CARRY((!\U_CORE|U_BTN_PAUSE|cnt[0]~20\) # (!\U_CORE|U_BTN_PAUSE|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(1),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[0]~20\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[1]~22_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[1]~23\);

-- Location: FF_X56_Y45_N17
\U_CORE|U_BTN_PAUSE|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[1]~22_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(1));

-- Location: LCCOMB_X56_Y45_N18
\U_CORE|U_BTN_PAUSE|cnt[2]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[2]~24_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(2) & (\U_CORE|U_BTN_PAUSE|cnt[1]~23\ $ (GND))) # (!\U_CORE|U_BTN_PAUSE|cnt\(2) & (!\U_CORE|U_BTN_PAUSE|cnt[1]~23\ & VCC))
-- \U_CORE|U_BTN_PAUSE|cnt[2]~25\ = CARRY((\U_CORE|U_BTN_PAUSE|cnt\(2) & !\U_CORE|U_BTN_PAUSE|cnt[1]~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(2),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[1]~23\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[2]~24_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[2]~25\);

-- Location: FF_X56_Y45_N19
\U_CORE|U_BTN_PAUSE|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[2]~24_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(2));

-- Location: LCCOMB_X56_Y45_N20
\U_CORE|U_BTN_PAUSE|cnt[3]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[3]~26_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(3) & (!\U_CORE|U_BTN_PAUSE|cnt[2]~25\)) # (!\U_CORE|U_BTN_PAUSE|cnt\(3) & ((\U_CORE|U_BTN_PAUSE|cnt[2]~25\) # (GND)))
-- \U_CORE|U_BTN_PAUSE|cnt[3]~27\ = CARRY((!\U_CORE|U_BTN_PAUSE|cnt[2]~25\) # (!\U_CORE|U_BTN_PAUSE|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(3),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[2]~25\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[3]~26_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[3]~27\);

-- Location: FF_X56_Y45_N21
\U_CORE|U_BTN_PAUSE|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[3]~26_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(3));

-- Location: LCCOMB_X56_Y45_N22
\U_CORE|U_BTN_PAUSE|cnt[4]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[4]~28_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(4) & (\U_CORE|U_BTN_PAUSE|cnt[3]~27\ $ (GND))) # (!\U_CORE|U_BTN_PAUSE|cnt\(4) & (!\U_CORE|U_BTN_PAUSE|cnt[3]~27\ & VCC))
-- \U_CORE|U_BTN_PAUSE|cnt[4]~29\ = CARRY((\U_CORE|U_BTN_PAUSE|cnt\(4) & !\U_CORE|U_BTN_PAUSE|cnt[3]~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|cnt\(4),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[3]~27\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[4]~28_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[4]~29\);

-- Location: FF_X56_Y45_N23
\U_CORE|U_BTN_PAUSE|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[4]~28_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(4));

-- Location: LCCOMB_X56_Y45_N24
\U_CORE|U_BTN_PAUSE|cnt[5]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[5]~30_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(5) & (!\U_CORE|U_BTN_PAUSE|cnt[4]~29\)) # (!\U_CORE|U_BTN_PAUSE|cnt\(5) & ((\U_CORE|U_BTN_PAUSE|cnt[4]~29\) # (GND)))
-- \U_CORE|U_BTN_PAUSE|cnt[5]~31\ = CARRY((!\U_CORE|U_BTN_PAUSE|cnt[4]~29\) # (!\U_CORE|U_BTN_PAUSE|cnt\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(5),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[4]~29\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[5]~30_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[5]~31\);

-- Location: FF_X56_Y45_N25
\U_CORE|U_BTN_PAUSE|cnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[5]~30_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(5));

-- Location: LCCOMB_X56_Y45_N26
\U_CORE|U_BTN_PAUSE|cnt[6]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[6]~32_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(6) & (\U_CORE|U_BTN_PAUSE|cnt[5]~31\ $ (GND))) # (!\U_CORE|U_BTN_PAUSE|cnt\(6) & (!\U_CORE|U_BTN_PAUSE|cnt[5]~31\ & VCC))
-- \U_CORE|U_BTN_PAUSE|cnt[6]~33\ = CARRY((\U_CORE|U_BTN_PAUSE|cnt\(6) & !\U_CORE|U_BTN_PAUSE|cnt[5]~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|cnt\(6),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[5]~31\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[6]~32_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[6]~33\);

-- Location: FF_X56_Y45_N27
\U_CORE|U_BTN_PAUSE|cnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[6]~32_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(6));

-- Location: LCCOMB_X56_Y45_N28
\U_CORE|U_BTN_PAUSE|cnt[7]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[7]~34_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(7) & (!\U_CORE|U_BTN_PAUSE|cnt[6]~33\)) # (!\U_CORE|U_BTN_PAUSE|cnt\(7) & ((\U_CORE|U_BTN_PAUSE|cnt[6]~33\) # (GND)))
-- \U_CORE|U_BTN_PAUSE|cnt[7]~35\ = CARRY((!\U_CORE|U_BTN_PAUSE|cnt[6]~33\) # (!\U_CORE|U_BTN_PAUSE|cnt\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(7),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[6]~33\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[7]~34_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[7]~35\);

-- Location: FF_X56_Y45_N29
\U_CORE|U_BTN_PAUSE|cnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[7]~34_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(7));

-- Location: LCCOMB_X56_Y45_N30
\U_CORE|U_BTN_PAUSE|cnt[8]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[8]~36_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(8) & (\U_CORE|U_BTN_PAUSE|cnt[7]~35\ $ (GND))) # (!\U_CORE|U_BTN_PAUSE|cnt\(8) & (!\U_CORE|U_BTN_PAUSE|cnt[7]~35\ & VCC))
-- \U_CORE|U_BTN_PAUSE|cnt[8]~37\ = CARRY((\U_CORE|U_BTN_PAUSE|cnt\(8) & !\U_CORE|U_BTN_PAUSE|cnt[7]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|cnt\(8),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[7]~35\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[8]~36_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[8]~37\);

-- Location: FF_X56_Y45_N31
\U_CORE|U_BTN_PAUSE|cnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[8]~36_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(8));

-- Location: LCCOMB_X56_Y44_N0
\U_CORE|U_BTN_PAUSE|cnt[9]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[9]~38_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(9) & (!\U_CORE|U_BTN_PAUSE|cnt[8]~37\)) # (!\U_CORE|U_BTN_PAUSE|cnt\(9) & ((\U_CORE|U_BTN_PAUSE|cnt[8]~37\) # (GND)))
-- \U_CORE|U_BTN_PAUSE|cnt[9]~39\ = CARRY((!\U_CORE|U_BTN_PAUSE|cnt[8]~37\) # (!\U_CORE|U_BTN_PAUSE|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(9),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[8]~37\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[9]~38_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[9]~39\);

-- Location: FF_X56_Y44_N1
\U_CORE|U_BTN_PAUSE|cnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[9]~38_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(9));

-- Location: LCCOMB_X56_Y44_N2
\U_CORE|U_BTN_PAUSE|cnt[10]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[10]~40_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(10) & (\U_CORE|U_BTN_PAUSE|cnt[9]~39\ $ (GND))) # (!\U_CORE|U_BTN_PAUSE|cnt\(10) & (!\U_CORE|U_BTN_PAUSE|cnt[9]~39\ & VCC))
-- \U_CORE|U_BTN_PAUSE|cnt[10]~41\ = CARRY((\U_CORE|U_BTN_PAUSE|cnt\(10) & !\U_CORE|U_BTN_PAUSE|cnt[9]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(10),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[9]~39\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[10]~40_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[10]~41\);

-- Location: FF_X56_Y44_N3
\U_CORE|U_BTN_PAUSE|cnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[10]~40_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(10));

-- Location: LCCOMB_X56_Y44_N4
\U_CORE|U_BTN_PAUSE|cnt[11]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[11]~42_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(11) & (!\U_CORE|U_BTN_PAUSE|cnt[10]~41\)) # (!\U_CORE|U_BTN_PAUSE|cnt\(11) & ((\U_CORE|U_BTN_PAUSE|cnt[10]~41\) # (GND)))
-- \U_CORE|U_BTN_PAUSE|cnt[11]~43\ = CARRY((!\U_CORE|U_BTN_PAUSE|cnt[10]~41\) # (!\U_CORE|U_BTN_PAUSE|cnt\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(11),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[10]~41\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[11]~42_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[11]~43\);

-- Location: FF_X56_Y44_N5
\U_CORE|U_BTN_PAUSE|cnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[11]~42_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(11));

-- Location: LCCOMB_X56_Y44_N6
\U_CORE|U_BTN_PAUSE|cnt[12]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[12]~44_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(12) & (\U_CORE|U_BTN_PAUSE|cnt[11]~43\ $ (GND))) # (!\U_CORE|U_BTN_PAUSE|cnt\(12) & (!\U_CORE|U_BTN_PAUSE|cnt[11]~43\ & VCC))
-- \U_CORE|U_BTN_PAUSE|cnt[12]~45\ = CARRY((\U_CORE|U_BTN_PAUSE|cnt\(12) & !\U_CORE|U_BTN_PAUSE|cnt[11]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|cnt\(12),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[11]~43\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[12]~44_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[12]~45\);

-- Location: FF_X56_Y44_N7
\U_CORE|U_BTN_PAUSE|cnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[12]~44_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(12));

-- Location: LCCOMB_X56_Y44_N8
\U_CORE|U_BTN_PAUSE|cnt[13]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[13]~46_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(13) & (!\U_CORE|U_BTN_PAUSE|cnt[12]~45\)) # (!\U_CORE|U_BTN_PAUSE|cnt\(13) & ((\U_CORE|U_BTN_PAUSE|cnt[12]~45\) # (GND)))
-- \U_CORE|U_BTN_PAUSE|cnt[13]~47\ = CARRY((!\U_CORE|U_BTN_PAUSE|cnt[12]~45\) # (!\U_CORE|U_BTN_PAUSE|cnt\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(13),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[12]~45\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[13]~46_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[13]~47\);

-- Location: FF_X56_Y44_N9
\U_CORE|U_BTN_PAUSE|cnt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[13]~46_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(13));

-- Location: LCCOMB_X56_Y44_N10
\U_CORE|U_BTN_PAUSE|cnt[14]~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[14]~48_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(14) & (\U_CORE|U_BTN_PAUSE|cnt[13]~47\ $ (GND))) # (!\U_CORE|U_BTN_PAUSE|cnt\(14) & (!\U_CORE|U_BTN_PAUSE|cnt[13]~47\ & VCC))
-- \U_CORE|U_BTN_PAUSE|cnt[14]~49\ = CARRY((\U_CORE|U_BTN_PAUSE|cnt\(14) & !\U_CORE|U_BTN_PAUSE|cnt[13]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|cnt\(14),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[13]~47\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[14]~48_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[14]~49\);

-- Location: FF_X56_Y44_N11
\U_CORE|U_BTN_PAUSE|cnt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[14]~48_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(14));

-- Location: LCCOMB_X56_Y44_N12
\U_CORE|U_BTN_PAUSE|cnt[15]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[15]~50_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(15) & (!\U_CORE|U_BTN_PAUSE|cnt[14]~49\)) # (!\U_CORE|U_BTN_PAUSE|cnt\(15) & ((\U_CORE|U_BTN_PAUSE|cnt[14]~49\) # (GND)))
-- \U_CORE|U_BTN_PAUSE|cnt[15]~51\ = CARRY((!\U_CORE|U_BTN_PAUSE|cnt[14]~49\) # (!\U_CORE|U_BTN_PAUSE|cnt\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|cnt\(15),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[14]~49\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[15]~50_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[15]~51\);

-- Location: FF_X56_Y44_N13
\U_CORE|U_BTN_PAUSE|cnt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[15]~50_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(15));

-- Location: LCCOMB_X56_Y44_N14
\U_CORE|U_BTN_PAUSE|cnt[16]~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[16]~52_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(16) & (\U_CORE|U_BTN_PAUSE|cnt[15]~51\ $ (GND))) # (!\U_CORE|U_BTN_PAUSE|cnt\(16) & (!\U_CORE|U_BTN_PAUSE|cnt[15]~51\ & VCC))
-- \U_CORE|U_BTN_PAUSE|cnt[16]~53\ = CARRY((\U_CORE|U_BTN_PAUSE|cnt\(16) & !\U_CORE|U_BTN_PAUSE|cnt[15]~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(16),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[15]~51\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[16]~52_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[16]~53\);

-- Location: FF_X56_Y44_N15
\U_CORE|U_BTN_PAUSE|cnt[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[16]~52_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(16));

-- Location: LCCOMB_X56_Y44_N16
\U_CORE|U_BTN_PAUSE|cnt[17]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[17]~54_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(17) & (!\U_CORE|U_BTN_PAUSE|cnt[16]~53\)) # (!\U_CORE|U_BTN_PAUSE|cnt\(17) & ((\U_CORE|U_BTN_PAUSE|cnt[16]~53\) # (GND)))
-- \U_CORE|U_BTN_PAUSE|cnt[17]~55\ = CARRY((!\U_CORE|U_BTN_PAUSE|cnt[16]~53\) # (!\U_CORE|U_BTN_PAUSE|cnt\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|cnt\(17),
	datad => VCC,
	cin => \U_CORE|U_BTN_PAUSE|cnt[16]~53\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[17]~54_combout\,
	cout => \U_CORE|U_BTN_PAUSE|cnt[17]~55\);

-- Location: FF_X56_Y44_N17
\U_CORE|U_BTN_PAUSE|cnt[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[17]~54_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(17));

-- Location: LCCOMB_X56_Y44_N18
\U_CORE|U_BTN_PAUSE|cnt[18]~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|cnt[18]~56_combout\ = \U_CORE|U_BTN_PAUSE|cnt[17]~55\ $ (!\U_CORE|U_BTN_PAUSE|cnt\(18))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \U_CORE|U_BTN_PAUSE|cnt\(18),
	cin => \U_CORE|U_BTN_PAUSE|cnt[17]~55\,
	combout => \U_CORE|U_BTN_PAUSE|cnt[18]~56_combout\);

-- Location: FF_X56_Y44_N19
\U_CORE|U_BTN_PAUSE|cnt[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|cnt[18]~56_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_BTN_PAUSE|cnt[17]~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|cnt\(18));

-- Location: LCCOMB_X56_Y45_N12
\U_CORE|U_BTN_PAUSE|Equal0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|Equal0~0_combout\ = (((!\U_CORE|U_BTN_PAUSE|cnt\(1)) # (!\U_CORE|U_BTN_PAUSE|cnt\(0))) # (!\U_CORE|U_BTN_PAUSE|cnt\(2))) # (!\U_CORE|U_BTN_PAUSE|cnt\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|cnt\(3),
	datab => \U_CORE|U_BTN_PAUSE|cnt\(2),
	datac => \U_CORE|U_BTN_PAUSE|cnt\(0),
	datad => \U_CORE|U_BTN_PAUSE|cnt\(1),
	combout => \U_CORE|U_BTN_PAUSE|Equal0~0_combout\);

-- Location: LCCOMB_X56_Y45_N2
\U_CORE|U_BTN_PAUSE|Equal0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|Equal0~1_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(6)) # ((\U_CORE|U_BTN_PAUSE|cnt\(7)) # ((\U_CORE|U_BTN_PAUSE|cnt\(5)) # (!\U_CORE|U_BTN_PAUSE|cnt\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|cnt\(6),
	datab => \U_CORE|U_BTN_PAUSE|cnt\(7),
	datac => \U_CORE|U_BTN_PAUSE|cnt\(4),
	datad => \U_CORE|U_BTN_PAUSE|cnt\(5),
	combout => \U_CORE|U_BTN_PAUSE|Equal0~1_combout\);

-- Location: LCCOMB_X56_Y44_N26
\U_CORE|U_BTN_PAUSE|Equal0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|Equal0~3_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(14)) # ((\U_CORE|U_BTN_PAUSE|cnt\(12)) # ((!\U_CORE|U_BTN_PAUSE|cnt\(15)) # (!\U_CORE|U_BTN_PAUSE|cnt\(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|cnt\(14),
	datab => \U_CORE|U_BTN_PAUSE|cnt\(12),
	datac => \U_CORE|U_BTN_PAUSE|cnt\(13),
	datad => \U_CORE|U_BTN_PAUSE|cnt\(15),
	combout => \U_CORE|U_BTN_PAUSE|Equal0~3_combout\);

-- Location: LCCOMB_X57_Y44_N24
\U_CORE|U_BTN_PAUSE|Equal0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|Equal0~2_combout\ = (\U_CORE|U_BTN_PAUSE|cnt\(9)) # ((\U_CORE|U_BTN_PAUSE|cnt\(11)) # ((\U_CORE|U_BTN_PAUSE|cnt\(10)) # (!\U_CORE|U_BTN_PAUSE|cnt\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|cnt\(9),
	datab => \U_CORE|U_BTN_PAUSE|cnt\(11),
	datac => \U_CORE|U_BTN_PAUSE|cnt\(8),
	datad => \U_CORE|U_BTN_PAUSE|cnt\(10),
	combout => \U_CORE|U_BTN_PAUSE|Equal0~2_combout\);

-- Location: LCCOMB_X56_Y44_N24
\U_CORE|U_BTN_PAUSE|Equal0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|Equal0~4_combout\ = (\U_CORE|U_BTN_PAUSE|Equal0~0_combout\) # ((\U_CORE|U_BTN_PAUSE|Equal0~1_combout\) # ((\U_CORE|U_BTN_PAUSE|Equal0~3_combout\) # (\U_CORE|U_BTN_PAUSE|Equal0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|Equal0~0_combout\,
	datab => \U_CORE|U_BTN_PAUSE|Equal0~1_combout\,
	datac => \U_CORE|U_BTN_PAUSE|Equal0~3_combout\,
	datad => \U_CORE|U_BTN_PAUSE|Equal0~2_combout\,
	combout => \U_CORE|U_BTN_PAUSE|Equal0~4_combout\);

-- Location: LCCOMB_X56_Y44_N30
\U_CORE|U_BTN_PAUSE|Equal0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|Equal0~5_combout\ = (((\U_CORE|U_BTN_PAUSE|Equal0~4_combout\) # (!\U_CORE|U_BTN_PAUSE|cnt\(16))) # (!\U_CORE|U_BTN_PAUSE|cnt\(17))) # (!\U_CORE|U_BTN_PAUSE|cnt\(18))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|cnt\(18),
	datab => \U_CORE|U_BTN_PAUSE|cnt\(17),
	datac => \U_CORE|U_BTN_PAUSE|cnt\(16),
	datad => \U_CORE|U_BTN_PAUSE|Equal0~4_combout\,
	combout => \U_CORE|U_BTN_PAUSE|Equal0~5_combout\);

-- Location: LCCOMB_X57_Y44_N12
\U_CORE|U_BTN_PAUSE|stable~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|stable~0_combout\ = (\U_CORE|U_BTN_PAUSE|Equal0~5_combout\ & ((\U_CORE|U_BTN_PAUSE|stable~q\))) # (!\U_CORE|U_BTN_PAUSE|Equal0~5_combout\ & (\U_CORE|U_BTN_PAUSE|sync\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|sync\(1),
	datac => \U_CORE|U_BTN_PAUSE|stable~q\,
	datad => \U_CORE|U_BTN_PAUSE|Equal0~5_combout\,
	combout => \U_CORE|U_BTN_PAUSE|stable~0_combout\);

-- Location: FF_X57_Y44_N13
\U_CORE|U_BTN_PAUSE|stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_BTN_PAUSE|stable~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|stable~q\);

-- Location: FF_X57_Y36_N13
\U_CORE|U_BTN_PAUSE|stable_d\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	asdata => \U_CORE|U_BTN_PAUSE|stable~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_PAUSE|stable_d~q\);

-- Location: LCCOMB_X57_Y36_N12
\U_CORE|U_BTN_PAUSE|PULSE\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_BTN_PAUSE|PULSE~combout\ = (\U_CORE|U_BTN_PAUSE|stable~q\ & !\U_CORE|U_BTN_PAUSE|stable_d~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_BTN_PAUSE|stable~q\,
	datac => \U_CORE|U_BTN_PAUSE|stable_d~q\,
	combout => \U_CORE|U_BTN_PAUSE|PULSE~combout\);

-- Location: LCCOMB_X51_Y44_N8
\U_CORE|U_TIMER|cnt[0]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[0]~25_combout\ = \U_CORE|U_TIMER|cnt\(0) $ (VCC)
-- \U_CORE|U_TIMER|cnt[0]~26\ = CARRY(\U_CORE|U_TIMER|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(0),
	datad => VCC,
	combout => \U_CORE|U_TIMER|cnt[0]~25_combout\,
	cout => \U_CORE|U_TIMER|cnt[0]~26\);

-- Location: LCCOMB_X52_Y44_N20
\U_CORE|U_TIMER|cnt[5]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[5]~27_combout\ = (!\U_CORE|U_TIMER|Equal0~7_combout\) # (!\U_CORE|U_FSM|estado.EXECUCAO~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.EXECUCAO~q\,
	datad => \U_CORE|U_TIMER|Equal0~7_combout\,
	combout => \U_CORE|U_TIMER|cnt[5]~27_combout\);

-- Location: FF_X51_Y44_N9
\U_CORE|U_TIMER|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[0]~25_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(0));

-- Location: LCCOMB_X51_Y44_N10
\U_CORE|U_TIMER|cnt[1]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[1]~28_combout\ = (\U_CORE|U_TIMER|cnt\(1) & (!\U_CORE|U_TIMER|cnt[0]~26\)) # (!\U_CORE|U_TIMER|cnt\(1) & ((\U_CORE|U_TIMER|cnt[0]~26\) # (GND)))
-- \U_CORE|U_TIMER|cnt[1]~29\ = CARRY((!\U_CORE|U_TIMER|cnt[0]~26\) # (!\U_CORE|U_TIMER|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(1),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[0]~26\,
	combout => \U_CORE|U_TIMER|cnt[1]~28_combout\,
	cout => \U_CORE|U_TIMER|cnt[1]~29\);

-- Location: FF_X51_Y44_N11
\U_CORE|U_TIMER|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[1]~28_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(1));

-- Location: LCCOMB_X51_Y44_N12
\U_CORE|U_TIMER|cnt[2]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[2]~30_combout\ = (\U_CORE|U_TIMER|cnt\(2) & (\U_CORE|U_TIMER|cnt[1]~29\ $ (GND))) # (!\U_CORE|U_TIMER|cnt\(2) & (!\U_CORE|U_TIMER|cnt[1]~29\ & VCC))
-- \U_CORE|U_TIMER|cnt[2]~31\ = CARRY((\U_CORE|U_TIMER|cnt\(2) & !\U_CORE|U_TIMER|cnt[1]~29\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(2),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[1]~29\,
	combout => \U_CORE|U_TIMER|cnt[2]~30_combout\,
	cout => \U_CORE|U_TIMER|cnt[2]~31\);

-- Location: FF_X51_Y44_N13
\U_CORE|U_TIMER|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[2]~30_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(2));

-- Location: LCCOMB_X51_Y44_N14
\U_CORE|U_TIMER|cnt[3]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[3]~32_combout\ = (\U_CORE|U_TIMER|cnt\(3) & (!\U_CORE|U_TIMER|cnt[2]~31\)) # (!\U_CORE|U_TIMER|cnt\(3) & ((\U_CORE|U_TIMER|cnt[2]~31\) # (GND)))
-- \U_CORE|U_TIMER|cnt[3]~33\ = CARRY((!\U_CORE|U_TIMER|cnt[2]~31\) # (!\U_CORE|U_TIMER|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(3),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[2]~31\,
	combout => \U_CORE|U_TIMER|cnt[3]~32_combout\,
	cout => \U_CORE|U_TIMER|cnt[3]~33\);

-- Location: FF_X51_Y44_N15
\U_CORE|U_TIMER|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[3]~32_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(3));

-- Location: LCCOMB_X51_Y44_N16
\U_CORE|U_TIMER|cnt[4]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[4]~34_combout\ = (\U_CORE|U_TIMER|cnt\(4) & (\U_CORE|U_TIMER|cnt[3]~33\ $ (GND))) # (!\U_CORE|U_TIMER|cnt\(4) & (!\U_CORE|U_TIMER|cnt[3]~33\ & VCC))
-- \U_CORE|U_TIMER|cnt[4]~35\ = CARRY((\U_CORE|U_TIMER|cnt\(4) & !\U_CORE|U_TIMER|cnt[3]~33\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(4),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[3]~33\,
	combout => \U_CORE|U_TIMER|cnt[4]~34_combout\,
	cout => \U_CORE|U_TIMER|cnt[4]~35\);

-- Location: FF_X51_Y44_N17
\U_CORE|U_TIMER|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[4]~34_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(4));

-- Location: LCCOMB_X51_Y44_N18
\U_CORE|U_TIMER|cnt[5]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[5]~36_combout\ = (\U_CORE|U_TIMER|cnt\(5) & (!\U_CORE|U_TIMER|cnt[4]~35\)) # (!\U_CORE|U_TIMER|cnt\(5) & ((\U_CORE|U_TIMER|cnt[4]~35\) # (GND)))
-- \U_CORE|U_TIMER|cnt[5]~37\ = CARRY((!\U_CORE|U_TIMER|cnt[4]~35\) # (!\U_CORE|U_TIMER|cnt\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(5),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[4]~35\,
	combout => \U_CORE|U_TIMER|cnt[5]~36_combout\,
	cout => \U_CORE|U_TIMER|cnt[5]~37\);

-- Location: FF_X51_Y44_N19
\U_CORE|U_TIMER|cnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[5]~36_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(5));

-- Location: LCCOMB_X51_Y44_N20
\U_CORE|U_TIMER|cnt[6]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[6]~38_combout\ = (\U_CORE|U_TIMER|cnt\(6) & (\U_CORE|U_TIMER|cnt[5]~37\ $ (GND))) # (!\U_CORE|U_TIMER|cnt\(6) & (!\U_CORE|U_TIMER|cnt[5]~37\ & VCC))
-- \U_CORE|U_TIMER|cnt[6]~39\ = CARRY((\U_CORE|U_TIMER|cnt\(6) & !\U_CORE|U_TIMER|cnt[5]~37\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(6),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[5]~37\,
	combout => \U_CORE|U_TIMER|cnt[6]~38_combout\,
	cout => \U_CORE|U_TIMER|cnt[6]~39\);

-- Location: FF_X51_Y44_N21
\U_CORE|U_TIMER|cnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[6]~38_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(6));

-- Location: LCCOMB_X51_Y44_N22
\U_CORE|U_TIMER|cnt[7]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[7]~40_combout\ = (\U_CORE|U_TIMER|cnt\(7) & (!\U_CORE|U_TIMER|cnt[6]~39\)) # (!\U_CORE|U_TIMER|cnt\(7) & ((\U_CORE|U_TIMER|cnt[6]~39\) # (GND)))
-- \U_CORE|U_TIMER|cnt[7]~41\ = CARRY((!\U_CORE|U_TIMER|cnt[6]~39\) # (!\U_CORE|U_TIMER|cnt\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(7),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[6]~39\,
	combout => \U_CORE|U_TIMER|cnt[7]~40_combout\,
	cout => \U_CORE|U_TIMER|cnt[7]~41\);

-- Location: FF_X51_Y44_N23
\U_CORE|U_TIMER|cnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[7]~40_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(7));

-- Location: LCCOMB_X51_Y44_N24
\U_CORE|U_TIMER|cnt[8]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[8]~42_combout\ = (\U_CORE|U_TIMER|cnt\(8) & (\U_CORE|U_TIMER|cnt[7]~41\ $ (GND))) # (!\U_CORE|U_TIMER|cnt\(8) & (!\U_CORE|U_TIMER|cnt[7]~41\ & VCC))
-- \U_CORE|U_TIMER|cnt[8]~43\ = CARRY((\U_CORE|U_TIMER|cnt\(8) & !\U_CORE|U_TIMER|cnt[7]~41\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(8),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[7]~41\,
	combout => \U_CORE|U_TIMER|cnt[8]~42_combout\,
	cout => \U_CORE|U_TIMER|cnt[8]~43\);

-- Location: FF_X51_Y44_N25
\U_CORE|U_TIMER|cnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[8]~42_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(8));

-- Location: LCCOMB_X51_Y44_N26
\U_CORE|U_TIMER|cnt[9]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[9]~44_combout\ = (\U_CORE|U_TIMER|cnt\(9) & (!\U_CORE|U_TIMER|cnt[8]~43\)) # (!\U_CORE|U_TIMER|cnt\(9) & ((\U_CORE|U_TIMER|cnt[8]~43\) # (GND)))
-- \U_CORE|U_TIMER|cnt[9]~45\ = CARRY((!\U_CORE|U_TIMER|cnt[8]~43\) # (!\U_CORE|U_TIMER|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(9),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[8]~43\,
	combout => \U_CORE|U_TIMER|cnt[9]~44_combout\,
	cout => \U_CORE|U_TIMER|cnt[9]~45\);

-- Location: FF_X51_Y44_N27
\U_CORE|U_TIMER|cnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[9]~44_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(9));

-- Location: LCCOMB_X51_Y44_N28
\U_CORE|U_TIMER|cnt[10]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[10]~46_combout\ = (\U_CORE|U_TIMER|cnt\(10) & (\U_CORE|U_TIMER|cnt[9]~45\ $ (GND))) # (!\U_CORE|U_TIMER|cnt\(10) & (!\U_CORE|U_TIMER|cnt[9]~45\ & VCC))
-- \U_CORE|U_TIMER|cnt[10]~47\ = CARRY((\U_CORE|U_TIMER|cnt\(10) & !\U_CORE|U_TIMER|cnt[9]~45\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(10),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[9]~45\,
	combout => \U_CORE|U_TIMER|cnt[10]~46_combout\,
	cout => \U_CORE|U_TIMER|cnt[10]~47\);

-- Location: FF_X51_Y44_N29
\U_CORE|U_TIMER|cnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[10]~46_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(10));

-- Location: LCCOMB_X51_Y44_N30
\U_CORE|U_TIMER|cnt[11]~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[11]~48_combout\ = (\U_CORE|U_TIMER|cnt\(11) & (!\U_CORE|U_TIMER|cnt[10]~47\)) # (!\U_CORE|U_TIMER|cnt\(11) & ((\U_CORE|U_TIMER|cnt[10]~47\) # (GND)))
-- \U_CORE|U_TIMER|cnt[11]~49\ = CARRY((!\U_CORE|U_TIMER|cnt[10]~47\) # (!\U_CORE|U_TIMER|cnt\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(11),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[10]~47\,
	combout => \U_CORE|U_TIMER|cnt[11]~48_combout\,
	cout => \U_CORE|U_TIMER|cnt[11]~49\);

-- Location: FF_X51_Y44_N31
\U_CORE|U_TIMER|cnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[11]~48_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(11));

-- Location: LCCOMB_X51_Y43_N0
\U_CORE|U_TIMER|cnt[12]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[12]~50_combout\ = (\U_CORE|U_TIMER|cnt\(12) & (\U_CORE|U_TIMER|cnt[11]~49\ $ (GND))) # (!\U_CORE|U_TIMER|cnt\(12) & (!\U_CORE|U_TIMER|cnt[11]~49\ & VCC))
-- \U_CORE|U_TIMER|cnt[12]~51\ = CARRY((\U_CORE|U_TIMER|cnt\(12) & !\U_CORE|U_TIMER|cnt[11]~49\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(12),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[11]~49\,
	combout => \U_CORE|U_TIMER|cnt[12]~50_combout\,
	cout => \U_CORE|U_TIMER|cnt[12]~51\);

-- Location: FF_X51_Y43_N1
\U_CORE|U_TIMER|cnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[12]~50_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(12));

-- Location: LCCOMB_X51_Y43_N2
\U_CORE|U_TIMER|cnt[13]~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[13]~52_combout\ = (\U_CORE|U_TIMER|cnt\(13) & (!\U_CORE|U_TIMER|cnt[12]~51\)) # (!\U_CORE|U_TIMER|cnt\(13) & ((\U_CORE|U_TIMER|cnt[12]~51\) # (GND)))
-- \U_CORE|U_TIMER|cnt[13]~53\ = CARRY((!\U_CORE|U_TIMER|cnt[12]~51\) # (!\U_CORE|U_TIMER|cnt\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(13),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[12]~51\,
	combout => \U_CORE|U_TIMER|cnt[13]~52_combout\,
	cout => \U_CORE|U_TIMER|cnt[13]~53\);

-- Location: FF_X51_Y43_N3
\U_CORE|U_TIMER|cnt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[13]~52_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(13));

-- Location: LCCOMB_X51_Y43_N4
\U_CORE|U_TIMER|cnt[14]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[14]~54_combout\ = (\U_CORE|U_TIMER|cnt\(14) & (\U_CORE|U_TIMER|cnt[13]~53\ $ (GND))) # (!\U_CORE|U_TIMER|cnt\(14) & (!\U_CORE|U_TIMER|cnt[13]~53\ & VCC))
-- \U_CORE|U_TIMER|cnt[14]~55\ = CARRY((\U_CORE|U_TIMER|cnt\(14) & !\U_CORE|U_TIMER|cnt[13]~53\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(14),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[13]~53\,
	combout => \U_CORE|U_TIMER|cnt[14]~54_combout\,
	cout => \U_CORE|U_TIMER|cnt[14]~55\);

-- Location: FF_X51_Y43_N5
\U_CORE|U_TIMER|cnt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[14]~54_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(14));

-- Location: LCCOMB_X51_Y43_N6
\U_CORE|U_TIMER|cnt[15]~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[15]~56_combout\ = (\U_CORE|U_TIMER|cnt\(15) & (!\U_CORE|U_TIMER|cnt[14]~55\)) # (!\U_CORE|U_TIMER|cnt\(15) & ((\U_CORE|U_TIMER|cnt[14]~55\) # (GND)))
-- \U_CORE|U_TIMER|cnt[15]~57\ = CARRY((!\U_CORE|U_TIMER|cnt[14]~55\) # (!\U_CORE|U_TIMER|cnt\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(15),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[14]~55\,
	combout => \U_CORE|U_TIMER|cnt[15]~56_combout\,
	cout => \U_CORE|U_TIMER|cnt[15]~57\);

-- Location: FF_X51_Y43_N7
\U_CORE|U_TIMER|cnt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[15]~56_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(15));

-- Location: LCCOMB_X51_Y43_N8
\U_CORE|U_TIMER|cnt[16]~58\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[16]~58_combout\ = (\U_CORE|U_TIMER|cnt\(16) & (\U_CORE|U_TIMER|cnt[15]~57\ $ (GND))) # (!\U_CORE|U_TIMER|cnt\(16) & (!\U_CORE|U_TIMER|cnt[15]~57\ & VCC))
-- \U_CORE|U_TIMER|cnt[16]~59\ = CARRY((\U_CORE|U_TIMER|cnt\(16) & !\U_CORE|U_TIMER|cnt[15]~57\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(16),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[15]~57\,
	combout => \U_CORE|U_TIMER|cnt[16]~58_combout\,
	cout => \U_CORE|U_TIMER|cnt[16]~59\);

-- Location: FF_X51_Y43_N9
\U_CORE|U_TIMER|cnt[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[16]~58_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(16));

-- Location: LCCOMB_X51_Y43_N10
\U_CORE|U_TIMER|cnt[17]~60\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[17]~60_combout\ = (\U_CORE|U_TIMER|cnt\(17) & (!\U_CORE|U_TIMER|cnt[16]~59\)) # (!\U_CORE|U_TIMER|cnt\(17) & ((\U_CORE|U_TIMER|cnt[16]~59\) # (GND)))
-- \U_CORE|U_TIMER|cnt[17]~61\ = CARRY((!\U_CORE|U_TIMER|cnt[16]~59\) # (!\U_CORE|U_TIMER|cnt\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(17),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[16]~59\,
	combout => \U_CORE|U_TIMER|cnt[17]~60_combout\,
	cout => \U_CORE|U_TIMER|cnt[17]~61\);

-- Location: FF_X51_Y43_N11
\U_CORE|U_TIMER|cnt[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[17]~60_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(17));

-- Location: LCCOMB_X51_Y43_N12
\U_CORE|U_TIMER|cnt[18]~62\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[18]~62_combout\ = (\U_CORE|U_TIMER|cnt\(18) & (\U_CORE|U_TIMER|cnt[17]~61\ $ (GND))) # (!\U_CORE|U_TIMER|cnt\(18) & (!\U_CORE|U_TIMER|cnt[17]~61\ & VCC))
-- \U_CORE|U_TIMER|cnt[18]~63\ = CARRY((\U_CORE|U_TIMER|cnt\(18) & !\U_CORE|U_TIMER|cnt[17]~61\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(18),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[17]~61\,
	combout => \U_CORE|U_TIMER|cnt[18]~62_combout\,
	cout => \U_CORE|U_TIMER|cnt[18]~63\);

-- Location: FF_X51_Y43_N13
\U_CORE|U_TIMER|cnt[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[18]~62_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(18));

-- Location: LCCOMB_X51_Y43_N14
\U_CORE|U_TIMER|cnt[19]~64\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[19]~64_combout\ = (\U_CORE|U_TIMER|cnt\(19) & (!\U_CORE|U_TIMER|cnt[18]~63\)) # (!\U_CORE|U_TIMER|cnt\(19) & ((\U_CORE|U_TIMER|cnt[18]~63\) # (GND)))
-- \U_CORE|U_TIMER|cnt[19]~65\ = CARRY((!\U_CORE|U_TIMER|cnt[18]~63\) # (!\U_CORE|U_TIMER|cnt\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(19),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[18]~63\,
	combout => \U_CORE|U_TIMER|cnt[19]~64_combout\,
	cout => \U_CORE|U_TIMER|cnt[19]~65\);

-- Location: FF_X51_Y43_N15
\U_CORE|U_TIMER|cnt[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[19]~64_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(19));

-- Location: LCCOMB_X51_Y43_N16
\U_CORE|U_TIMER|cnt[20]~66\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[20]~66_combout\ = (\U_CORE|U_TIMER|cnt\(20) & (\U_CORE|U_TIMER|cnt[19]~65\ $ (GND))) # (!\U_CORE|U_TIMER|cnt\(20) & (!\U_CORE|U_TIMER|cnt[19]~65\ & VCC))
-- \U_CORE|U_TIMER|cnt[20]~67\ = CARRY((\U_CORE|U_TIMER|cnt\(20) & !\U_CORE|U_TIMER|cnt[19]~65\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(20),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[19]~65\,
	combout => \U_CORE|U_TIMER|cnt[20]~66_combout\,
	cout => \U_CORE|U_TIMER|cnt[20]~67\);

-- Location: FF_X51_Y43_N17
\U_CORE|U_TIMER|cnt[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[20]~66_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(20));

-- Location: LCCOMB_X51_Y43_N18
\U_CORE|U_TIMER|cnt[21]~68\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[21]~68_combout\ = (\U_CORE|U_TIMER|cnt\(21) & (!\U_CORE|U_TIMER|cnt[20]~67\)) # (!\U_CORE|U_TIMER|cnt\(21) & ((\U_CORE|U_TIMER|cnt[20]~67\) # (GND)))
-- \U_CORE|U_TIMER|cnt[21]~69\ = CARRY((!\U_CORE|U_TIMER|cnt[20]~67\) # (!\U_CORE|U_TIMER|cnt\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(21),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[20]~67\,
	combout => \U_CORE|U_TIMER|cnt[21]~68_combout\,
	cout => \U_CORE|U_TIMER|cnt[21]~69\);

-- Location: FF_X51_Y43_N19
\U_CORE|U_TIMER|cnt[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[21]~68_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(21));

-- Location: LCCOMB_X51_Y43_N20
\U_CORE|U_TIMER|cnt[22]~70\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[22]~70_combout\ = (\U_CORE|U_TIMER|cnt\(22) & (\U_CORE|U_TIMER|cnt[21]~69\ $ (GND))) # (!\U_CORE|U_TIMER|cnt\(22) & (!\U_CORE|U_TIMER|cnt[21]~69\ & VCC))
-- \U_CORE|U_TIMER|cnt[22]~71\ = CARRY((\U_CORE|U_TIMER|cnt\(22) & !\U_CORE|U_TIMER|cnt[21]~69\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_TIMER|cnt\(22),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[21]~69\,
	combout => \U_CORE|U_TIMER|cnt[22]~70_combout\,
	cout => \U_CORE|U_TIMER|cnt[22]~71\);

-- Location: FF_X51_Y43_N21
\U_CORE|U_TIMER|cnt[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[22]~70_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(22));

-- Location: LCCOMB_X51_Y43_N22
\U_CORE|U_TIMER|cnt[23]~72\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[23]~72_combout\ = (\U_CORE|U_TIMER|cnt\(23) & (!\U_CORE|U_TIMER|cnt[22]~71\)) # (!\U_CORE|U_TIMER|cnt\(23) & ((\U_CORE|U_TIMER|cnt[22]~71\) # (GND)))
-- \U_CORE|U_TIMER|cnt[23]~73\ = CARRY((!\U_CORE|U_TIMER|cnt[22]~71\) # (!\U_CORE|U_TIMER|cnt\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(23),
	datad => VCC,
	cin => \U_CORE|U_TIMER|cnt[22]~71\,
	combout => \U_CORE|U_TIMER|cnt[23]~72_combout\,
	cout => \U_CORE|U_TIMER|cnt[23]~73\);

-- Location: FF_X51_Y43_N23
\U_CORE|U_TIMER|cnt[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[23]~72_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(23));

-- Location: LCCOMB_X51_Y43_N26
\U_CORE|U_TIMER|Equal0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|Equal0~6_combout\ = (((\U_CORE|U_TIMER|cnt\(23)) # (!\U_CORE|U_TIMER|cnt\(20))) # (!\U_CORE|U_TIMER|cnt\(21))) # (!\U_CORE|U_TIMER|cnt\(22))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(22),
	datab => \U_CORE|U_TIMER|cnt\(21),
	datac => \U_CORE|U_TIMER|cnt\(23),
	datad => \U_CORE|U_TIMER|cnt\(20),
	combout => \U_CORE|U_TIMER|Equal0~6_combout\);

-- Location: LCCOMB_X51_Y43_N28
\U_CORE|U_TIMER|Equal0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|Equal0~5_combout\ = (((\U_CORE|U_TIMER|cnt\(17)) # (!\U_CORE|U_TIMER|cnt\(16))) # (!\U_CORE|U_TIMER|cnt\(19))) # (!\U_CORE|U_TIMER|cnt\(18))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(18),
	datab => \U_CORE|U_TIMER|cnt\(19),
	datac => \U_CORE|U_TIMER|cnt\(16),
	datad => \U_CORE|U_TIMER|cnt\(17),
	combout => \U_CORE|U_TIMER|Equal0~5_combout\);

-- Location: LCCOMB_X51_Y43_N24
\U_CORE|U_TIMER|cnt[24]~74\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|cnt[24]~74_combout\ = \U_CORE|U_TIMER|cnt[23]~73\ $ (!\U_CORE|U_TIMER|cnt\(24))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \U_CORE|U_TIMER|cnt\(24),
	cin => \U_CORE|U_TIMER|cnt[23]~73\,
	combout => \U_CORE|U_TIMER|cnt[24]~74_combout\);

-- Location: FF_X51_Y43_N25
\U_CORE|U_TIMER|cnt[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|cnt[24]~74_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U_CORE|U_TIMER|cnt[5]~27_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|cnt\(24));

-- Location: LCCOMB_X51_Y44_N6
\U_CORE|U_TIMER|Equal0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|Equal0~1_combout\ = (\U_CORE|U_TIMER|cnt\(6)) # (((\U_CORE|U_TIMER|cnt\(7)) # (!\U_CORE|U_TIMER|cnt\(5))) # (!\U_CORE|U_TIMER|cnt\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(6),
	datab => \U_CORE|U_TIMER|cnt\(4),
	datac => \U_CORE|U_TIMER|cnt\(7),
	datad => \U_CORE|U_TIMER|cnt\(5),
	combout => \U_CORE|U_TIMER|Equal0~1_combout\);

-- Location: LCCOMB_X51_Y43_N30
\U_CORE|U_TIMER|Equal0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|Equal0~3_combout\ = (\U_CORE|U_TIMER|cnt\(15)) # (((!\U_CORE|U_TIMER|cnt\(12)) # (!\U_CORE|U_TIMER|cnt\(14))) # (!\U_CORE|U_TIMER|cnt\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(15),
	datab => \U_CORE|U_TIMER|cnt\(13),
	datac => \U_CORE|U_TIMER|cnt\(14),
	datad => \U_CORE|U_TIMER|cnt\(12),
	combout => \U_CORE|U_TIMER|Equal0~3_combout\);

-- Location: LCCOMB_X51_Y44_N4
\U_CORE|U_TIMER|Equal0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|Equal0~0_combout\ = (((!\U_CORE|U_TIMER|cnt\(1)) # (!\U_CORE|U_TIMER|cnt\(0))) # (!\U_CORE|U_TIMER|cnt\(3))) # (!\U_CORE|U_TIMER|cnt\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(2),
	datab => \U_CORE|U_TIMER|cnt\(3),
	datac => \U_CORE|U_TIMER|cnt\(0),
	datad => \U_CORE|U_TIMER|cnt\(1),
	combout => \U_CORE|U_TIMER|Equal0~0_combout\);

-- Location: LCCOMB_X51_Y44_N0
\U_CORE|U_TIMER|Equal0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|Equal0~2_combout\ = ((\U_CORE|U_TIMER|cnt\(10)) # ((\U_CORE|U_TIMER|cnt\(9)) # (\U_CORE|U_TIMER|cnt\(8)))) # (!\U_CORE|U_TIMER|cnt\(11))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|cnt\(11),
	datab => \U_CORE|U_TIMER|cnt\(10),
	datac => \U_CORE|U_TIMER|cnt\(9),
	datad => \U_CORE|U_TIMER|cnt\(8),
	combout => \U_CORE|U_TIMER|Equal0~2_combout\);

-- Location: LCCOMB_X51_Y44_N2
\U_CORE|U_TIMER|Equal0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|Equal0~4_combout\ = (\U_CORE|U_TIMER|Equal0~1_combout\) # ((\U_CORE|U_TIMER|Equal0~3_combout\) # ((\U_CORE|U_TIMER|Equal0~0_combout\) # (\U_CORE|U_TIMER|Equal0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|Equal0~1_combout\,
	datab => \U_CORE|U_TIMER|Equal0~3_combout\,
	datac => \U_CORE|U_TIMER|Equal0~0_combout\,
	datad => \U_CORE|U_TIMER|Equal0~2_combout\,
	combout => \U_CORE|U_TIMER|Equal0~4_combout\);

-- Location: LCCOMB_X52_Y44_N18
\U_CORE|U_TIMER|Equal0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|Equal0~7_combout\ = (\U_CORE|U_TIMER|Equal0~6_combout\) # ((\U_CORE|U_TIMER|Equal0~5_combout\) # ((\U_CORE|U_TIMER|Equal0~4_combout\) # (!\U_CORE|U_TIMER|cnt\(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_TIMER|Equal0~6_combout\,
	datab => \U_CORE|U_TIMER|Equal0~5_combout\,
	datac => \U_CORE|U_TIMER|cnt\(24),
	datad => \U_CORE|U_TIMER|Equal0~4_combout\,
	combout => \U_CORE|U_TIMER|Equal0~7_combout\);

-- Location: LCCOMB_X52_Y44_N8
\U_CORE|U_TIMER|tick_r~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_TIMER|tick_r~0_combout\ = (\U_CORE|U_FSM|estado.EXECUCAO~q\ & !\U_CORE|U_TIMER|Equal0~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.EXECUCAO~q\,
	datad => \U_CORE|U_TIMER|Equal0~7_combout\,
	combout => \U_CORE|U_TIMER|tick_r~0_combout\);

-- Location: FF_X52_Y44_N9
\U_CORE|U_TIMER|tick_r\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_TIMER|tick_r~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_TIMER|tick_r~q\);

-- Location: LCCOMB_X57_Y39_N0
\U_CORE|U_CNT|Add0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|Add0~0_combout\ = \U_CORE|U_CNT|idx\(0) $ (VCC)
-- \U_CORE|U_CNT|Add0~1\ = CARRY(\U_CORE|U_CNT|idx\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datad => VCC,
	combout => \U_CORE|U_CNT|Add0~0_combout\,
	cout => \U_CORE|U_CNT|Add0~1\);

-- Location: LCCOMB_X58_Y39_N14
\U_CORE|U_CNT|idx~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|idx~16_combout\ = (\U_CORE|U_CNT|Add0~0_combout\ & (\U_CORE|U_FSM|estado.ESPERA~q\ & !\U_CORE|U_FSM|estado.PREPARO~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|Add0~0_combout\,
	datac => \U_CORE|U_FSM|estado.ESPERA~q\,
	datad => \U_CORE|U_FSM|estado.PREPARO~q\,
	combout => \U_CORE|U_CNT|idx~16_combout\);

-- Location: LCCOMB_X55_Y40_N4
\U_CORE|U_RNG|lfsr[6]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|lfsr[6]~feeder_combout\ = \U_CORE|U_RNG|lfsr\(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_CORE|U_RNG|lfsr\(5),
	combout => \U_CORE|U_RNG|lfsr[6]~feeder_combout\);

-- Location: FF_X55_Y40_N5
\U_CORE|U_RNG|lfsr[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|lfsr[6]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|lfsr\(6));

-- Location: LCCOMB_X55_Y40_N10
\U_CORE|U_RNG|lfsr~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|lfsr~0_combout\ = \U_CORE|U_RNG|lfsr\(6) $ (!\U_CORE|U_RNG|lfsr\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_RNG|lfsr\(6),
	datad => \U_CORE|U_RNG|lfsr\(5),
	combout => \U_CORE|U_RNG|lfsr~0_combout\);

-- Location: FF_X55_Y40_N11
\U_CORE|U_RNG|lfsr[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|lfsr~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|lfsr\(0));

-- Location: LCCOMB_X55_Y40_N8
\U_CORE|U_RNG|lfsr[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|lfsr[1]~1_combout\ = !\U_CORE|U_RNG|lfsr\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_CORE|U_RNG|lfsr\(0),
	combout => \U_CORE|U_RNG|lfsr[1]~1_combout\);

-- Location: FF_X55_Y40_N9
\U_CORE|U_RNG|lfsr[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|lfsr[1]~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|lfsr\(1));

-- Location: LCCOMB_X55_Y40_N18
\U_CORE|U_RNG|lfsr[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|lfsr[2]~feeder_combout\ = \U_CORE|U_RNG|lfsr\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_RNG|lfsr\(1),
	combout => \U_CORE|U_RNG|lfsr[2]~feeder_combout\);

-- Location: FF_X55_Y40_N19
\U_CORE|U_RNG|lfsr[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|lfsr[2]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|lfsr\(2));

-- Location: LCCOMB_X55_Y40_N24
\U_CORE|U_RNG|lfsr[3]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|lfsr[3]~feeder_combout\ = \U_CORE|U_RNG|lfsr\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_CORE|U_RNG|lfsr\(2),
	combout => \U_CORE|U_RNG|lfsr[3]~feeder_combout\);

-- Location: FF_X55_Y40_N25
\U_CORE|U_RNG|lfsr[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|lfsr[3]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|lfsr\(3));

-- Location: LCCOMB_X55_Y40_N12
\U_CORE|U_RNG|lfsr[4]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|lfsr[4]~feeder_combout\ = \U_CORE|U_RNG|lfsr\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_CORE|U_RNG|lfsr\(3),
	combout => \U_CORE|U_RNG|lfsr[4]~feeder_combout\);

-- Location: FF_X55_Y40_N13
\U_CORE|U_RNG|lfsr[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|lfsr[4]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|lfsr\(4));

-- Location: LCCOMB_X55_Y40_N2
\U_CORE|U_RNG|lfsr[5]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|lfsr[5]~feeder_combout\ = \U_CORE|U_RNG|lfsr\(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_CORE|U_RNG|lfsr\(4),
	combout => \U_CORE|U_RNG|lfsr[5]~feeder_combout\);

-- Location: FF_X55_Y40_N3
\U_CORE|U_RNG|lfsr[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|lfsr[5]~feeder_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|lfsr\(5));

-- Location: LCCOMB_X55_Y37_N10
\U_CORE|U_RNG|ref_reg[1]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|ref_reg[1]~7_cout\ = CARRY(!\U_CORE|U_RNG|lfsr\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_RNG|lfsr\(0),
	datad => VCC,
	cout => \U_CORE|U_RNG|ref_reg[1]~7_cout\);

-- Location: LCCOMB_X55_Y37_N12
\U_CORE|U_RNG|ref_reg[1]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|ref_reg[1]~8_combout\ = (\U_CORE|U_RNG|lfsr\(1) & (\U_CORE|U_RNG|ref_reg[1]~7_cout\ & VCC)) # (!\U_CORE|U_RNG|lfsr\(1) & (!\U_CORE|U_RNG|ref_reg[1]~7_cout\))
-- \U_CORE|U_RNG|ref_reg[1]~9\ = CARRY((!\U_CORE|U_RNG|lfsr\(1) & !\U_CORE|U_RNG|ref_reg[1]~7_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|lfsr\(1),
	datad => VCC,
	cin => \U_CORE|U_RNG|ref_reg[1]~7_cout\,
	combout => \U_CORE|U_RNG|ref_reg[1]~8_combout\,
	cout => \U_CORE|U_RNG|ref_reg[1]~9\);

-- Location: LCCOMB_X55_Y37_N14
\U_CORE|U_RNG|ref_reg[2]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|ref_reg[2]~10_combout\ = (\U_CORE|U_RNG|lfsr\(2) & ((GND) # (!\U_CORE|U_RNG|ref_reg[1]~9\))) # (!\U_CORE|U_RNG|lfsr\(2) & (\U_CORE|U_RNG|ref_reg[1]~9\ $ (GND)))
-- \U_CORE|U_RNG|ref_reg[2]~11\ = CARRY((\U_CORE|U_RNG|lfsr\(2)) # (!\U_CORE|U_RNG|ref_reg[1]~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|lfsr\(2),
	datad => VCC,
	cin => \U_CORE|U_RNG|ref_reg[1]~9\,
	combout => \U_CORE|U_RNG|ref_reg[2]~10_combout\,
	cout => \U_CORE|U_RNG|ref_reg[2]~11\);

-- Location: LCCOMB_X55_Y37_N16
\U_CORE|U_RNG|ref_reg[3]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|ref_reg[3]~12_combout\ = (\U_CORE|U_RNG|lfsr\(3) & (\U_CORE|U_RNG|ref_reg[2]~11\ & VCC)) # (!\U_CORE|U_RNG|lfsr\(3) & (!\U_CORE|U_RNG|ref_reg[2]~11\))
-- \U_CORE|U_RNG|ref_reg[3]~13\ = CARRY((!\U_CORE|U_RNG|lfsr\(3) & !\U_CORE|U_RNG|ref_reg[2]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|lfsr\(3),
	datad => VCC,
	cin => \U_CORE|U_RNG|ref_reg[2]~11\,
	combout => \U_CORE|U_RNG|ref_reg[3]~12_combout\,
	cout => \U_CORE|U_RNG|ref_reg[3]~13\);

-- Location: LCCOMB_X55_Y37_N18
\U_CORE|U_RNG|ref_reg[4]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|ref_reg[4]~14_combout\ = (\U_CORE|U_RNG|lfsr\(4) & ((GND) # (!\U_CORE|U_RNG|ref_reg[3]~13\))) # (!\U_CORE|U_RNG|lfsr\(4) & (\U_CORE|U_RNG|ref_reg[3]~13\ $ (GND)))
-- \U_CORE|U_RNG|ref_reg[4]~15\ = CARRY((\U_CORE|U_RNG|lfsr\(4)) # (!\U_CORE|U_RNG|ref_reg[3]~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_RNG|lfsr\(4),
	datad => VCC,
	cin => \U_CORE|U_RNG|ref_reg[3]~13\,
	combout => \U_CORE|U_RNG|ref_reg[4]~14_combout\,
	cout => \U_CORE|U_RNG|ref_reg[4]~15\);

-- Location: LCCOMB_X55_Y37_N20
\U_CORE|U_RNG|ref_reg[5]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|ref_reg[5]~16_combout\ = (\U_CORE|U_RNG|lfsr\(5) & (\U_CORE|U_RNG|ref_reg[4]~15\ & VCC)) # (!\U_CORE|U_RNG|lfsr\(5) & (!\U_CORE|U_RNG|ref_reg[4]~15\))
-- \U_CORE|U_RNG|ref_reg[5]~17\ = CARRY((!\U_CORE|U_RNG|lfsr\(5) & !\U_CORE|U_RNG|ref_reg[4]~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_RNG|lfsr\(5),
	datad => VCC,
	cin => \U_CORE|U_RNG|ref_reg[4]~15\,
	combout => \U_CORE|U_RNG|ref_reg[5]~16_combout\,
	cout => \U_CORE|U_RNG|ref_reg[5]~17\);

-- Location: LCCOMB_X55_Y40_N6
\U_CORE|U_RNG|process_0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|process_0~1_combout\ = (!\U_CORE|U_RNG|lfsr\(4) & (((!\U_CORE|U_RNG|lfsr\(1) & \U_CORE|U_RNG|lfsr\(0))) # (!\U_CORE|U_RNG|lfsr\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|lfsr\(4),
	datab => \U_CORE|U_RNG|lfsr\(2),
	datac => \U_CORE|U_RNG|lfsr\(1),
	datad => \U_CORE|U_RNG|lfsr\(0),
	combout => \U_CORE|U_RNG|process_0~1_combout\);

-- Location: LCCOMB_X57_Y40_N20
\U_CORE|U_FSM|CFG_EN\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|CFG_EN~combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\) # (!\U_CORE|U_FSM|estado.ESPERA~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.ESPERA~q\,
	datad => \U_CORE|U_FSM|estado.PREPARO~q\,
	combout => \U_CORE|U_FSM|CFG_EN~combout\);

-- Location: LCCOMB_X55_Y40_N16
\U_CORE|U_RNG|process_0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|process_0~0_combout\ = (!\U_CORE|U_RNG|lfsr\(5)) # (!\U_CORE|U_RNG|lfsr\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_RNG|lfsr\(6),
	datad => \U_CORE|U_RNG|lfsr\(5),
	combout => \U_CORE|U_RNG|process_0~0_combout\);

-- Location: LCCOMB_X55_Y40_N22
\U_CORE|U_RNG|process_0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|process_0~2_combout\ = (\U_CORE|U_FSM|CFG_EN~combout\ & ((\U_CORE|U_RNG|process_0~0_combout\) # ((\U_CORE|U_RNG|process_0~1_combout\ & !\U_CORE|U_RNG|lfsr\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|process_0~1_combout\,
	datab => \U_CORE|U_RNG|lfsr\(3),
	datac => \U_CORE|U_FSM|CFG_EN~combout\,
	datad => \U_CORE|U_RNG|process_0~0_combout\,
	combout => \U_CORE|U_RNG|process_0~2_combout\);

-- Location: FF_X55_Y37_N21
\U_CORE|U_RNG|ref_reg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|ref_reg[5]~16_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_RNG|process_0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|ref_reg\(5));

-- Location: LCCOMB_X55_Y37_N22
\U_CORE|U_RNG|ref_reg[6]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|ref_reg[6]~18_combout\ = \U_CORE|U_RNG|ref_reg[5]~17\ $ (\U_CORE|U_RNG|lfsr\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \U_CORE|U_RNG|lfsr\(6),
	cin => \U_CORE|U_RNG|ref_reg[5]~17\,
	combout => \U_CORE|U_RNG|ref_reg[6]~18_combout\);

-- Location: FF_X55_Y37_N23
\U_CORE|U_RNG|ref_reg[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|ref_reg[6]~18_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_RNG|process_0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|ref_reg\(6));

-- Location: FF_X55_Y37_N19
\U_CORE|U_RNG|ref_reg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|ref_reg[4]~14_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_RNG|process_0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|ref_reg\(4));

-- Location: FF_X55_Y37_N15
\U_CORE|U_RNG|ref_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|ref_reg[2]~10_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_RNG|process_0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|ref_reg\(2));

-- Location: FF_X55_Y37_N17
\U_CORE|U_RNG|ref_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|ref_reg[3]~12_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_RNG|process_0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|ref_reg\(3));

-- Location: LCCOMB_X55_Y37_N24
\U_CORE|U_ROM_REF|Mux4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux4~0_combout\ = (!\U_CORE|U_RNG|ref_reg\(4) & (!\U_CORE|U_RNG|ref_reg\(2) & !\U_CORE|U_RNG|ref_reg\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(3),
	combout => \U_CORE|U_ROM_REF|Mux4~0_combout\);

-- Location: LCCOMB_X55_Y37_N30
\U_CORE|U_ROM_REF|LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|LessThan0~0_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(6) & !\U_CORE|U_ROM_REF|Mux4~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_RNG|ref_reg\(6),
	datad => \U_CORE|U_ROM_REF|Mux4~0_combout\,
	combout => \U_CORE|U_ROM_REF|LessThan0~0_combout\);

-- Location: FF_X55_Y37_N13
\U_CORE|U_RNG|ref_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|ref_reg[1]~8_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_RNG|process_0~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|ref_reg\(1));

-- Location: LCCOMB_X56_Y37_N8
\U_CORE|U_RNG|ref_reg[0]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_RNG|ref_reg[0]~20_combout\ = (\U_CORE|U_RNG|process_0~2_combout\ & ((\U_CORE|U_RNG|lfsr\(0)))) # (!\U_CORE|U_RNG|process_0~2_combout\ & (\U_CORE|U_RNG|ref_reg\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|process_0~2_combout\,
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|lfsr\(0),
	combout => \U_CORE|U_RNG|ref_reg[0]~20_combout\);

-- Location: FF_X56_Y37_N9
\U_CORE|U_RNG|ref_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_RNG|ref_reg[0]~20_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_RNG|ref_reg\(0));

-- Location: LCCOMB_X55_Y35_N8
\U_CORE|U_ROM_REF|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux0~0_combout\ = (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(3) & \U_CORE|U_RNG|ref_reg\(2))) # (!\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(3) $ (\U_CORE|U_RNG|ref_reg\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux0~0_combout\);

-- Location: LCCOMB_X55_Y35_N20
\U_CORE|U_ROM_REF|DATA_OUT~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~8_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & (((\U_CORE|U_RNG|ref_reg\(0))))) # (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_RNG|ref_reg\(0)) # (!\U_CORE|U_RNG|ref_reg\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_RNG|ref_reg\(5),
	datad => \U_CORE|U_RNG|ref_reg\(0),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~8_combout\);

-- Location: LCCOMB_X55_Y35_N2
\U_CORE|U_ROM_REF|DATA_OUT~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~9_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_ROM_REF|DATA_OUT~8_combout\ & (\U_CORE|U_RNG|ref_reg\(1) $ (!\U_CORE|U_RNG|ref_reg\(3))))) # (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(1) & 
-- (!\U_CORE|U_RNG|ref_reg\(3) & \U_CORE|U_ROM_REF|DATA_OUT~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001010000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_ROM_REF|DATA_OUT~8_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~9_combout\);

-- Location: LCCOMB_X55_Y35_N10
\U_CORE|U_ROM_REF|DATA_OUT~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~10_combout\ = (\U_CORE|U_ROM_REF|DATA_OUT~9_combout\) # ((!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(4) & \U_CORE|U_ROM_REF|Mux0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_ROM_REF|Mux0~0_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~9_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~10_combout\);

-- Location: LCCOMB_X56_Y38_N14
\U_CORE|U_ROM_REF|Mux0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux0~2_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(3) $ (\U_CORE|U_RNG|ref_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux0~2_combout\);

-- Location: LCCOMB_X56_Y38_N12
\U_CORE|U_ROM_REF|Mux0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux0~1_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(1) & ((!\U_CORE|U_RNG|ref_reg\(4)) # (!\U_CORE|U_RNG|ref_reg\(0))))) # (!\U_CORE|U_RNG|ref_reg\(3) & (((\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux0~1_combout\);

-- Location: LCCOMB_X56_Y38_N24
\U_CORE|U_ROM_REF|Mux0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux0~3_combout\ = (\U_CORE|U_ROM_REF|Mux0~1_combout\ & ((\U_CORE|U_RNG|ref_reg\(0) & ((!\U_CORE|U_ROM_REF|Mux0~2_combout\))) # (!\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(5) & \U_CORE|U_ROM_REF|Mux0~2_combout\)))) # 
-- (!\U_CORE|U_ROM_REF|Mux0~1_combout\ & (\U_CORE|U_RNG|ref_reg\(5) $ ((\U_CORE|U_RNG|ref_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_ROM_REF|Mux0~2_combout\,
	datad => \U_CORE|U_ROM_REF|Mux0~1_combout\,
	combout => \U_CORE|U_ROM_REF|Mux0~3_combout\);

-- Location: LCCOMB_X56_Y38_N2
\U_CORE|U_ROM_REF|Mux0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux0~4_combout\ = (\U_CORE|U_ROM_REF|Mux0~3_combout\ & ((\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_ROM_REF|Mux0~2_combout\) # (\U_CORE|U_RNG|ref_reg\(2)))) # (!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_ROM_REF|Mux0~2_combout\ $ 
-- (!\U_CORE|U_RNG|ref_reg\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_ROM_REF|Mux0~2_combout\,
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_ROM_REF|Mux0~3_combout\,
	combout => \U_CORE|U_ROM_REF|Mux0~4_combout\);

-- Location: LCCOMB_X55_Y36_N26
\U_CORE|U_ROM_REF|DATA_OUT~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~11_combout\ = (!\U_CORE|U_ROM_REF|LessThan0~0_combout\ & ((\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_ROM_REF|DATA_OUT~10_combout\)) # (!\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_ROM_REF|Mux0~4_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|LessThan0~0_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_ROM_REF|DATA_OUT~10_combout\,
	datad => \U_CORE|U_ROM_REF|Mux0~4_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~11_combout\);

-- Location: LCCOMB_X58_Y38_N6
\U_CORE|U_ROM_CUR|Mux0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux0~1_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(3) $ (!\U_CORE|U_CNT|idx\(5))) # (!\U_CORE|U_CNT|idx\(4)))) # (!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(5)) # ((\U_CORE|U_CNT|idx\(4) & \U_CORE|U_CNT|idx\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(5),
	combout => \U_CORE|U_ROM_CUR|Mux0~1_combout\);

-- Location: LCCOMB_X58_Y38_N14
\U_CORE|U_ROM_CUR|Mux0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux0~5_combout\ = (\U_CORE|U_CNT|idx\(2) & (((\U_CORE|U_CNT|idx\(4)) # (!\U_CORE|U_CNT|idx\(5))) # (!\U_CORE|U_CNT|idx\(3)))) # (!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(5)) # ((!\U_CORE|U_CNT|idx\(3) & \U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(5),
	combout => \U_CORE|U_ROM_CUR|Mux0~5_combout\);

-- Location: LCCOMB_X58_Y38_N8
\U_CORE|U_ROM_CUR|Mux0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux0~2_combout\ = (\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(4) $ (\U_CORE|U_CNT|idx\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(5),
	combout => \U_CORE|U_ROM_CUR|Mux0~2_combout\);

-- Location: LCCOMB_X58_Y38_N2
\U_CORE|U_ROM_CUR|Mux0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux0~3_combout\ = (\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(3))) # (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(5),
	combout => \U_CORE|U_ROM_CUR|Mux0~3_combout\);

-- Location: LCCOMB_X58_Y38_N16
\U_CORE|U_ROM_CUR|Mux0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux0~4_combout\ = (\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(0)) # ((\U_CORE|U_ROM_CUR|Mux0~2_combout\)))) # (!\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_ROM_CUR|Mux0~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_ROM_CUR|Mux0~2_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux0~3_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux0~4_combout\);

-- Location: LCCOMB_X58_Y38_N4
\U_CORE|U_ROM_CUR|Mux0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux0~6_combout\ = (\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_ROM_CUR|Mux0~4_combout\ & ((!\U_CORE|U_ROM_CUR|Mux0~5_combout\))) # (!\U_CORE|U_ROM_CUR|Mux0~4_combout\ & (!\U_CORE|U_ROM_CUR|Mux0~1_combout\)))) # (!\U_CORE|U_CNT|idx\(0) & 
-- (((\U_CORE|U_ROM_CUR|Mux0~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|Mux0~1_combout\,
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_ROM_CUR|Mux0~5_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux0~4_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux0~6_combout\);

-- Location: LCCOMB_X59_Y37_N12
\U_CORE|U_ROM_CUR|Mux4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux4~0_combout\ = (!\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(3) & !\U_CORE|U_CNT|idx\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux4~0_combout\);

-- Location: LCCOMB_X59_Y37_N0
\U_CORE|U_ROM_CUR|LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|LessThan0~0_combout\ = (\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_CNT|idx\(5) & !\U_CORE|U_ROM_CUR|Mux4~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_ROM_CUR|Mux4~0_combout\,
	combout => \U_CORE|U_ROM_CUR|LessThan0~0_combout\);

-- Location: LCCOMB_X58_Y38_N10
\U_CORE|U_ROM_CUR|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux0~0_combout\ = (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(2) & \U_CORE|U_CNT|idx\(3))) # (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(2) $ (\U_CORE|U_CNT|idx\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux0~0_combout\);

-- Location: LCCOMB_X58_Y38_N26
\U_CORE|U_ROM_CUR|DATA_OUT~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~49_combout\ = (!\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(1) $ (!\U_CORE|U_CNT|idx\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~49_combout\);

-- Location: LCCOMB_X58_Y38_N28
\U_CORE|U_ROM_CUR|DATA_OUT~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~43_combout\ = (!\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(3) & \U_CORE|U_CNT|idx\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(5),
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~43_combout\);

-- Location: LCCOMB_X58_Y38_N12
\U_CORE|U_ROM_CUR|DATA_OUT~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~50_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~49_combout\) # ((\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(0) & \U_CORE|U_ROM_CUR|DATA_OUT~43_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~49_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~43_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~50_combout\);

-- Location: LCCOMB_X58_Y38_N24
\U_CORE|U_ROM_CUR|DATA_OUT~51\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~51_combout\ = (\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_ROM_CUR|Mux0~0_combout\ & (!\U_CORE|U_CNT|idx\(5)))) # (!\U_CORE|U_CNT|idx\(4) & (((\U_CORE|U_ROM_CUR|DATA_OUT~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|Mux0~0_combout\,
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~50_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~51_combout\);

-- Location: LCCOMB_X58_Y38_N18
\U_CORE|U_ROM_CUR|DATA_OUT~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~52_combout\ = (!\U_CORE|U_ROM_CUR|LessThan0~0_combout\ & ((\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_ROM_CUR|DATA_OUT~51_combout\))) # (!\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_ROM_CUR|Mux0~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_ROM_CUR|Mux0~6_combout\,
	datac => \U_CORE|U_ROM_CUR|LessThan0~0_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~51_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~52_combout\);

-- Location: LCCOMB_X59_Y36_N20
\U_CORE|U_ROM_CUR|DATA_OUT~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~40_combout\ = (!\U_CORE|U_CNT|idx\(6) & (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(0) $ (\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~40_combout\);

-- Location: LCCOMB_X59_Y36_N22
\U_CORE|U_ROM_CUR|DATA_OUT~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~39_combout\ = (\U_CORE|U_CNT|idx\(0) & (!\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(3) & \U_CORE|U_CNT|idx\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(6),
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~39_combout\);

-- Location: LCCOMB_X59_Y36_N26
\U_CORE|U_ROM_CUR|Mux3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux3~0_combout\ = (\U_CORE|U_CNT|idx\(2)) # (\U_CORE|U_CNT|idx\(0) $ (((\U_CORE|U_CNT|idx\(3) & !\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux3~0_combout\);

-- Location: LCCOMB_X59_Y36_N24
\U_CORE|U_ROM_CUR|DATA_OUT~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~38_combout\ = (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_ROM_CUR|Mux3~0_combout\ & !\U_CORE|U_CNT|idx\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_ROM_CUR|Mux3~0_combout\,
	datad => \U_CORE|U_CNT|idx\(6),
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~38_combout\);

-- Location: LCCOMB_X59_Y36_N14
\U_CORE|U_ROM_CUR|DATA_OUT~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~41_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~38_combout\) # ((!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_ROM_CUR|DATA_OUT~40_combout\) # (\U_CORE|U_ROM_CUR|DATA_OUT~39_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~40_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~39_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~38_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~41_combout\);

-- Location: LCCOMB_X58_Y36_N6
\U_CORE|U_ROM_CUR|Mux3~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux3~5_combout\ = (\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(1) $ (((\U_CORE|U_CNT|idx\(3)) # (!\U_CORE|U_CNT|idx\(6)))))) # (!\U_CORE|U_CNT|idx\(4) & (((\U_CORE|U_CNT|idx\(1) & !\U_CORE|U_CNT|idx\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(6),
	combout => \U_CORE|U_ROM_CUR|Mux3~5_combout\);

-- Location: LCCOMB_X58_Y36_N10
\U_CORE|U_ROM_CUR|Mux3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux3~1_combout\ = (\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_CNT|idx\(4) & ((!\U_CORE|U_CNT|idx\(6)) # (!\U_CORE|U_CNT|idx\(1))))) # (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(1) $ (((\U_CORE|U_CNT|idx\(4) & !\U_CORE|U_CNT|idx\(6))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110001010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(6),
	combout => \U_CORE|U_ROM_CUR|Mux3~1_combout\);

-- Location: LCCOMB_X58_Y36_N30
\U_CORE|U_ROM_CUR|Mux3~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux3~2_combout\ = (\U_CORE|U_CNT|idx\(4) & (((\U_CORE|U_CNT|idx\(3) & !\U_CORE|U_CNT|idx\(1))) # (!\U_CORE|U_CNT|idx\(6)))) # (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_CNT|idx\(1) & !\U_CORE|U_CNT|idx\(6))) # 
-- (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010011110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(6),
	combout => \U_CORE|U_ROM_CUR|Mux3~2_combout\);

-- Location: LCCOMB_X58_Y36_N12
\U_CORE|U_ROM_CUR|Mux3~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux3~3_combout\ = (\U_CORE|U_CNT|idx\(4) & (((!\U_CORE|U_CNT|idx\(3) & \U_CORE|U_CNT|idx\(1))) # (!\U_CORE|U_CNT|idx\(6)))) # (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(3)) # (\U_CORE|U_CNT|idx\(1) $ (\U_CORE|U_CNT|idx\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(6),
	combout => \U_CORE|U_ROM_CUR|Mux3~3_combout\);

-- Location: LCCOMB_X58_Y36_N2
\U_CORE|U_ROM_CUR|Mux3~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux3~4_combout\ = (\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(0))) # (!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(0) & (!\U_CORE|U_ROM_CUR|Mux3~2_combout\)) # (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_ROM_CUR|Mux3~3_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110110001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_ROM_CUR|Mux3~2_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux3~3_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux3~4_combout\);

-- Location: LCCOMB_X58_Y36_N20
\U_CORE|U_ROM_CUR|Mux3~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux3~6_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_ROM_CUR|Mux3~4_combout\ & (\U_CORE|U_ROM_CUR|Mux3~5_combout\)) # (!\U_CORE|U_ROM_CUR|Mux3~4_combout\ & ((!\U_CORE|U_ROM_CUR|Mux3~1_combout\))))) # (!\U_CORE|U_CNT|idx\(2) & 
-- (((\U_CORE|U_ROM_CUR|Mux3~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|Mux3~5_combout\,
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_ROM_CUR|Mux3~1_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux3~4_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux3~6_combout\);

-- Location: LCCOMB_X55_Y36_N6
\U_CORE|U_ROM_CUR|DATA_OUT~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~42_combout\ = (!\U_CORE|U_ROM_CUR|LessThan0~0_combout\ & ((\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_ROM_CUR|DATA_OUT~41_combout\)) # (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_ROM_CUR|Mux3~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~41_combout\,
	datac => \U_CORE|U_ROM_CUR|Mux3~6_combout\,
	datad => \U_CORE|U_ROM_CUR|LessThan0~0_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~42_combout\);

-- Location: LCCOMB_X54_Y36_N14
\U_CORE|U_ROM_REF|DATA_OUT~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~5_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(4) & (!\U_CORE|U_RNG|ref_reg\(3) & \U_CORE|U_RNG|ref_reg\(1)))) # (!\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(1) $ (((!\U_CORE|U_RNG|ref_reg\(4) & 
-- \U_CORE|U_RNG|ref_reg\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~5_combout\);

-- Location: LCCOMB_X54_Y36_N0
\U_CORE|U_ROM_REF|DATA_OUT~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~4_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(3) & !\U_CORE|U_RNG|ref_reg\(4)))) # (!\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(1) $ 
-- (\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~4_combout\);

-- Location: LCCOMB_X54_Y36_N16
\U_CORE|U_ROM_REF|DATA_OUT~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~6_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_ROM_REF|DATA_OUT~5_combout\))) # (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_ROM_REF|DATA_OUT~4_combout\ & (\U_CORE|U_RNG|ref_reg\(5) $ 
-- (!\U_CORE|U_ROM_REF|DATA_OUT~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_ROM_REF|DATA_OUT~5_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~4_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~6_combout\);

-- Location: LCCOMB_X55_Y37_N4
\U_CORE|U_ROM_REF|Mux4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux4~1_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & (((!\U_CORE|U_RNG|ref_reg\(0) & !\U_CORE|U_RNG|ref_reg\(3))) # (!\U_CORE|U_RNG|ref_reg\(2)))) # (!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(2)) # 
-- (!\U_CORE|U_RNG|ref_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011100101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(3),
	combout => \U_CORE|U_ROM_REF|Mux4~1_combout\);

-- Location: LCCOMB_X55_Y36_N10
\U_CORE|U_ROM_REF|Mux4~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux4~2_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (((!\U_CORE|U_RNG|ref_reg\(0) & \U_CORE|U_RNG|ref_reg\(5))) # (!\U_CORE|U_RNG|ref_reg\(3)))) # (!\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110111001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(5),
	combout => \U_CORE|U_ROM_REF|Mux4~2_combout\);

-- Location: LCCOMB_X55_Y36_N30
\U_CORE|U_ROM_REF|Mux4~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux4~4_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_ROM_REF|Mux4~1_combout\ $ (((\U_CORE|U_RNG|ref_reg\(4) & !\U_CORE|U_ROM_REF|Mux4~2_combout\))))) # (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(4) & 
-- (\U_CORE|U_ROM_REF|Mux4~1_combout\ & !\U_CORE|U_ROM_REF|Mux4~2_combout\)) # (!\U_CORE|U_RNG|ref_reg\(4) & (!\U_CORE|U_ROM_REF|Mux4~1_combout\ & \U_CORE|U_ROM_REF|Mux4~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000101101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_ROM_REF|Mux4~1_combout\,
	datad => \U_CORE|U_ROM_REF|Mux4~2_combout\,
	combout => \U_CORE|U_ROM_REF|Mux4~4_combout\);

-- Location: LCCOMB_X55_Y36_N24
\U_CORE|U_ROM_REF|Mux4~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux4~3_combout\ = (\U_CORE|U_ROM_REF|Mux4~1_combout\ & ((\U_CORE|U_RNG|ref_reg\(0) & ((!\U_CORE|U_ROM_REF|Mux4~2_combout\))) # (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_ROM_REF|Mux4~2_combout\) # (!\U_CORE|U_RNG|ref_reg\(4)))))) # 
-- (!\U_CORE|U_ROM_REF|Mux4~1_combout\ & (\U_CORE|U_RNG|ref_reg\(4) $ ((\U_CORE|U_RNG|ref_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011011010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_ROM_REF|Mux4~1_combout\,
	datad => \U_CORE|U_ROM_REF|Mux4~2_combout\,
	combout => \U_CORE|U_ROM_REF|Mux4~3_combout\);

-- Location: LCCOMB_X55_Y36_N12
\U_CORE|U_ROM_REF|Mux4~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux4~5_combout\ = \U_CORE|U_ROM_REF|Mux4~4_combout\ $ (((!\U_CORE|U_RNG|ref_reg\(1) & !\U_CORE|U_ROM_REF|Mux4~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_ROM_REF|Mux4~4_combout\,
	datad => \U_CORE|U_ROM_REF|Mux4~3_combout\,
	combout => \U_CORE|U_ROM_REF|Mux4~5_combout\);

-- Location: LCCOMB_X55_Y36_N14
\U_CORE|U_ROM_REF|DATA_OUT~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~7_combout\ = (\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_ROM_REF|DATA_OUT~6_combout\)) # (!\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_ROM_REF|Mux4~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_ROM_REF|DATA_OUT~6_combout\,
	datad => \U_CORE|U_ROM_REF|Mux4~5_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~7_combout\);

-- Location: LCCOMB_X55_Y38_N30
\U_CORE|U_ROM_REF|DATA_OUT~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~1_combout\ = (\U_CORE|U_RNG|ref_reg\(4)) # ((\U_CORE|U_RNG|ref_reg\(3)) # (\U_CORE|U_RNG|ref_reg\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~1_combout\);

-- Location: LCCOMB_X55_Y38_N24
\U_CORE|U_ROM_REF|DATA_OUT~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~0_combout\ = (\U_CORE|U_RNG|ref_reg\(2)) # (\U_CORE|U_RNG|ref_reg\(0) $ (((!\U_CORE|U_RNG|ref_reg\(4) & \U_CORE|U_RNG|ref_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~0_combout\);

-- Location: LCCOMB_X55_Y38_N16
\U_CORE|U_ROM_REF|DATA_OUT~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~2_combout\ = (\U_CORE|U_ROM_REF|DATA_OUT~1_combout\ & (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(1) $ (!\U_CORE|U_ROM_REF|DATA_OUT~0_combout\)))) # (!\U_CORE|U_ROM_REF|DATA_OUT~1_combout\ & 
-- (((\U_CORE|U_ROM_REF|DATA_OUT~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_ROM_REF|DATA_OUT~1_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~0_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~2_combout\);

-- Location: LCCOMB_X54_Y36_N28
\U_CORE|U_ROM_REF|Mux3~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux3~4_combout\ = (\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(1) $ (\U_CORE|U_RNG|ref_reg\(3))))) # (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(1) $ (((\U_CORE|U_RNG|ref_reg\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux3~4_combout\);

-- Location: LCCOMB_X54_Y36_N8
\U_CORE|U_ROM_REF|Mux3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux3~0_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & (!\U_CORE|U_RNG|ref_reg\(4) & ((!\U_CORE|U_RNG|ref_reg\(1)) # (!\U_CORE|U_RNG|ref_reg\(6))))) # (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(1) $ (((!\U_CORE|U_RNG|ref_reg\(6) & 
-- \U_CORE|U_RNG|ref_reg\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100101111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux3~0_combout\);

-- Location: LCCOMB_X54_Y36_N22
\U_CORE|U_ROM_REF|Mux3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux3~1_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & (((!\U_CORE|U_RNG|ref_reg\(1) & \U_CORE|U_RNG|ref_reg\(3))) # (!\U_CORE|U_RNG|ref_reg\(6)))) # (!\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(1) & ((!\U_CORE|U_RNG|ref_reg\(3)))) # 
-- (!\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(6) & \U_CORE|U_RNG|ref_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010100011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux3~1_combout\);

-- Location: LCCOMB_X54_Y36_N20
\U_CORE|U_ROM_REF|Mux3~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux3~2_combout\ = (\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(4) $ (((\U_CORE|U_RNG|ref_reg\(3)) # (!\U_CORE|U_RNG|ref_reg\(1)))))) # (!\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_RNG|ref_reg\(1)) # ((\U_CORE|U_RNG|ref_reg\(3)) # 
-- (\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110111110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux3~2_combout\);

-- Location: LCCOMB_X54_Y36_N2
\U_CORE|U_ROM_REF|Mux3~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux3~3_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(0))) # (!\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_ROM_REF|Mux3~1_combout\)) # (!\U_CORE|U_RNG|ref_reg\(0) & 
-- ((\U_CORE|U_ROM_REF|Mux3~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110110001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_ROM_REF|Mux3~1_combout\,
	datad => \U_CORE|U_ROM_REF|Mux3~2_combout\,
	combout => \U_CORE|U_ROM_REF|Mux3~3_combout\);

-- Location: LCCOMB_X54_Y36_N18
\U_CORE|U_ROM_REF|Mux3~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux3~5_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_ROM_REF|Mux3~3_combout\ & (\U_CORE|U_ROM_REF|Mux3~4_combout\)) # (!\U_CORE|U_ROM_REF|Mux3~3_combout\ & ((!\U_CORE|U_ROM_REF|Mux3~0_combout\))))) # (!\U_CORE|U_RNG|ref_reg\(2) & 
-- (((\U_CORE|U_ROM_REF|Mux3~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_ROM_REF|Mux3~4_combout\,
	datac => \U_CORE|U_ROM_REF|Mux3~0_combout\,
	datad => \U_CORE|U_ROM_REF|Mux3~3_combout\,
	combout => \U_CORE|U_ROM_REF|Mux3~5_combout\);

-- Location: LCCOMB_X55_Y36_N8
\U_CORE|U_ROM_REF|DATA_OUT~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~3_combout\ = (!\U_CORE|U_ROM_REF|LessThan0~0_combout\ & ((\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_ROM_REF|DATA_OUT~2_combout\)) # (!\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_ROM_REF|Mux3~5_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|LessThan0~0_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_ROM_REF|DATA_OUT~2_combout\,
	datad => \U_CORE|U_ROM_REF|Mux3~5_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~3_combout\);

-- Location: LCCOMB_X59_Y37_N26
\U_CORE|U_ROM_CUR|DATA_OUT~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~35_combout\ = (\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(0) & \U_CORE|U_ROM_CUR|Mux4~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_ROM_CUR|Mux4~0_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~35_combout\);

-- Location: LCCOMB_X59_Y39_N22
\U_CORE|U_ROM_CUR|Mux4~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux4~7_combout\ = (\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(4) & !\U_CORE|U_CNT|idx\(3)))) # (!\U_CORE|U_CNT|idx\(0) & (!\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(4) & \U_CORE|U_CNT|idx\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux4~7_combout\);

-- Location: LCCOMB_X59_Y39_N16
\U_CORE|U_ROM_CUR|Mux4~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux4~8_combout\ = (\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(1) $ (((!\U_CORE|U_CNT|idx\(4) & \U_CORE|U_CNT|idx\(3)))))) # (!\U_CORE|U_CNT|idx\(0) & (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(4) & !\U_CORE|U_CNT|idx\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux4~8_combout\);

-- Location: LCCOMB_X59_Y39_N10
\U_CORE|U_ROM_CUR|DATA_OUT~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~36_combout\ = (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_ROM_CUR|Mux4~7_combout\)) # (!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_ROM_CUR|Mux4~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_ROM_CUR|Mux4~7_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux4~8_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~36_combout\);

-- Location: LCCOMB_X61_Y36_N28
\U_CORE|U_ROM_CUR|Mux4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux4~1_combout\ = (\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(4) $ (\U_CORE|U_CNT|idx\(2))))) # (!\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(2)))) # (!\U_CORE|U_CNT|idx\(4) & 
-- (\U_CORE|U_CNT|idx\(5) & !\U_CORE|U_CNT|idx\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_CNT|idx\(2),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux4~1_combout\);

-- Location: LCCOMB_X61_Y36_N8
\U_CORE|U_ROM_CUR|Mux4~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux4~5_combout\ = (\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(5) $ (((!\U_CORE|U_CNT|idx\(4) & \U_CORE|U_CNT|idx\(2)))))) # (!\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(5) $ (\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux4~5_combout\);

-- Location: LCCOMB_X61_Y36_N22
\U_CORE|U_ROM_CUR|Mux4~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux4~2_combout\ = (\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(5) & (!\U_CORE|U_CNT|idx\(2) & !\U_CORE|U_CNT|idx\(3))) # (!\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(2) & \U_CORE|U_CNT|idx\(3))))) # (!\U_CORE|U_CNT|idx\(4) & 
-- (\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(5) $ (!\U_CORE|U_CNT|idx\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_CNT|idx\(2),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux4~2_combout\);

-- Location: LCCOMB_X61_Y36_N0
\U_CORE|U_ROM_CUR|Mux4~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux4~3_combout\ = (!\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(5) & !\U_CORE|U_CNT|idx\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux4~3_combout\);

-- Location: LCCOMB_X61_Y36_N10
\U_CORE|U_ROM_CUR|Mux4~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux4~4_combout\ = (\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(1))) # (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_ROM_CUR|Mux4~2_combout\)) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_ROM_CUR|Mux4~3_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_ROM_CUR|Mux4~2_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux4~3_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux4~4_combout\);

-- Location: LCCOMB_X61_Y36_N26
\U_CORE|U_ROM_CUR|Mux4~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux4~6_combout\ = (\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_ROM_CUR|Mux4~4_combout\ & ((\U_CORE|U_ROM_CUR|Mux4~5_combout\))) # (!\U_CORE|U_ROM_CUR|Mux4~4_combout\ & (\U_CORE|U_ROM_CUR|Mux4~1_combout\)))) # (!\U_CORE|U_CNT|idx\(0) & 
-- (((\U_CORE|U_ROM_CUR|Mux4~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_ROM_CUR|Mux4~1_combout\,
	datac => \U_CORE|U_ROM_CUR|Mux4~5_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux4~4_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux4~6_combout\);

-- Location: LCCOMB_X55_Y36_N20
\U_CORE|U_ROM_CUR|DATA_OUT~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~37_combout\ = (\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_ROM_CUR|DATA_OUT~35_combout\) # ((\U_CORE|U_ROM_CUR|DATA_OUT~36_combout\)))) # (!\U_CORE|U_CNT|idx\(6) & (((\U_CORE|U_ROM_CUR|Mux4~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~35_combout\,
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~36_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux4~6_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~37_combout\);

-- Location: LCCOMB_X55_Y36_N0
\U_CORE|U_VER|MATCH~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|MATCH~0_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~42_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~3_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~7_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~37_combout\)))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~42_combout\ & 
-- (!\U_CORE|U_ROM_REF|DATA_OUT~3_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~7_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~37_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~42_combout\,
	datab => \U_CORE|U_ROM_REF|DATA_OUT~7_combout\,
	datac => \U_CORE|U_ROM_REF|DATA_OUT~3_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~37_combout\,
	combout => \U_CORE|U_VER|MATCH~0_combout\);

-- Location: LCCOMB_X55_Y36_N16
\U_CORE|U_VER|MATCH~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|MATCH~1_combout\ = (\U_CORE|U_VER|MATCH~0_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~11_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~52_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|DATA_OUT~11_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~52_combout\,
	datad => \U_CORE|U_VER|MATCH~0_combout\,
	combout => \U_CORE|U_VER|MATCH~1_combout\);

-- Location: LCCOMB_X54_Y37_N14
\U_CORE|U_ROM_REF|Mux2~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux2~6_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(0))) # (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(2)))))) # (!\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(0) & 
-- ((!\U_CORE|U_RNG|ref_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(3),
	combout => \U_CORE|U_ROM_REF|Mux2~6_combout\);

-- Location: LCCOMB_X54_Y37_N12
\U_CORE|U_ROM_REF|Mux2~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux2~7_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(0) & \U_CORE|U_RNG|ref_reg\(3))) # (!\U_CORE|U_RNG|ref_reg\(2) & ((!\U_CORE|U_RNG|ref_reg\(3)))))) # (!\U_CORE|U_RNG|ref_reg\(1) & 
-- ((\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(2) & \U_CORE|U_RNG|ref_reg\(3))) # (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(2)) # (\U_CORE|U_RNG|ref_reg\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000100011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(3),
	combout => \U_CORE|U_ROM_REF|Mux2~7_combout\);

-- Location: LCCOMB_X54_Y37_N30
\U_CORE|U_ROM_REF|DATA_OUT~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~24_combout\ = (!\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_ROM_REF|Mux2~6_combout\)) # (!\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_ROM_REF|Mux2~7_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_ROM_REF|Mux2~6_combout\,
	datad => \U_CORE|U_ROM_REF|Mux2~7_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~24_combout\);

-- Location: LCCOMB_X58_Y37_N22
\U_CORE|U_ROM_REF|DATA_OUT~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~16_combout\ = (!\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(5) & \U_CORE|U_ROM_REF|Mux4~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(5),
	datad => \U_CORE|U_ROM_REF|Mux4~0_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~16_combout\);

-- Location: LCCOMB_X54_Y37_N10
\U_CORE|U_ROM_REF|Mux2~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux2~4_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_RNG|ref_reg\(4)))) # (!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(2))))) # (!\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(2) $ 
-- (\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101101110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux2~4_combout\);

-- Location: LCCOMB_X54_Y37_N26
\U_CORE|U_ROM_REF|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux2~0_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(1) $ (\U_CORE|U_RNG|ref_reg\(4))))) # (!\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(5) $ (((!\U_CORE|U_RNG|ref_reg\(1) & 
-- \U_CORE|U_RNG|ref_reg\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100101001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux2~0_combout\);

-- Location: LCCOMB_X54_Y37_N22
\U_CORE|U_ROM_REF|Mux2~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux2~2_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & (!\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(2) & \U_CORE|U_RNG|ref_reg\(4)))) # (!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(1) $ (((\U_CORE|U_RNG|ref_reg\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux2~2_combout\);

-- Location: LCCOMB_X54_Y37_N8
\U_CORE|U_ROM_REF|Mux2~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux2~1_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (((!\U_CORE|U_RNG|ref_reg\(4))))) # (!\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_RNG|ref_reg\(4)) # (!\U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux2~1_combout\);

-- Location: LCCOMB_X54_Y37_N0
\U_CORE|U_ROM_REF|Mux2~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux2~3_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & (((\U_CORE|U_RNG|ref_reg\(0))))) # (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_ROM_REF|Mux2~1_combout\))) # (!\U_CORE|U_RNG|ref_reg\(0) & 
-- (\U_CORE|U_ROM_REF|Mux2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|Mux2~2_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_ROM_REF|Mux2~1_combout\,
	combout => \U_CORE|U_ROM_REF|Mux2~3_combout\);

-- Location: LCCOMB_X54_Y37_N20
\U_CORE|U_ROM_REF|Mux2~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux2~5_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_ROM_REF|Mux2~3_combout\ & (\U_CORE|U_ROM_REF|Mux2~4_combout\)) # (!\U_CORE|U_ROM_REF|Mux2~3_combout\ & ((\U_CORE|U_ROM_REF|Mux2~0_combout\))))) # (!\U_CORE|U_RNG|ref_reg\(3) & 
-- (((\U_CORE|U_ROM_REF|Mux2~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|Mux2~4_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_ROM_REF|Mux2~0_combout\,
	datad => \U_CORE|U_ROM_REF|Mux2~3_combout\,
	combout => \U_CORE|U_ROM_REF|Mux2~5_combout\);

-- Location: LCCOMB_X54_Y37_N4
\U_CORE|U_ROM_REF|DATA_OUT~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~25_combout\ = (\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_ROM_REF|DATA_OUT~24_combout\) # ((\U_CORE|U_ROM_REF|DATA_OUT~16_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(6) & (((\U_CORE|U_ROM_REF|Mux2~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|DATA_OUT~24_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_ROM_REF|DATA_OUT~16_combout\,
	datad => \U_CORE|U_ROM_REF|Mux2~5_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~25_combout\);

-- Location: LCCOMB_X59_Y37_N22
\U_CORE|U_ROM_CUR|DATA_OUT~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~8_combout\ = (\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(5)))) # (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(4) $ (\U_CORE|U_CNT|idx\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~8_combout\);

-- Location: LCCOMB_X59_Y37_N28
\U_CORE|U_ROM_CUR|DATA_OUT~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~9_combout\ = (\U_CORE|U_CNT|idx\(4) & (((!\U_CORE|U_CNT|idx\(6) & \U_CORE|U_CNT|idx\(2))) # (!\U_CORE|U_CNT|idx\(0)))) # (!\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(0) & ((!\U_CORE|U_CNT|idx\(2)) # (!\U_CORE|U_CNT|idx\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~9_combout\);

-- Location: LCCOMB_X59_Y37_N10
\U_CORE|U_ROM_CUR|DATA_OUT~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~10_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~9_combout\ & ((\U_CORE|U_CNT|idx\(0) & (!\U_CORE|U_CNT|idx\(1) & !\U_CORE|U_ROM_CUR|DATA_OUT~8_combout\)) # (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_ROM_CUR|DATA_OUT~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~8_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~9_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~10_combout\);

-- Location: LCCOMB_X58_Y36_N4
\U_CORE|U_ROM_CUR|Mux12~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux12~1_combout\ = (\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(0) $ (((\U_CORE|U_CNT|idx\(6)) # (!\U_CORE|U_CNT|idx\(1)))))) # (!\U_CORE|U_CNT|idx\(4) & (((!\U_CORE|U_CNT|idx\(0) & \U_CORE|U_CNT|idx\(6))) # (!\U_CORE|U_CNT|idx\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011110000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(6),
	combout => \U_CORE|U_ROM_CUR|Mux12~1_combout\);

-- Location: LCCOMB_X58_Y37_N18
\U_CORE|U_ROM_CUR|Mux12~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux12~0_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(0))) # (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(4)))))) # (!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(5)))) # 
-- (!\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux12~0_combout\);

-- Location: LCCOMB_X58_Y36_N26
\U_CORE|U_ROM_CUR|Mux12~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux12~2_combout\ = (\U_CORE|U_ROM_CUR|Mux12~1_combout\ & ((!\U_CORE|U_CNT|idx\(2)))) # (!\U_CORE|U_ROM_CUR|Mux12~1_combout\ & ((\U_CORE|U_CNT|idx\(5)) # (\U_CORE|U_CNT|idx\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_ROM_CUR|Mux12~1_combout\,
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux12~2_combout\);

-- Location: LCCOMB_X58_Y37_N12
\U_CORE|U_ROM_CUR|Mux12~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux12~3_combout\ = (\U_CORE|U_ROM_CUR|Mux12~0_combout\ & (\U_CORE|U_ROM_CUR|Mux12~1_combout\ & (!\U_CORE|U_CNT|idx\(6)))) # (!\U_CORE|U_ROM_CUR|Mux12~0_combout\ & (((\U_CORE|U_CNT|idx\(6) & \U_CORE|U_ROM_CUR|Mux12~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|Mux12~1_combout\,
	datab => \U_CORE|U_ROM_CUR|Mux12~0_combout\,
	datac => \U_CORE|U_CNT|idx\(6),
	datad => \U_CORE|U_ROM_CUR|Mux12~2_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux12~3_combout\);

-- Location: LCCOMB_X58_Y37_N10
\U_CORE|U_ROM_CUR|DATA_OUT~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ = (!\U_CORE|U_ROM_CUR|LessThan0~0_combout\ & ((\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_ROM_CUR|DATA_OUT~10_combout\)) # (!\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux12~3_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_ROM_CUR|LessThan0~0_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~10_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux12~3_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~11_combout\);

-- Location: LCCOMB_X54_Y37_N6
\U_CORE|U_ROM_REF|DATA_OUT~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~13_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_RNG|ref_reg\(6)) # (\U_CORE|U_RNG|ref_reg\(4) $ (\U_CORE|U_RNG|ref_reg\(0))))) # (!\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_RNG|ref_reg\(0)) # ((!\U_CORE|U_RNG|ref_reg\(4) & 
-- \U_CORE|U_RNG|ref_reg\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(6),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~13_combout\);

-- Location: LCCOMB_X54_Y37_N24
\U_CORE|U_ROM_REF|DATA_OUT~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~12_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(4) $ (!\U_CORE|U_RNG|ref_reg\(0))))) # (!\U_CORE|U_RNG|ref_reg\(5) & (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(4)) # 
-- (\U_CORE|U_RNG|ref_reg\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010110000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(6),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~12_combout\);

-- Location: LCCOMB_X54_Y37_N16
\U_CORE|U_ROM_REF|DATA_OUT~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~14_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_ROM_REF|DATA_OUT~13_combout\ & (\U_CORE|U_RNG|ref_reg\(1) $ (\U_CORE|U_ROM_REF|DATA_OUT~12_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(1) & 
-- (\U_CORE|U_ROM_REF|DATA_OUT~13_combout\ $ (!\U_CORE|U_ROM_REF|DATA_OUT~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|DATA_OUT~13_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_ROM_REF|DATA_OUT~12_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~14_combout\);

-- Location: LCCOMB_X58_Y37_N28
\U_CORE|U_ROM_REF|Mux12~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux12~0_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(4)) # (!\U_CORE|U_RNG|ref_reg\(2)))) # (!\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(2)))))) # (!\U_CORE|U_RNG|ref_reg\(5) & 
-- (((\U_CORE|U_RNG|ref_reg\(1) & \U_CORE|U_RNG|ref_reg\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux12~0_combout\);

-- Location: LCCOMB_X58_Y37_N2
\U_CORE|U_ROM_REF|Mux12~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux12~1_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(5) $ (!\U_CORE|U_RNG|ref_reg\(2))))) # (!\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(2)) # ((\U_CORE|U_RNG|ref_reg\(5) & 
-- \U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux12~1_combout\);

-- Location: LCCOMB_X58_Y37_N0
\U_CORE|U_ROM_REF|Mux12~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux12~2_combout\ = (\U_CORE|U_RNG|ref_reg\(6) & (!\U_CORE|U_ROM_REF|Mux12~1_combout\ & (\U_CORE|U_RNG|ref_reg\(4) $ (\U_CORE|U_RNG|ref_reg\(0))))) # (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(4) $ (\U_CORE|U_RNG|ref_reg\(0) $ 
-- (!\U_CORE|U_ROM_REF|Mux12~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(6),
	datad => \U_CORE|U_ROM_REF|Mux12~1_combout\,
	combout => \U_CORE|U_ROM_REF|Mux12~2_combout\);

-- Location: LCCOMB_X58_Y37_N6
\U_CORE|U_ROM_REF|Mux12~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux12~3_combout\ = (\U_CORE|U_ROM_REF|Mux12~2_combout\ & ((\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_ROM_REF|Mux12~0_combout\) # (\U_CORE|U_RNG|ref_reg\(6)))) # (!\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_ROM_REF|Mux12~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_ROM_REF|Mux12~0_combout\,
	datac => \U_CORE|U_RNG|ref_reg\(6),
	datad => \U_CORE|U_ROM_REF|Mux12~2_combout\,
	combout => \U_CORE|U_ROM_REF|Mux12~3_combout\);

-- Location: LCCOMB_X58_Y37_N4
\U_CORE|U_ROM_REF|DATA_OUT~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~15_combout\ = (!\U_CORE|U_ROM_REF|LessThan0~0_combout\ & ((\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_ROM_REF|DATA_OUT~14_combout\)) # (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_ROM_REF|Mux12~3_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|LessThan0~0_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_ROM_REF|DATA_OUT~14_combout\,
	datad => \U_CORE|U_ROM_REF|Mux12~3_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~15_combout\);

-- Location: LCCOMB_X59_Y37_N30
\U_CORE|U_ROM_CUR|DATA_OUT~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~0_combout\ = (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(5) & \U_CORE|U_ROM_CUR|Mux4~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_ROM_CUR|Mux4~0_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~0_combout\);

-- Location: LCCOMB_X58_Y37_N26
\U_CORE|U_ROM_CUR|Mux15~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux15~7_combout\ = (\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(2) $ (((\U_CORE|U_CNT|idx\(1) & !\U_CORE|U_CNT|idx\(0)))))) # (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux15~7_combout\);

-- Location: LCCOMB_X58_Y37_N24
\U_CORE|U_ROM_CUR|Mux15~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux15~6_combout\ = (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(0)) # (!\U_CORE|U_CNT|idx\(4))))) # (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(4) $ (((!\U_CORE|U_CNT|idx\(0) & \U_CORE|U_CNT|idx\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux15~6_combout\);

-- Location: LCCOMB_X58_Y37_N8
\U_CORE|U_ROM_CUR|DATA_OUT~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~1_combout\ = (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux15~6_combout\))) # (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_ROM_CUR|Mux15~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_ROM_CUR|Mux15~7_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux15~6_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~1_combout\);

-- Location: LCCOMB_X59_Y37_N20
\U_CORE|U_ROM_CUR|Mux15~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux15~4_combout\ = (\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(0) $ (((!\U_CORE|U_CNT|idx\(5) & \U_CORE|U_CNT|idx\(1)))))) # (!\U_CORE|U_CNT|idx\(4) & (((\U_CORE|U_CNT|idx\(5)) # (\U_CORE|U_CNT|idx\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101011111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(1),
	combout => \U_CORE|U_ROM_CUR|Mux15~4_combout\);

-- Location: LCCOMB_X59_Y37_N4
\U_CORE|U_ROM_CUR|Mux15~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux15~0_combout\ = (\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(1) $ (((!\U_CORE|U_CNT|idx\(4)) # (!\U_CORE|U_CNT|idx\(0)))))) # (!\U_CORE|U_CNT|idx\(5) & (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1)) # (\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010100110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux15~0_combout\);

-- Location: LCCOMB_X59_Y37_N14
\U_CORE|U_ROM_CUR|Mux15~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux15~1_combout\ = (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(4) $ (((\U_CORE|U_CNT|idx\(0) & !\U_CORE|U_CNT|idx\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(1),
	combout => \U_CORE|U_ROM_CUR|Mux15~1_combout\);

-- Location: LCCOMB_X59_Y37_N16
\U_CORE|U_ROM_CUR|Mux15~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux15~2_combout\ = (\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(5) & (!\U_CORE|U_CNT|idx\(1))) # (!\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(1) & \U_CORE|U_CNT|idx\(0))))) # (!\U_CORE|U_CNT|idx\(4) & (((\U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux15~2_combout\);

-- Location: LCCOMB_X59_Y37_N2
\U_CORE|U_ROM_CUR|Mux15~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux15~3_combout\ = (\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(3))) # (!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_ROM_CUR|Mux15~1_combout\)) # (!\U_CORE|U_CNT|idx\(3) & ((!\U_CORE|U_ROM_CUR|Mux15~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_ROM_CUR|Mux15~1_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux15~2_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux15~3_combout\);

-- Location: LCCOMB_X59_Y37_N18
\U_CORE|U_ROM_CUR|Mux15~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux15~5_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_ROM_CUR|Mux15~3_combout\ & (\U_CORE|U_ROM_CUR|Mux15~4_combout\)) # (!\U_CORE|U_ROM_CUR|Mux15~3_combout\ & ((!\U_CORE|U_ROM_CUR|Mux15~0_combout\))))) # (!\U_CORE|U_CNT|idx\(2) & 
-- (((\U_CORE|U_ROM_CUR|Mux15~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_ROM_CUR|Mux15~4_combout\,
	datac => \U_CORE|U_ROM_CUR|Mux15~0_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux15~3_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux15~5_combout\);

-- Location: LCCOMB_X58_Y37_N14
\U_CORE|U_ROM_CUR|DATA_OUT~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ = (\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_ROM_CUR|DATA_OUT~0_combout\) # ((\U_CORE|U_ROM_CUR|DATA_OUT~1_combout\)))) # (!\U_CORE|U_CNT|idx\(6) & (((\U_CORE|U_ROM_CUR|Mux15~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~0_combout\,
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~1_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux15~5_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~2_combout\);

-- Location: LCCOMB_X56_Y37_N2
\U_CORE|U_ROM_REF|Mux15~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux15~0_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(1) $ (((!\U_CORE|U_RNG|ref_reg\(4)) # (!\U_CORE|U_RNG|ref_reg\(0)))))) # (!\U_CORE|U_RNG|ref_reg\(5) & (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(1)) # 
-- (\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011101000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux15~0_combout\);

-- Location: LCCOMB_X56_Y37_N10
\U_CORE|U_ROM_REF|Mux15~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux15~4_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & (((\U_CORE|U_RNG|ref_reg\(0)) # (!\U_CORE|U_RNG|ref_reg\(4))))) # (!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(1) $ (((\U_CORE|U_RNG|ref_reg\(0) & \U_CORE|U_RNG|ref_reg\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux15~4_combout\);

-- Location: LCCOMB_X56_Y37_N22
\U_CORE|U_ROM_REF|Mux15~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux15~2_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(5) & \U_CORE|U_RNG|ref_reg\(0))) # (!\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(5))))) # (!\U_CORE|U_RNG|ref_reg\(4) & 
-- (((\U_CORE|U_RNG|ref_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110010011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux15~2_combout\);

-- Location: LCCOMB_X56_Y37_N0
\U_CORE|U_ROM_REF|Mux15~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux15~1_combout\ = (!\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(4) $ (((!\U_CORE|U_RNG|ref_reg\(5) & \U_CORE|U_RNG|ref_reg\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux15~1_combout\);

-- Location: LCCOMB_X56_Y37_N28
\U_CORE|U_ROM_REF|Mux15~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux15~3_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(3))) # (!\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_ROM_REF|Mux15~1_combout\))) # (!\U_CORE|U_RNG|ref_reg\(3) & 
-- (!\U_CORE|U_ROM_REF|Mux15~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110110001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_ROM_REF|Mux15~2_combout\,
	datad => \U_CORE|U_ROM_REF|Mux15~1_combout\,
	combout => \U_CORE|U_ROM_REF|Mux15~3_combout\);

-- Location: LCCOMB_X56_Y37_N20
\U_CORE|U_ROM_REF|Mux15~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux15~5_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_ROM_REF|Mux15~3_combout\ & ((\U_CORE|U_ROM_REF|Mux15~4_combout\))) # (!\U_CORE|U_ROM_REF|Mux15~3_combout\ & (!\U_CORE|U_ROM_REF|Mux15~0_combout\)))) # 
-- (!\U_CORE|U_RNG|ref_reg\(2) & (((\U_CORE|U_ROM_REF|Mux15~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_ROM_REF|Mux15~0_combout\,
	datac => \U_CORE|U_ROM_REF|Mux15~4_combout\,
	datad => \U_CORE|U_ROM_REF|Mux15~3_combout\,
	combout => \U_CORE|U_ROM_REF|Mux15~5_combout\);

-- Location: LCCOMB_X55_Y35_N26
\U_CORE|U_ROM_REF|Mux15~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux15~7_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(2) $ (((\U_CORE|U_RNG|ref_reg\(1) & !\U_CORE|U_RNG|ref_reg\(0)))))) # (!\U_CORE|U_RNG|ref_reg\(4) & (((\U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100001111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(0),
	combout => \U_CORE|U_ROM_REF|Mux15~7_combout\);

-- Location: LCCOMB_X55_Y35_N0
\U_CORE|U_ROM_REF|Mux15~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux15~6_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(0))) # (!\U_CORE|U_RNG|ref_reg\(2) & ((!\U_CORE|U_RNG|ref_reg\(1)))))) # (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(2) & 
-- ((\U_CORE|U_RNG|ref_reg\(1)) # (!\U_CORE|U_RNG|ref_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux15~6_combout\);

-- Location: LCCOMB_X55_Y35_N28
\U_CORE|U_ROM_REF|DATA_OUT~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~17_combout\ = (!\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_ROM_REF|Mux15~6_combout\))) # (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_ROM_REF|Mux15~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_ROM_REF|Mux15~7_combout\,
	datad => \U_CORE|U_ROM_REF|Mux15~6_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~17_combout\);

-- Location: LCCOMB_X58_Y37_N16
\U_CORE|U_ROM_REF|DATA_OUT~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~18_combout\ = (\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_ROM_REF|DATA_OUT~16_combout\) # ((\U_CORE|U_ROM_REF|DATA_OUT~17_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(6) & (((\U_CORE|U_ROM_REF|Mux15~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|DATA_OUT~16_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_ROM_REF|Mux15~5_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~17_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~18_combout\);

-- Location: LCCOMB_X58_Y37_N30
\U_CORE|U_VER|MATCH~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|MATCH~2_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~15_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ $ (!\U_CORE|U_ROM_REF|DATA_OUT~18_combout\)))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & 
-- (!\U_CORE|U_ROM_REF|DATA_OUT~15_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ $ (!\U_CORE|U_ROM_REF|DATA_OUT~18_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~11_combout\,
	datab => \U_CORE|U_ROM_REF|DATA_OUT~15_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~2_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~18_combout\,
	combout => \U_CORE|U_VER|MATCH~2_combout\);

-- Location: LCCOMB_X59_Y38_N28
\U_CORE|U_ROM_CUR|Mux2~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux2~1_combout\ = (\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(0)))) # (!\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(2)))) # (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010010010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux2~1_combout\);

-- Location: LCCOMB_X59_Y38_N4
\U_CORE|U_ROM_CUR|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux2~0_combout\ = (\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(0) & \U_CORE|U_CNT|idx\(2))) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(2)) # (!\U_CORE|U_CNT|idx\(0)))))) # (!\U_CORE|U_CNT|idx\(3) & 
-- ((\U_CORE|U_CNT|idx\(1) & ((!\U_CORE|U_CNT|idx\(2)))) # (!\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(0) & \U_CORE|U_CNT|idx\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101101000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux2~0_combout\);

-- Location: LCCOMB_X59_Y38_N6
\U_CORE|U_ROM_CUR|DATA_OUT~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~44_combout\ = (\U_CORE|U_CNT|idx\(5) & (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_ROM_CUR|DATA_OUT~43_combout\)))) # (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_ROM_CUR|Mux2~0_combout\) # ((!\U_CORE|U_CNT|idx\(1) & 
-- \U_CORE|U_ROM_CUR|DATA_OUT~43_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_ROM_CUR|Mux2~0_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~43_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~44_combout\);

-- Location: LCCOMB_X59_Y38_N14
\U_CORE|U_ROM_CUR|DATA_OUT~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~45_combout\ = (\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_ROM_CUR|Mux2~1_combout\ & (!\U_CORE|U_CNT|idx\(5)))) # (!\U_CORE|U_CNT|idx\(4) & (((\U_CORE|U_ROM_CUR|DATA_OUT~44_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_ROM_CUR|Mux2~1_combout\,
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~44_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~45_combout\);

-- Location: LCCOMB_X59_Y38_N12
\U_CORE|U_ROM_CUR|Mux2~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux2~6_combout\ = (\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(4))) # (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(2)))))) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(4) $ (\U_CORE|U_CNT|idx\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011110110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux2~6_combout\);

-- Location: LCCOMB_X59_Y38_N0
\U_CORE|U_ROM_CUR|Mux2~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux2~2_combout\ = (\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(1) $ (\U_CORE|U_CNT|idx\(4))))) # (!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(5) $ (((!\U_CORE|U_CNT|idx\(1) & \U_CORE|U_CNT|idx\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010010011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux2~2_combout\);

-- Location: LCCOMB_X59_Y38_N30
\U_CORE|U_ROM_CUR|Mux2~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux2~3_combout\ = (\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(4))) # (!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(4)) # (!\U_CORE|U_CNT|idx\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux2~3_combout\);

-- Location: LCCOMB_X59_Y38_N20
\U_CORE|U_ROM_CUR|Mux2~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux2~4_combout\ = (\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(1) & ((!\U_CORE|U_CNT|idx\(2)) # (!\U_CORE|U_CNT|idx\(5))))) # (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011000100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux2~4_combout\);

-- Location: LCCOMB_X59_Y38_N18
\U_CORE|U_ROM_CUR|Mux2~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux2~5_combout\ = (\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(0))) # (!\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_ROM_CUR|Mux2~3_combout\)) # (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_ROM_CUR|Mux2~4_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_ROM_CUR|Mux2~3_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux2~4_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux2~5_combout\);

-- Location: LCCOMB_X59_Y38_N2
\U_CORE|U_ROM_CUR|Mux2~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux2~7_combout\ = (\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux2~5_combout\ & (\U_CORE|U_ROM_CUR|Mux2~6_combout\)) # (!\U_CORE|U_ROM_CUR|Mux2~5_combout\ & ((\U_CORE|U_ROM_CUR|Mux2~2_combout\))))) # (!\U_CORE|U_CNT|idx\(3) & 
-- (((\U_CORE|U_ROM_CUR|Mux2~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|Mux2~6_combout\,
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_ROM_CUR|Mux2~2_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux2~5_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux2~7_combout\);

-- Location: LCCOMB_X59_Y38_N22
\U_CORE|U_ROM_CUR|DATA_OUT~53\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~53_combout\ = (\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_ROM_CUR|DATA_OUT~45_combout\)) # (!\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_ROM_CUR|Mux2~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~45_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux2~7_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~53_combout\);

-- Location: LCCOMB_X56_Y36_N20
\U_CORE|U_ROM_REF|DATA_OUT~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~19_combout\ = (!\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(6) & \U_CORE|U_ROM_REF|Mux4~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(6),
	datad => \U_CORE|U_ROM_REF|Mux4~0_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~19_combout\);

-- Location: LCCOMB_X54_Y36_N6
\U_CORE|U_ROM_REF|Mux14~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux14~7_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (((\U_CORE|U_RNG|ref_reg\(4) & \U_CORE|U_RNG|ref_reg\(1))) # (!\U_CORE|U_RNG|ref_reg\(3)))) # (!\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(1) $ (((\U_CORE|U_RNG|ref_reg\(4) & 
-- \U_CORE|U_RNG|ref_reg\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111101001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux14~7_combout\);

-- Location: LCCOMB_X56_Y36_N10
\U_CORE|U_ROM_REF|Mux14~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux14~6_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(4) & !\U_CORE|U_RNG|ref_reg\(1))) # (!\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(3),
	combout => \U_CORE|U_ROM_REF|Mux14~6_combout\);

-- Location: LCCOMB_X56_Y36_N4
\U_CORE|U_ROM_REF|DATA_OUT~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~22_combout\ = (!\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_ROM_REF|Mux14~6_combout\))) # (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_ROM_REF|Mux14~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|Mux14~7_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(6),
	datad => \U_CORE|U_ROM_REF|Mux14~6_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~22_combout\);

-- Location: LCCOMB_X55_Y38_N18
\U_CORE|U_ROM_REF|Mux14~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux14~0_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (((!\U_CORE|U_RNG|ref_reg\(4) & !\U_CORE|U_RNG|ref_reg\(1))) # (!\U_CORE|U_RNG|ref_reg\(6)))) # (!\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010101110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux14~0_combout\);

-- Location: LCCOMB_X55_Y38_N26
\U_CORE|U_ROM_REF|Mux14~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux14~4_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & (((!\U_CORE|U_RNG|ref_reg\(1)) # (!\U_CORE|U_RNG|ref_reg\(0))))) # (!\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(1)) # ((\U_CORE|U_RNG|ref_reg\(6) & \U_CORE|U_RNG|ref_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux14~4_combout\);

-- Location: LCCOMB_X55_Y38_N4
\U_CORE|U_ROM_REF|Mux14~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux14~1_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(0)) # (\U_CORE|U_RNG|ref_reg\(6) $ (!\U_CORE|U_RNG|ref_reg\(1))))) # (!\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(1)) # ((!\U_CORE|U_RNG|ref_reg\(0) & 
-- \U_CORE|U_RNG|ref_reg\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(6),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux14~1_combout\);

-- Location: LCCOMB_X55_Y38_N10
\U_CORE|U_ROM_REF|Mux14~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux14~2_combout\ = (\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(0)) # (!\U_CORE|U_RNG|ref_reg\(4))))) # (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(0) $ 
-- (\U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(6),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux14~2_combout\);

-- Location: LCCOMB_X55_Y38_N0
\U_CORE|U_ROM_REF|Mux14~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux14~3_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(3)) # ((!\U_CORE|U_ROM_REF|Mux14~1_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_ROM_REF|Mux14~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001101110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_ROM_REF|Mux14~1_combout\,
	datad => \U_CORE|U_ROM_REF|Mux14~2_combout\,
	combout => \U_CORE|U_ROM_REF|Mux14~3_combout\);

-- Location: LCCOMB_X55_Y38_N12
\U_CORE|U_ROM_REF|Mux14~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux14~5_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_ROM_REF|Mux14~3_combout\ & ((!\U_CORE|U_ROM_REF|Mux14~4_combout\))) # (!\U_CORE|U_ROM_REF|Mux14~3_combout\ & (!\U_CORE|U_ROM_REF|Mux14~0_combout\)))) # 
-- (!\U_CORE|U_RNG|ref_reg\(3) & (((\U_CORE|U_ROM_REF|Mux14~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datab => \U_CORE|U_ROM_REF|Mux14~0_combout\,
	datac => \U_CORE|U_ROM_REF|Mux14~4_combout\,
	datad => \U_CORE|U_ROM_REF|Mux14~3_combout\,
	combout => \U_CORE|U_ROM_REF|Mux14~5_combout\);

-- Location: LCCOMB_X56_Y36_N2
\U_CORE|U_ROM_REF|DATA_OUT~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~23_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_ROM_REF|DATA_OUT~19_combout\) # ((\U_CORE|U_ROM_REF|DATA_OUT~22_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(5) & (((\U_CORE|U_ROM_REF|Mux14~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_ROM_REF|DATA_OUT~19_combout\,
	datac => \U_CORE|U_ROM_REF|DATA_OUT~22_combout\,
	datad => \U_CORE|U_ROM_REF|Mux14~5_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~23_combout\);

-- Location: LCCOMB_X58_Y37_N20
\U_CORE|U_ROM_CUR|Mux14~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux14~6_combout\ = (\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_CNT|idx\(1) & ((!\U_CORE|U_CNT|idx\(2)))) # (!\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(4) & \U_CORE|U_CNT|idx\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux14~6_combout\);

-- Location: LCCOMB_X57_Y37_N20
\U_CORE|U_ROM_CUR|Mux14~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux14~7_combout\ = (\U_CORE|U_CNT|idx\(2) & (((\U_CORE|U_CNT|idx\(4) & \U_CORE|U_CNT|idx\(1))) # (!\U_CORE|U_CNT|idx\(3)))) # (!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(1) $ (((\U_CORE|U_CNT|idx\(3) & \U_CORE|U_CNT|idx\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011011101100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(1),
	combout => \U_CORE|U_ROM_CUR|Mux14~7_combout\);

-- Location: LCCOMB_X57_Y37_N14
\U_CORE|U_ROM_CUR|DATA_OUT~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~3_combout\ = (!\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_ROM_CUR|Mux14~6_combout\)) # (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_ROM_CUR|Mux14~7_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_ROM_CUR|Mux14~6_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux14~7_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~3_combout\);

-- Location: LCCOMB_X59_Y37_N24
\U_CORE|U_ROM_CUR|DATA_OUT~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~4_combout\ = (!\U_CORE|U_CNT|idx\(0) & (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(6) & \U_CORE|U_ROM_CUR|Mux4~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(6),
	datad => \U_CORE|U_ROM_CUR|Mux4~0_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~4_combout\);

-- Location: LCCOMB_X57_Y37_N24
\U_CORE|U_ROM_CUR|Mux14~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux14~4_combout\ = (\U_CORE|U_CNT|idx\(4) & (((!\U_CORE|U_CNT|idx\(1)) # (!\U_CORE|U_CNT|idx\(0))))) # (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(1)) # ((\U_CORE|U_CNT|idx\(6) & \U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(1),
	combout => \U_CORE|U_ROM_CUR|Mux14~4_combout\);

-- Location: LCCOMB_X57_Y37_N4
\U_CORE|U_ROM_CUR|Mux14~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux14~0_combout\ = (\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(0)) # (\U_CORE|U_CNT|idx\(6) $ (!\U_CORE|U_CNT|idx\(1))))) # (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(1)) # ((\U_CORE|U_CNT|idx\(6) & !\U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(1),
	combout => \U_CORE|U_ROM_CUR|Mux14~0_combout\);

-- Location: LCCOMB_X57_Y37_N22
\U_CORE|U_ROM_CUR|Mux14~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux14~1_combout\ = (\U_CORE|U_CNT|idx\(0) & (((!\U_CORE|U_CNT|idx\(1) & !\U_CORE|U_CNT|idx\(4))) # (!\U_CORE|U_CNT|idx\(6)))) # (!\U_CORE|U_CNT|idx\(0) & (((\U_CORE|U_CNT|idx\(1) & !\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux14~1_combout\);

-- Location: LCCOMB_X57_Y37_N16
\U_CORE|U_ROM_CUR|Mux14~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux14~2_combout\ = (\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(0)) # (!\U_CORE|U_CNT|idx\(4))))) # (!\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(0) $ (\U_CORE|U_CNT|idx\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010011001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(1),
	combout => \U_CORE|U_ROM_CUR|Mux14~2_combout\);

-- Location: LCCOMB_X57_Y37_N6
\U_CORE|U_ROM_CUR|Mux14~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux14~3_combout\ = (\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(3))) # (!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_ROM_CUR|Mux14~1_combout\)) # (!\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux14~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110110001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_ROM_CUR|Mux14~1_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux14~2_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux14~3_combout\);

-- Location: LCCOMB_X57_Y37_N18
\U_CORE|U_ROM_CUR|Mux14~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux14~5_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_ROM_CUR|Mux14~3_combout\ & (!\U_CORE|U_ROM_CUR|Mux14~4_combout\)) # (!\U_CORE|U_ROM_CUR|Mux14~3_combout\ & ((!\U_CORE|U_ROM_CUR|Mux14~0_combout\))))) # (!\U_CORE|U_CNT|idx\(2) & 
-- (((\U_CORE|U_ROM_CUR|Mux14~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_ROM_CUR|Mux14~4_combout\,
	datac => \U_CORE|U_ROM_CUR|Mux14~0_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux14~3_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux14~5_combout\);

-- Location: LCCOMB_X57_Y37_N28
\U_CORE|U_ROM_CUR|DATA_OUT~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ = (\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_ROM_CUR|DATA_OUT~3_combout\) # ((\U_CORE|U_ROM_CUR|DATA_OUT~4_combout\)))) # (!\U_CORE|U_CNT|idx\(5) & (((\U_CORE|U_ROM_CUR|Mux14~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~3_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~4_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux14~5_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~5_combout\);

-- Location: LCCOMB_X56_Y36_N12
\U_CORE|U_ROM_REF|Mux13~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux13~7_combout\ = \U_CORE|U_RNG|ref_reg\(2) $ (((\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(1)) # (!\U_CORE|U_RNG|ref_reg\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001110001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux13~7_combout\);

-- Location: LCCOMB_X56_Y36_N18
\U_CORE|U_ROM_REF|Mux13~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux13~6_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & (((!\U_CORE|U_RNG|ref_reg\(4) & !\U_CORE|U_RNG|ref_reg\(2))))) # (!\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(4) & \U_CORE|U_RNG|ref_reg\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux13~6_combout\);

-- Location: LCCOMB_X56_Y36_N6
\U_CORE|U_ROM_REF|DATA_OUT~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~20_combout\ = (!\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_RNG|ref_reg\(3) & (!\U_CORE|U_ROM_REF|Mux13~7_combout\)) # (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_ROM_REF|Mux13~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|Mux13~7_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_ROM_REF|Mux13~6_combout\,
	datad => \U_CORE|U_RNG|ref_reg\(3),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~20_combout\);

-- Location: LCCOMB_X55_Y38_N14
\U_CORE|U_ROM_REF|Mux13~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux13~4_combout\ = (!\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(6)) # ((\U_CORE|U_RNG|ref_reg\(4) & \U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux13~4_combout\);

-- Location: LCCOMB_X55_Y38_N22
\U_CORE|U_ROM_REF|Mux13~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux13~0_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(2)) # (!\U_CORE|U_RNG|ref_reg\(6))))) # (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(6) $ 
-- (!\U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux13~0_combout\);

-- Location: LCCOMB_X55_Y38_N8
\U_CORE|U_ROM_REF|Mux13~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux13~1_combout\ = (\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(1) $ (((!\U_CORE|U_RNG|ref_reg\(4) & !\U_CORE|U_RNG|ref_reg\(2)))))) # (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(4) $ 
-- (!\U_CORE|U_RNG|ref_reg\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000010010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux13~1_combout\);

-- Location: LCCOMB_X55_Y38_N2
\U_CORE|U_ROM_REF|Mux13~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux13~2_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & (!\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(6) $ (!\U_CORE|U_RNG|ref_reg\(2))))) # (!\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(6) & (!\U_CORE|U_RNG|ref_reg\(2) & 
-- !\U_CORE|U_RNG|ref_reg\(1))) # (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(2) & \U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux13~2_combout\);

-- Location: LCCOMB_X55_Y38_N28
\U_CORE|U_ROM_REF|Mux13~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux13~3_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(0))) # (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_ROM_REF|Mux13~1_combout\)) # (!\U_CORE|U_RNG|ref_reg\(0) & 
-- ((\U_CORE|U_ROM_REF|Mux13~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110110001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_ROM_REF|Mux13~1_combout\,
	datad => \U_CORE|U_ROM_REF|Mux13~2_combout\,
	combout => \U_CORE|U_ROM_REF|Mux13~3_combout\);

-- Location: LCCOMB_X55_Y38_N20
\U_CORE|U_ROM_REF|Mux13~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux13~5_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_ROM_REF|Mux13~3_combout\ & (\U_CORE|U_ROM_REF|Mux13~4_combout\)) # (!\U_CORE|U_ROM_REF|Mux13~3_combout\ & ((\U_CORE|U_ROM_REF|Mux13~0_combout\))))) # (!\U_CORE|U_RNG|ref_reg\(3) 
-- & (((\U_CORE|U_ROM_REF|Mux13~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datab => \U_CORE|U_ROM_REF|Mux13~4_combout\,
	datac => \U_CORE|U_ROM_REF|Mux13~0_combout\,
	datad => \U_CORE|U_ROM_REF|Mux13~3_combout\,
	combout => \U_CORE|U_ROM_REF|Mux13~5_combout\);

-- Location: LCCOMB_X56_Y36_N16
\U_CORE|U_ROM_REF|DATA_OUT~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~21_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_ROM_REF|DATA_OUT~20_combout\) # ((\U_CORE|U_ROM_REF|DATA_OUT~19_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(5) & (((\U_CORE|U_ROM_REF|Mux13~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|DATA_OUT~20_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_ROM_REF|Mux13~5_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~19_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~21_combout\);

-- Location: LCCOMB_X59_Y36_N28
\U_CORE|U_ROM_CUR|Mux13~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux13~0_combout\ = (\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(1) $ (((!\U_CORE|U_CNT|idx\(4) & !\U_CORE|U_CNT|idx\(6)))))) # (!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(1) & !\U_CORE|U_CNT|idx\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(6),
	combout => \U_CORE|U_ROM_CUR|Mux13~0_combout\);

-- Location: LCCOMB_X59_Y36_N8
\U_CORE|U_ROM_CUR|Mux13~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux13~4_combout\ = (!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(6)) # ((\U_CORE|U_CNT|idx\(4) & \U_CORE|U_CNT|idx\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(6),
	combout => \U_CORE|U_ROM_CUR|Mux13~4_combout\);

-- Location: LCCOMB_X59_Y36_N30
\U_CORE|U_ROM_CUR|Mux13~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux13~1_combout\ = (\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_CNT|idx\(1) $ (((!\U_CORE|U_CNT|idx\(2) & !\U_CORE|U_CNT|idx\(4)))))) # (!\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(2) $ (!\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000010010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux13~1_combout\);

-- Location: LCCOMB_X59_Y36_N16
\U_CORE|U_ROM_CUR|Mux13~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux13~2_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(6) & (!\U_CORE|U_CNT|idx\(1) & \U_CORE|U_CNT|idx\(4))) # (!\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_CNT|idx\(1) & !\U_CORE|U_CNT|idx\(4))))) # (!\U_CORE|U_CNT|idx\(2) & 
-- (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(6) $ (\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100100100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux13~2_combout\);

-- Location: LCCOMB_X59_Y36_N2
\U_CORE|U_ROM_CUR|Mux13~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux13~3_combout\ = (\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(3)) # ((!\U_CORE|U_ROM_CUR|Mux13~1_combout\)))) # (!\U_CORE|U_CNT|idx\(0) & (!\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux13~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001101110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_ROM_CUR|Mux13~1_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux13~2_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux13~3_combout\);

-- Location: LCCOMB_X59_Y36_N6
\U_CORE|U_ROM_CUR|Mux13~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux13~5_combout\ = (\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux13~3_combout\ & ((\U_CORE|U_ROM_CUR|Mux13~4_combout\))) # (!\U_CORE|U_ROM_CUR|Mux13~3_combout\ & (\U_CORE|U_ROM_CUR|Mux13~0_combout\)))) # (!\U_CORE|U_CNT|idx\(3) & 
-- (((\U_CORE|U_ROM_CUR|Mux13~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_ROM_CUR|Mux13~0_combout\,
	datac => \U_CORE|U_ROM_CUR|Mux13~4_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux13~3_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux13~5_combout\);

-- Location: LCCOMB_X59_Y36_N4
\U_CORE|U_ROM_CUR|Mux13~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux13~6_combout\ = (\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(0) & \U_CORE|U_CNT|idx\(4)))) # (!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(1) & ((!\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux13~6_combout\);

-- Location: LCCOMB_X59_Y36_N18
\U_CORE|U_ROM_CUR|Mux13~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux13~7_combout\ = \U_CORE|U_CNT|idx\(2) $ (((\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1)) # (!\U_CORE|U_CNT|idx\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux13~7_combout\);

-- Location: LCCOMB_X59_Y36_N0
\U_CORE|U_ROM_CUR|DATA_OUT~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~6_combout\ = (!\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_CNT|idx\(3) & ((!\U_CORE|U_ROM_CUR|Mux13~7_combout\))) # (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_ROM_CUR|Mux13~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_ROM_CUR|Mux13~6_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux13~7_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~6_combout\);

-- Location: LCCOMB_X58_Y36_N18
\U_CORE|U_ROM_CUR|DATA_OUT~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~7_combout\ = (\U_CORE|U_CNT|idx\(5) & (((\U_CORE|U_ROM_CUR|DATA_OUT~6_combout\) # (\U_CORE|U_ROM_CUR|DATA_OUT~4_combout\)))) # (!\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_ROM_CUR|Mux13~5_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|Mux13~5_combout\,
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~6_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~4_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~7_combout\);

-- Location: LCCOMB_X57_Y36_N10
\U_CORE|U_VER|MATCH~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|MATCH~3_combout\ = (\U_CORE|U_ROM_REF|DATA_OUT~23_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~21_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\)))) # (!\U_CORE|U_ROM_REF|DATA_OUT~23_combout\ & 
-- (!\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~21_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|DATA_OUT~23_combout\,
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~5_combout\,
	datac => \U_CORE|U_ROM_REF|DATA_OUT~21_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~7_combout\,
	combout => \U_CORE|U_VER|MATCH~3_combout\);

-- Location: LCCOMB_X57_Y36_N4
\U_CORE|U_VER|MATCH~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|MATCH~4_combout\ = (\U_CORE|U_VER|MATCH~2_combout\ & (\U_CORE|U_VER|MATCH~3_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~25_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~53_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|DATA_OUT~25_combout\,
	datab => \U_CORE|U_VER|MATCH~2_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~53_combout\,
	datad => \U_CORE|U_VER|MATCH~3_combout\,
	combout => \U_CORE|U_VER|MATCH~4_combout\);

-- Location: LCCOMB_X56_Y37_N6
\U_CORE|U_ROM_REF|Mux11~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux11~2_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(3) $ (((!\U_CORE|U_RNG|ref_reg\(4)) # (!\U_CORE|U_RNG|ref_reg\(1)))))) # (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(1) & ((!\U_CORE|U_RNG|ref_reg\(4)) # 
-- (!\U_CORE|U_RNG|ref_reg\(3)))) # (!\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(3)) # (\U_CORE|U_RNG|ref_reg\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011100111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux11~2_combout\);

-- Location: LCCOMB_X58_Y40_N4
\U_CORE|U_ROM_REF|Mux11~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux11~0_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(4) $ (\U_CORE|U_RNG|ref_reg\(3))) # (!\U_CORE|U_RNG|ref_reg\(1)))) # (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(3)) # 
-- (!\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux11~0_combout\);

-- Location: LCCOMB_X58_Y40_N10
\U_CORE|U_ROM_REF|Mux11~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux11~1_combout\ = (\U_CORE|U_RNG|ref_reg\(4)) # ((\U_CORE|U_RNG|ref_reg\(3)) # ((\U_CORE|U_RNG|ref_reg\(0) & !\U_CORE|U_RNG|ref_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(3),
	combout => \U_CORE|U_ROM_REF|Mux11~1_combout\);

-- Location: LCCOMB_X58_Y40_N0
\U_CORE|U_ROM_REF|DATA_OUT~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~26_combout\ = (!\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(5) & ((!\U_CORE|U_ROM_REF|Mux11~1_combout\))) # (!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_ROM_REF|Mux11~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000001010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_ROM_REF|Mux11~0_combout\,
	datad => \U_CORE|U_ROM_REF|Mux11~1_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~26_combout\);

-- Location: LCCOMB_X58_Y40_N26
\U_CORE|U_ROM_REF|DATA_OUT~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~27_combout\ = (\U_CORE|U_ROM_REF|DATA_OUT~26_combout\) # ((\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(5) & !\U_CORE|U_ROM_REF|Mux11~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_ROM_REF|Mux11~2_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~26_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~27_combout\);

-- Location: LCCOMB_X57_Y37_N0
\U_CORE|U_ROM_REF|Mux11~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux11~3_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(1)) # ((\U_CORE|U_RNG|ref_reg\(4)) # (!\U_CORE|U_RNG|ref_reg\(5))))) # (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(4) $ (((!\U_CORE|U_RNG|ref_reg\(1) & 
-- \U_CORE|U_RNG|ref_reg\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111110011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(5),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux11~3_combout\);

-- Location: LCCOMB_X56_Y37_N4
\U_CORE|U_ROM_REF|Mux11~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux11~7_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(0) & ((!\U_CORE|U_RNG|ref_reg\(4)) # (!\U_CORE|U_RNG|ref_reg\(5)))) # (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(4)))))) # (!\U_CORE|U_RNG|ref_reg\(1) & 
-- (\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(5)) # (\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux11~7_combout\);

-- Location: LCCOMB_X58_Y40_N14
\U_CORE|U_ROM_REF|Mux11~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux11~5_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(5)))) # (!\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(4))))) # (!\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(4) & 
-- (\U_CORE|U_RNG|ref_reg\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(0),
	combout => \U_CORE|U_ROM_REF|Mux11~5_combout\);

-- Location: LCCOMB_X58_Y40_N24
\U_CORE|U_ROM_REF|Mux11~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux11~4_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(5)) # ((\U_CORE|U_RNG|ref_reg\(0))))) # (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(1) $ (((!\U_CORE|U_RNG|ref_reg\(5) & \U_CORE|U_RNG|ref_reg\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(0),
	combout => \U_CORE|U_ROM_REF|Mux11~4_combout\);

-- Location: LCCOMB_X58_Y40_N28
\U_CORE|U_ROM_REF|Mux11~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux11~6_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(3)) # ((!\U_CORE|U_ROM_REF|Mux11~4_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_ROM_REF|Mux11~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_ROM_REF|Mux11~5_combout\,
	datad => \U_CORE|U_ROM_REF|Mux11~4_combout\,
	combout => \U_CORE|U_ROM_REF|Mux11~6_combout\);

-- Location: LCCOMB_X58_Y40_N6
\U_CORE|U_ROM_REF|Mux11~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux11~8_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_ROM_REF|Mux11~6_combout\ & ((!\U_CORE|U_ROM_REF|Mux11~7_combout\))) # (!\U_CORE|U_ROM_REF|Mux11~6_combout\ & (\U_CORE|U_ROM_REF|Mux11~3_combout\)))) # 
-- (!\U_CORE|U_RNG|ref_reg\(3) & (((\U_CORE|U_ROM_REF|Mux11~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|Mux11~3_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_ROM_REF|Mux11~7_combout\,
	datad => \U_CORE|U_ROM_REF|Mux11~6_combout\,
	combout => \U_CORE|U_ROM_REF|Mux11~8_combout\);

-- Location: LCCOMB_X58_Y40_N8
\U_CORE|U_ROM_REF|DATA_OUT~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~28_combout\ = (!\U_CORE|U_ROM_REF|LessThan0~0_combout\ & ((\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_ROM_REF|DATA_OUT~27_combout\)) # (!\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_ROM_REF|Mux11~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|LessThan0~0_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_ROM_REF|DATA_OUT~27_combout\,
	datad => \U_CORE|U_ROM_REF|Mux11~8_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~28_combout\);

-- Location: LCCOMB_X59_Y36_N10
\U_CORE|U_ROM_CUR|Mux11~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux11~2_combout\ = (\U_CORE|U_CNT|idx\(3)) # ((\U_CORE|U_CNT|idx\(4)) # ((!\U_CORE|U_CNT|idx\(1) & \U_CORE|U_CNT|idx\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux11~2_combout\);

-- Location: LCCOMB_X58_Y36_N16
\U_CORE|U_ROM_CUR|Mux11~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux11~0_combout\ = (\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(0) $ (\U_CORE|U_CNT|idx\(3)))) # (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(3)) # (!\U_CORE|U_CNT|idx\(0)))))) # (!\U_CORE|U_CNT|idx\(1) & 
-- (((\U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111110010110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux11~0_combout\);

-- Location: LCCOMB_X58_Y36_N24
\U_CORE|U_ROM_CUR|Mux11~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux11~1_combout\ = (\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(3) $ (((!\U_CORE|U_CNT|idx\(1)) # (!\U_CORE|U_CNT|idx\(4)))))) # (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(4) & ((!\U_CORE|U_CNT|idx\(3)) # (!\U_CORE|U_CNT|idx\(1)))) # 
-- (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(1)) # (\U_CORE|U_CNT|idx\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001101111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux11~1_combout\);

-- Location: LCCOMB_X58_Y40_N20
\U_CORE|U_ROM_CUR|DATA_OUT~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~12_combout\ = (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(2) & ((!\U_CORE|U_ROM_CUR|Mux11~1_combout\))) # (!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_ROM_CUR|Mux11~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_ROM_CUR|Mux11~0_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux11~1_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~12_combout\);

-- Location: LCCOMB_X58_Y40_N22
\U_CORE|U_ROM_CUR|DATA_OUT~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~13_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~12_combout\) # ((!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(5) & !\U_CORE|U_ROM_CUR|Mux11~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_ROM_CUR|Mux11~2_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~12_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~13_combout\);

-- Location: LCCOMB_X58_Y36_N0
\U_CORE|U_ROM_CUR|Mux11~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux11~7_combout\ = (\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(1) & ((!\U_CORE|U_CNT|idx\(0)) # (!\U_CORE|U_CNT|idx\(5)))) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(0)))))) # (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(0) & 
-- ((\U_CORE|U_CNT|idx\(1)) # (\U_CORE|U_CNT|idx\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux11~7_combout\);

-- Location: LCCOMB_X57_Y40_N16
\U_CORE|U_ROM_CUR|Mux11~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux11~3_combout\ = (\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1)) # ((\U_CORE|U_CNT|idx\(4)) # (!\U_CORE|U_CNT|idx\(5))))) # (!\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(4) $ (((!\U_CORE|U_CNT|idx\(1) & \U_CORE|U_CNT|idx\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101110110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux11~3_combout\);

-- Location: LCCOMB_X58_Y40_N16
\U_CORE|U_ROM_CUR|Mux11~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux11~5_combout\ = (\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(5))) # (!\U_CORE|U_CNT|idx\(0) & ((!\U_CORE|U_CNT|idx\(4)))))) # (!\U_CORE|U_CNT|idx\(1) & (((\U_CORE|U_CNT|idx\(5) & \U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux11~5_combout\);

-- Location: LCCOMB_X57_Y40_N14
\U_CORE|U_ROM_CUR|Mux11~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux11~4_combout\ = (\U_CORE|U_CNT|idx\(4) & (((\U_CORE|U_CNT|idx\(5)) # (\U_CORE|U_CNT|idx\(0))))) # (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(1) $ (((!\U_CORE|U_CNT|idx\(5) & \U_CORE|U_CNT|idx\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110111100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux11~4_combout\);

-- Location: LCCOMB_X58_Y40_N2
\U_CORE|U_ROM_CUR|Mux11~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux11~6_combout\ = (\U_CORE|U_CNT|idx\(2) & (((\U_CORE|U_CNT|idx\(3)) # (!\U_CORE|U_ROM_CUR|Mux11~4_combout\)))) # (!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_ROM_CUR|Mux11~5_combout\ & (!\U_CORE|U_CNT|idx\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_ROM_CUR|Mux11~5_combout\,
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_ROM_CUR|Mux11~4_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux11~6_combout\);

-- Location: LCCOMB_X58_Y40_N12
\U_CORE|U_ROM_CUR|Mux11~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux11~8_combout\ = (\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux11~6_combout\ & (!\U_CORE|U_ROM_CUR|Mux11~7_combout\)) # (!\U_CORE|U_ROM_CUR|Mux11~6_combout\ & ((\U_CORE|U_ROM_CUR|Mux11~3_combout\))))) # (!\U_CORE|U_CNT|idx\(3) & 
-- (((\U_CORE|U_ROM_CUR|Mux11~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|Mux11~7_combout\,
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_ROM_CUR|Mux11~3_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux11~6_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux11~8_combout\);

-- Location: LCCOMB_X58_Y40_N18
\U_CORE|U_ROM_CUR|DATA_OUT~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~14_combout\ = (!\U_CORE|U_ROM_CUR|LessThan0~0_combout\ & ((\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_ROM_CUR|DATA_OUT~13_combout\)) # (!\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_ROM_CUR|Mux11~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|LessThan0~0_combout\,
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~13_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux11~8_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~14_combout\);

-- Location: LCCOMB_X58_Y40_N30
\U_CORE|U_VER|MATCH~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|MATCH~5_combout\ = (!\U_CORE|U_ROM_CUR|LessThan0~0_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~28_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|LessThan0~0_combout\,
	datac => \U_CORE|U_ROM_REF|DATA_OUT~28_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~14_combout\,
	combout => \U_CORE|U_VER|MATCH~5_combout\);

-- Location: LCCOMB_X60_Y37_N6
\U_CORE|U_ROM_REF|Mux10~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux10~7_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & (((!\U_CORE|U_RNG|ref_reg\(3) & !\U_CORE|U_RNG|ref_reg\(1))) # (!\U_CORE|U_RNG|ref_reg\(0)))) # (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(0) $ (\U_CORE|U_RNG|ref_reg\(3) $ 
-- (\U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101100101110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux10~7_combout\);

-- Location: LCCOMB_X60_Y37_N10
\U_CORE|U_ROM_REF|Mux10~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux10~3_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(3) $ (((\U_CORE|U_RNG|ref_reg\(4) & \U_CORE|U_RNG|ref_reg\(1)))))) # (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(4) $ (((\U_CORE|U_RNG|ref_reg\(3)) # 
-- (\U_CORE|U_RNG|ref_reg\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110110011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux10~3_combout\);

-- Location: LCCOMB_X60_Y37_N26
\U_CORE|U_ROM_REF|Mux10~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux10~5_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(0) $ (!\U_CORE|U_RNG|ref_reg\(4))) # (!\U_CORE|U_RNG|ref_reg\(1)))) # (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(0) $ (((\U_CORE|U_RNG|ref_reg\(4)) # 
-- (\U_CORE|U_RNG|ref_reg\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010111011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux10~5_combout\);

-- Location: LCCOMB_X60_Y37_N20
\U_CORE|U_ROM_REF|Mux10~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux10~4_combout\ = (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(3) & ((!\U_CORE|U_RNG|ref_reg\(1)))) # (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(4) & \U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux10~4_combout\);

-- Location: LCCOMB_X60_Y37_N16
\U_CORE|U_ROM_REF|Mux10~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux10~6_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(5)) # ((\U_CORE|U_ROM_REF|Mux10~4_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(5) & (!\U_CORE|U_ROM_REF|Mux10~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_ROM_REF|Mux10~5_combout\,
	datad => \U_CORE|U_ROM_REF|Mux10~4_combout\,
	combout => \U_CORE|U_ROM_REF|Mux10~6_combout\);

-- Location: LCCOMB_X60_Y37_N8
\U_CORE|U_ROM_REF|Mux10~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux10~8_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_ROM_REF|Mux10~6_combout\ & (!\U_CORE|U_ROM_REF|Mux10~7_combout\)) # (!\U_CORE|U_ROM_REF|Mux10~6_combout\ & ((!\U_CORE|U_ROM_REF|Mux10~3_combout\))))) # 
-- (!\U_CORE|U_RNG|ref_reg\(5) & (((\U_CORE|U_ROM_REF|Mux10~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|Mux10~7_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_ROM_REF|Mux10~3_combout\,
	datad => \U_CORE|U_ROM_REF|Mux10~6_combout\,
	combout => \U_CORE|U_ROM_REF|Mux10~8_combout\);

-- Location: LCCOMB_X60_Y37_N14
\U_CORE|U_ROM_REF|Mux10~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux10~2_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(3) $ (!\U_CORE|U_RNG|ref_reg\(1))))) # (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(3) $ 
-- (\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux10~2_combout\);

-- Location: LCCOMB_X60_Y37_N22
\U_CORE|U_ROM_REF|Mux10~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux10~1_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(4)) # (\U_CORE|U_RNG|ref_reg\(1))))) # (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(0) $ 
-- (\U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux10~1_combout\);

-- Location: LCCOMB_X60_Y37_N12
\U_CORE|U_ROM_REF|Mux10~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux10~0_combout\ = (!\U_CORE|U_RNG|ref_reg\(3) & (!\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(0)) # (\U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux10~0_combout\);

-- Location: LCCOMB_X60_Y37_N0
\U_CORE|U_ROM_REF|DATA_OUT~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~37_combout\ = (!\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_ROM_REF|Mux10~0_combout\))) # (!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_ROM_REF|Mux10~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_ROM_REF|Mux10~1_combout\,
	datad => \U_CORE|U_ROM_REF|Mux10~0_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~37_combout\);

-- Location: LCCOMB_X60_Y37_N24
\U_CORE|U_ROM_REF|DATA_OUT~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~38_combout\ = (\U_CORE|U_ROM_REF|DATA_OUT~37_combout\) # ((\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(5) & \U_CORE|U_ROM_REF|Mux10~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_ROM_REF|Mux10~2_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~37_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~38_combout\);

-- Location: LCCOMB_X60_Y37_N30
\U_CORE|U_ROM_REF|DATA_OUT~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~39_combout\ = (!\U_CORE|U_ROM_REF|LessThan0~0_combout\ & ((\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_ROM_REF|DATA_OUT~38_combout\))) # (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_ROM_REF|Mux10~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|LessThan0~0_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_ROM_REF|Mux10~8_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~38_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~39_combout\);

-- Location: LCCOMB_X59_Y39_N14
\U_CORE|U_ROM_CUR|Mux10~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux10~2_combout\ = (!\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(1)) # (\U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux10~2_combout\);

-- Location: LCCOMB_X59_Y39_N4
\U_CORE|U_ROM_CUR|Mux10~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux10~0_combout\ = (\U_CORE|U_CNT|idx\(0) & (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(1) $ (!\U_CORE|U_CNT|idx\(3))))) # (!\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(4) $ (\U_CORE|U_CNT|idx\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux10~0_combout\);

-- Location: LCCOMB_X59_Y39_N18
\U_CORE|U_ROM_CUR|Mux10~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux10~1_combout\ = (\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1)) # (\U_CORE|U_CNT|idx\(4))))) # (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(1) $ (\U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux10~1_combout\);

-- Location: LCCOMB_X59_Y39_N20
\U_CORE|U_ROM_CUR|DATA_OUT~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~15_combout\ = (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_ROM_CUR|Mux10~0_combout\)) # (!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_ROM_CUR|Mux10~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_ROM_CUR|Mux10~0_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux10~1_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~15_combout\);

-- Location: LCCOMB_X59_Y39_N12
\U_CORE|U_ROM_CUR|DATA_OUT~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~16_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~15_combout\) # ((\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_ROM_CUR|Mux10~2_combout\ & !\U_CORE|U_CNT|idx\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_ROM_CUR|Mux10~2_combout\,
	datac => \U_CORE|U_CNT|idx\(2),
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~15_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~16_combout\);

-- Location: LCCOMB_X59_Y39_N2
\U_CORE|U_ROM_CUR|Mux10~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux10~3_combout\ = (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(4) $ (((\U_CORE|U_CNT|idx\(3)) # (!\U_CORE|U_CNT|idx\(0)))))) # (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(3) $ (((\U_CORE|U_CNT|idx\(4) & !\U_CORE|U_CNT|idx\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101000110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux10~3_combout\);

-- Location: LCCOMB_X59_Y39_N26
\U_CORE|U_ROM_CUR|Mux10~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux10~7_combout\ = (\U_CORE|U_CNT|idx\(4) & (((!\U_CORE|U_CNT|idx\(3) & !\U_CORE|U_CNT|idx\(1))) # (!\U_CORE|U_CNT|idx\(0)))) # (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(3) $ (\U_CORE|U_CNT|idx\(1) $ (\U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010111011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux10~7_combout\);

-- Location: LCCOMB_X59_Y39_N8
\U_CORE|U_ROM_CUR|Mux10~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux10~4_combout\ = (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(4) & !\U_CORE|U_CNT|idx\(3))) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux10~4_combout\);

-- Location: LCCOMB_X59_Y39_N6
\U_CORE|U_ROM_CUR|Mux10~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux10~5_combout\ = (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(0) $ (((!\U_CORE|U_CNT|idx\(3)) # (!\U_CORE|U_CNT|idx\(4)))))) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(3)) # (\U_CORE|U_CNT|idx\(0) $ (\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011011101010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux10~5_combout\);

-- Location: LCCOMB_X59_Y39_N0
\U_CORE|U_ROM_CUR|Mux10~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux10~6_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_ROM_CUR|Mux10~4_combout\) # ((\U_CORE|U_CNT|idx\(5))))) # (!\U_CORE|U_CNT|idx\(2) & (((!\U_CORE|U_CNT|idx\(5) & !\U_CORE|U_ROM_CUR|Mux10~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010101101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_ROM_CUR|Mux10~4_combout\,
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_ROM_CUR|Mux10~5_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux10~6_combout\);

-- Location: LCCOMB_X59_Y39_N24
\U_CORE|U_ROM_CUR|Mux10~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux10~8_combout\ = (\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_ROM_CUR|Mux10~6_combout\ & ((!\U_CORE|U_ROM_CUR|Mux10~7_combout\))) # (!\U_CORE|U_ROM_CUR|Mux10~6_combout\ & (!\U_CORE|U_ROM_CUR|Mux10~3_combout\)))) # (!\U_CORE|U_CNT|idx\(5) & 
-- (((\U_CORE|U_ROM_CUR|Mux10~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_ROM_CUR|Mux10~3_combout\,
	datac => \U_CORE|U_ROM_CUR|Mux10~7_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux10~6_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux10~8_combout\);

-- Location: LCCOMB_X58_Y39_N12
\U_CORE|U_ROM_CUR|DATA_OUT~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~17_combout\ = (!\U_CORE|U_ROM_CUR|LessThan0~0_combout\ & ((\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_ROM_CUR|DATA_OUT~16_combout\)) # (!\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_ROM_CUR|Mux10~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_ROM_CUR|LessThan0~0_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~16_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux10~8_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~17_combout\);

-- Location: LCCOMB_X56_Y37_N24
\U_CORE|U_ROM_REF|Mux8~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux8~2_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & (((!\U_CORE|U_RNG|ref_reg\(0))) # (!\U_CORE|U_RNG|ref_reg\(4)))) # (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(4)) # (\U_CORE|U_RNG|ref_reg\(0) $ (\U_CORE|U_RNG|ref_reg\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110111101111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(6),
	combout => \U_CORE|U_ROM_REF|Mux8~2_combout\);

-- Location: LCCOMB_X56_Y38_N16
\U_CORE|U_ROM_REF|Mux8~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux8~0_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(2)) # (\U_CORE|U_RNG|ref_reg\(4))))) # (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(0) $ 
-- (!\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100010010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux8~0_combout\);

-- Location: LCCOMB_X56_Y37_N26
\U_CORE|U_ROM_REF|Mux8~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux8~1_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & (((\U_CORE|U_RNG|ref_reg\(0) & !\U_CORE|U_RNG|ref_reg\(2))))) # (!\U_CORE|U_RNG|ref_reg\(3) & (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(4) $ (\U_CORE|U_RNG|ref_reg\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000110100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux8~1_combout\);

-- Location: LCCOMB_X57_Y38_N24
\U_CORE|U_ROM_REF|DATA_OUT~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~29_combout\ = (!\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_ROM_REF|Mux8~0_combout\)) # (!\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_ROM_REF|Mux8~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_ROM_REF|Mux8~0_combout\,
	datad => \U_CORE|U_ROM_REF|Mux8~1_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~29_combout\);

-- Location: LCCOMB_X57_Y38_N26
\U_CORE|U_ROM_REF|DATA_OUT~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~30_combout\ = (\U_CORE|U_ROM_REF|DATA_OUT~29_combout\) # ((\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(1) & !\U_CORE|U_ROM_REF|Mux8~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_ROM_REF|Mux8~2_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~29_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~30_combout\);

-- Location: LCCOMB_X54_Y38_N28
\U_CORE|U_ROM_REF|DATA_OUT~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~31_combout\ = (!\U_CORE|U_RNG|ref_reg\(0) & \U_CORE|U_RNG|ref_reg\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~31_combout\);

-- Location: LCCOMB_X54_Y38_N26
\U_CORE|U_ROM_REF|DATA_OUT~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~32_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_ROM_REF|DATA_OUT~31_combout\ & (\U_CORE|U_RNG|ref_reg\(1) $ (!\U_CORE|U_RNG|ref_reg\(3))))) # (!\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(1) & 
-- (\U_CORE|U_RNG|ref_reg\(3) $ (\U_CORE|U_ROM_REF|DATA_OUT~31_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_ROM_REF|DATA_OUT~31_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~32_combout\);

-- Location: LCCOMB_X57_Y38_N12
\U_CORE|U_ROM_REF|DATA_OUT~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~33_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & (!\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_ROM_REF|DATA_OUT~32_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(5) & (((\U_CORE|U_ROM_REF|DATA_OUT~30_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_ROM_REF|DATA_OUT~30_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~32_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~33_combout\);

-- Location: LCCOMB_X55_Y37_N2
\U_CORE|U_ROM_REF|Mux9~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux9~6_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(2) $ (!\U_CORE|U_RNG|ref_reg\(0))))) # (!\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(2)) # 
-- (\U_CORE|U_RNG|ref_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010110000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(3),
	combout => \U_CORE|U_ROM_REF|Mux9~6_combout\);

-- Location: LCCOMB_X56_Y38_N22
\U_CORE|U_ROM_REF|Mux9~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux9~7_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(0) $ (\U_CORE|U_RNG|ref_reg\(2) $ (\U_CORE|U_RNG|ref_reg\(1))))) # (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(2))) # 
-- (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(2) & \U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux9~7_combout\);

-- Location: LCCOMB_X57_Y38_N22
\U_CORE|U_ROM_REF|DATA_OUT~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~35_combout\ = (!\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_ROM_REF|Mux9~6_combout\)) # (!\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_ROM_REF|Mux9~7_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_ROM_REF|Mux9~6_combout\,
	datad => \U_CORE|U_ROM_REF|Mux9~7_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~35_combout\);

-- Location: LCCOMB_X57_Y38_N18
\U_CORE|U_ROM_REF|Mux9~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux9~0_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(3))) # (!\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(5)))))) # (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(3) $ 
-- (\U_CORE|U_RNG|ref_reg\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011110110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(5),
	combout => \U_CORE|U_ROM_REF|Mux9~0_combout\);

-- Location: LCCOMB_X56_Y38_N0
\U_CORE|U_ROM_REF|Mux9~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux9~4_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & (!\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(0)) # (!\U_CORE|U_RNG|ref_reg\(5))))) # (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(1) $ (((\U_CORE|U_RNG|ref_reg\(0) & 
-- !\U_CORE|U_RNG|ref_reg\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101001010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(5),
	combout => \U_CORE|U_ROM_REF|Mux9~4_combout\);

-- Location: LCCOMB_X56_Y38_N6
\U_CORE|U_ROM_REF|Mux9~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux9~1_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(3) $ (!\U_CORE|U_RNG|ref_reg\(5))))) # (!\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(3) & 
-- \U_CORE|U_RNG|ref_reg\(5))) # (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(3) & !\U_CORE|U_RNG|ref_reg\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(5),
	combout => \U_CORE|U_ROM_REF|Mux9~1_combout\);

-- Location: LCCOMB_X57_Y38_N28
\U_CORE|U_ROM_REF|Mux9~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux9~2_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(3) $ (!\U_CORE|U_RNG|ref_reg\(1))))) # (!\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_RNG|ref_reg\(3) & (!\U_CORE|U_RNG|ref_reg\(0))) # 
-- (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010100011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux9~2_combout\);

-- Location: LCCOMB_X57_Y38_N2
\U_CORE|U_ROM_REF|Mux9~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux9~3_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(4))) # (!\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_ROM_REF|Mux9~1_combout\)) # (!\U_CORE|U_RNG|ref_reg\(4) & 
-- ((\U_CORE|U_ROM_REF|Mux9~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_ROM_REF|Mux9~1_combout\,
	datad => \U_CORE|U_ROM_REF|Mux9~2_combout\,
	combout => \U_CORE|U_ROM_REF|Mux9~3_combout\);

-- Location: LCCOMB_X57_Y38_N4
\U_CORE|U_ROM_REF|Mux9~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux9~5_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_ROM_REF|Mux9~3_combout\ & ((\U_CORE|U_ROM_REF|Mux9~4_combout\))) # (!\U_CORE|U_ROM_REF|Mux9~3_combout\ & (\U_CORE|U_ROM_REF|Mux9~0_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(2) & 
-- (((\U_CORE|U_ROM_REF|Mux9~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_ROM_REF|Mux9~0_combout\,
	datac => \U_CORE|U_ROM_REF|Mux9~4_combout\,
	datad => \U_CORE|U_ROM_REF|Mux9~3_combout\,
	combout => \U_CORE|U_ROM_REF|Mux9~5_combout\);

-- Location: LCCOMB_X57_Y37_N2
\U_CORE|U_ROM_REF|DATA_OUT~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~34_combout\ = (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(5) & \U_CORE|U_ROM_REF|Mux4~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(5),
	datad => \U_CORE|U_ROM_REF|Mux4~0_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~34_combout\);

-- Location: LCCOMB_X57_Y38_N8
\U_CORE|U_ROM_REF|DATA_OUT~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~36_combout\ = (\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_ROM_REF|DATA_OUT~35_combout\) # ((\U_CORE|U_ROM_REF|DATA_OUT~34_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(6) & (((\U_CORE|U_ROM_REF|Mux9~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|DATA_OUT~35_combout\,
	datab => \U_CORE|U_ROM_REF|Mux9~5_combout\,
	datac => \U_CORE|U_ROM_REF|DATA_OUT~34_combout\,
	datad => \U_CORE|U_RNG|ref_reg\(6),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~36_combout\);

-- Location: LCCOMB_X59_Y37_N6
\U_CORE|U_ROM_CUR|DATA_OUT~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~19_combout\ = (\U_CORE|U_CNT|idx\(5) & (!\U_CORE|U_CNT|idx\(0) & \U_CORE|U_ROM_CUR|Mux4~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_ROM_CUR|Mux4~0_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~19_combout\);

-- Location: LCCOMB_X61_Y36_N14
\U_CORE|U_ROM_CUR|Mux9~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux9~7_combout\ = (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(0) $ (\U_CORE|U_CNT|idx\(2) $ (\U_CORE|U_CNT|idx\(3))))) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(0) & (!\U_CORE|U_CNT|idx\(2))) # (!\U_CORE|U_CNT|idx\(0) & 
-- (\U_CORE|U_CNT|idx\(2) & \U_CORE|U_CNT|idx\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux9~7_combout\);

-- Location: LCCOMB_X61_Y36_N20
\U_CORE|U_ROM_CUR|Mux9~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux9~6_combout\ = (\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(1) & !\U_CORE|U_CNT|idx\(3)))) # (!\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(1) $ (((\U_CORE|U_CNT|idx\(2)) # (\U_CORE|U_CNT|idx\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010110010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux9~6_combout\);

-- Location: LCCOMB_X61_Y36_N24
\U_CORE|U_ROM_CUR|DATA_OUT~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~18_combout\ = (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_ROM_CUR|Mux9~6_combout\))) # (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_ROM_CUR|Mux9~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_ROM_CUR|Mux9~7_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux9~6_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~18_combout\);

-- Location: LCCOMB_X58_Y38_N0
\U_CORE|U_ROM_CUR|Mux9~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux9~0_combout\ = (\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(3)))) # (!\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(5))))) # (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(5) $ (\U_CORE|U_CNT|idx\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001101001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux9~0_combout\);

-- Location: LCCOMB_X58_Y38_N30
\U_CORE|U_ROM_CUR|Mux9~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux9~1_combout\ = (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(3) $ (!\U_CORE|U_CNT|idx\(5))))) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_CNT|idx\(0) & !\U_CORE|U_CNT|idx\(5))) # 
-- (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(0) & \U_CORE|U_CNT|idx\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(5),
	combout => \U_CORE|U_ROM_CUR|Mux9~1_combout\);

-- Location: LCCOMB_X57_Y38_N20
\U_CORE|U_ROM_CUR|Mux9~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux9~2_combout\ = (\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(1) $ (!\U_CORE|U_CNT|idx\(3))))) # (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_CNT|idx\(0))) # (!\U_CORE|U_CNT|idx\(3) & 
-- ((\U_CORE|U_CNT|idx\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(5),
	combout => \U_CORE|U_ROM_CUR|Mux9~2_combout\);

-- Location: LCCOMB_X57_Y38_N14
\U_CORE|U_ROM_CUR|Mux9~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux9~3_combout\ = (\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(4))) # (!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_ROM_CUR|Mux9~1_combout\)) # (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_ROM_CUR|Mux9~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_ROM_CUR|Mux9~1_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux9~2_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux9~3_combout\);

-- Location: LCCOMB_X58_Y38_N20
\U_CORE|U_ROM_CUR|Mux9~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux9~4_combout\ = (\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(0)) # (!\U_CORE|U_CNT|idx\(5))))) # (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(1) $ (((!\U_CORE|U_CNT|idx\(5) & \U_CORE|U_CNT|idx\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000110011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux9~4_combout\);

-- Location: LCCOMB_X57_Y38_N16
\U_CORE|U_ROM_CUR|Mux9~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux9~5_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_ROM_CUR|Mux9~3_combout\ & ((\U_CORE|U_ROM_CUR|Mux9~4_combout\))) # (!\U_CORE|U_ROM_CUR|Mux9~3_combout\ & (\U_CORE|U_ROM_CUR|Mux9~0_combout\)))) # (!\U_CORE|U_CNT|idx\(2) & 
-- (((\U_CORE|U_ROM_CUR|Mux9~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_ROM_CUR|Mux9~0_combout\,
	datac => \U_CORE|U_ROM_CUR|Mux9~3_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux9~4_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux9~5_combout\);

-- Location: LCCOMB_X57_Y38_N30
\U_CORE|U_ROM_CUR|DATA_OUT~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~20_combout\ = (\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_ROM_CUR|DATA_OUT~19_combout\) # ((\U_CORE|U_ROM_CUR|DATA_OUT~18_combout\)))) # (!\U_CORE|U_CNT|idx\(6) & (((\U_CORE|U_ROM_CUR|Mux9~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~19_combout\,
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~18_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux9~5_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~20_combout\);

-- Location: LCCOMB_X59_Y38_N8
\U_CORE|U_ROM_CUR|DATA_OUT~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~21_combout\ = (\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_CNT|idx\(3)) # ((\U_CORE|U_CNT|idx\(4)) # (\U_CORE|U_CNT|idx\(1))))) # (!\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(3)) # (\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(1),
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~21_combout\);

-- Location: LCCOMB_X59_Y38_N10
\U_CORE|U_ROM_CUR|DATA_OUT~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~23_combout\ = (\U_CORE|U_CNT|idx\(3) & (((!\U_CORE|U_CNT|idx\(4) & \U_CORE|U_CNT|idx\(1))) # (!\U_CORE|U_CNT|idx\(6)))) # (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(6),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~23_combout\);

-- Location: LCCOMB_X59_Y38_N26
\U_CORE|U_ROM_CUR|DATA_OUT~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~25_combout\ = (\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_ROM_CUR|DATA_OUT~23_combout\ & (\U_CORE|U_CNT|idx\(2) $ (\U_CORE|U_CNT|idx\(0))))) # (!\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_ROM_CUR|DATA_OUT~23_combout\ $ (((\U_CORE|U_CNT|idx\(2) 
-- & \U_CORE|U_CNT|idx\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~23_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~25_combout\);

-- Location: LCCOMB_X58_Y38_N22
\U_CORE|U_ROM_CUR|DATA_OUT~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~22_combout\ = (\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(3) & !\U_CORE|U_CNT|idx\(6))) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(3)) # (!\U_CORE|U_CNT|idx\(6))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(6),
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~22_combout\);

-- Location: LCCOMB_X59_Y38_N24
\U_CORE|U_ROM_CUR|DATA_OUT~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~24_combout\ = (\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(5)) # ((!\U_CORE|U_CNT|idx\(2) & \U_CORE|U_ROM_CUR|DATA_OUT~23_combout\)))) # (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(5) & 
-- ((\U_CORE|U_ROM_CUR|DATA_OUT~23_combout\))) # (!\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(2) & !\U_CORE|U_ROM_CUR|DATA_OUT~23_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~23_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~24_combout\);

-- Location: LCCOMB_X57_Y38_N0
\U_CORE|U_ROM_CUR|DATA_OUT~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~54_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~22_combout\ & ((\U_CORE|U_ROM_CUR|DATA_OUT~25_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~24_combout\)))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~22_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~24_combout\ 
-- & (\U_CORE|U_CNT|idx\(0) $ (!\U_CORE|U_ROM_CUR|DATA_OUT~25_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~22_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~25_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~24_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~54_combout\);

-- Location: LCCOMB_X57_Y38_N6
\U_CORE|U_ROM_CUR|DATA_OUT~55\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~55_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~54_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~21_combout\ $ (\U_CORE|U_CNT|idx\(0) $ (!\U_CORE|U_ROM_CUR|DATA_OUT~25_combout\)))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~54_combout\ & 
-- (\U_CORE|U_ROM_CUR|DATA_OUT~21_combout\ & (\U_CORE|U_CNT|idx\(0) & \U_CORE|U_ROM_CUR|DATA_OUT~25_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~21_combout\,
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~25_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~54_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~55_combout\);

-- Location: LCCOMB_X57_Y38_N10
\U_CORE|U_VER|MATCH~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|MATCH~6_combout\ = (\U_CORE|U_ROM_REF|DATA_OUT~33_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~55_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~36_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~20_combout\)))) # (!\U_CORE|U_ROM_REF|DATA_OUT~33_combout\ & 
-- (!\U_CORE|U_ROM_CUR|DATA_OUT~55_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~36_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~20_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|DATA_OUT~33_combout\,
	datab => \U_CORE|U_ROM_REF|DATA_OUT~36_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~20_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~55_combout\,
	combout => \U_CORE|U_VER|MATCH~6_combout\);

-- Location: LCCOMB_X57_Y36_N22
\U_CORE|U_VER|MATCH~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|MATCH~7_combout\ = (\U_CORE|U_VER|MATCH~5_combout\ & (\U_CORE|U_VER|MATCH~6_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~39_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_VER|MATCH~5_combout\,
	datab => \U_CORE|U_ROM_REF|DATA_OUT~39_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~17_combout\,
	datad => \U_CORE|U_VER|MATCH~6_combout\,
	combout => \U_CORE|U_VER|MATCH~7_combout\);

-- Location: LCCOMB_X56_Y38_N18
\U_CORE|U_ROM_REF|Mux7~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux7~3_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(5)))) # (!\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(0))))) # (!\U_CORE|U_RNG|ref_reg\(4) & (((!\U_CORE|U_RNG|ref_reg\(2) & 
-- \U_CORE|U_RNG|ref_reg\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(5),
	combout => \U_CORE|U_ROM_REF|Mux7~3_combout\);

-- Location: LCCOMB_X55_Y38_N6
\U_CORE|U_ROM_REF|Mux7~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux7~7_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (((\U_CORE|U_RNG|ref_reg\(4) & \U_CORE|U_RNG|ref_reg\(0))) # (!\U_CORE|U_RNG|ref_reg\(5)))) # (!\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(5),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux7~7_combout\);

-- Location: LCCOMB_X56_Y38_N4
\U_CORE|U_ROM_REF|Mux7~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux7~4_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(2) $ (!\U_CORE|U_RNG|ref_reg\(4))))) # (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(5) & ((!\U_CORE|U_RNG|ref_reg\(4)) # 
-- (!\U_CORE|U_RNG|ref_reg\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(5),
	combout => \U_CORE|U_ROM_REF|Mux7~4_combout\);

-- Location: LCCOMB_X56_Y38_N10
\U_CORE|U_ROM_REF|Mux7~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux7~5_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(4) & \U_CORE|U_RNG|ref_reg\(5))) # (!\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(4))))) # (!\U_CORE|U_RNG|ref_reg\(2) & 
-- (\U_CORE|U_RNG|ref_reg\(0) $ (((\U_CORE|U_RNG|ref_reg\(4)) # (\U_CORE|U_RNG|ref_reg\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010100010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(5),
	combout => \U_CORE|U_ROM_REF|Mux7~5_combout\);

-- Location: LCCOMB_X56_Y38_N28
\U_CORE|U_ROM_REF|Mux7~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux7~6_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(3)) # ((!\U_CORE|U_ROM_REF|Mux7~4_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_ROM_REF|Mux7~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001101110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_ROM_REF|Mux7~4_combout\,
	datad => \U_CORE|U_ROM_REF|Mux7~5_combout\,
	combout => \U_CORE|U_ROM_REF|Mux7~6_combout\);

-- Location: LCCOMB_X56_Y38_N30
\U_CORE|U_ROM_REF|Mux7~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux7~8_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_ROM_REF|Mux7~6_combout\ & ((\U_CORE|U_ROM_REF|Mux7~7_combout\))) # (!\U_CORE|U_ROM_REF|Mux7~6_combout\ & (\U_CORE|U_ROM_REF|Mux7~3_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(3) & 
-- (((\U_CORE|U_ROM_REF|Mux7~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datab => \U_CORE|U_ROM_REF|Mux7~3_combout\,
	datac => \U_CORE|U_ROM_REF|Mux7~7_combout\,
	datad => \U_CORE|U_ROM_REF|Mux7~6_combout\,
	combout => \U_CORE|U_ROM_REF|Mux7~8_combout\);

-- Location: LCCOMB_X54_Y36_N26
\U_CORE|U_ROM_REF|Mux7~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux7~2_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(2) & !\U_CORE|U_RNG|ref_reg\(1))) # (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(1)))))) # (!\U_CORE|U_RNG|ref_reg\(4) & 
-- (\U_CORE|U_RNG|ref_reg\(0) & ((!\U_CORE|U_RNG|ref_reg\(1)) # (!\U_CORE|U_RNG|ref_reg\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux7~2_combout\);

-- Location: LCCOMB_X55_Y36_N22
\U_CORE|U_ROM_REF|Mux7~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux7~1_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(2)))) # (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(1)) # (!\U_CORE|U_RNG|ref_reg\(2)))))) # (!\U_CORE|U_RNG|ref_reg\(4) & 
-- (((\U_CORE|U_RNG|ref_reg\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux7~1_combout\);

-- Location: LCCOMB_X54_Y36_N12
\U_CORE|U_ROM_REF|Mux7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux7~0_combout\ = (!\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(0) $ (\U_CORE|U_RNG|ref_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(0),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux7~0_combout\);

-- Location: LCCOMB_X55_Y36_N28
\U_CORE|U_ROM_REF|DATA_OUT~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~46_combout\ = (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_ROM_REF|Mux7~0_combout\))) # (!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_ROM_REF|Mux7~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|Mux7~1_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_ROM_REF|Mux7~0_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~46_combout\);

-- Location: LCCOMB_X55_Y36_N2
\U_CORE|U_ROM_REF|DATA_OUT~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~47_combout\ = (\U_CORE|U_ROM_REF|DATA_OUT~46_combout\) # ((!\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(3) & \U_CORE|U_ROM_REF|Mux7~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_ROM_REF|Mux7~2_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~46_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~47_combout\);

-- Location: LCCOMB_X56_Y36_N14
\U_CORE|U_ROM_REF|DATA_OUT~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~48_combout\ = (!\U_CORE|U_ROM_REF|LessThan0~0_combout\ & ((\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_ROM_REF|DATA_OUT~47_combout\))) # (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_ROM_REF|Mux7~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_ROM_REF|LessThan0~0_combout\,
	datac => \U_CORE|U_ROM_REF|Mux7~8_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~47_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~48_combout\);

-- Location: LCCOMB_X58_Y39_N24
\U_CORE|U_ROM_CUR|Mux7~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux7~3_combout\ = (\U_CORE|U_CNT|idx\(2) & (((\U_CORE|U_CNT|idx\(5) & \U_CORE|U_CNT|idx\(4))))) # (!\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(0))) # (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux7~3_combout\);

-- Location: LCCOMB_X58_Y39_N28
\U_CORE|U_ROM_CUR|Mux7~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux7~7_combout\ = (\U_CORE|U_CNT|idx\(2) & (((\U_CORE|U_CNT|idx\(0) & \U_CORE|U_CNT|idx\(4))) # (!\U_CORE|U_CNT|idx\(5)))) # (!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(0) & ((!\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101001001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux7~7_combout\);

-- Location: LCCOMB_X58_Y39_N30
\U_CORE|U_ROM_CUR|Mux7~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux7~4_combout\ = (\U_CORE|U_CNT|idx\(0) & (!\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_CNT|idx\(2) $ (!\U_CORE|U_CNT|idx\(4))))) # (!\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(5) & ((!\U_CORE|U_CNT|idx\(4)) # (!\U_CORE|U_CNT|idx\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100000110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux7~4_combout\);

-- Location: LCCOMB_X58_Y39_N16
\U_CORE|U_ROM_CUR|Mux7~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux7~5_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(5) & \U_CORE|U_CNT|idx\(4))) # (!\U_CORE|U_CNT|idx\(0) & ((!\U_CORE|U_CNT|idx\(4)))))) # (!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(0) $ 
-- (((\U_CORE|U_CNT|idx\(5)) # (\U_CORE|U_CNT|idx\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000100110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(5),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux7~5_combout\);

-- Location: LCCOMB_X58_Y39_N18
\U_CORE|U_ROM_CUR|Mux7~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux7~6_combout\ = (\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(3)) # ((!\U_CORE|U_ROM_CUR|Mux7~4_combout\)))) # (!\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux7~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001101110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_ROM_CUR|Mux7~4_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux7~5_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux7~6_combout\);

-- Location: LCCOMB_X58_Y39_N26
\U_CORE|U_ROM_CUR|Mux7~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux7~8_combout\ = (\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux7~6_combout\ & ((\U_CORE|U_ROM_CUR|Mux7~7_combout\))) # (!\U_CORE|U_ROM_CUR|Mux7~6_combout\ & (\U_CORE|U_ROM_CUR|Mux7~3_combout\)))) # (!\U_CORE|U_CNT|idx\(3) & 
-- (((\U_CORE|U_ROM_CUR|Mux7~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_ROM_CUR|Mux7~3_combout\,
	datac => \U_CORE|U_ROM_CUR|Mux7~7_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux7~6_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux7~8_combout\);

-- Location: LCCOMB_X58_Y39_N4
\U_CORE|U_ROM_CUR|Mux7~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux7~1_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(0)) # ((\U_CORE|U_CNT|idx\(1)) # (!\U_CORE|U_CNT|idx\(4))))) # (!\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux7~1_combout\);

-- Location: LCCOMB_X58_Y39_N2
\U_CORE|U_ROM_CUR|Mux7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux7~0_combout\ = (\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(1) & !\U_CORE|U_CNT|idx\(4))) # (!\U_CORE|U_CNT|idx\(2) & ((!\U_CORE|U_CNT|idx\(4)) # (!\U_CORE|U_CNT|idx\(1)))))) # (!\U_CORE|U_CNT|idx\(0) & 
-- (((\U_CORE|U_CNT|idx\(1) & \U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(0),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux7~0_combout\);

-- Location: LCCOMB_X58_Y39_N22
\U_CORE|U_ROM_CUR|DATA_OUT~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~26_combout\ = (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux7~0_combout\))) # (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_ROM_CUR|Mux7~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_ROM_CUR|Mux7~1_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux7~0_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~26_combout\);

-- Location: LCCOMB_X58_Y39_N0
\U_CORE|U_ROM_CUR|Mux7~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux7~2_combout\ = (!\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(1) $ (\U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(4),
	combout => \U_CORE|U_ROM_CUR|Mux7~2_combout\);

-- Location: LCCOMB_X58_Y39_N6
\U_CORE|U_ROM_CUR|DATA_OUT~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~27_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~26_combout\) # ((!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(5) & \U_CORE|U_ROM_CUR|Mux7~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~26_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux7~2_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~27_combout\);

-- Location: LCCOMB_X58_Y39_N8
\U_CORE|U_ROM_CUR|DATA_OUT~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~28_combout\ = (!\U_CORE|U_ROM_CUR|LessThan0~0_combout\ & ((\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_ROM_CUR|DATA_OUT~27_combout\))) # (!\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_ROM_CUR|Mux7~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_ROM_CUR|LessThan0~0_combout\,
	datac => \U_CORE|U_ROM_CUR|Mux7~8_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~27_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~28_combout\);

-- Location: LCCOMB_X60_Y36_N14
\U_CORE|U_ROM_CUR|Mux1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux1~2_combout\ = (\U_CORE|U_CNT|idx\(3)) # ((\U_CORE|U_CNT|idx\(4)) # (\U_CORE|U_CNT|idx\(1) $ (\U_CORE|U_CNT|idx\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux1~2_combout\);

-- Location: LCCOMB_X60_Y36_N8
\U_CORE|U_ROM_CUR|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux1~0_combout\ = (\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(0))))) # (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(4) $ (\U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010011001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux1~0_combout\);

-- Location: LCCOMB_X60_Y36_N10
\U_CORE|U_ROM_CUR|Mux1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux1~1_combout\ = (\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(1))) # (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(0)))))) # (!\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_CNT|idx\(1) & ((!\U_CORE|U_CNT|idx\(0)))) # 
-- (!\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(4) & \U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101101100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux1~1_combout\);

-- Location: LCCOMB_X60_Y36_N20
\U_CORE|U_ROM_CUR|DATA_OUT~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~46_combout\ = (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_ROM_CUR|Mux1~0_combout\)) # (!\U_CORE|U_CNT|idx\(2) & ((!\U_CORE|U_ROM_CUR|Mux1~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_ROM_CUR|Mux1~0_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux1~1_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~46_combout\);

-- Location: LCCOMB_X60_Y36_N24
\U_CORE|U_ROM_CUR|DATA_OUT~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~47_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~46_combout\) # ((!\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(5) & !\U_CORE|U_ROM_CUR|Mux1~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_ROM_CUR|Mux1~2_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~46_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~47_combout\);

-- Location: LCCOMB_X61_Y36_N12
\U_CORE|U_ROM_CUR|Mux1~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux1~7_combout\ = (\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(2)))) # (!\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(1) & !\U_CORE|U_CNT|idx\(2))))) # (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(0) $ 
-- (((!\U_CORE|U_CNT|idx\(1) & \U_CORE|U_CNT|idx\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100101001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux1~7_combout\);

-- Location: LCCOMB_X61_Y36_N4
\U_CORE|U_ROM_CUR|Mux1~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux1~3_combout\ = (\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(2)))) # (!\U_CORE|U_CNT|idx\(0) & (!\U_CORE|U_CNT|idx\(3))))) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(2)) # ((\U_CORE|U_CNT|idx\(3) & 
-- \U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011100100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux1~3_combout\);

-- Location: LCCOMB_X61_Y36_N30
\U_CORE|U_ROM_CUR|Mux1~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux1~4_combout\ = (\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(2)))) # (!\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(2) $ (((\U_CORE|U_CNT|idx\(1)) # (\U_CORE|U_CNT|idx\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010110010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(2),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux1~4_combout\);

-- Location: LCCOMB_X61_Y36_N16
\U_CORE|U_ROM_CUR|Mux1~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux1~5_combout\ = (\U_CORE|U_CNT|idx\(0) & (((!\U_CORE|U_CNT|idx\(2))))) # (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1)) # ((!\U_CORE|U_CNT|idx\(3) & \U_CORE|U_CNT|idx\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux1~5_combout\);

-- Location: LCCOMB_X61_Y36_N18
\U_CORE|U_ROM_CUR|Mux1~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux1~6_combout\ = (\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(5)) # ((\U_CORE|U_ROM_CUR|Mux1~4_combout\)))) # (!\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(5) & ((!\U_CORE|U_ROM_CUR|Mux1~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010111001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_ROM_CUR|Mux1~4_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux1~5_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux1~6_combout\);

-- Location: LCCOMB_X61_Y36_N6
\U_CORE|U_ROM_CUR|Mux1~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux1~8_combout\ = (\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_ROM_CUR|Mux1~6_combout\ & (\U_CORE|U_ROM_CUR|Mux1~7_combout\)) # (!\U_CORE|U_ROM_CUR|Mux1~6_combout\ & ((!\U_CORE|U_ROM_CUR|Mux1~3_combout\))))) # (!\U_CORE|U_CNT|idx\(5) & 
-- (((\U_CORE|U_ROM_CUR|Mux1~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|Mux1~7_combout\,
	datab => \U_CORE|U_CNT|idx\(5),
	datac => \U_CORE|U_ROM_CUR|Mux1~3_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux1~6_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux1~8_combout\);

-- Location: LCCOMB_X56_Y36_N22
\U_CORE|U_ROM_CUR|DATA_OUT~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~48_combout\ = (!\U_CORE|U_ROM_CUR|LessThan0~0_combout\ & ((\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_ROM_CUR|DATA_OUT~47_combout\)) # (!\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_ROM_CUR|Mux1~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_ROM_CUR|LessThan0~0_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~47_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux1~8_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~48_combout\);

-- Location: LCCOMB_X57_Y37_N8
\U_CORE|U_ROM_CUR|Mux5~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux5~2_combout\ = (\U_CORE|U_CNT|idx\(2)) # ((\U_CORE|U_CNT|idx\(3)) # (\U_CORE|U_CNT|idx\(0) $ (\U_CORE|U_CNT|idx\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(1),
	combout => \U_CORE|U_ROM_CUR|Mux5~2_combout\);

-- Location: LCCOMB_X57_Y37_N26
\U_CORE|U_ROM_CUR|Mux5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux5~0_combout\ = (\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(2) $ (\U_CORE|U_CNT|idx\(0))))) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(3))) # (!\U_CORE|U_CNT|idx\(2) & 
-- ((\U_CORE|U_CNT|idx\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010100101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux5~0_combout\);

-- Location: LCCOMB_X57_Y37_N12
\U_CORE|U_ROM_CUR|Mux5~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux5~1_combout\ = (\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1)) # (!\U_CORE|U_CNT|idx\(3))))) # (!\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(3)) # (\U_CORE|U_CNT|idx\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(2),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux5~1_combout\);

-- Location: LCCOMB_X57_Y37_N10
\U_CORE|U_ROM_CUR|DATA_OUT~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~32_combout\ = (!\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_ROM_CUR|Mux5~0_combout\)) # (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_ROM_CUR|Mux5~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_ROM_CUR|Mux5~0_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux5~1_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~32_combout\);

-- Location: LCCOMB_X57_Y37_N30
\U_CORE|U_ROM_CUR|DATA_OUT~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~33_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~32_combout\) # ((\U_CORE|U_CNT|idx\(6) & (!\U_CORE|U_CNT|idx\(4) & !\U_CORE|U_ROM_CUR|Mux5~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_ROM_CUR|Mux5~2_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~32_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~33_combout\);

-- Location: LCCOMB_X57_Y35_N4
\U_CORE|U_ROM_CUR|Mux5~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux5~7_combout\ = (\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_CNT|idx\(2))))) # (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(6) $ (!\U_CORE|U_CNT|idx\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux5~7_combout\);

-- Location: LCCOMB_X57_Y35_N8
\U_CORE|U_ROM_CUR|Mux5~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux5~3_combout\ = (\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(6) & (!\U_CORE|U_CNT|idx\(3) & !\U_CORE|U_CNT|idx\(2)))) # (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(3) $ (((\U_CORE|U_CNT|idx\(6)) # (\U_CORE|U_CNT|idx\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_CNT|idx\(3),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux5~3_combout\);

-- Location: LCCOMB_X57_Y35_N30
\U_CORE|U_ROM_CUR|Mux5~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux5~4_combout\ = (\U_CORE|U_CNT|idx\(2) & (((!\U_CORE|U_CNT|idx\(6))))) # (!\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_CNT|idx\(6),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux5~4_combout\);

-- Location: LCCOMB_X57_Y35_N12
\U_CORE|U_ROM_CUR|Mux5~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux5~5_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(4) & ((\U_CORE|U_CNT|idx\(3)))) # (!\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(6) & !\U_CORE|U_CNT|idx\(3))))) # (!\U_CORE|U_CNT|idx\(2) & (((\U_CORE|U_CNT|idx\(6) & 
-- \U_CORE|U_CNT|idx\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(2),
	datac => \U_CORE|U_CNT|idx\(6),
	datad => \U_CORE|U_CNT|idx\(3),
	combout => \U_CORE|U_ROM_CUR|Mux5~5_combout\);

-- Location: LCCOMB_X57_Y35_N10
\U_CORE|U_ROM_CUR|Mux5~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux5~6_combout\ = (\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(1))) # (!\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_ROM_CUR|Mux5~4_combout\)) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_ROM_CUR|Mux5~5_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110110001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_ROM_CUR|Mux5~4_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux5~5_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux5~6_combout\);

-- Location: LCCOMB_X57_Y35_N6
\U_CORE|U_ROM_CUR|Mux5~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux5~8_combout\ = (\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_ROM_CUR|Mux5~6_combout\ & (\U_CORE|U_ROM_CUR|Mux5~7_combout\)) # (!\U_CORE|U_ROM_CUR|Mux5~6_combout\ & ((\U_CORE|U_ROM_CUR|Mux5~3_combout\))))) # (!\U_CORE|U_CNT|idx\(0) & 
-- (((\U_CORE|U_ROM_CUR|Mux5~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_ROM_CUR|Mux5~7_combout\,
	datac => \U_CORE|U_ROM_CUR|Mux5~3_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux5~6_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux5~8_combout\);

-- Location: LCCOMB_X56_Y36_N24
\U_CORE|U_ROM_CUR|DATA_OUT~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~34_combout\ = (!\U_CORE|U_ROM_CUR|LessThan0~0_combout\ & ((\U_CORE|U_CNT|idx\(5) & (\U_CORE|U_ROM_CUR|DATA_OUT~33_combout\)) # (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_ROM_CUR|Mux5~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_ROM_CUR|LessThan0~0_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~33_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux5~8_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~34_combout\);

-- Location: LCCOMB_X56_Y37_N12
\U_CORE|U_ROM_REF|Mux5~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux5~2_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(0) $ (\U_CORE|U_RNG|ref_reg\(2))))) # (!\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(3)))) # 
-- (!\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101001001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux5~2_combout\);

-- Location: LCCOMB_X56_Y37_N14
\U_CORE|U_ROM_REF|Mux5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux5~0_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(1)) # (!\U_CORE|U_RNG|ref_reg\(3))))) # (!\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(1)) # 
-- (\U_CORE|U_RNG|ref_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux5~0_combout\);

-- Location: LCCOMB_X56_Y37_N16
\U_CORE|U_ROM_REF|Mux5~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux5~1_combout\ = (\U_CORE|U_RNG|ref_reg\(3)) # ((\U_CORE|U_RNG|ref_reg\(2)) # (\U_CORE|U_RNG|ref_reg\(1) $ (\U_CORE|U_RNG|ref_reg\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux5~1_combout\);

-- Location: LCCOMB_X56_Y37_N18
\U_CORE|U_ROM_REF|DATA_OUT~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~43_combout\ = (!\U_CORE|U_RNG|ref_reg\(4) & ((\U_CORE|U_RNG|ref_reg\(6) & ((!\U_CORE|U_ROM_REF|Mux5~1_combout\))) # (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_ROM_REF|Mux5~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000001010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(4),
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_ROM_REF|Mux5~0_combout\,
	datad => \U_CORE|U_ROM_REF|Mux5~1_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~43_combout\);

-- Location: LCCOMB_X56_Y37_N30
\U_CORE|U_ROM_REF|DATA_OUT~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~44_combout\ = (\U_CORE|U_ROM_REF|DATA_OUT~43_combout\) # ((\U_CORE|U_ROM_REF|Mux5~2_combout\ & (!\U_CORE|U_RNG|ref_reg\(6) & \U_CORE|U_RNG|ref_reg\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|Mux5~2_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(6),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_ROM_REF|DATA_OUT~43_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~44_combout\);

-- Location: LCCOMB_X55_Y37_N0
\U_CORE|U_ROM_REF|Mux5~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux5~3_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & (!\U_CORE|U_RNG|ref_reg\(6) & (!\U_CORE|U_RNG|ref_reg\(2) & !\U_CORE|U_RNG|ref_reg\(4)))) # (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(4) $ (((\U_CORE|U_RNG|ref_reg\(6)) # 
-- (\U_CORE|U_RNG|ref_reg\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux5~3_combout\);

-- Location: LCCOMB_X55_Y37_N28
\U_CORE|U_ROM_REF|Mux5~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux5~7_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & (!\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_RNG|ref_reg\(2))))) # (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(6) $ (!\U_CORE|U_RNG|ref_reg\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000010000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux5~7_combout\);

-- Location: LCCOMB_X55_Y37_N8
\U_CORE|U_ROM_REF|Mux5~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux5~4_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(6))) # (!\U_CORE|U_RNG|ref_reg\(2) & (((\U_CORE|U_RNG|ref_reg\(3) & !\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux5~4_combout\);

-- Location: LCCOMB_X54_Y37_N18
\U_CORE|U_ROM_REF|Mux5~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux5~5_combout\ = (\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(4)) # (!\U_CORE|U_RNG|ref_reg\(2))))) # (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(3) $ 
-- (!\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_RNG|ref_reg\(2),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux5~5_combout\);

-- Location: LCCOMB_X55_Y37_N6
\U_CORE|U_ROM_REF|Mux5~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux5~6_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(0)) # ((!\U_CORE|U_ROM_REF|Mux5~4_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_ROM_REF|Mux5~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001101110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_ROM_REF|Mux5~4_combout\,
	datad => \U_CORE|U_ROM_REF|Mux5~5_combout\,
	combout => \U_CORE|U_ROM_REF|Mux5~6_combout\);

-- Location: LCCOMB_X55_Y37_N26
\U_CORE|U_ROM_REF|Mux5~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux5~8_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_ROM_REF|Mux5~6_combout\ & ((\U_CORE|U_ROM_REF|Mux5~7_combout\))) # (!\U_CORE|U_ROM_REF|Mux5~6_combout\ & (\U_CORE|U_ROM_REF|Mux5~3_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(0) & 
-- (((\U_CORE|U_ROM_REF|Mux5~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_ROM_REF|Mux5~3_combout\,
	datac => \U_CORE|U_ROM_REF|Mux5~7_combout\,
	datad => \U_CORE|U_ROM_REF|Mux5~6_combout\,
	combout => \U_CORE|U_ROM_REF|Mux5~8_combout\);

-- Location: LCCOMB_X56_Y36_N30
\U_CORE|U_ROM_REF|DATA_OUT~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~45_combout\ = (!\U_CORE|U_ROM_REF|LessThan0~0_combout\ & ((\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_ROM_REF|DATA_OUT~44_combout\)) # (!\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_ROM_REF|Mux5~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_ROM_REF|LessThan0~0_combout\,
	datac => \U_CORE|U_ROM_REF|DATA_OUT~44_combout\,
	datad => \U_CORE|U_ROM_REF|Mux5~8_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~45_combout\);

-- Location: LCCOMB_X56_Y36_N8
\U_CORE|U_ROM_REF|Mux1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux1~2_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_RNG|ref_reg\(0) $ (\U_CORE|U_RNG|ref_reg\(4))))) # (!\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(3),
	combout => \U_CORE|U_ROM_REF|Mux1~2_combout\);

-- Location: LCCOMB_X56_Y38_N26
\U_CORE|U_ROM_REF|Mux1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux1~1_combout\ = (\U_CORE|U_RNG|ref_reg\(3)) # ((\U_CORE|U_RNG|ref_reg\(4)) # (\U_CORE|U_RNG|ref_reg\(0) $ (\U_CORE|U_RNG|ref_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux1~1_combout\);

-- Location: LCCOMB_X56_Y38_N20
\U_CORE|U_ROM_REF|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux1~0_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(4) & ((!\U_CORE|U_RNG|ref_reg\(1)))) # (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(0))))) # (!\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(0) & 
-- (!\U_CORE|U_RNG|ref_reg\(4) & !\U_CORE|U_RNG|ref_reg\(1))) # (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100110101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(3),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(4),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux1~0_combout\);

-- Location: LCCOMB_X56_Y38_N8
\U_CORE|U_ROM_REF|DATA_OUT~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~40_combout\ = (!\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(5) & (!\U_CORE|U_ROM_REF|Mux1~1_combout\)) # (!\U_CORE|U_RNG|ref_reg\(5) & ((!\U_CORE|U_ROM_REF|Mux1~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_ROM_REF|Mux1~1_combout\,
	datad => \U_CORE|U_ROM_REF|Mux1~0_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~40_combout\);

-- Location: LCCOMB_X56_Y36_N26
\U_CORE|U_ROM_REF|DATA_OUT~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~41_combout\ = (\U_CORE|U_ROM_REF|DATA_OUT~40_combout\) # ((\U_CORE|U_RNG|ref_reg\(2) & (!\U_CORE|U_RNG|ref_reg\(5) & \U_CORE|U_ROM_REF|Mux1~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_ROM_REF|Mux1~2_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~40_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~41_combout\);

-- Location: LCCOMB_X55_Y35_N14
\U_CORE|U_ROM_REF|Mux1~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux1~7_combout\ = (\U_CORE|U_RNG|ref_reg\(3) & ((\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(2)))) # (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(1) & !\U_CORE|U_RNG|ref_reg\(2))))) # (!\U_CORE|U_RNG|ref_reg\(3) & 
-- (\U_CORE|U_RNG|ref_reg\(0) $ (((!\U_CORE|U_RNG|ref_reg\(1) & \U_CORE|U_RNG|ref_reg\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100100101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux1~7_combout\);

-- Location: LCCOMB_X55_Y35_N30
\U_CORE|U_ROM_REF|Mux1~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux1~3_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(2)))) # (!\U_CORE|U_RNG|ref_reg\(0) & (!\U_CORE|U_RNG|ref_reg\(3))))) # (!\U_CORE|U_RNG|ref_reg\(1) & ((\U_CORE|U_RNG|ref_reg\(2)) # 
-- ((\U_CORE|U_RNG|ref_reg\(0) & \U_CORE|U_RNG|ref_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111101000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(2),
	combout => \U_CORE|U_ROM_REF|Mux1~3_combout\);

-- Location: LCCOMB_X55_Y35_N4
\U_CORE|U_ROM_REF|Mux1~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux1~4_combout\ = (\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(2) $ (((!\U_CORE|U_RNG|ref_reg\(0)))))) # (!\U_CORE|U_RNG|ref_reg\(1) & (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(2) $ (\U_CORE|U_RNG|ref_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(0),
	combout => \U_CORE|U_ROM_REF|Mux1~4_combout\);

-- Location: LCCOMB_X55_Y35_N18
\U_CORE|U_ROM_REF|Mux1~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux1~5_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (((!\U_CORE|U_RNG|ref_reg\(2))))) # (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(1)) # ((\U_CORE|U_RNG|ref_reg\(2) & !\U_CORE|U_RNG|ref_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001110101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(0),
	combout => \U_CORE|U_ROM_REF|Mux1~5_combout\);

-- Location: LCCOMB_X55_Y35_N16
\U_CORE|U_ROM_REF|Mux1~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux1~6_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_RNG|ref_reg\(4))) # (!\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_ROM_REF|Mux1~4_combout\)) # (!\U_CORE|U_RNG|ref_reg\(4) & 
-- ((!\U_CORE|U_ROM_REF|Mux1~5_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_ROM_REF|Mux1~4_combout\,
	datad => \U_CORE|U_ROM_REF|Mux1~5_combout\,
	combout => \U_CORE|U_ROM_REF|Mux1~6_combout\);

-- Location: LCCOMB_X55_Y35_N24
\U_CORE|U_ROM_REF|Mux1~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux1~8_combout\ = (\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_ROM_REF|Mux1~6_combout\ & (\U_CORE|U_ROM_REF|Mux1~7_combout\)) # (!\U_CORE|U_ROM_REF|Mux1~6_combout\ & ((!\U_CORE|U_ROM_REF|Mux1~3_combout\))))) # (!\U_CORE|U_RNG|ref_reg\(5) & 
-- (((\U_CORE|U_ROM_REF|Mux1~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(5),
	datab => \U_CORE|U_ROM_REF|Mux1~7_combout\,
	datac => \U_CORE|U_ROM_REF|Mux1~3_combout\,
	datad => \U_CORE|U_ROM_REF|Mux1~6_combout\,
	combout => \U_CORE|U_ROM_REF|Mux1~8_combout\);

-- Location: LCCOMB_X56_Y36_N28
\U_CORE|U_ROM_REF|DATA_OUT~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~42_combout\ = (!\U_CORE|U_ROM_REF|LessThan0~0_combout\ & ((\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_ROM_REF|DATA_OUT~41_combout\)) # (!\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_ROM_REF|Mux1~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_ROM_REF|LessThan0~0_combout\,
	datac => \U_CORE|U_ROM_REF|DATA_OUT~41_combout\,
	datad => \U_CORE|U_ROM_REF|Mux1~8_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~42_combout\);

-- Location: LCCOMB_X56_Y36_N0
\U_CORE|U_VER|MATCH~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|MATCH~8_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~48_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~42_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~34_combout\ $ (!\U_CORE|U_ROM_REF|DATA_OUT~45_combout\)))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~48_combout\ & 
-- (!\U_CORE|U_ROM_REF|DATA_OUT~42_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~34_combout\ $ (!\U_CORE|U_ROM_REF|DATA_OUT~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~48_combout\,
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~34_combout\,
	datac => \U_CORE|U_ROM_REF|DATA_OUT~45_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~42_combout\,
	combout => \U_CORE|U_VER|MATCH~8_combout\);

-- Location: LCCOMB_X55_Y36_N4
\U_CORE|U_ROM_REF|DATA_OUT~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~50_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(3) $ (((\U_CORE|U_RNG|ref_reg\(1)) # (!\U_CORE|U_RNG|ref_reg\(0)))))) # (!\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(1) & 
-- !\U_CORE|U_RNG|ref_reg\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(3),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~50_combout\);

-- Location: LCCOMB_X54_Y36_N30
\U_CORE|U_ROM_REF|DATA_OUT~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~49_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(2) $ (\U_CORE|U_RNG|ref_reg\(1) $ (!\U_CORE|U_RNG|ref_reg\(3))))) # (!\U_CORE|U_RNG|ref_reg\(0) & ((\U_CORE|U_RNG|ref_reg\(1)) # ((\U_CORE|U_RNG|ref_reg\(2) & 
-- !\U_CORE|U_RNG|ref_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100111001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(1),
	datac => \U_CORE|U_RNG|ref_reg\(3),
	datad => \U_CORE|U_RNG|ref_reg\(0),
	combout => \U_CORE|U_ROM_REF|DATA_OUT~49_combout\);

-- Location: LCCOMB_X55_Y36_N18
\U_CORE|U_ROM_REF|DATA_OUT~51\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|DATA_OUT~51_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & (!\U_CORE|U_RNG|ref_reg\(6) & (\U_CORE|U_ROM_REF|DATA_OUT~50_combout\ & \U_CORE|U_ROM_REF|DATA_OUT~49_combout\))) # (!\U_CORE|U_RNG|ref_reg\(4) & 
-- (!\U_CORE|U_ROM_REF|DATA_OUT~49_combout\ & (\U_CORE|U_RNG|ref_reg\(6) $ (!\U_CORE|U_ROM_REF|DATA_OUT~50_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_ROM_REF|DATA_OUT~50_combout\,
	datad => \U_CORE|U_ROM_REF|DATA_OUT~49_combout\,
	combout => \U_CORE|U_ROM_REF|DATA_OUT~51_combout\);

-- Location: LCCOMB_X60_Y36_N18
\U_CORE|U_ROM_CUR|Mux6~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux6~6_combout\ = (\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|idx\(3) $ (((\U_CORE|U_CNT|idx\(1)) # (!\U_CORE|U_CNT|idx\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux6~6_combout\);

-- Location: LCCOMB_X61_Y36_N2
\U_CORE|U_ROM_CUR|Mux6~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux6~7_combout\ = (\U_CORE|U_CNT|idx\(3) & (\U_CORE|U_CNT|idx\(1) $ (((\U_CORE|U_CNT|idx\(0) & \U_CORE|U_CNT|idx\(2)))))) # (!\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_CNT|idx\(1)) # (\U_CORE|U_CNT|idx\(0) $ (\U_CORE|U_CNT|idx\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110111011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(3),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(0),
	datad => \U_CORE|U_CNT|idx\(2),
	combout => \U_CORE|U_ROM_CUR|Mux6~7_combout\);

-- Location: LCCOMB_X60_Y36_N16
\U_CORE|U_ROM_CUR|DATA_OUT~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~29_combout\ = (!\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_ROM_CUR|Mux6~6_combout\)) # (!\U_CORE|U_CNT|idx\(4) & ((!\U_CORE|U_ROM_CUR|Mux6~7_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(6),
	datab => \U_CORE|U_ROM_CUR|Mux6~6_combout\,
	datac => \U_CORE|U_CNT|idx\(4),
	datad => \U_CORE|U_ROM_CUR|Mux6~7_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~29_combout\);

-- Location: LCCOMB_X59_Y37_N8
\U_CORE|U_ROM_CUR|DATA_OUT~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~30_combout\ = (\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(6) & \U_CORE|U_ROM_CUR|Mux4~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(6),
	datad => \U_CORE|U_ROM_CUR|Mux4~0_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~30_combout\);

-- Location: LCCOMB_X59_Y36_N12
\U_CORE|U_ROM_CUR|Mux6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux6~0_combout\ = (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(0) $ (\U_CORE|U_CNT|idx\(1) $ (\U_CORE|U_CNT|idx\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000100010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(0),
	datab => \U_CORE|U_CNT|idx\(4),
	datac => \U_CORE|U_CNT|idx\(1),
	datad => \U_CORE|U_CNT|idx\(6),
	combout => \U_CORE|U_ROM_CUR|Mux6~0_combout\);

-- Location: LCCOMB_X60_Y36_N30
\U_CORE|U_ROM_CUR|Mux6~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux6~4_combout\ = (\U_CORE|U_CNT|idx\(4) & (((\U_CORE|U_CNT|idx\(6) & !\U_CORE|U_CNT|idx\(0))) # (!\U_CORE|U_CNT|idx\(1)))) # (!\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|idx\(1) & (\U_CORE|U_CNT|idx\(6) $ (!\U_CORE|U_CNT|idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001010100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(6),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux6~4_combout\);

-- Location: LCCOMB_X60_Y36_N4
\U_CORE|U_ROM_CUR|Mux6~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux6~1_combout\ = (\U_CORE|U_CNT|idx\(0) & ((\U_CORE|U_CNT|idx\(1) $ (\U_CORE|U_CNT|idx\(6))))) # (!\U_CORE|U_CNT|idx\(0) & (\U_CORE|U_CNT|idx\(4) $ (((!\U_CORE|U_CNT|idx\(1) & \U_CORE|U_CNT|idx\(6))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110010011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(6),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux6~1_combout\);

-- Location: LCCOMB_X60_Y36_N2
\U_CORE|U_ROM_CUR|Mux6~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux6~2_combout\ = (\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|idx\(1) & \U_CORE|U_CNT|idx\(0))) # (!\U_CORE|U_CNT|idx\(4) & ((!\U_CORE|U_CNT|idx\(0)))))) # (!\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_CNT|idx\(1) & 
-- ((!\U_CORE|U_CNT|idx\(0)) # (!\U_CORE|U_CNT|idx\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010001011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(4),
	datab => \U_CORE|U_CNT|idx\(1),
	datac => \U_CORE|U_CNT|idx\(6),
	datad => \U_CORE|U_CNT|idx\(0),
	combout => \U_CORE|U_ROM_CUR|Mux6~2_combout\);

-- Location: LCCOMB_X60_Y36_N12
\U_CORE|U_ROM_CUR|Mux6~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux6~3_combout\ = (\U_CORE|U_CNT|idx\(2) & ((\U_CORE|U_CNT|idx\(3)) # ((\U_CORE|U_ROM_CUR|Mux6~1_combout\)))) # (!\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux6~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_ROM_CUR|Mux6~1_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux6~2_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux6~3_combout\);

-- Location: LCCOMB_X60_Y36_N0
\U_CORE|U_ROM_CUR|Mux6~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|Mux6~5_combout\ = (\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_ROM_CUR|Mux6~3_combout\ & ((\U_CORE|U_ROM_CUR|Mux6~4_combout\))) # (!\U_CORE|U_ROM_CUR|Mux6~3_combout\ & (\U_CORE|U_ROM_CUR|Mux6~0_combout\)))) # (!\U_CORE|U_CNT|idx\(3) & 
-- (((\U_CORE|U_ROM_CUR|Mux6~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|Mux6~0_combout\,
	datab => \U_CORE|U_CNT|idx\(3),
	datac => \U_CORE|U_ROM_CUR|Mux6~4_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux6~3_combout\,
	combout => \U_CORE|U_ROM_CUR|Mux6~5_combout\);

-- Location: LCCOMB_X60_Y36_N22
\U_CORE|U_ROM_CUR|DATA_OUT~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_CUR|DATA_OUT~31_combout\ = (\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_ROM_CUR|DATA_OUT~29_combout\) # ((\U_CORE|U_ROM_CUR|DATA_OUT~30_combout\)))) # (!\U_CORE|U_CNT|idx\(5) & (((\U_CORE|U_ROM_CUR|Mux6~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~29_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~30_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux6~5_combout\,
	combout => \U_CORE|U_ROM_CUR|DATA_OUT~31_combout\);

-- Location: LCCOMB_X60_Y36_N6
\U_CORE|U_ROM_REF|Mux6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux6~0_combout\ = (\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(1) $ ((\U_CORE|U_RNG|ref_reg\(6))))) # (!\U_CORE|U_RNG|ref_reg\(0) & (\U_CORE|U_RNG|ref_reg\(4) $ (((!\U_CORE|U_RNG|ref_reg\(1) & \U_CORE|U_RNG|ref_reg\(6))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101101011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(1),
	datab => \U_CORE|U_RNG|ref_reg\(0),
	datac => \U_CORE|U_RNG|ref_reg\(6),
	datad => \U_CORE|U_RNG|ref_reg\(4),
	combout => \U_CORE|U_ROM_REF|Mux6~0_combout\);

-- Location: LCCOMB_X60_Y37_N4
\U_CORE|U_ROM_REF|Mux6~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux6~4_combout\ = (\U_CORE|U_RNG|ref_reg\(4) & (((!\U_CORE|U_RNG|ref_reg\(0) & \U_CORE|U_RNG|ref_reg\(6))) # (!\U_CORE|U_RNG|ref_reg\(1)))) # (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(1) & (\U_CORE|U_RNG|ref_reg\(0) $ 
-- (!\U_CORE|U_RNG|ref_reg\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(0),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(6),
	datad => \U_CORE|U_RNG|ref_reg\(1),
	combout => \U_CORE|U_ROM_REF|Mux6~4_combout\);

-- Location: LCCOMB_X54_Y36_N4
\U_CORE|U_ROM_REF|Mux6~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux6~1_combout\ = (!\U_CORE|U_RNG|ref_reg\(4) & (\U_CORE|U_RNG|ref_reg\(6) $ (\U_CORE|U_RNG|ref_reg\(1) $ (\U_CORE|U_RNG|ref_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000100010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(0),
	combout => \U_CORE|U_ROM_REF|Mux6~1_combout\);

-- Location: LCCOMB_X54_Y36_N10
\U_CORE|U_ROM_REF|Mux6~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux6~2_combout\ = (\U_CORE|U_RNG|ref_reg\(6) & ((\U_CORE|U_RNG|ref_reg\(4) & (!\U_CORE|U_RNG|ref_reg\(1) & \U_CORE|U_RNG|ref_reg\(0))) # (!\U_CORE|U_RNG|ref_reg\(4) & ((!\U_CORE|U_RNG|ref_reg\(0)))))) # (!\U_CORE|U_RNG|ref_reg\(6) & 
-- (\U_CORE|U_RNG|ref_reg\(1) & ((!\U_CORE|U_RNG|ref_reg\(0)) # (!\U_CORE|U_RNG|ref_reg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100001110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(6),
	datab => \U_CORE|U_RNG|ref_reg\(4),
	datac => \U_CORE|U_RNG|ref_reg\(1),
	datad => \U_CORE|U_RNG|ref_reg\(0),
	combout => \U_CORE|U_ROM_REF|Mux6~2_combout\);

-- Location: LCCOMB_X54_Y36_N24
\U_CORE|U_ROM_REF|Mux6~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux6~3_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & (\U_CORE|U_RNG|ref_reg\(3))) # (!\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_RNG|ref_reg\(3) & (\U_CORE|U_ROM_REF|Mux6~1_combout\)) # (!\U_CORE|U_RNG|ref_reg\(3) & 
-- ((\U_CORE|U_ROM_REF|Mux6~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_RNG|ref_reg\(2),
	datab => \U_CORE|U_RNG|ref_reg\(3),
	datac => \U_CORE|U_ROM_REF|Mux6~1_combout\,
	datad => \U_CORE|U_ROM_REF|Mux6~2_combout\,
	combout => \U_CORE|U_ROM_REF|Mux6~3_combout\);

-- Location: LCCOMB_X60_Y36_N28
\U_CORE|U_ROM_REF|Mux6~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_ROM_REF|Mux6~5_combout\ = (\U_CORE|U_RNG|ref_reg\(2) & ((\U_CORE|U_ROM_REF|Mux6~3_combout\ & ((\U_CORE|U_ROM_REF|Mux6~4_combout\))) # (!\U_CORE|U_ROM_REF|Mux6~3_combout\ & (\U_CORE|U_ROM_REF|Mux6~0_combout\)))) # (!\U_CORE|U_RNG|ref_reg\(2) & 
-- (((\U_CORE|U_ROM_REF|Mux6~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|Mux6~0_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(2),
	datac => \U_CORE|U_ROM_REF|Mux6~4_combout\,
	datad => \U_CORE|U_ROM_REF|Mux6~3_combout\,
	combout => \U_CORE|U_ROM_REF|Mux6~5_combout\);

-- Location: LCCOMB_X60_Y36_N26
\U_CORE|U_VER|Equal0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|Equal0~0_combout\ = \U_CORE|U_ROM_CUR|DATA_OUT~31_combout\ $ (((\U_CORE|U_RNG|ref_reg\(5) & (\U_CORE|U_ROM_REF|DATA_OUT~51_combout\)) # (!\U_CORE|U_RNG|ref_reg\(5) & ((\U_CORE|U_ROM_REF|Mux6~5_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|DATA_OUT~51_combout\,
	datab => \U_CORE|U_RNG|ref_reg\(5),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~31_combout\,
	datad => \U_CORE|U_ROM_REF|Mux6~5_combout\,
	combout => \U_CORE|U_VER|Equal0~0_combout\);

-- Location: LCCOMB_X57_Y36_N0
\U_CORE|U_VER|MATCH~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|MATCH~9_combout\ = (\U_CORE|U_VER|MATCH~8_combout\ & (!\U_CORE|U_VER|Equal0~0_combout\ & (\U_CORE|U_ROM_REF|DATA_OUT~48_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~28_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_REF|DATA_OUT~48_combout\,
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~28_combout\,
	datac => \U_CORE|U_VER|MATCH~8_combout\,
	datad => \U_CORE|U_VER|Equal0~0_combout\,
	combout => \U_CORE|U_VER|MATCH~9_combout\);

-- Location: LCCOMB_X57_Y36_N2
\U_CORE|U_VER|MATCH\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_VER|MATCH~combout\ = (\U_CORE|U_VER|MATCH~1_combout\ & (\U_CORE|U_VER|MATCH~4_combout\ & (\U_CORE|U_VER|MATCH~7_combout\ & \U_CORE|U_VER|MATCH~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_VER|MATCH~1_combout\,
	datab => \U_CORE|U_VER|MATCH~4_combout\,
	datac => \U_CORE|U_VER|MATCH~7_combout\,
	datad => \U_CORE|U_VER|MATCH~9_combout\,
	combout => \U_CORE|U_VER|MATCH~combout\);

-- Location: LCCOMB_X58_Y36_N14
\U_CORE|U_CNT|idx[6]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|idx[6]~17_combout\ = ((\U_CORE|U_FSM|estado.PREPARO~q\) # ((\U_CORE|U_FSM|found_reg~0_combout\ & !\U_CORE|U_VER|MATCH~combout\))) # (!\U_CORE|U_FSM|estado.ESPERA~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|found_reg~0_combout\,
	datab => \U_CORE|U_FSM|estado.ESPERA~q\,
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_CORE|U_VER|MATCH~combout\,
	combout => \U_CORE|U_CNT|idx[6]~17_combout\);

-- Location: FF_X58_Y36_N17
\U_CORE|U_CNT|idx[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	asdata => \U_CORE|U_CNT|idx~16_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \U_CORE|U_CNT|idx[6]~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|idx\(0));

-- Location: LCCOMB_X57_Y39_N2
\U_CORE|U_CNT|Add0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|Add0~2_combout\ = (\U_CORE|U_CNT|idx\(1) & (!\U_CORE|U_CNT|Add0~1\)) # (!\U_CORE|U_CNT|idx\(1) & ((\U_CORE|U_CNT|Add0~1\) # (GND)))
-- \U_CORE|U_CNT|Add0~3\ = CARRY((!\U_CORE|U_CNT|Add0~1\) # (!\U_CORE|U_CNT|idx\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(1),
	datad => VCC,
	cin => \U_CORE|U_CNT|Add0~1\,
	combout => \U_CORE|U_CNT|Add0~2_combout\,
	cout => \U_CORE|U_CNT|Add0~3\);

-- Location: LCCOMB_X57_Y40_N18
\U_CORE|U_CNT|idx~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|idx~18_combout\ = (!\U_CORE|U_FSM|estado.PREPARO~q\ & (\U_CORE|U_FSM|estado.ESPERA~q\ & \U_CORE|U_CNT|Add0~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.PREPARO~q\,
	datac => \U_CORE|U_FSM|estado.ESPERA~q\,
	datad => \U_CORE|U_CNT|Add0~2_combout\,
	combout => \U_CORE|U_CNT|idx~18_combout\);

-- Location: FF_X58_Y36_N7
\U_CORE|U_CNT|idx[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	asdata => \U_CORE|U_CNT|idx~18_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \U_CORE|U_CNT|idx[6]~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|idx\(1));

-- Location: LCCOMB_X57_Y39_N4
\U_CORE|U_CNT|Add0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|Add0~4_combout\ = (\U_CORE|U_CNT|idx\(2) & (\U_CORE|U_CNT|Add0~3\ $ (GND))) # (!\U_CORE|U_CNT|idx\(2) & (!\U_CORE|U_CNT|Add0~3\ & VCC))
-- \U_CORE|U_CNT|Add0~5\ = CARRY((\U_CORE|U_CNT|idx\(2) & !\U_CORE|U_CNT|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(2),
	datad => VCC,
	cin => \U_CORE|U_CNT|Add0~3\,
	combout => \U_CORE|U_CNT|Add0~4_combout\,
	cout => \U_CORE|U_CNT|Add0~5\);

-- Location: LCCOMB_X58_Y36_N8
\U_CORE|U_CNT|idx~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|idx~21_combout\ = (!\U_CORE|U_FSM|estado.PREPARO~q\ & (\U_CORE|U_FSM|estado.ESPERA~q\ & \U_CORE|U_CNT|Add0~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.PREPARO~q\,
	datac => \U_CORE|U_FSM|estado.ESPERA~q\,
	datad => \U_CORE|U_CNT|Add0~4_combout\,
	combout => \U_CORE|U_CNT|idx~21_combout\);

-- Location: FF_X58_Y36_N9
\U_CORE|U_CNT|idx[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_CNT|idx~21_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_CNT|idx[6]~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|idx\(2));

-- Location: LCCOMB_X57_Y39_N6
\U_CORE|U_CNT|Add0~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|Add0~6_combout\ = (\U_CORE|U_CNT|idx\(3) & (!\U_CORE|U_CNT|Add0~5\)) # (!\U_CORE|U_CNT|idx\(3) & ((\U_CORE|U_CNT|Add0~5\) # (GND)))
-- \U_CORE|U_CNT|Add0~7\ = CARRY((!\U_CORE|U_CNT|Add0~5\) # (!\U_CORE|U_CNT|idx\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|idx\(3),
	datad => VCC,
	cin => \U_CORE|U_CNT|Add0~5\,
	combout => \U_CORE|U_CNT|Add0~6_combout\,
	cout => \U_CORE|U_CNT|Add0~7\);

-- Location: LCCOMB_X58_Y39_N10
\U_CORE|U_CNT|idx~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|idx~22_combout\ = (\U_CORE|U_CNT|Add0~6_combout\ & (\U_CORE|U_FSM|estado.ESPERA~q\ & !\U_CORE|U_FSM|estado.PREPARO~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|Add0~6_combout\,
	datab => \U_CORE|U_FSM|estado.ESPERA~q\,
	datad => \U_CORE|U_FSM|estado.PREPARO~q\,
	combout => \U_CORE|U_CNT|idx~22_combout\);

-- Location: FF_X58_Y36_N11
\U_CORE|U_CNT|idx[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	asdata => \U_CORE|U_CNT|idx~22_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \U_CORE|U_CNT|idx[6]~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|idx\(3));

-- Location: LCCOMB_X57_Y39_N8
\U_CORE|U_CNT|Add0~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|Add0~8_combout\ = (\U_CORE|U_CNT|idx\(4) & (\U_CORE|U_CNT|Add0~7\ $ (GND))) # (!\U_CORE|U_CNT|idx\(4) & (!\U_CORE|U_CNT|Add0~7\ & VCC))
-- \U_CORE|U_CNT|Add0~9\ = CARRY((\U_CORE|U_CNT|idx\(4) & !\U_CORE|U_CNT|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|idx\(4),
	datad => VCC,
	cin => \U_CORE|U_CNT|Add0~7\,
	combout => \U_CORE|U_CNT|Add0~8_combout\,
	cout => \U_CORE|U_CNT|Add0~9\);

-- Location: LCCOMB_X58_Y36_N22
\U_CORE|U_CNT|idx~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|idx~20_combout\ = (\U_CORE|U_FSM|estado.ESPERA~q\ & (!\U_CORE|U_FSM|estado.PREPARO~q\ & \U_CORE|U_CNT|Add0~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.ESPERA~q\,
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_CORE|U_CNT|Add0~8_combout\,
	combout => \U_CORE|U_CNT|idx~20_combout\);

-- Location: FF_X58_Y36_N23
\U_CORE|U_CNT|idx[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_CNT|idx~20_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_CNT|idx[6]~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|idx\(4));

-- Location: LCCOMB_X57_Y39_N10
\U_CORE|U_CNT|Add0~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|Add0~10_combout\ = (\U_CORE|U_CNT|idx\(5) & (!\U_CORE|U_CNT|Add0~9\)) # (!\U_CORE|U_CNT|idx\(5) & ((\U_CORE|U_CNT|Add0~9\) # (GND)))
-- \U_CORE|U_CNT|Add0~11\ = CARRY((!\U_CORE|U_CNT|Add0~9\) # (!\U_CORE|U_CNT|idx\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|idx\(5),
	datad => VCC,
	cin => \U_CORE|U_CNT|Add0~9\,
	combout => \U_CORE|U_CNT|Add0~10_combout\,
	cout => \U_CORE|U_CNT|Add0~11\);

-- Location: LCCOMB_X58_Y39_N20
\U_CORE|U_CNT|idx~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|idx~19_combout\ = (!\U_CORE|U_FSM|estado.PREPARO~q\ & (\U_CORE|U_FSM|estado.ESPERA~q\ & \U_CORE|U_CNT|Add0~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.PREPARO~q\,
	datac => \U_CORE|U_FSM|estado.ESPERA~q\,
	datad => \U_CORE|U_CNT|Add0~10_combout\,
	combout => \U_CORE|U_CNT|idx~19_combout\);

-- Location: FF_X58_Y36_N1
\U_CORE|U_CNT|idx[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	asdata => \U_CORE|U_CNT|idx~19_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \U_CORE|U_CNT|idx[6]~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|idx\(5));

-- Location: LCCOMB_X57_Y39_N12
\U_CORE|U_CNT|Add0~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|Add0~12_combout\ = (\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_CNT|Add0~11\ $ (GND))) # (!\U_CORE|U_CNT|idx\(6) & (!\U_CORE|U_CNT|Add0~11\ & VCC))
-- \U_CORE|U_CNT|Add0~13\ = CARRY((\U_CORE|U_CNT|idx\(6) & !\U_CORE|U_CNT|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|idx\(6),
	datad => VCC,
	cin => \U_CORE|U_CNT|Add0~11\,
	combout => \U_CORE|U_CNT|Add0~12_combout\,
	cout => \U_CORE|U_CNT|Add0~13\);

-- Location: LCCOMB_X58_Y36_N28
\U_CORE|U_CNT|idx~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|idx~23_combout\ = (\U_CORE|U_FSM|estado.ESPERA~q\ & (!\U_CORE|U_FSM|estado.PREPARO~q\ & \U_CORE|U_CNT|Add0~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.ESPERA~q\,
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_CORE|U_CNT|Add0~12_combout\,
	combout => \U_CORE|U_CNT|idx~23_combout\);

-- Location: FF_X58_Y36_N29
\U_CORE|U_CNT|idx[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_CNT|idx~23_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_CNT|idx[6]~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|idx\(6));

-- Location: LCCOMB_X57_Y39_N14
\U_CORE|U_CNT|Add0~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|Add0~14_combout\ = \U_CORE|U_CNT|Add0~13\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \U_CORE|U_CNT|Add0~13\,
	combout => \U_CORE|U_CNT|Add0~14_combout\);

-- Location: IOIBUF_X51_Y54_N22
\SW[1]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(1),
	o => \SW[1]~input_o\);

-- Location: IOIBUF_X51_Y54_N1
\SW[2]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(2),
	o => \SW[2]~input_o\);

-- Location: LCCOMB_X58_Y44_N20
\U_SEL_DISP|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_SEL_DISP|Mux0~0_combout\ = (\SW[1]~input_o\ & \SW[2]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datac => \SW[2]~input_o\,
	combout => \U_SEL_DISP|Mux0~0_combout\);

-- Location: FF_X57_Y39_N29
\U_CORE|U_CNT|limit[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	asdata => \U_SEL_DISP|Mux0~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \U_CORE|U_FSM|CFG_EN~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|limit\(6));

-- Location: IOIBUF_X51_Y54_N29
\SW[0]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(0),
	o => \SW[0]~input_o\);

-- Location: LCCOMB_X57_Y46_N20
\U_SEL_DISP|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_SEL_DISP|Mux1~0_combout\ = (\SW[1]~input_o\ & ((\SW[0]~input_o\))) # (!\SW[1]~input_o\ & (\SW[2]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \SW[0]~input_o\,
	combout => \U_SEL_DISP|Mux1~0_combout\);

-- Location: FF_X57_Y39_N27
\U_CORE|U_CNT|limit[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	asdata => \U_SEL_DISP|Mux1~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \U_CORE|U_FSM|CFG_EN~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|limit\(5));

-- Location: LCCOMB_X57_Y47_N8
\U_SEL_DISP|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_SEL_DISP|Mux2~0_combout\ = (\SW[1]~input_o\ & ((!\SW[0]~input_o\))) # (!\SW[1]~input_o\ & ((\SW[2]~input_o\) # (\SW[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[1]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \SW[0]~input_o\,
	combout => \U_SEL_DISP|Mux2~0_combout\);

-- Location: FF_X57_Y39_N25
\U_CORE|U_CNT|limit[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	asdata => \U_SEL_DISP|Mux2~0_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	ena => \U_CORE|U_FSM|CFG_EN~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|limit\(4));

-- Location: LCCOMB_X57_Y39_N16
\U_SEL_DISP|Mux3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_SEL_DISP|Mux3~1_combout\ = \SW[2]~input_o\ $ (((!\SW[1]~input_o\ & \SW[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[1]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \SW[0]~input_o\,
	combout => \U_SEL_DISP|Mux3~1_combout\);

-- Location: FF_X57_Y39_N17
\U_CORE|U_CNT|limit[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_SEL_DISP|Mux3~1_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_FSM|CFG_EN~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|limit\(3));

-- Location: LCCOMB_X56_Y39_N8
\U_SEL_DISP|Mux4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_SEL_DISP|Mux4~1_combout\ = \SW[0]~input_o\ $ (((\SW[1]~input_o\ & !\SW[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[1]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \SW[0]~input_o\,
	combout => \U_SEL_DISP|Mux4~1_combout\);

-- Location: FF_X56_Y39_N9
\U_CORE|U_CNT|limit[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_SEL_DISP|Mux4~1_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_FSM|CFG_EN~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|limit\(2));

-- Location: LCCOMB_X57_Y39_N30
\U_SEL_DISP|Mux5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_SEL_DISP|Mux5~0_combout\ = (\SW[0]~input_o\) # ((\SW[1]~input_o\ & \SW[2]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[1]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \SW[0]~input_o\,
	combout => \U_SEL_DISP|Mux5~0_combout\);

-- Location: FF_X57_Y39_N31
\U_CORE|U_CNT|limit[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_SEL_DISP|Mux5~0_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U_CORE|U_FSM|CFG_EN~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_CNT|limit\(1));

-- Location: LCCOMB_X57_Y39_N18
\U_CORE|U_CNT|LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|LessThan0~1_cout\ = CARRY((!\U_CORE|U_CNT|limit\(1) & !\U_CORE|U_CNT|Add0~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|limit\(1),
	datab => \U_CORE|U_CNT|Add0~2_combout\,
	datad => VCC,
	cout => \U_CORE|U_CNT|LessThan0~1_cout\);

-- Location: LCCOMB_X57_Y39_N20
\U_CORE|U_CNT|LessThan0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|LessThan0~3_cout\ = CARRY((\U_CORE|U_CNT|limit\(2) & (\U_CORE|U_CNT|Add0~4_combout\ & !\U_CORE|U_CNT|LessThan0~1_cout\)) # (!\U_CORE|U_CNT|limit\(2) & ((\U_CORE|U_CNT|Add0~4_combout\) # (!\U_CORE|U_CNT|LessThan0~1_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|limit\(2),
	datab => \U_CORE|U_CNT|Add0~4_combout\,
	datad => VCC,
	cin => \U_CORE|U_CNT|LessThan0~1_cout\,
	cout => \U_CORE|U_CNT|LessThan0~3_cout\);

-- Location: LCCOMB_X57_Y39_N22
\U_CORE|U_CNT|LessThan0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|LessThan0~5_cout\ = CARRY((\U_CORE|U_CNT|Add0~6_combout\ & (!\U_CORE|U_CNT|limit\(3) & !\U_CORE|U_CNT|LessThan0~3_cout\)) # (!\U_CORE|U_CNT|Add0~6_combout\ & ((!\U_CORE|U_CNT|LessThan0~3_cout\) # (!\U_CORE|U_CNT|limit\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|Add0~6_combout\,
	datab => \U_CORE|U_CNT|limit\(3),
	datad => VCC,
	cin => \U_CORE|U_CNT|LessThan0~3_cout\,
	cout => \U_CORE|U_CNT|LessThan0~5_cout\);

-- Location: LCCOMB_X57_Y39_N24
\U_CORE|U_CNT|LessThan0~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|LessThan0~7_cout\ = CARRY((\U_CORE|U_CNT|limit\(4) & (\U_CORE|U_CNT|Add0~8_combout\ & !\U_CORE|U_CNT|LessThan0~5_cout\)) # (!\U_CORE|U_CNT|limit\(4) & ((\U_CORE|U_CNT|Add0~8_combout\) # (!\U_CORE|U_CNT|LessThan0~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|limit\(4),
	datab => \U_CORE|U_CNT|Add0~8_combout\,
	datad => VCC,
	cin => \U_CORE|U_CNT|LessThan0~5_cout\,
	cout => \U_CORE|U_CNT|LessThan0~7_cout\);

-- Location: LCCOMB_X57_Y39_N26
\U_CORE|U_CNT|LessThan0~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|LessThan0~9_cout\ = CARRY((\U_CORE|U_CNT|Add0~10_combout\ & (\U_CORE|U_CNT|limit\(5) & !\U_CORE|U_CNT|LessThan0~7_cout\)) # (!\U_CORE|U_CNT|Add0~10_combout\ & ((\U_CORE|U_CNT|limit\(5)) # (!\U_CORE|U_CNT|LessThan0~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_CNT|Add0~10_combout\,
	datab => \U_CORE|U_CNT|limit\(5),
	datad => VCC,
	cin => \U_CORE|U_CNT|LessThan0~7_cout\,
	cout => \U_CORE|U_CNT|LessThan0~9_cout\);

-- Location: LCCOMB_X57_Y39_N28
\U_CORE|U_CNT|LessThan0~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_CNT|LessThan0~10_combout\ = (\U_CORE|U_CNT|limit\(6) & ((\U_CORE|U_CNT|LessThan0~9_cout\) # (!\U_CORE|U_CNT|Add0~12_combout\))) # (!\U_CORE|U_CNT|limit\(6) & (\U_CORE|U_CNT|LessThan0~9_cout\ & !\U_CORE|U_CNT|Add0~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|limit\(6),
	datad => \U_CORE|U_CNT|Add0~12_combout\,
	cin => \U_CORE|U_CNT|LessThan0~9_cout\,
	combout => \U_CORE|U_CNT|LessThan0~10_combout\);

-- Location: LCCOMB_X57_Y36_N18
\U_CORE|U_FSM|Selector0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|Selector0~1_combout\ = (!\U_CORE|U_CNT|Add0~14_combout\ & (\U_CORE|U_CNT|LessThan0~10_combout\ & !\U_CORE|U_VER|MATCH~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_CNT|Add0~14_combout\,
	datac => \U_CORE|U_CNT|LessThan0~10_combout\,
	datad => \U_CORE|U_VER|MATCH~combout\,
	combout => \U_CORE|U_FSM|Selector0~1_combout\);

-- Location: LCCOMB_X57_Y36_N16
\U_CORE|U_FSM|Selector0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|Selector0~2_combout\ = (\U_CORE|U_FSM|estado.EXECUCAO~q\ & ((\U_CORE|U_BTN_PAUSE|PULSE~combout\) # ((\U_CORE|U_TIMER|tick_r~q\ & !\U_CORE|U_FSM|Selector0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|PULSE~combout\,
	datab => \U_CORE|U_TIMER|tick_r~q\,
	datac => \U_CORE|U_FSM|estado.EXECUCAO~q\,
	datad => \U_CORE|U_FSM|Selector0~1_combout\,
	combout => \U_CORE|U_FSM|Selector0~2_combout\);

-- Location: LCCOMB_X57_Y36_N8
\U_CORE|U_FSM|Selector4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|Selector4~0_combout\ = (\U_CORE|U_FSM|Selector0~2_combout\ & (!\U_CORE|U_BTN_PAUSE|PULSE~combout\)) # (!\U_CORE|U_FSM|Selector0~2_combout\ & (((!\U_CORE|U_FSM|Selector0~3_combout\ & \U_CORE|U_FSM|estado.FINALIZADO~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|PULSE~combout\,
	datab => \U_CORE|U_FSM|Selector0~3_combout\,
	datac => \U_CORE|U_FSM|estado.FINALIZADO~q\,
	datad => \U_CORE|U_FSM|Selector0~2_combout\,
	combout => \U_CORE|U_FSM|Selector4~0_combout\);

-- Location: FF_X57_Y36_N9
\U_CORE|U_FSM|estado.FINALIZADO\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_FSM|Selector4~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_FSM|estado.FINALIZADO~q\);

-- Location: LCCOMB_X57_Y36_N24
\U_CORE|U_FSM|Selector3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|Selector3~0_combout\ = (\U_CORE|U_FSM|Selector0~2_combout\ & (\U_CORE|U_BTN_PAUSE|PULSE~combout\)) # (!\U_CORE|U_FSM|Selector0~2_combout\ & (((!\U_CORE|U_FSM|Selector0~3_combout\ & \U_CORE|U_FSM|estado.PAUSA~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_PAUSE|PULSE~combout\,
	datab => \U_CORE|U_FSM|Selector0~3_combout\,
	datac => \U_CORE|U_FSM|estado.PAUSA~q\,
	datad => \U_CORE|U_FSM|Selector0~2_combout\,
	combout => \U_CORE|U_FSM|Selector3~0_combout\);

-- Location: FF_X57_Y36_N25
\U_CORE|U_FSM|estado.PAUSA\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_FSM|Selector3~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_FSM|estado.PAUSA~q\);

-- Location: FF_X57_Y40_N9
\U_CORE|U_BTN_START|stable_d\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	asdata => \U_CORE|U_BTN_START|stable~q\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_BTN_START|stable_d~q\);

-- Location: LCCOMB_X57_Y40_N6
\U_CORE|U_FSM|Selector0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|Selector0~0_combout\ = (\U_CORE|U_FSM|estado.PAUSA~q\ & (((\U_CORE|U_BTN_PAUSE|PULSE~combout\)))) # (!\U_CORE|U_FSM|estado.PAUSA~q\ & (\U_CORE|U_BTN_START|stable~q\ & (!\U_CORE|U_BTN_START|stable_d~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|stable~q\,
	datab => \U_CORE|U_FSM|estado.PAUSA~q\,
	datac => \U_CORE|U_BTN_START|stable_d~q\,
	datad => \U_CORE|U_BTN_PAUSE|PULSE~combout\,
	combout => \U_CORE|U_FSM|Selector0~0_combout\);

-- Location: LCCOMB_X57_Y36_N14
\U_CORE|U_FSM|Selector0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|Selector0~3_combout\ = (!\U_CORE|U_FSM|estado.EXECUCAO~q\ & (!\U_CORE|U_FSM|estado.FINALIZADO~q\ & \U_CORE|U_FSM|Selector0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.EXECUCAO~q\,
	datac => \U_CORE|U_FSM|estado.FINALIZADO~q\,
	datad => \U_CORE|U_FSM|Selector0~0_combout\,
	combout => \U_CORE|U_FSM|Selector0~3_combout\);

-- Location: LCCOMB_X57_Y36_N6
\U_CORE|U_FSM|estado.ESPERA~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|estado.ESPERA~0_combout\ = (\U_CORE|U_FSM|Selector0~3_combout\) # ((\U_CORE|U_FSM|estado.ESPERA~q\) # (\U_CORE|U_FSM|Selector0~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|Selector0~3_combout\,
	datac => \U_CORE|U_FSM|estado.ESPERA~q\,
	datad => \U_CORE|U_FSM|Selector0~2_combout\,
	combout => \U_CORE|U_FSM|estado.ESPERA~0_combout\);

-- Location: FF_X57_Y36_N7
\U_CORE|U_FSM|estado.ESPERA\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_FSM|estado.ESPERA~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_FSM|estado.ESPERA~q\);

-- Location: LCCOMB_X57_Y40_N8
\U_CORE|U_FSM|Selector1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|Selector1~0_combout\ = (\U_CORE|U_BTN_START|stable~q\ & (!\U_CORE|U_FSM|estado.ESPERA~q\ & !\U_CORE|U_BTN_START|stable_d~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_BTN_START|stable~q\,
	datab => \U_CORE|U_FSM|estado.ESPERA~q\,
	datac => \U_CORE|U_BTN_START|stable_d~q\,
	combout => \U_CORE|U_FSM|Selector1~0_combout\);

-- Location: LCCOMB_X57_Y36_N30
\U_CORE|U_FSM|Selector1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|Selector1~2_combout\ = (!\U_CORE|U_FSM|Selector0~2_combout\ & ((\U_CORE|U_FSM|Selector1~1_combout\ & ((\U_CORE|U_FSM|estado.PREPARO~q\))) # (!\U_CORE|U_FSM|Selector1~1_combout\ & (\U_CORE|U_FSM|Selector1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|Selector1~1_combout\,
	datab => \U_CORE|U_FSM|Selector1~0_combout\,
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_CORE|U_FSM|Selector0~2_combout\,
	combout => \U_CORE|U_FSM|Selector1~2_combout\);

-- Location: FF_X57_Y36_N31
\U_CORE|U_FSM|estado.PREPARO\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_FSM|Selector1~2_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_FSM|estado.PREPARO~q\);

-- Location: LCCOMB_X57_Y36_N28
\U_CORE|U_FSM|Selector1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|Selector1~1_combout\ = (!\U_CORE|U_FSM|Selector1~0_combout\ & (((!\U_CORE|U_FSM|estado.PREPARO~q\ & !\U_CORE|U_FSM|estado.PAUSA~q\)) # (!\U_CORE|U_FSM|Selector0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.PREPARO~q\,
	datab => \U_CORE|U_FSM|Selector1~0_combout\,
	datac => \U_CORE|U_FSM|estado.PAUSA~q\,
	datad => \U_CORE|U_FSM|Selector0~0_combout\,
	combout => \U_CORE|U_FSM|Selector1~1_combout\);

-- Location: LCCOMB_X57_Y36_N26
\U_CORE|U_FSM|Selector2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|Selector2~0_combout\ = (!\U_CORE|U_FSM|Selector0~2_combout\ & ((\U_CORE|U_FSM|Selector1~1_combout\ & ((\U_CORE|U_FSM|estado.EXECUCAO~q\))) # (!\U_CORE|U_FSM|Selector1~1_combout\ & (!\U_CORE|U_FSM|Selector1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|Selector1~1_combout\,
	datab => \U_CORE|U_FSM|Selector1~0_combout\,
	datac => \U_CORE|U_FSM|estado.EXECUCAO~q\,
	datad => \U_CORE|U_FSM|Selector0~2_combout\,
	combout => \U_CORE|U_FSM|Selector2~0_combout\);

-- Location: FF_X57_Y36_N27
\U_CORE|U_FSM|estado.EXECUCAO\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_FSM|Selector2~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_FSM|estado.EXECUCAO~q\);

-- Location: LCCOMB_X54_Y37_N28
\U_CORE|U_FSM|found_reg~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|found_reg~0_combout\ = (\U_CORE|U_FSM|estado.EXECUCAO~q\ & (\U_CORE|U_TIMER|tick_r~q\ & ((\U_CORE|U_BTN_PAUSE|stable_d~q\) # (!\U_CORE|U_BTN_PAUSE|stable~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.EXECUCAO~q\,
	datab => \U_CORE|U_BTN_PAUSE|stable~q\,
	datac => \U_CORE|U_TIMER|tick_r~q\,
	datad => \U_CORE|U_BTN_PAUSE|stable_d~q\,
	combout => \U_CORE|U_FSM|found_reg~0_combout\);

-- Location: LCCOMB_X57_Y36_N20
\U_CORE|U_FSM|found_reg~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|found_reg~1_combout\ = (\U_CORE|U_FSM|found_reg~q\) # ((\U_CORE|U_FSM|found_reg~0_combout\ & \U_CORE|U_VER|MATCH~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|found_reg~0_combout\,
	datac => \U_CORE|U_FSM|found_reg~q\,
	datad => \U_CORE|U_VER|MATCH~combout\,
	combout => \U_CORE|U_FSM|found_reg~1_combout\);

-- Location: FF_X57_Y36_N21
\U_CORE|U_FSM|found_reg\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \U_CORE|U_FSM|found_reg~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CORE|U_FSM|found_reg~q\);

-- Location: LCCOMB_X57_Y44_N28
\U_CORE|U_FSM|STATE_OUT[0]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|STATE_OUT\(0) = (\U_CORE|U_FSM|estado.PREPARO~q\) # (\U_CORE|U_FSM|estado.PAUSA~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_CORE|U_FSM|estado.PAUSA~q\,
	combout => \U_CORE|U_FSM|STATE_OUT\(0));

-- Location: LCCOMB_X57_Y44_N2
\U_CORE|U_FSM|STATE_OUT[1]\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_CORE|U_FSM|STATE_OUT\(1) = (\U_CORE|U_FSM|estado.PAUSA~q\) # (\U_CORE|U_FSM|estado.EXECUCAO~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.PAUSA~q\,
	datac => \U_CORE|U_FSM|estado.EXECUCAO~q\,
	combout => \U_CORE|U_FSM|STATE_OUT\(1));

-- Location: LCCOMB_X57_Y44_N20
\U_H0|Mux6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H0|Mux6~0_combout\ = (!\U_CORE|U_FSM|estado.EXECUCAO~q\ & (!\U_CORE|U_FSM|estado.PAUSA~q\ & (\U_CORE|U_FSM|estado.PREPARO~q\ $ (\U_CORE|U_FSM|estado.FINALIZADO~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.PREPARO~q\,
	datab => \U_CORE|U_FSM|estado.FINALIZADO~q\,
	datac => \U_CORE|U_FSM|estado.EXECUCAO~q\,
	datad => \U_CORE|U_FSM|estado.PAUSA~q\,
	combout => \U_H0|Mux6~0_combout\);

-- Location: LCCOMB_X57_Y44_N14
\U_H0|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H0|Mux2~0_combout\ = (\U_CORE|U_FSM|estado.FINALIZADO~q\) # ((\U_CORE|U_FSM|estado.PREPARO~q\) # (\U_CORE|U_FSM|estado.PAUSA~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.FINALIZADO~q\,
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_CORE|U_FSM|estado.PAUSA~q\,
	combout => \U_H0|Mux2~0_combout\);

-- Location: LCCOMB_X57_Y44_N8
\U_H0|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H0|Mux1~0_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\) # ((\U_CORE|U_FSM|estado.PAUSA~q\) # (\U_CORE|U_FSM|estado.EXECUCAO~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.PREPARO~q\,
	datab => \U_CORE|U_FSM|estado.PAUSA~q\,
	datac => \U_CORE|U_FSM|estado.EXECUCAO~q\,
	combout => \U_H0|Mux1~0_combout\);

-- Location: LCCOMB_X57_Y44_N26
\U_H0|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H0|Mux0~0_combout\ = (\U_CORE|U_FSM|estado.EXECUCAO~q\) # ((\U_CORE|U_FSM|estado.PAUSA~q\) # (\U_CORE|U_FSM|estado.FINALIZADO~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.EXECUCAO~q\,
	datab => \U_CORE|U_FSM|estado.PAUSA~q\,
	datac => \U_CORE|U_FSM|estado.FINALIZADO~q\,
	combout => \U_H0|Mux0~0_combout\);

-- Location: LCCOMB_X64_Y49_N20
\U_H1|Mux6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux6~0_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ $ (\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\)))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & 
-- (!\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ $ (\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~11_combout\,
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~5_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~2_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~7_combout\,
	combout => \U_H1|Mux6~0_combout\);

-- Location: LCCOMB_X64_Y49_N6
\U_H1|Mux6~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux6~1_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\) # (\U_H1|Mux6~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_H1|Mux6~0_combout\,
	combout => \U_H1|Mux6~1_combout\);

-- Location: LCCOMB_X64_Y49_N12
\U_H1|Mux5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux5~0_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & ((\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\)) # (!\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ & ((\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\))))) # 
-- (!\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ $ (\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~11_combout\,
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~5_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~2_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~7_combout\,
	combout => \U_H1|Mux5~0_combout\);

-- Location: LCCOMB_X64_Y49_N2
\U_H1|Mux5~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux5~1_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\) # (\U_H1|Mux5~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_H1|Mux5~0_combout\,
	combout => \U_H1|Mux5~1_combout\);

-- Location: LCCOMB_X64_Y49_N28
\U_H1|Mux4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux4~0_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\ & ((\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\) # (!\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\)))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & 
-- (\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ & (!\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ & !\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~11_combout\,
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~5_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~2_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~7_combout\,
	combout => \U_H1|Mux4~0_combout\);

-- Location: LCCOMB_X64_Y49_N18
\U_H1|Mux4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux4~1_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\) # (\U_H1|Mux4~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_H1|Mux4~0_combout\,
	combout => \U_H1|Mux4~1_combout\);

-- Location: LCCOMB_X64_Y49_N0
\U_H1|Mux3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux3~0_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ & ((\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ & ((\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & 
-- !\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\)))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ & (!\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ $ (\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000100011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~11_combout\,
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~5_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~2_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~7_combout\,
	combout => \U_H1|Mux3~0_combout\);

-- Location: LCCOMB_X64_Y49_N22
\U_H1|Mux3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux3~1_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\) # (\U_H1|Mux3~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_H1|Mux3~0_combout\,
	combout => \U_H1|Mux3~1_combout\);

-- Location: LCCOMB_X64_Y49_N4
\U_H1|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux2~0_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ & (!\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ & ((\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\ & 
-- (!\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\)) # (!\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\ & ((\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~11_combout\,
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~5_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~2_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~7_combout\,
	combout => \U_H1|Mux2~0_combout\);

-- Location: LCCOMB_X64_Y49_N10
\U_H1|Mux2~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux2~1_combout\ = (\U_H1|Mux2~0_combout\) # (\U_CORE|U_FSM|estado.PREPARO~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_H1|Mux2~0_combout\,
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	combout => \U_H1|Mux2~1_combout\);

-- Location: LCCOMB_X64_Y49_N16
\U_H1|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux1~0_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ & (!\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ & ((\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\) # (!\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\)))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ & 
-- (\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ & (\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ $ (!\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000001010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~11_combout\,
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~5_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~2_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~7_combout\,
	combout => \U_H1|Mux1~0_combout\);

-- Location: LCCOMB_X64_Y49_N30
\U_H1|Mux1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux1~1_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\) # (\U_H1|Mux1~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_H1|Mux1~0_combout\,
	combout => \U_H1|Mux1~1_combout\);

-- Location: LCCOMB_X64_Y49_N24
\U_H1|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux0~0_combout\ = (\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ & ((\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\) # (\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\ $ (\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\)))) # (!\U_CORE|U_ROM_CUR|DATA_OUT~2_combout\ & 
-- ((\U_CORE|U_ROM_CUR|DATA_OUT~5_combout\) # (\U_CORE|U_ROM_CUR|DATA_OUT~11_combout\ $ (\U_CORE|U_ROM_CUR|DATA_OUT~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~11_combout\,
	datab => \U_CORE|U_ROM_CUR|DATA_OUT~5_combout\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~2_combout\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~7_combout\,
	combout => \U_H1|Mux0~0_combout\);

-- Location: LCCOMB_X64_Y49_N26
\U_H1|Mux0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H1|Mux0~1_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\) # (!\U_H1|Mux0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_H1|Mux0~0_combout\,
	combout => \U_H1|Mux0~1_combout\);

-- Location: LCCOMB_X57_Y47_N24
\Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ = \U_SEL_DISP|Mux2~0_combout\ $ (VCC)
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ = CARRY(\U_SEL_DISP|Mux2~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_SEL_DISP|Mux2~0_combout\,
	datad => VCC,
	combout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\);

-- Location: LCCOMB_X57_Y47_N26
\Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ = (\U_SEL_DISP|Mux1~0_combout\ & (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ & VCC)) # (!\U_SEL_DISP|Mux1~0_combout\ & 
-- (!\Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ = CARRY((!\U_SEL_DISP|Mux1~0_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SEL_DISP|Mux1~0_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\);

-- Location: LCCOMB_X57_Y47_N28
\Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ & (\SW[2]~input_o\ & (\SW[1]~input_o\ & VCC))) # (!\Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ & 
-- ((((\SW[2]~input_o\ & \SW[1]~input_o\)))))
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ = CARRY((\SW[2]~input_o\ & (\SW[1]~input_o\ & !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011100001000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[1]~input_o\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\);

-- Location: LCCOMB_X57_Y47_N30
\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ = !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\);

-- Location: LCCOMB_X58_Y46_N10
\Mod0|auto_generated|divider|divider|StageOut[24]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[24]~28_combout\ = (\SW[1]~input_o\ & (\SW[2]~input_o\ & \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[24]~28_combout\);

-- Location: LCCOMB_X58_Y46_N24
\Mod0|auto_generated|divider|divider|StageOut[24]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[24]~29_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[24]~29_combout\);

-- Location: LCCOMB_X57_Y46_N12
\Mod0|auto_generated|divider|divider|StageOut[23]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[23]~44_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\SW[1]~input_o\ & ((\SW[0]~input_o\))) # (!\SW[1]~input_o\ & (\SW[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \SW[1]~input_o\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[23]~44_combout\);

-- Location: LCCOMB_X58_Y46_N18
\Mod0|auto_generated|divider|divider|StageOut[23]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[23]~30_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[23]~30_combout\);

-- Location: LCCOMB_X57_Y46_N14
\Mod0|auto_generated|divider|divider|StageOut[22]~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[22]~45_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\SW[0]~input_o\ & ((!\SW[1]~input_o\))) # (!\SW[0]~input_o\ & ((\SW[2]~input_o\) # (\SW[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \SW[1]~input_o\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[22]~45_combout\);

-- Location: LCCOMB_X58_Y46_N28
\Mod0|auto_generated|divider|divider|StageOut[22]~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[22]~31_combout\ = (!\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[22]~31_combout\);

-- Location: LCCOMB_X57_Y46_N18
\U_SEL_DISP|Mux3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_SEL_DISP|Mux3~0_combout\ = (!\SW[1]~input_o\ & \SW[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[1]~input_o\,
	datac => \SW[0]~input_o\,
	combout => \U_SEL_DISP|Mux3~0_combout\);

-- Location: LCCOMB_X57_Y46_N8
\Mod0|auto_generated|divider|divider|add_sub_3_result_int[0]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\ = \SW[2]~input_o\ $ (!\U_SEL_DISP|Mux3~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datad => \U_SEL_DISP|Mux3~0_combout\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\);

-- Location: LCCOMB_X58_Y46_N26
\Mod0|auto_generated|divider|divider|StageOut[21]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[21]~32_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[21]~32_combout\);

-- Location: LCCOMB_X57_Y46_N24
\Mod0|auto_generated|divider|divider|StageOut[21]~46\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[21]~46_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\SW[2]~input_o\ $ (((\SW[1]~input_o\) # (!\SW[0]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000010010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \SW[1]~input_o\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[21]~46_combout\);

-- Location: LCCOMB_X58_Y46_N0
\Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = (((\Mod0|auto_generated|divider|divider|StageOut[21]~32_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[21]~46_combout\)))
-- \Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY((\Mod0|auto_generated|divider|divider|StageOut[21]~32_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[21]~46_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[21]~32_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[21]~46_combout\,
	datad => VCC,
	combout => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X58_Y46_N2
\Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (((\Mod0|auto_generated|divider|divider|StageOut[22]~45_combout\) # 
-- (\Mod0|auto_generated|divider|divider|StageOut[22]~31_combout\)))) # (!\Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (!\Mod0|auto_generated|divider|divider|StageOut[22]~45_combout\ & 
-- (!\Mod0|auto_generated|divider|divider|StageOut[22]~31_combout\)))
-- \Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\Mod0|auto_generated|divider|divider|StageOut[22]~45_combout\ & (!\Mod0|auto_generated|divider|divider|StageOut[22]~31_combout\ & 
-- !\Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[22]~45_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[22]~31_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X58_Y46_N4
\Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & (((\Mod0|auto_generated|divider|divider|StageOut[23]~44_combout\) # 
-- (\Mod0|auto_generated|divider|divider|StageOut[23]~30_combout\)))) # (!\Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((((\Mod0|auto_generated|divider|divider|StageOut[23]~44_combout\) # 
-- (\Mod0|auto_generated|divider|divider|StageOut[23]~30_combout\)))))
-- \Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((!\Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((\Mod0|auto_generated|divider|divider|StageOut[23]~44_combout\) # 
-- (\Mod0|auto_generated|divider|divider|StageOut[23]~30_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[23]~44_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[23]~30_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X58_Y46_N6
\Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ & (((\Mod0|auto_generated|divider|divider|StageOut[24]~28_combout\) # 
-- (\Mod0|auto_generated|divider|divider|StageOut[24]~29_combout\)))) # (!\Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ & (!\Mod0|auto_generated|divider|divider|StageOut[24]~28_combout\ & 
-- (!\Mod0|auto_generated|divider|divider|StageOut[24]~29_combout\)))
-- \Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ = CARRY((!\Mod0|auto_generated|divider|divider|StageOut[24]~28_combout\ & (!\Mod0|auto_generated|divider|divider|StageOut[24]~29_combout\ & 
-- !\Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[24]~28_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[24]~29_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\);

-- Location: LCCOMB_X58_Y46_N8
\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X57_Y46_N10
\Mod0|auto_generated|divider|divider|StageOut[28]~51\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (\SW[0]~input_o\ $ (((!\SW[2]~input_o\ & \SW[1]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \SW[1]~input_o\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\);

-- Location: LCCOMB_X57_Y46_N0
\U_SEL_DISP|Mux4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_SEL_DISP|Mux4~0_combout\ = (!\SW[2]~input_o\ & \SW[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datad => \SW[1]~input_o\,
	combout => \U_SEL_DISP|Mux4~0_combout\);

-- Location: LCCOMB_X57_Y46_N30
\Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ = \SW[0]~input_o\ $ (\U_SEL_DISP|Mux4~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[0]~input_o\,
	datad => \U_SEL_DISP|Mux4~0_combout\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\);

-- Location: LCCOMB_X58_Y46_N14
\Mod0|auto_generated|divider|divider|StageOut[32]~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[32]~47_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[24]~28_combout\) # 
-- ((!\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datab => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[24]~28_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[32]~47_combout\);

-- Location: LCCOMB_X59_Y46_N24
\Mod0|auto_generated|divider|divider|StageOut[32]~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[32]~33_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[32]~33_combout\);

-- Location: LCCOMB_X58_Y46_N12
\Mod0|auto_generated|divider|divider|StageOut[31]~48\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[31]~48_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[23]~44_combout\) # 
-- ((\Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[23]~44_combout\,
	datab => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[31]~48_combout\);

-- Location: LCCOMB_X59_Y46_N2
\Mod0|auto_generated|divider|divider|StageOut[31]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[31]~34_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[31]~34_combout\);

-- Location: LCCOMB_X59_Y46_N0
\Mod0|auto_generated|divider|divider|StageOut[30]~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[30]~35_combout\ = (!\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[30]~35_combout\);

-- Location: LCCOMB_X58_Y46_N22
\Mod0|auto_generated|divider|divider|StageOut[30]~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[30]~49_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[22]~45_combout\) # 
-- ((\Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[22]~45_combout\,
	datab => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[30]~49_combout\);

-- Location: LCCOMB_X58_Y46_N16
\Mod0|auto_generated|divider|divider|StageOut[29]~50\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[21]~46_combout\) # 
-- ((\Mod0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[21]~46_combout\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\);

-- Location: LCCOMB_X58_Y46_N20
\Mod0|auto_generated|divider|divider|StageOut[29]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[29]~36_combout\ = (!\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[29]~36_combout\);

-- Location: LCCOMB_X57_Y46_N22
\Mod0|auto_generated|divider|divider|StageOut[28]~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[28]~37_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[28]~37_combout\);

-- Location: LCCOMB_X59_Y46_N6
\Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\Mod0|auto_generated|divider|divider|StageOut[28]~37_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\)))
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\Mod0|auto_generated|divider|divider|StageOut[28]~37_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[28]~37_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\,
	datad => VCC,
	combout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X59_Y46_N8
\Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\) # 
-- (\Mod0|auto_generated|divider|divider|StageOut[29]~36_combout\)))) # (!\Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\ & 
-- (!\Mod0|auto_generated|divider|divider|StageOut[29]~36_combout\)))
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\ & (!\Mod0|auto_generated|divider|divider|StageOut[29]~36_combout\ & 
-- !\Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[29]~36_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X59_Y46_N10
\Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\Mod0|auto_generated|divider|divider|StageOut[30]~35_combout\) # 
-- (\Mod0|auto_generated|divider|divider|StageOut[30]~49_combout\)))) # (!\Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\Mod0|auto_generated|divider|divider|StageOut[30]~35_combout\) # 
-- (\Mod0|auto_generated|divider|divider|StageOut[30]~49_combout\)))))
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\Mod0|auto_generated|divider|divider|StageOut[30]~35_combout\) # 
-- (\Mod0|auto_generated|divider|divider|StageOut[30]~49_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[30]~35_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[30]~49_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X59_Y46_N12
\Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ & (((\Mod0|auto_generated|divider|divider|StageOut[31]~48_combout\) # 
-- (\Mod0|auto_generated|divider|divider|StageOut[31]~34_combout\)))) # (!\Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ & (!\Mod0|auto_generated|divider|divider|StageOut[31]~48_combout\ & 
-- (!\Mod0|auto_generated|divider|divider|StageOut[31]~34_combout\)))
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ = CARRY((!\Mod0|auto_generated|divider|divider|StageOut[31]~48_combout\ & (!\Mod0|auto_generated|divider|divider|StageOut[31]~34_combout\ & 
-- !\Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[31]~48_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[31]~34_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\);

-- Location: LCCOMB_X59_Y46_N14
\Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ & ((((\Mod0|auto_generated|divider|divider|StageOut[32]~47_combout\) # 
-- (\Mod0|auto_generated|divider|divider|StageOut[32]~33_combout\))))) # (!\Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ & ((\Mod0|auto_generated|divider|divider|StageOut[32]~47_combout\) # 
-- ((\Mod0|auto_generated|divider|divider|StageOut[32]~33_combout\) # (GND))))
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\ = CARRY((\Mod0|auto_generated|divider|divider|StageOut[32]~47_combout\) # ((\Mod0|auto_generated|divider|divider|StageOut[32]~33_combout\) # 
-- (!\Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[32]~47_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[32]~33_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	cout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\);

-- Location: LCCOMB_X59_Y46_N16
\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ = !\Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\);

-- Location: LCCOMB_X57_Y46_N6
\Mod0|auto_generated|divider|divider|StageOut[36]~57\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[36]~57_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\) # 
-- ((!\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\,
	datab => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[36]~57_combout\);

-- Location: LCCOMB_X59_Y46_N4
\Mod0|auto_generated|divider|divider|StageOut[36]~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[36]~43_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[36]~43_combout\);

-- Location: LCCOMB_X58_Y44_N12
\Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\ = (!\SW[0]~input_o\ & !\U_SEL_DISP|Mux0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[0]~input_o\,
	datad => \U_SEL_DISP|Mux0~0_combout\,
	combout => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\);

-- Location: LCCOMB_X58_Y44_N14
\Mod0|auto_generated|divider|divider|StageOut[35]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[35]~38_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[0]~12_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[35]~38_combout\);

-- Location: LCCOMB_X57_Y46_N4
\Mod0|auto_generated|divider|divider|StageOut[35]~52\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[35]~52_combout\ = (!\SW[0]~input_o\ & (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((!\SW[1]~input_o\) # (!\SW[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \SW[0]~input_o\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[35]~52_combout\);

-- Location: LCCOMB_X59_Y44_N16
\Mod0|auto_generated|divider|divider|op_5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|op_5~0_combout\ = (((\Mod0|auto_generated|divider|divider|StageOut[35]~38_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[35]~52_combout\)))
-- \Mod0|auto_generated|divider|divider|op_5~1\ = CARRY((\Mod0|auto_generated|divider|divider|StageOut[35]~38_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[35]~52_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[35]~38_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[35]~52_combout\,
	datad => VCC,
	combout => \Mod0|auto_generated|divider|divider|op_5~0_combout\,
	cout => \Mod0|auto_generated|divider|divider|op_5~1\);

-- Location: LCCOMB_X59_Y44_N18
\Mod0|auto_generated|divider|divider|op_5~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|op_5~2_combout\ = (\Mod0|auto_generated|divider|divider|op_5~1\ & (((\Mod0|auto_generated|divider|divider|StageOut[36]~57_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[36]~43_combout\)))) # 
-- (!\Mod0|auto_generated|divider|divider|op_5~1\ & (!\Mod0|auto_generated|divider|divider|StageOut[36]~57_combout\ & (!\Mod0|auto_generated|divider|divider|StageOut[36]~43_combout\)))
-- \Mod0|auto_generated|divider|divider|op_5~3\ = CARRY((!\Mod0|auto_generated|divider|divider|StageOut[36]~57_combout\ & (!\Mod0|auto_generated|divider|divider|StageOut[36]~43_combout\ & !\Mod0|auto_generated|divider|divider|op_5~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[36]~57_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[36]~43_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|op_5~1\,
	combout => \Mod0|auto_generated|divider|divider|op_5~2_combout\,
	cout => \Mod0|auto_generated|divider|divider|op_5~3\);

-- Location: LCCOMB_X59_Y46_N26
\Mod0|auto_generated|divider|divider|StageOut[40]~53\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[40]~53_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[32]~47_combout\) # 
-- ((!\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[32]~47_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[40]~53_combout\);

-- Location: LCCOMB_X59_Y46_N22
\Mod0|auto_generated|divider|divider|StageOut[40]~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[40]~39_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[40]~39_combout\);

-- Location: LCCOMB_X59_Y46_N28
\Mod0|auto_generated|divider|divider|StageOut[39]~54\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[39]~54_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[31]~48_combout\) # 
-- ((!\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[31]~48_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[39]~54_combout\);

-- Location: LCCOMB_X59_Y46_N20
\Mod0|auto_generated|divider|divider|StageOut[39]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[39]~40_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[39]~40_combout\);

-- Location: LCCOMB_X59_Y46_N18
\Mod0|auto_generated|divider|divider|StageOut[38]~55\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[38]~55_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[30]~49_combout\) # 
-- ((\Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datab => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[30]~49_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[38]~55_combout\);

-- Location: LCCOMB_X59_Y46_N30
\Mod0|auto_generated|divider|divider|StageOut[38]~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[38]~41_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[38]~41_combout\);

-- Location: LCCOMB_X59_Y44_N10
\Mod0|auto_generated|divider|divider|StageOut[37]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[37]~42_combout\ = (!\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & \Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datad => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[37]~42_combout\);

-- Location: LCCOMB_X58_Y46_N30
\Mod0|auto_generated|divider|divider|StageOut[37]~56\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|StageOut[37]~56_combout\ = (\Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\) # 
-- ((\Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ & !\Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datab => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datac => \Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\,
	combout => \Mod0|auto_generated|divider|divider|StageOut[37]~56_combout\);

-- Location: LCCOMB_X59_Y44_N20
\Mod0|auto_generated|divider|divider|op_5~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|op_5~4_combout\ = (\Mod0|auto_generated|divider|divider|op_5~3\ & (((\Mod0|auto_generated|divider|divider|StageOut[37]~42_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[37]~56_combout\)))) # 
-- (!\Mod0|auto_generated|divider|divider|op_5~3\ & ((((\Mod0|auto_generated|divider|divider|StageOut[37]~42_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[37]~56_combout\)))))
-- \Mod0|auto_generated|divider|divider|op_5~5\ = CARRY((!\Mod0|auto_generated|divider|divider|op_5~3\ & ((\Mod0|auto_generated|divider|divider|StageOut[37]~42_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[37]~56_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[37]~42_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[37]~56_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|op_5~3\,
	combout => \Mod0|auto_generated|divider|divider|op_5~4_combout\,
	cout => \Mod0|auto_generated|divider|divider|op_5~5\);

-- Location: LCCOMB_X59_Y44_N22
\Mod0|auto_generated|divider|divider|op_5~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|op_5~7_cout\ = CARRY((!\Mod0|auto_generated|divider|divider|StageOut[38]~55_combout\ & (!\Mod0|auto_generated|divider|divider|StageOut[38]~41_combout\ & !\Mod0|auto_generated|divider|divider|op_5~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[38]~55_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[38]~41_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|op_5~5\,
	cout => \Mod0|auto_generated|divider|divider|op_5~7_cout\);

-- Location: LCCOMB_X59_Y44_N24
\Mod0|auto_generated|divider|divider|op_5~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|op_5~9_cout\ = CARRY((\Mod0|auto_generated|divider|divider|StageOut[39]~54_combout\) # ((\Mod0|auto_generated|divider|divider|StageOut[39]~40_combout\) # (!\Mod0|auto_generated|divider|divider|op_5~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[39]~54_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[39]~40_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|op_5~7_cout\,
	cout => \Mod0|auto_generated|divider|divider|op_5~9_cout\);

-- Location: LCCOMB_X59_Y44_N26
\Mod0|auto_generated|divider|divider|op_5~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|op_5~11_cout\ = CARRY((!\Mod0|auto_generated|divider|divider|StageOut[40]~53_combout\ & (!\Mod0|auto_generated|divider|divider|StageOut[40]~39_combout\ & !\Mod0|auto_generated|divider|divider|op_5~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[40]~53_combout\,
	datab => \Mod0|auto_generated|divider|divider|StageOut[40]~39_combout\,
	datad => VCC,
	cin => \Mod0|auto_generated|divider|divider|op_5~9_cout\,
	cout => \Mod0|auto_generated|divider|divider|op_5~11_cout\);

-- Location: LCCOMB_X59_Y44_N28
\Mod0|auto_generated|divider|divider|op_5~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod0|auto_generated|divider|divider|op_5~12_combout\ = \Mod0|auto_generated|divider|divider|op_5~11_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Mod0|auto_generated|divider|divider|op_5~11_cout\,
	combout => \Mod0|auto_generated|divider|divider|op_5~12_combout\);

-- Location: LCCOMB_X59_Y44_N12
\d2[2]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d2[2]~3_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\ & (((\Mod0|auto_generated|divider|divider|op_5~2_combout\ & !\Mod0|auto_generated|divider|divider|op_5~12_combout\)))) # (!\U_CORE|U_FSM|estado.PREPARO~q\ & (\U_CORE|U_ROM_CUR|DATA_OUT~20_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~20_combout\,
	datab => \Mod0|auto_generated|divider|divider|op_5~2_combout\,
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \Mod0|auto_generated|divider|divider|op_5~12_combout\,
	combout => \d2[2]~3_combout\);

-- Location: LCCOMB_X59_Y44_N2
\d2[1]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d2[1]~4_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\ & \Mod0|auto_generated|divider|divider|op_5~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \Mod0|auto_generated|divider|divider|op_5~12_combout\,
	combout => \d2[1]~4_combout\);

-- Location: LCCOMB_X59_Y44_N8
\d2[2]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d2[2]~5_combout\ = (\d2[2]~3_combout\) # ((\d2[1]~4_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[36]~57_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[36]~43_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d2[2]~3_combout\,
	datab => \d2[1]~4_combout\,
	datac => \Mod0|auto_generated|divider|divider|StageOut[36]~57_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[36]~43_combout\,
	combout => \d2[2]~5_combout\);

-- Location: LCCOMB_X59_Y44_N0
\d2[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d2[1]~1_combout\ = (\Mod0|auto_generated|divider|divider|op_5~12_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[35]~38_combout\) # ((\Mod0|auto_generated|divider|divider|StageOut[35]~52_combout\)))) # 
-- (!\Mod0|auto_generated|divider|divider|op_5~12_combout\ & (((\Mod0|auto_generated|divider|divider|op_5~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[35]~38_combout\,
	datab => \Mod0|auto_generated|divider|divider|op_5~12_combout\,
	datac => \Mod0|auto_generated|divider|divider|StageOut[35]~52_combout\,
	datad => \Mod0|auto_generated|divider|divider|op_5~0_combout\,
	combout => \d2[1]~1_combout\);

-- Location: LCCOMB_X59_Y44_N6
\d2[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d2[1]~2_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\ & ((\d2[1]~1_combout\))) # (!\U_CORE|U_FSM|estado.PREPARO~q\ & (\U_CORE|U_ROM_CUR|DATA_OUT~17_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.PREPARO~q\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~17_combout\,
	datad => \d2[1]~1_combout\,
	combout => \d2[1]~2_combout\);

-- Location: LCCOMB_X59_Y44_N30
\d2[3]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d2[3]~6_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\ & (((\Mod0|auto_generated|divider|divider|op_5~4_combout\ & !\Mod0|auto_generated|divider|divider|op_5~12_combout\)))) # (!\U_CORE|U_FSM|estado.PREPARO~q\ & (\U_CORE|U_ROM_CUR|DATA_OUT~55_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~55_combout\,
	datab => \Mod0|auto_generated|divider|divider|op_5~4_combout\,
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \Mod0|auto_generated|divider|divider|op_5~12_combout\,
	combout => \d2[3]~6_combout\);

-- Location: LCCOMB_X59_Y44_N14
\d2[3]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d2[3]~7_combout\ = (\d2[3]~6_combout\) # ((\d2[1]~4_combout\ & ((\Mod0|auto_generated|divider|divider|StageOut[37]~56_combout\) # (\Mod0|auto_generated|divider|divider|StageOut[37]~42_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod0|auto_generated|divider|divider|StageOut[37]~56_combout\,
	datab => \d2[1]~4_combout\,
	datac => \d2[3]~6_combout\,
	datad => \Mod0|auto_generated|divider|divider|StageOut[37]~42_combout\,
	combout => \d2[3]~7_combout\);

-- Location: LCCOMB_X59_Y44_N4
\d2[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d2[0]~0_combout\ = (!\U_CORE|U_FSM|estado.PREPARO~q\ & \U_CORE|U_ROM_CUR|DATA_OUT~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~14_combout\,
	combout => \d2[0]~0_combout\);

-- Location: LCCOMB_X70_Y46_N20
\U_H2|Mux6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H2|Mux6~0_combout\ = (\d2[2]~5_combout\ & (!\d2[1]~2_combout\ & (\d2[3]~7_combout\ $ (!\d2[0]~0_combout\)))) # (!\d2[2]~5_combout\ & (\d2[0]~0_combout\ & (\d2[1]~2_combout\ $ (!\d2[3]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d2[2]~5_combout\,
	datab => \d2[1]~2_combout\,
	datac => \d2[3]~7_combout\,
	datad => \d2[0]~0_combout\,
	combout => \U_H2|Mux6~0_combout\);

-- Location: LCCOMB_X70_Y46_N10
\U_H2|Mux5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H2|Mux5~0_combout\ = (\d2[1]~2_combout\ & ((\d2[0]~0_combout\ & ((\d2[3]~7_combout\))) # (!\d2[0]~0_combout\ & (\d2[2]~5_combout\)))) # (!\d2[1]~2_combout\ & (\d2[2]~5_combout\ & (\d2[3]~7_combout\ $ (\d2[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d2[2]~5_combout\,
	datab => \d2[1]~2_combout\,
	datac => \d2[3]~7_combout\,
	datad => \d2[0]~0_combout\,
	combout => \U_H2|Mux5~0_combout\);

-- Location: LCCOMB_X70_Y46_N16
\U_H2|Mux4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H2|Mux4~0_combout\ = (\d2[2]~5_combout\ & (\d2[3]~7_combout\ & ((\d2[1]~2_combout\) # (!\d2[0]~0_combout\)))) # (!\d2[2]~5_combout\ & (\d2[1]~2_combout\ & (!\d2[3]~7_combout\ & !\d2[0]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d2[2]~5_combout\,
	datab => \d2[1]~2_combout\,
	datac => \d2[3]~7_combout\,
	datad => \d2[0]~0_combout\,
	combout => \U_H2|Mux4~0_combout\);

-- Location: LCCOMB_X70_Y46_N6
\U_H2|Mux3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H2|Mux3~0_combout\ = (\d2[1]~2_combout\ & ((\d2[2]~5_combout\ & ((\d2[0]~0_combout\))) # (!\d2[2]~5_combout\ & (\d2[3]~7_combout\ & !\d2[0]~0_combout\)))) # (!\d2[1]~2_combout\ & (!\d2[3]~7_combout\ & (\d2[2]~5_combout\ $ (\d2[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100101000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d2[2]~5_combout\,
	datab => \d2[1]~2_combout\,
	datac => \d2[3]~7_combout\,
	datad => \d2[0]~0_combout\,
	combout => \U_H2|Mux3~0_combout\);

-- Location: LCCOMB_X70_Y46_N0
\U_H2|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H2|Mux2~0_combout\ = (\d2[1]~2_combout\ & (((!\d2[3]~7_combout\ & \d2[0]~0_combout\)))) # (!\d2[1]~2_combout\ & ((\d2[2]~5_combout\ & (!\d2[3]~7_combout\)) # (!\d2[2]~5_combout\ & ((\d2[0]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d2[2]~5_combout\,
	datab => \d2[1]~2_combout\,
	datac => \d2[3]~7_combout\,
	datad => \d2[0]~0_combout\,
	combout => \U_H2|Mux2~0_combout\);

-- Location: LCCOMB_X70_Y46_N22
\U_H2|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H2|Mux1~0_combout\ = (\d2[2]~5_combout\ & (\d2[0]~0_combout\ & (\d2[1]~2_combout\ $ (\d2[3]~7_combout\)))) # (!\d2[2]~5_combout\ & (!\d2[3]~7_combout\ & ((\d2[1]~2_combout\) # (\d2[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d2[2]~5_combout\,
	datab => \d2[1]~2_combout\,
	datac => \d2[3]~7_combout\,
	datad => \d2[0]~0_combout\,
	combout => \U_H2|Mux1~0_combout\);

-- Location: LCCOMB_X70_Y46_N12
\U_H2|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H2|Mux0~0_combout\ = (\d2[0]~0_combout\ & ((\d2[3]~7_combout\) # (\d2[2]~5_combout\ $ (\d2[1]~2_combout\)))) # (!\d2[0]~0_combout\ & ((\d2[1]~2_combout\) # (\d2[2]~5_combout\ $ (\d2[3]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011011011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d2[2]~5_combout\,
	datab => \d2[1]~2_combout\,
	datac => \d2[3]~7_combout\,
	datad => \d2[0]~0_combout\,
	combout => \U_H2|Mux0~0_combout\);

-- Location: LCCOMB_X57_Y47_N0
\Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ = \U_SEL_DISP|Mux2~0_combout\ $ (VCC)
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ = CARRY(\U_SEL_DISP|Mux2~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_SEL_DISP|Mux2~0_combout\,
	datad => VCC,
	combout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\);

-- Location: LCCOMB_X57_Y47_N2
\Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ = (\U_SEL_DISP|Mux1~0_combout\ & (\Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ & VCC)) # (!\U_SEL_DISP|Mux1~0_combout\ & 
-- (!\Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ = CARRY((!\U_SEL_DISP|Mux1~0_combout\ & !\Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SEL_DISP|Mux1~0_combout\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\,
	combout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\);

-- Location: LCCOMB_X57_Y47_N4
\Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ = (\Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ & (\SW[2]~input_o\ & (\SW[1]~input_o\ & VCC))) # (!\Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ & 
-- ((((\SW[2]~input_o\ & \SW[1]~input_o\)))))
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ = CARRY((\SW[2]~input_o\ & (\SW[1]~input_o\ & !\Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011100001000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[1]~input_o\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\,
	combout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\);

-- Location: LCCOMB_X57_Y47_N6
\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ = !\Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\,
	combout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\);

-- Location: LCCOMB_X56_Y47_N10
\Div0|auto_generated|divider|divider|StageOut[18]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[18]~23_combout\ = (!\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[18]~23_combout\);

-- Location: LCCOMB_X56_Y47_N28
\Div0|auto_generated|divider|divider|StageOut[18]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[18]~22_combout\ = (\SW[1]~input_o\ & (\SW[2]~input_o\ & \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[18]~22_combout\);

-- Location: LCCOMB_X56_Y47_N26
\Div0|auto_generated|divider|divider|StageOut[17]~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[17]~35_combout\ = (\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\SW[1]~input_o\ & (\SW[0]~input_o\)) # (!\SW[1]~input_o\ & ((\SW[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[17]~35_combout\);

-- Location: LCCOMB_X56_Y47_N0
\Div0|auto_generated|divider|divider|StageOut[17]~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[17]~24_combout\ = (!\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[17]~24_combout\);

-- Location: LCCOMB_X56_Y47_N12
\Div0|auto_generated|divider|divider|StageOut[16]~36\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[16]~36_combout\ = (\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\SW[1]~input_o\ & (!\SW[0]~input_o\)) # (!\SW[1]~input_o\ & ((\SW[0]~input_o\) # (\SW[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[16]~36_combout\);

-- Location: LCCOMB_X56_Y47_N14
\Div0|auto_generated|divider|divider|StageOut[16]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[16]~25_combout\ = (\Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ & !\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[16]~25_combout\);

-- Location: LCCOMB_X56_Y47_N30
\Div0|auto_generated|divider|divider|StageOut[15]~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[15]~37_combout\ = (\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\SW[2]~input_o\ $ (((\SW[1]~input_o\) # (!\SW[0]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[15]~37_combout\);

-- Location: LCCOMB_X57_Y46_N28
\Div0|auto_generated|divider|divider|add_sub_3_result_int[0]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\ = \SW[2]~input_o\ $ (!\U_SEL_DISP|Mux3~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datad => \U_SEL_DISP|Mux3~0_combout\,
	combout => \Div0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\);

-- Location: LCCOMB_X56_Y47_N4
\Div0|auto_generated|divider|divider|StageOut[15]~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[15]~26_combout\ = (\Div0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\ & !\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[15]~26_combout\);

-- Location: LCCOMB_X56_Y47_N16
\Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = (((\Div0|auto_generated|divider|divider|StageOut[15]~37_combout\) # (\Div0|auto_generated|divider|divider|StageOut[15]~26_combout\)))
-- \Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY((\Div0|auto_generated|divider|divider|StageOut[15]~37_combout\) # (\Div0|auto_generated|divider|divider|StageOut[15]~26_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[15]~37_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[15]~26_combout\,
	datad => VCC,
	combout => \Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X56_Y47_N18
\Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (((\Div0|auto_generated|divider|divider|StageOut[16]~36_combout\) # 
-- (\Div0|auto_generated|divider|divider|StageOut[16]~25_combout\)))) # (!\Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (!\Div0|auto_generated|divider|divider|StageOut[16]~36_combout\ & 
-- (!\Div0|auto_generated|divider|divider|StageOut[16]~25_combout\)))
-- \Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\Div0|auto_generated|divider|divider|StageOut[16]~36_combout\ & (!\Div0|auto_generated|divider|divider|StageOut[16]~25_combout\ & 
-- !\Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[16]~36_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[16]~25_combout\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X56_Y47_N20
\Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & (((\Div0|auto_generated|divider|divider|StageOut[17]~35_combout\) # 
-- (\Div0|auto_generated|divider|divider|StageOut[17]~24_combout\)))) # (!\Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((((\Div0|auto_generated|divider|divider|StageOut[17]~35_combout\) # 
-- (\Div0|auto_generated|divider|divider|StageOut[17]~24_combout\)))))
-- \Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((!\Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((\Div0|auto_generated|divider|divider|StageOut[17]~35_combout\) # 
-- (\Div0|auto_generated|divider|divider|StageOut[17]~24_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[17]~35_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[17]~24_combout\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X56_Y47_N22
\Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ = CARRY((!\Div0|auto_generated|divider|divider|StageOut[18]~23_combout\ & (!\Div0|auto_generated|divider|divider|StageOut[18]~22_combout\ & 
-- !\Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[18]~23_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[18]~22_combout\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	cout => \Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\);

-- Location: LCCOMB_X56_Y47_N24
\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\,
	combout => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X60_Y43_N2
\Div0|auto_generated|divider|divider|StageOut[23]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[23]~27_combout\ = (\Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & !\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[23]~27_combout\);

-- Location: LCCOMB_X56_Y47_N2
\Div0|auto_generated|divider|divider|StageOut[23]~38\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[23]~38_combout\ = (\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\Div0|auto_generated|divider|divider|StageOut[17]~35_combout\) # 
-- ((!\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datab => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \Div0|auto_generated|divider|divider|StageOut[17]~35_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[23]~38_combout\);

-- Location: LCCOMB_X56_Y47_N8
\Div0|auto_generated|divider|divider|StageOut[22]~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[22]~39_combout\ = (\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\Div0|auto_generated|divider|divider|StageOut[16]~36_combout\) # 
-- ((\Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ & !\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[16]~36_combout\,
	datab => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[22]~39_combout\);

-- Location: LCCOMB_X59_Y43_N4
\Div0|auto_generated|divider|divider|StageOut[22]~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[22]~28_combout\ = (\Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ & !\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[22]~28_combout\);

-- Location: LCCOMB_X56_Y47_N6
\Div0|auto_generated|divider|divider|StageOut[21]~40\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[21]~40_combout\ = (\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\Div0|auto_generated|divider|divider|StageOut[15]~37_combout\) # 
-- ((\Div0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\ & !\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[15]~37_combout\,
	datab => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \Div0|auto_generated|divider|divider|add_sub_3_result_int[0]~8_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[21]~40_combout\);

-- Location: LCCOMB_X60_Y43_N12
\Div0|auto_generated|divider|divider|StageOut[21]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[21]~29_combout\ = (\Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ & !\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[21]~29_combout\);

-- Location: LCCOMB_X57_Y46_N26
\Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ = \SW[0]~input_o\ $ (\U_SEL_DISP|Mux4~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[0]~input_o\,
	datad => \U_SEL_DISP|Mux4~0_combout\,
	combout => \Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\);

-- Location: LCCOMB_X60_Y43_N6
\Div0|auto_generated|divider|divider|StageOut[20]~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[20]~30_combout\ = (!\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[20]~30_combout\);

-- Location: LCCOMB_X57_Y47_N22
\Div0|auto_generated|divider|divider|StageOut[20]~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[20]~41_combout\ = (\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (\SW[0]~input_o\ $ (((\SW[1]~input_o\ & !\SW[2]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010011000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[0]~input_o\,
	datab => \SW[1]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[20]~41_combout\);

-- Location: LCCOMB_X59_Y43_N8
\Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\Div0|auto_generated|divider|divider|StageOut[20]~30_combout\) # (\Div0|auto_generated|divider|divider|StageOut[20]~41_combout\)))
-- \Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\Div0|auto_generated|divider|divider|StageOut[20]~30_combout\) # (\Div0|auto_generated|divider|divider|StageOut[20]~41_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[20]~30_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[20]~41_combout\,
	datad => VCC,
	combout => \Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X59_Y43_N10
\Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\Div0|auto_generated|divider|divider|StageOut[21]~40_combout\) # 
-- (\Div0|auto_generated|divider|divider|StageOut[21]~29_combout\)))) # (!\Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\Div0|auto_generated|divider|divider|StageOut[21]~40_combout\ & 
-- (!\Div0|auto_generated|divider|divider|StageOut[21]~29_combout\)))
-- \Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\Div0|auto_generated|divider|divider|StageOut[21]~40_combout\ & (!\Div0|auto_generated|divider|divider|StageOut[21]~29_combout\ & 
-- !\Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[21]~40_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[21]~29_combout\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X59_Y43_N12
\Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\Div0|auto_generated|divider|divider|StageOut[22]~39_combout\) # 
-- (\Div0|auto_generated|divider|divider|StageOut[22]~28_combout\)))) # (!\Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\Div0|auto_generated|divider|divider|StageOut[22]~39_combout\) # 
-- (\Div0|auto_generated|divider|divider|StageOut[22]~28_combout\)))))
-- \Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\Div0|auto_generated|divider|divider|StageOut[22]~39_combout\) # 
-- (\Div0|auto_generated|divider|divider|StageOut[22]~28_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[22]~39_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[22]~28_combout\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X59_Y43_N14
\Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ = CARRY((!\Div0|auto_generated|divider|divider|StageOut[23]~27_combout\ & (!\Div0|auto_generated|divider|divider|StageOut[23]~38_combout\ & 
-- !\Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[23]~27_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[23]~38_combout\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	cout => \Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\);

-- Location: LCCOMB_X59_Y43_N16
\Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = \Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\,
	combout => \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\);

-- Location: LCCOMB_X60_Y43_N14
\Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ = \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ $ (GND)
-- \Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ = CARRY(!\Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => VCC,
	combout => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	cout => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\);

-- Location: LCCOMB_X60_Y43_N16
\Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ = (\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (!\Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\)) # 
-- (!\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (\Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & VCC))
-- \Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ = CARRY((\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & !\Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => VCC,
	cin => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~1\,
	combout => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	cout => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\);

-- Location: LCCOMB_X60_Y43_N18
\Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ = (\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (!\Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & VCC)) # 
-- (!\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ $ (GND)))
-- \Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ = CARRY((!\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & !\Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => VCC,
	cin => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~3\,
	combout => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	cout => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\);

-- Location: LCCOMB_X60_Y43_N20
\Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ = CARRY(!\Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~5\,
	cout => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\);

-- Location: LCCOMB_X60_Y43_N22
\Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~9_cout\ = CARRY(!\Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\,
	cout => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~9_cout\);

-- Location: LCCOMB_X60_Y43_N24
\Mod1|auto_generated|divider|divider|add_sub_6_result_int[6]~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod1|auto_generated|divider|divider|add_sub_6_result_int[6]~11_cout\ = CARRY(!\Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~9_cout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[5]~9_cout\,
	cout => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[6]~11_cout\);

-- Location: LCCOMB_X60_Y43_N26
\Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ = \Mod1|auto_generated|divider|divider|add_sub_6_result_int[6]~11_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[6]~11_cout\,
	combout => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\);

-- Location: LCCOMB_X60_Y43_N10
\d3[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d3[1]~2_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\ & ((\Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((!\Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))) # 
-- (!\Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & (\Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	datab => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	datac => \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \U_CORE|U_FSM|estado.PREPARO~q\,
	combout => \d3[1]~2_combout\);

-- Location: LCCOMB_X63_Y40_N26
\d3[1]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d3[1]~3_combout\ = (\d3[1]~2_combout\) # ((!\U_CORE|U_FSM|estado.PREPARO~q\ & \U_CORE|U_ROM_CUR|DATA_OUT~31_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.PREPARO~q\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~31_combout\,
	datad => \d3[1]~2_combout\,
	combout => \d3[1]~3_combout\);

-- Location: LCCOMB_X60_Y43_N28
\d3[2]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d3[2]~4_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\ & ((\Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & (!\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)) # 
-- (!\Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.PREPARO~q\,
	datab => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	datad => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	combout => \d3[2]~4_combout\);

-- Location: LCCOMB_X63_Y40_N24
\d3[2]~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d3[2]~5_combout\ = (\d3[2]~4_combout\) # ((!\U_CORE|U_FSM|estado.PREPARO~q\ & \U_CORE|U_ROM_CUR|DATA_OUT~34_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.PREPARO~q\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~34_combout\,
	datad => \d3[2]~4_combout\,
	combout => \d3[2]~5_combout\);

-- Location: LCCOMB_X60_Y43_N4
\d3[3]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d3[3]~6_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\ & ((\Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((!\Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))) # 
-- (!\Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & (\Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	datab => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	datac => \Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \U_CORE|U_FSM|estado.PREPARO~q\,
	combout => \d3[3]~6_combout\);

-- Location: LCCOMB_X63_Y40_N14
\d3[3]~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d3[3]~7_combout\ = (\d3[3]~6_combout\) # ((!\U_CORE|U_FSM|estado.PREPARO~q\ & \U_CORE|U_ROM_CUR|DATA_OUT~37_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.PREPARO~q\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~37_combout\,
	datad => \d3[3]~6_combout\,
	combout => \d3[3]~7_combout\);

-- Location: LCCOMB_X59_Y43_N6
\Div0|auto_generated|divider|divider|StageOut[28]~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[28]~31_combout\ = (\Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ & !\Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[28]~31_combout\);

-- Location: LCCOMB_X59_Y43_N18
\Div0|auto_generated|divider|divider|StageOut[28]~42\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[28]~42_combout\ = (\Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\Div0|auto_generated|divider|divider|StageOut[22]~39_combout\) # 
-- ((!\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[22]~39_combout\,
	datab => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[28]~42_combout\);

-- Location: LCCOMB_X59_Y43_N0
\Div0|auto_generated|divider|divider|StageOut[27]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[27]~32_combout\ = (\Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ & !\Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[27]~32_combout\);

-- Location: LCCOMB_X59_Y43_N20
\Div0|auto_generated|divider|divider|StageOut[27]~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[27]~43_combout\ = (\Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\Div0|auto_generated|divider|divider|StageOut[21]~40_combout\) # 
-- ((!\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[21]~40_combout\,
	datab => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[27]~43_combout\);

-- Location: LCCOMB_X60_Y43_N30
\Div0|auto_generated|divider|divider|StageOut[26]~44\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[26]~44_combout\ = (\Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\Div0|auto_generated|divider|divider|StageOut[20]~41_combout\) # 
-- ((\Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\ & !\Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|add_sub_4_result_int[0]~10_combout\,
	datab => \Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \Div0|auto_generated|divider|divider|StageOut[20]~41_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[26]~44_combout\);

-- Location: LCCOMB_X59_Y43_N2
\Div0|auto_generated|divider|divider|StageOut[26]~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[26]~33_combout\ = (\Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ & !\Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[26]~33_combout\);

-- Location: LCCOMB_X58_Y44_N30
\Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ = (!\SW[0]~input_o\ & !\U_SEL_DISP|Mux0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[0]~input_o\,
	datad => \U_SEL_DISP|Mux0~0_combout\,
	combout => \Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\);

-- Location: LCCOMB_X58_Y43_N16
\Div0|auto_generated|divider|divider|StageOut[25]~34\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[25]~34_combout\ = (\Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\ & !\Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Div0|auto_generated|divider|divider|add_sub_5_result_int[0]~10_combout\,
	datad => \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[25]~34_combout\);

-- Location: LCCOMB_X56_Y43_N0
\Div0|auto_generated|divider|divider|StageOut[25]~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|StageOut[25]~45_combout\ = (!\SW[0]~input_o\ & (\Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((!\SW[2]~input_o\) # (!\SW[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[1]~input_o\,
	datab => \SW[0]~input_o\,
	datac => \SW[2]~input_o\,
	datad => \Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \Div0|auto_generated|divider|divider|StageOut[25]~45_combout\);

-- Location: LCCOMB_X59_Y43_N22
\Div0|auto_generated|divider|divider|op_5~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~1_cout\ = CARRY((\Div0|auto_generated|divider|divider|StageOut[25]~34_combout\) # (\Div0|auto_generated|divider|divider|StageOut[25]~45_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[25]~34_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[25]~45_combout\,
	datad => VCC,
	cout => \Div0|auto_generated|divider|divider|op_5~1_cout\);

-- Location: LCCOMB_X59_Y43_N24
\Div0|auto_generated|divider|divider|op_5~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~3_cout\ = CARRY((!\Div0|auto_generated|divider|divider|StageOut[26]~44_combout\ & (!\Div0|auto_generated|divider|divider|StageOut[26]~33_combout\ & !\Div0|auto_generated|divider|divider|op_5~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[26]~44_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[26]~33_combout\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|op_5~1_cout\,
	cout => \Div0|auto_generated|divider|divider|op_5~3_cout\);

-- Location: LCCOMB_X59_Y43_N26
\Div0|auto_generated|divider|divider|op_5~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~5_cout\ = CARRY((!\Div0|auto_generated|divider|divider|op_5~3_cout\ & ((\Div0|auto_generated|divider|divider|StageOut[27]~32_combout\) # (\Div0|auto_generated|divider|divider|StageOut[27]~43_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[27]~32_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[27]~43_combout\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|op_5~3_cout\,
	cout => \Div0|auto_generated|divider|divider|op_5~5_cout\);

-- Location: LCCOMB_X59_Y43_N28
\Div0|auto_generated|divider|divider|op_5~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~7_cout\ = CARRY((!\Div0|auto_generated|divider|divider|StageOut[28]~31_combout\ & (!\Div0|auto_generated|divider|divider|StageOut[28]~42_combout\ & !\Div0|auto_generated|divider|divider|op_5~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Div0|auto_generated|divider|divider|StageOut[28]~31_combout\,
	datab => \Div0|auto_generated|divider|divider|StageOut[28]~42_combout\,
	datad => VCC,
	cin => \Div0|auto_generated|divider|divider|op_5~5_cout\,
	cout => \Div0|auto_generated|divider|divider|op_5~7_cout\);

-- Location: LCCOMB_X59_Y43_N30
\Div0|auto_generated|divider|divider|op_5~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div0|auto_generated|divider|divider|op_5~8_combout\ = \Div0|auto_generated|divider|divider|op_5~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Div0|auto_generated|divider|divider|op_5~7_cout\,
	combout => \Div0|auto_generated|divider|divider|op_5~8_combout\);

-- Location: LCCOMB_X60_Y43_N0
\Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~14_combout\ = !\Div0|auto_generated|divider|divider|op_5~8_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Div0|auto_generated|divider|divider|op_5~8_combout\,
	combout => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~14_combout\);

-- Location: LCCOMB_X60_Y43_N8
\d3[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d3[0]~0_combout\ = (\Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & (!\Div0|auto_generated|divider|divider|op_5~8_combout\)) # (!\Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & 
-- ((\Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Div0|auto_generated|divider|divider|op_5~8_combout\,
	datac => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	datad => \Mod1|auto_generated|divider|divider|add_sub_6_result_int[0]~14_combout\,
	combout => \d3[0]~0_combout\);

-- Location: LCCOMB_X63_Y40_N28
\d3[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d3[0]~1_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\ & ((\d3[0]~0_combout\))) # (!\U_CORE|U_FSM|estado.PREPARO~q\ & (\U_CORE|U_ROM_CUR|DATA_OUT~28_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CORE|U_FSM|estado.PREPARO~q\,
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~28_combout\,
	datad => \d3[0]~0_combout\,
	combout => \d3[0]~1_combout\);

-- Location: LCCOMB_X63_Y40_N20
\U_H3|Mux6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H3|Mux6~0_combout\ = (\d3[2]~5_combout\ & (!\d3[1]~3_combout\ & (\d3[3]~7_combout\ $ (!\d3[0]~1_combout\)))) # (!\d3[2]~5_combout\ & (\d3[0]~1_combout\ & (\d3[1]~3_combout\ $ (!\d3[3]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d3[1]~3_combout\,
	datab => \d3[2]~5_combout\,
	datac => \d3[3]~7_combout\,
	datad => \d3[0]~1_combout\,
	combout => \U_H3|Mux6~0_combout\);

-- Location: LCCOMB_X63_Y40_N30
\U_H3|Mux5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H3|Mux5~0_combout\ = (\d3[1]~3_combout\ & ((\d3[0]~1_combout\ & ((\d3[3]~7_combout\))) # (!\d3[0]~1_combout\ & (\d3[2]~5_combout\)))) # (!\d3[1]~3_combout\ & (\d3[2]~5_combout\ & (\d3[3]~7_combout\ $ (\d3[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d3[1]~3_combout\,
	datab => \d3[2]~5_combout\,
	datac => \d3[3]~7_combout\,
	datad => \d3[0]~1_combout\,
	combout => \U_H3|Mux5~0_combout\);

-- Location: LCCOMB_X63_Y40_N16
\U_H3|Mux4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H3|Mux4~0_combout\ = (\d3[2]~5_combout\ & (\d3[3]~7_combout\ & ((\d3[1]~3_combout\) # (!\d3[0]~1_combout\)))) # (!\d3[2]~5_combout\ & (\d3[1]~3_combout\ & (!\d3[3]~7_combout\ & !\d3[0]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d3[1]~3_combout\,
	datab => \d3[2]~5_combout\,
	datac => \d3[3]~7_combout\,
	datad => \d3[0]~1_combout\,
	combout => \U_H3|Mux4~0_combout\);

-- Location: LCCOMB_X63_Y40_N22
\U_H3|Mux3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H3|Mux3~0_combout\ = (\d3[1]~3_combout\ & ((\d3[2]~5_combout\ & ((\d3[0]~1_combout\))) # (!\d3[2]~5_combout\ & (\d3[3]~7_combout\ & !\d3[0]~1_combout\)))) # (!\d3[1]~3_combout\ & (!\d3[3]~7_combout\ & (\d3[2]~5_combout\ $ (\d3[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100100100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d3[1]~3_combout\,
	datab => \d3[2]~5_combout\,
	datac => \d3[3]~7_combout\,
	datad => \d3[0]~1_combout\,
	combout => \U_H3|Mux3~0_combout\);

-- Location: LCCOMB_X63_Y40_N0
\U_H3|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H3|Mux2~0_combout\ = (\d3[1]~3_combout\ & (((!\d3[3]~7_combout\ & \d3[0]~1_combout\)))) # (!\d3[1]~3_combout\ & ((\d3[2]~5_combout\ & (!\d3[3]~7_combout\)) # (!\d3[2]~5_combout\ & ((\d3[0]~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d3[1]~3_combout\,
	datab => \d3[2]~5_combout\,
	datac => \d3[3]~7_combout\,
	datad => \d3[0]~1_combout\,
	combout => \U_H3|Mux2~0_combout\);

-- Location: LCCOMB_X63_Y40_N6
\U_H3|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H3|Mux1~0_combout\ = (\d3[1]~3_combout\ & (!\d3[3]~7_combout\ & ((\d3[0]~1_combout\) # (!\d3[2]~5_combout\)))) # (!\d3[1]~3_combout\ & (\d3[0]~1_combout\ & (\d3[2]~5_combout\ $ (!\d3[3]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d3[1]~3_combout\,
	datab => \d3[2]~5_combout\,
	datac => \d3[3]~7_combout\,
	datad => \d3[0]~1_combout\,
	combout => \U_H3|Mux1~0_combout\);

-- Location: LCCOMB_X63_Y40_N4
\U_H3|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H3|Mux0~0_combout\ = (\d3[0]~1_combout\ & ((\d3[3]~7_combout\) # (\d3[1]~3_combout\ $ (\d3[2]~5_combout\)))) # (!\d3[0]~1_combout\ & ((\d3[1]~3_combout\) # (\d3[2]~5_combout\ $ (\d3[3]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011010111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d3[1]~3_combout\,
	datab => \d3[2]~5_combout\,
	datac => \d3[3]~7_combout\,
	datad => \d3[0]~1_combout\,
	combout => \U_H3|Mux0~0_combout\);

-- Location: LCCOMB_X57_Y47_N10
\Div1|auto_generated|divider|divider|op_5~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div1|auto_generated|divider|divider|op_5~1_cout\ = CARRY(\SW[0]~input_o\ $ (\U_SEL_DISP|Mux4~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[0]~input_o\,
	datab => \U_SEL_DISP|Mux4~0_combout\,
	datad => VCC,
	cout => \Div1|auto_generated|divider|divider|op_5~1_cout\);

-- Location: LCCOMB_X57_Y47_N12
\Div1|auto_generated|divider|divider|op_5~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div1|auto_generated|divider|divider|op_5~3_cout\ = CARRY((!\Div1|auto_generated|divider|divider|op_5~1_cout\ & (\SW[2]~input_o\ $ (\U_SEL_DISP|Mux3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \U_SEL_DISP|Mux3~0_combout\,
	datad => VCC,
	cin => \Div1|auto_generated|divider|divider|op_5~1_cout\,
	cout => \Div1|auto_generated|divider|divider|op_5~3_cout\);

-- Location: LCCOMB_X57_Y47_N14
\Div1|auto_generated|divider|divider|op_5~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div1|auto_generated|divider|divider|op_5~5_cout\ = CARRY((\U_SEL_DISP|Mux2~0_combout\) # (!\Div1|auto_generated|divider|divider|op_5~3_cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SEL_DISP|Mux2~0_combout\,
	datad => VCC,
	cin => \Div1|auto_generated|divider|divider|op_5~3_cout\,
	cout => \Div1|auto_generated|divider|divider|op_5~5_cout\);

-- Location: LCCOMB_X57_Y47_N16
\Div1|auto_generated|divider|divider|op_5~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div1|auto_generated|divider|divider|op_5~7_cout\ = CARRY((!\Div1|auto_generated|divider|divider|op_5~5_cout\) # (!\U_SEL_DISP|Mux1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SEL_DISP|Mux1~0_combout\,
	datad => VCC,
	cin => \Div1|auto_generated|divider|divider|op_5~5_cout\,
	cout => \Div1|auto_generated|divider|divider|op_5~7_cout\);

-- Location: LCCOMB_X57_Y47_N18
\Div1|auto_generated|divider|divider|op_5~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div1|auto_generated|divider|divider|op_5~9_cout\ = CARRY((\SW[2]~input_o\ & (\SW[1]~input_o\ & !\Div1|auto_generated|divider|divider|op_5~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \SW[2]~input_o\,
	datab => \SW[1]~input_o\,
	datad => VCC,
	cin => \Div1|auto_generated|divider|divider|op_5~7_cout\,
	cout => \Div1|auto_generated|divider|divider|op_5~9_cout\);

-- Location: LCCOMB_X57_Y47_N20
\Div1|auto_generated|divider|divider|op_5~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Div1|auto_generated|divider|divider|op_5~10_combout\ = !\Div1|auto_generated|divider|divider|op_5~9_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Div1|auto_generated|divider|divider|op_5~9_cout\,
	combout => \Div1|auto_generated|divider|divider|op_5~10_combout\);

-- Location: LCCOMB_X63_Y40_N10
\d4[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d4[0]~0_combout\ = (\U_CORE|U_FSM|estado.PREPARO~q\ & ((!\Div1|auto_generated|divider|divider|op_5~10_combout\))) # (!\U_CORE|U_FSM|estado.PREPARO~q\ & (\U_CORE|U_ROM_CUR|DATA_OUT~42_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_ROM_CUR|DATA_OUT~42_combout\,
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \Div1|auto_generated|divider|divider|op_5~10_combout\,
	combout => \d4[0]~0_combout\);

-- Location: LCCOMB_X63_Y40_N12
\d4[2]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d4[2]~2_combout\ = (!\U_CORE|U_FSM|estado.PREPARO~q\ & \U_CORE|U_ROM_CUR|DATA_OUT~48_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~48_combout\,
	combout => \d4[2]~2_combout\);

-- Location: LCCOMB_X59_Y38_N16
\d4[1]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d4[1]~1_combout\ = (!\U_CORE|U_FSM|estado.PREPARO~q\ & ((\U_CORE|U_CNT|idx\(6) & (\U_CORE|U_ROM_CUR|DATA_OUT~45_combout\)) # (!\U_CORE|U_CNT|idx\(6) & ((\U_CORE|U_ROM_CUR|Mux2~7_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.PREPARO~q\,
	datab => \U_CORE|U_CNT|idx\(6),
	datac => \U_CORE|U_ROM_CUR|DATA_OUT~45_combout\,
	datad => \U_CORE|U_ROM_CUR|Mux2~7_combout\,
	combout => \d4[1]~1_combout\);

-- Location: LCCOMB_X63_Y40_N18
\d4[3]~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \d4[3]~3_combout\ = (!\U_CORE|U_FSM|estado.PREPARO~q\ & \U_CORE|U_ROM_CUR|DATA_OUT~52_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_CORE|U_FSM|estado.PREPARO~q\,
	datad => \U_CORE|U_ROM_CUR|DATA_OUT~52_combout\,
	combout => \d4[3]~3_combout\);

-- Location: LCCOMB_X67_Y40_N16
\U_H4|Mux6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux6~0_combout\ = (\d4[2]~2_combout\ & (!\d4[1]~1_combout\ & (\d4[0]~0_combout\ $ (!\d4[3]~3_combout\)))) # (!\d4[2]~2_combout\ & (\d4[0]~0_combout\ & (\d4[1]~1_combout\ $ (!\d4[3]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d4[0]~0_combout\,
	datab => \d4[2]~2_combout\,
	datac => \d4[1]~1_combout\,
	datad => \d4[3]~3_combout\,
	combout => \U_H4|Mux6~0_combout\);

-- Location: LCCOMB_X67_Y40_N10
\U_H4|Mux6~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux6~1_combout\ = (\U_H4|Mux6~0_combout\) # ((\U_CORE|U_FSM|estado.PREPARO~q\ & ((!\U_SEL_DISP|Mux1~0_combout\) # (!\U_SEL_DISP|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.PREPARO~q\,
	datab => \U_SEL_DISP|Mux0~0_combout\,
	datac => \U_SEL_DISP|Mux1~0_combout\,
	datad => \U_H4|Mux6~0_combout\,
	combout => \U_H4|Mux6~1_combout\);

-- Location: LCCOMB_X67_Y40_N28
\U_H4|Mux5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux5~0_combout\ = (\d4[1]~1_combout\ & ((\d4[0]~0_combout\ & ((\d4[3]~3_combout\))) # (!\d4[0]~0_combout\ & (\d4[2]~2_combout\)))) # (!\d4[1]~1_combout\ & (\d4[2]~2_combout\ & (\d4[0]~0_combout\ $ (\d4[3]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d4[0]~0_combout\,
	datab => \d4[2]~2_combout\,
	datac => \d4[1]~1_combout\,
	datad => \d4[3]~3_combout\,
	combout => \U_H4|Mux5~0_combout\);

-- Location: LCCOMB_X67_Y40_N6
\U_H4|Mux5~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux5~1_combout\ = (\U_H4|Mux5~0_combout\) # ((\U_CORE|U_FSM|estado.PREPARO~q\ & ((!\U_SEL_DISP|Mux1~0_combout\) # (!\U_SEL_DISP|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.PREPARO~q\,
	datab => \U_SEL_DISP|Mux0~0_combout\,
	datac => \U_SEL_DISP|Mux1~0_combout\,
	datad => \U_H4|Mux5~0_combout\,
	combout => \U_H4|Mux5~1_combout\);

-- Location: LCCOMB_X67_Y40_N12
\U_H4|Mux4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux4~0_combout\ = (\d4[2]~2_combout\ & (\d4[3]~3_combout\ & ((\d4[1]~1_combout\) # (!\d4[0]~0_combout\)))) # (!\d4[2]~2_combout\ & (!\d4[0]~0_combout\ & (\d4[1]~1_combout\ & !\d4[3]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d4[0]~0_combout\,
	datab => \d4[2]~2_combout\,
	datac => \d4[1]~1_combout\,
	datad => \d4[3]~3_combout\,
	combout => \U_H4|Mux4~0_combout\);

-- Location: LCCOMB_X67_Y40_N14
\U_H4|Mux4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux4~1_combout\ = (\U_H4|Mux4~0_combout\) # ((\U_CORE|U_FSM|estado.PREPARO~q\ & ((!\U_SEL_DISP|Mux1~0_combout\) # (!\U_SEL_DISP|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_H4|Mux4~0_combout\,
	datab => \U_SEL_DISP|Mux0~0_combout\,
	datac => \U_SEL_DISP|Mux1~0_combout\,
	datad => \U_CORE|U_FSM|estado.PREPARO~q\,
	combout => \U_H4|Mux4~1_combout\);

-- Location: LCCOMB_X67_Y40_N24
\U_H4|Mux3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux3~0_combout\ = (\d4[1]~1_combout\ & ((\d4[0]~0_combout\ & (\d4[2]~2_combout\)) # (!\d4[0]~0_combout\ & (!\d4[2]~2_combout\ & \d4[3]~3_combout\)))) # (!\d4[1]~1_combout\ & (!\d4[3]~3_combout\ & (\d4[0]~0_combout\ $ (\d4[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d4[0]~0_combout\,
	datab => \d4[2]~2_combout\,
	datac => \d4[1]~1_combout\,
	datad => \d4[3]~3_combout\,
	combout => \U_H4|Mux3~0_combout\);

-- Location: LCCOMB_X67_Y40_N22
\U_H4|Mux3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux3~1_combout\ = (\U_H4|Mux3~0_combout\) # ((\U_CORE|U_FSM|estado.PREPARO~q\ & ((!\U_SEL_DISP|Mux1~0_combout\) # (!\U_SEL_DISP|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.PREPARO~q\,
	datab => \U_SEL_DISP|Mux0~0_combout\,
	datac => \U_SEL_DISP|Mux1~0_combout\,
	datad => \U_H4|Mux3~0_combout\,
	combout => \U_H4|Mux3~1_combout\);

-- Location: LCCOMB_X67_Y40_N20
\U_H4|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux2~0_combout\ = (\d4[1]~1_combout\ & (\d4[0]~0_combout\ & ((!\d4[3]~3_combout\)))) # (!\d4[1]~1_combout\ & ((\d4[2]~2_combout\ & ((!\d4[3]~3_combout\))) # (!\d4[2]~2_combout\ & (\d4[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d4[0]~0_combout\,
	datab => \d4[2]~2_combout\,
	datac => \d4[1]~1_combout\,
	datad => \d4[3]~3_combout\,
	combout => \U_H4|Mux2~0_combout\);

-- Location: LCCOMB_X67_Y40_N26
\U_H4|Mux2~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux2~1_combout\ = (\U_H4|Mux2~0_combout\) # ((\U_CORE|U_FSM|estado.PREPARO~q\ & ((!\U_SEL_DISP|Mux1~0_combout\) # (!\U_SEL_DISP|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.PREPARO~q\,
	datab => \U_SEL_DISP|Mux0~0_combout\,
	datac => \U_SEL_DISP|Mux1~0_combout\,
	datad => \U_H4|Mux2~0_combout\,
	combout => \U_H4|Mux2~1_combout\);

-- Location: LCCOMB_X67_Y40_N8
\U_H4|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux1~0_combout\ = (\d4[0]~0_combout\ & (\d4[3]~3_combout\ $ (((\d4[1]~1_combout\) # (!\d4[2]~2_combout\))))) # (!\d4[0]~0_combout\ & (!\d4[2]~2_combout\ & (\d4[1]~1_combout\ & !\d4[3]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d4[0]~0_combout\,
	datab => \d4[2]~2_combout\,
	datac => \d4[1]~1_combout\,
	datad => \d4[3]~3_combout\,
	combout => \U_H4|Mux1~0_combout\);

-- Location: LCCOMB_X67_Y40_N18
\U_H4|Mux1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux1~1_combout\ = (\U_H4|Mux1~0_combout\) # ((\U_CORE|U_FSM|estado.PREPARO~q\ & ((!\U_SEL_DISP|Mux1~0_combout\) # (!\U_SEL_DISP|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_H4|Mux1~0_combout\,
	datab => \U_SEL_DISP|Mux0~0_combout\,
	datac => \U_SEL_DISP|Mux1~0_combout\,
	datad => \U_CORE|U_FSM|estado.PREPARO~q\,
	combout => \U_H4|Mux1~1_combout\);

-- Location: LCCOMB_X67_Y40_N0
\U_H4|Mux0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux0~0_combout\ = (\d4[0]~0_combout\ & ((\d4[3]~3_combout\) # (\d4[2]~2_combout\ $ (\d4[1]~1_combout\)))) # (!\d4[0]~0_combout\ & ((\d4[1]~1_combout\) # (\d4[2]~2_combout\ $ (\d4[3]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101101111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \d4[0]~0_combout\,
	datab => \d4[2]~2_combout\,
	datac => \d4[1]~1_combout\,
	datad => \d4[3]~3_combout\,
	combout => \U_H4|Mux0~0_combout\);

-- Location: LCCOMB_X67_Y40_N30
\U_H4|Mux0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \U_H4|Mux0~1_combout\ = ((\U_CORE|U_FSM|estado.PREPARO~q\ & ((!\U_SEL_DISP|Mux1~0_combout\) # (!\U_SEL_DISP|Mux0~0_combout\)))) # (!\U_H4|Mux0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CORE|U_FSM|estado.PREPARO~q\,
	datab => \U_SEL_DISP|Mux0~0_combout\,
	datac => \U_SEL_DISP|Mux1~0_combout\,
	datad => \U_H4|Mux0~0_combout\,
	combout => \U_H4|Mux0~1_combout\);

-- Location: IOIBUF_X49_Y54_N29
\KEY[1]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(1),
	o => \KEY[1]~input_o\);

-- Location: IOIBUF_X54_Y54_N29
\SW[3]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(3),
	o => \SW[3]~input_o\);

-- Location: IOIBUF_X54_Y54_N22
\SW[4]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(4),
	o => \SW[4]~input_o\);

-- Location: IOIBUF_X49_Y54_N1
\SW[5]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(5),
	o => \SW[5]~input_o\);

-- Location: IOIBUF_X54_Y54_N15
\SW[6]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(6),
	o => \SW[6]~input_o\);

-- Location: IOIBUF_X58_Y54_N29
\SW[7]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(7),
	o => \SW[7]~input_o\);

-- Location: UNVM_X0_Y40_N40
\~QUARTUS_CREATED_UNVM~\ : fiftyfivenm_unvm
-- pragma translate_off
GENERIC MAP (
	addr_range1_end_addr => -1,
	addr_range1_offset => -1,
	addr_range2_end_addr => -1,
	addr_range2_offset => -1,
	addr_range3_offset => -1,
	is_compressed_image => "false",
	is_dual_boot => "false",
	is_eram_skip => "false",
	max_ufm_valid_addr => -1,
	max_valid_addr => -1,
	min_ufm_valid_addr => -1,
	min_valid_addr => -1,
	part_name => "quartus_created_unvm",
	reserve_block => "true")
-- pragma translate_on
PORT MAP (
	nosc_ena => \~QUARTUS_CREATED_GND~I_combout\,
	xe_ye => \~QUARTUS_CREATED_GND~I_combout\,
	se => \~QUARTUS_CREATED_GND~I_combout\,
	busy => \~QUARTUS_CREATED_UNVM~~busy\);

-- Location: ADCBLOCK_X43_Y52_N0
\~QUARTUS_CREATED_ADC1~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 1,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC1~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC1~~eoc\);

-- Location: ADCBLOCK_X43_Y51_N0
\~QUARTUS_CREATED_ADC2~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 2,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC2~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC2~~eoc\);

ww_LEDR(0) <= \LEDR[0]~output_o\;

ww_LEDR(1) <= \LEDR[1]~output_o\;

ww_LEDR(2) <= \LEDR[2]~output_o\;

ww_LEDR(3) <= \LEDR[3]~output_o\;

ww_LEDR(4) <= \LEDR[4]~output_o\;

ww_LEDR(5) <= \LEDR[5]~output_o\;

ww_LEDR(6) <= \LEDR[6]~output_o\;

ww_LEDR(7) <= \LEDR[7]~output_o\;

ww_LEDR(8) <= \LEDR[8]~output_o\;

ww_LEDR(9) <= \LEDR[9]~output_o\;

ww_HEX0(0) <= \HEX0[0]~output_o\;

ww_HEX0(1) <= \HEX0[1]~output_o\;

ww_HEX0(2) <= \HEX0[2]~output_o\;

ww_HEX0(3) <= \HEX0[3]~output_o\;

ww_HEX0(4) <= \HEX0[4]~output_o\;

ww_HEX0(5) <= \HEX0[5]~output_o\;

ww_HEX0(6) <= \HEX0[6]~output_o\;

ww_HEX1(0) <= \HEX1[0]~output_o\;

ww_HEX1(1) <= \HEX1[1]~output_o\;

ww_HEX1(2) <= \HEX1[2]~output_o\;

ww_HEX1(3) <= \HEX1[3]~output_o\;

ww_HEX1(4) <= \HEX1[4]~output_o\;

ww_HEX1(5) <= \HEX1[5]~output_o\;

ww_HEX1(6) <= \HEX1[6]~output_o\;

ww_HEX2(0) <= \HEX2[0]~output_o\;

ww_HEX2(1) <= \HEX2[1]~output_o\;

ww_HEX2(2) <= \HEX2[2]~output_o\;

ww_HEX2(3) <= \HEX2[3]~output_o\;

ww_HEX2(4) <= \HEX2[4]~output_o\;

ww_HEX2(5) <= \HEX2[5]~output_o\;

ww_HEX2(6) <= \HEX2[6]~output_o\;

ww_HEX3(0) <= \HEX3[0]~output_o\;

ww_HEX3(1) <= \HEX3[1]~output_o\;

ww_HEX3(2) <= \HEX3[2]~output_o\;

ww_HEX3(3) <= \HEX3[3]~output_o\;

ww_HEX3(4) <= \HEX3[4]~output_o\;

ww_HEX3(5) <= \HEX3[5]~output_o\;

ww_HEX3(6) <= \HEX3[6]~output_o\;

ww_HEX4(0) <= \HEX4[0]~output_o\;

ww_HEX4(1) <= \HEX4[1]~output_o\;

ww_HEX4(2) <= \HEX4[2]~output_o\;

ww_HEX4(3) <= \HEX4[3]~output_o\;

ww_HEX4(4) <= \HEX4[4]~output_o\;

ww_HEX4(5) <= \HEX4[5]~output_o\;

ww_HEX4(6) <= \HEX4[6]~output_o\;

ww_HEX5(0) <= \HEX5[0]~output_o\;

ww_HEX5(1) <= \HEX5[1]~output_o\;

ww_HEX5(2) <= \HEX5[2]~output_o\;

ww_HEX5(3) <= \HEX5[3]~output_o\;

ww_HEX5(4) <= \HEX5[4]~output_o\;

ww_HEX5(5) <= \HEX5[5]~output_o\;

ww_HEX5(6) <= \HEX5[6]~output_o\;
END structure;


