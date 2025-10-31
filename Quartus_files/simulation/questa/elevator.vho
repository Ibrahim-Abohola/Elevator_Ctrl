-- Copyright (C) 2025  Altera Corporation. All rights reserved.
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, the Altera Quartus Prime License Agreement,
-- the Altera IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Altera and sold by Altera or its authorized distributors.  Please
-- refer to the Altera Software License Subscription Agreements 
-- on the Quartus Prime software download page.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 24.1std.0 Build 1077 03/04/2025 SC Lite Edition"

-- DATE "10/29/2025 21:29:34"

-- 
-- Device: Altera 5CSEMA5F31C6 Package FBGA896
-- 

-- 
-- This VHDL file should be used for Questa Intel FPGA (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY ALTERA_LNSIM;
LIBRARY CYCLONEV;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE ALTERA_LNSIM.ALTERA_LNSIM_COMPONENTS.ALL;
USE CYCLONEV.CYCLONEV_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	elevator IS
    PORT (
	CLK : IN std_logic;
	RST : IN std_logic;
	Enable : IN std_logic;
	REQUEST : IN std_logic_vector(3 DOWNTO 0);
	moving_up_led : OUT std_logic;
	moving_down_led : OUT std_logic;
	door_open_led : OUT std_logic;
	seven_seg_out : OUT std_logic_vector(6 DOWNTO 0)
	);
END elevator;

-- Design Ports Information
-- moving_up_led	=>  Location: PIN_V16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- moving_down_led	=>  Location: PIN_W16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- door_open_led	=>  Location: PIN_V17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seven_seg_out[0]	=>  Location: PIN_AE26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seven_seg_out[1]	=>  Location: PIN_AE27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seven_seg_out[2]	=>  Location: PIN_AE28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seven_seg_out[3]	=>  Location: PIN_AG27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seven_seg_out[4]	=>  Location: PIN_AF28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seven_seg_out[5]	=>  Location: PIN_AG28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seven_seg_out[6]	=>  Location: PIN_AH28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLK	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- RST	=>  Location: PIN_Y16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- REQUEST[0]	=>  Location: PIN_AB12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- REQUEST[3]	=>  Location: PIN_AF10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- REQUEST[1]	=>  Location: PIN_AC12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- REQUEST[2]	=>  Location: PIN_AF9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Enable	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF elevator IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLK : std_logic;
SIGNAL ww_RST : std_logic;
SIGNAL ww_Enable : std_logic;
SIGNAL ww_REQUEST : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_moving_up_led : std_logic;
SIGNAL ww_moving_down_led : std_logic;
SIGNAL ww_door_open_led : std_logic;
SIGNAL ww_seven_seg_out : std_logic_vector(6 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLK~input_o\ : std_logic;
SIGNAL \CLK~inputCLKENA0_outclk\ : std_logic;
SIGNAL \RST~input_o\ : std_logic;
SIGNAL \fsm|state_reg.IDLE~q\ : std_logic;
SIGNAL \timer|Add0~29_sumout\ : std_logic;
SIGNAL \timer|Add0~30\ : std_logic;
SIGNAL \timer|Add0~5_sumout\ : std_logic;
SIGNAL \timer|count[1]~DUPLICATE_q\ : std_logic;
SIGNAL \timer|Add0~6\ : std_logic;
SIGNAL \timer|Add0~1_sumout\ : std_logic;
SIGNAL \timer|Add0~2\ : std_logic;
SIGNAL \timer|Add0~101_sumout\ : std_logic;
SIGNAL \timer|Add0~102\ : std_logic;
SIGNAL \timer|Add0~97_sumout\ : std_logic;
SIGNAL \timer|Add0~98\ : std_logic;
SIGNAL \timer|Add0~13_sumout\ : std_logic;
SIGNAL \timer|Add0~14\ : std_logic;
SIGNAL \timer|Add0~17_sumout\ : std_logic;
SIGNAL \timer|Add0~18\ : std_logic;
SIGNAL \timer|Add0~21_sumout\ : std_logic;
SIGNAL \timer|Add0~22\ : std_logic;
SIGNAL \timer|Add0~25_sumout\ : std_logic;
SIGNAL \timer|Add0~26\ : std_logic;
SIGNAL \timer|Add0~9_sumout\ : std_logic;
SIGNAL \timer|count[0]~DUPLICATE_q\ : std_logic;
SIGNAL \timer|Equal0~0_combout\ : std_logic;
SIGNAL \timer|Add0~10\ : std_logic;
SIGNAL \timer|Add0~33_sumout\ : std_logic;
SIGNAL \timer|Add0~34\ : std_logic;
SIGNAL \timer|Add0~37_sumout\ : std_logic;
SIGNAL \timer|Add0~38\ : std_logic;
SIGNAL \timer|Add0~41_sumout\ : std_logic;
SIGNAL \timer|Add0~42\ : std_logic;
SIGNAL \timer|Add0~45_sumout\ : std_logic;
SIGNAL \timer|Add0~46\ : std_logic;
SIGNAL \timer|Add0~49_sumout\ : std_logic;
SIGNAL \timer|Add0~50\ : std_logic;
SIGNAL \timer|Add0~53_sumout\ : std_logic;
SIGNAL \timer|Add0~54\ : std_logic;
SIGNAL \timer|Add0~57_sumout\ : std_logic;
SIGNAL \timer|count[19]~DUPLICATE_q\ : std_logic;
SIGNAL \timer|Add0~58\ : std_logic;
SIGNAL \timer|Add0~61_sumout\ : std_logic;
SIGNAL \timer|Add0~62\ : std_logic;
SIGNAL \timer|Add0~65_sumout\ : std_logic;
SIGNAL \timer|Add0~66\ : std_logic;
SIGNAL \timer|Add0~73_sumout\ : std_logic;
SIGNAL \timer|Add0~74\ : std_logic;
SIGNAL \timer|Add0~85_sumout\ : std_logic;
SIGNAL \timer|Add0~86\ : std_logic;
SIGNAL \timer|Add0~77_sumout\ : std_logic;
SIGNAL \timer|Add0~78\ : std_logic;
SIGNAL \timer|Add0~69_sumout\ : std_logic;
SIGNAL \timer|Equal0~2_combout\ : std_logic;
SIGNAL \timer|Equal0~1_combout\ : std_logic;
SIGNAL \timer|Add0~70\ : std_logic;
SIGNAL \timer|Add0~81_sumout\ : std_logic;
SIGNAL \timer|Add0~82\ : std_logic;
SIGNAL \timer|Add0~93_sumout\ : std_logic;
SIGNAL \timer|Add0~94\ : std_logic;
SIGNAL \timer|Add0~89_sumout\ : std_logic;
SIGNAL \timer|Equal0~3_combout\ : std_logic;
SIGNAL \timer|Equal0~4_combout\ : std_logic;
SIGNAL \timer|en_1s~q\ : std_logic;
SIGNAL \REQUEST[1]~input_o\ : std_logic;
SIGNAL \REQUEST[2]~input_o\ : std_logic;
SIGNAL \REQUEST[3]~input_o\ : std_logic;
SIGNAL \Enable~input_o\ : std_logic;
SIGNAL \req_solver|process_0~32_combout\ : std_logic;
SIGNAL \REQUEST[0]~input_o\ : std_logic;
SIGNAL \req_solver|Equal0~0_combout\ : std_logic;
SIGNAL \req_solver|process_0~33_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~5_combout\ : std_logic;
SIGNAL \req_solver|process_0~26_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~2_combout\ : std_logic;
SIGNAL \req_solver|Decoder1~9_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~12_combout\ : std_logic;
SIGNAL \req_solver|Decoder1~7_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~10_combout\ : std_logic;
SIGNAL \req_solver|Decoder1~2_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~4_combout\ : std_logic;
SIGNAL \req_solver|Mux0~1_combout\ : std_logic;
SIGNAL \req_solver|Decoder1~4_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~7_combout\ : std_logic;
SIGNAL \req_solver|Decoder1~1_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~3_combout\ : std_logic;
SIGNAL \req_solver|Decoder1~8_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~11_combout\ : std_logic;
SIGNAL \req_solver|Decoder1~5_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~8_combout\ : std_logic;
SIGNAL \req_solver|Mux0~0_combout\ : std_logic;
SIGNAL \req_solver|Decoder1~3_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~6_combout\ : std_logic;
SIGNAL \req_solver|process_0~3_combout\ : std_logic;
SIGNAL \req_solver|Decoder1~6_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~0_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~9_combout\ : std_logic;
SIGNAL \req_solver|process_0~4_combout\ : std_logic;
SIGNAL \req_solver|process_0~2_combout\ : std_logic;
SIGNAL \req_solver|Decoder1~0_combout\ : std_logic;
SIGNAL \req_solver|floors_bit_set~1_combout\ : std_logic;
SIGNAL \req_solver|process_0~0_combout\ : std_logic;
SIGNAL \req_solver|process_0~5_combout\ : std_logic;
SIGNAL \req_solver|process_0~1_combout\ : std_logic;
SIGNAL \req_solver|process_0~6_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~0_combout\ : std_logic;
SIGNAL \req_solver|process_0~8_combout\ : std_logic;
SIGNAL \req_solver|process_0~9_combout\ : std_logic;
SIGNAL \req_solver|internal_direction~DUPLICATE_q\ : std_logic;
SIGNAL \req_solver|next_floor_int~2_combout\ : std_logic;
SIGNAL \req_solver|process_0~7_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~1_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~3_combout\ : std_logic;
SIGNAL \req_solver|process_0~30_combout\ : std_logic;
SIGNAL \req_solver|process_0~29_combout\ : std_logic;
SIGNAL \req_solver|process_0~31_combout\ : std_logic;
SIGNAL \req_solver|has_pending_requests~q\ : std_logic;
SIGNAL \req_solver|internal_direction~0_combout\ : std_logic;
SIGNAL \req_solver|internal_direction~q\ : std_logic;
SIGNAL \req_solver|process_0~10_combout\ : std_logic;
SIGNAL \req_solver|next_floor_reg[2]~2_combout\ : std_logic;
SIGNAL \req_solver|process_0~17_combout\ : std_logic;
SIGNAL \req_solver|process_0~18_combout\ : std_logic;
SIGNAL \req_solver|process_0~16_combout\ : std_logic;
SIGNAL \req_solver|process_0~19_combout\ : std_logic;
SIGNAL \req_solver|next_floor_reg[2]~0_combout\ : std_logic;
SIGNAL \req_solver|process_0~20_combout\ : std_logic;
SIGNAL \req_solver|process_0~23_combout\ : std_logic;
SIGNAL \req_solver|found~0_combout\ : std_logic;
SIGNAL \req_solver|process_0~21_combout\ : std_logic;
SIGNAL \req_solver|process_0~24_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~6_combout\ : std_logic;
SIGNAL \req_solver|process_0~22_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~4_combout\ : std_logic;
SIGNAL \req_solver|next_floor_reg[2]~1_combout\ : std_logic;
SIGNAL \req_solver|process_0~11_combout\ : std_logic;
SIGNAL \req_solver|process_0~25_combout\ : std_logic;
SIGNAL \req_solver|process_0~27_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~21_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~22_combout\ : std_logic;
SIGNAL \req_solver|process_0~28_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~19_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~20_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~23_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~24_combout\ : std_logic;
SIGNAL \fsm|Equal3~1_combout\ : std_logic;
SIGNAL \fsm|current_floor[3]~6_combout\ : std_logic;
SIGNAL \fsm|current_floor[3]~7_combout\ : std_logic;
SIGNAL \fsm|LessThan2~1_combout\ : std_logic;
SIGNAL \fsm|direction[1]~DUPLICATE_q\ : std_logic;
SIGNAL \fsm|Selector0~0_combout\ : std_logic;
SIGNAL \fsm|LessThan2~0_combout\ : std_logic;
SIGNAL \fsm|Selector0~1_combout\ : std_logic;
SIGNAL \fsm|direction[1]~3_combout\ : std_logic;
SIGNAL \fsm|direction[1]~1_combout\ : std_logic;
SIGNAL \fsm|direction[0]~4_combout\ : std_logic;
SIGNAL \fsm|direction[0]~DUPLICATE_q\ : std_logic;
SIGNAL \fsm|LessThan2~2_combout\ : std_logic;
SIGNAL \fsm|Selector5~2_combout\ : std_logic;
SIGNAL \fsm|Selector4~0_combout\ : std_logic;
SIGNAL \fsm|Equal3~2_combout\ : std_logic;
SIGNAL \fsm|Selector3~1_combout\ : std_logic;
SIGNAL \fsm|state_reg.DOWN~q\ : std_logic;
SIGNAL \fsm|Selector5~3_combout\ : std_logic;
SIGNAL \fsm|sec_counter[0]~0_combout\ : std_logic;
SIGNAL \fsm|current_floor[0]~0_combout\ : std_logic;
SIGNAL \fsm|current_floor[0]~1_combout\ : std_logic;
SIGNAL \req_solver|process_0~14_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~12_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~10_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~11_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~13_combout\ : std_logic;
SIGNAL \fsm|LessThan1~0_combout\ : std_logic;
SIGNAL \fsm|LessThan1~2_combout\ : std_logic;
SIGNAL \fsm|direction[1]~2_combout\ : std_logic;
SIGNAL \fsm|Selector5~4_combout\ : std_logic;
SIGNAL \fsm|Selector5~5_combout\ : std_logic;
SIGNAL \fsm|state_reg.DOOR_OPEN~q\ : std_logic;
SIGNAL \fsm|current_floor[0]~2_combout\ : std_logic;
SIGNAL \fsm|current_floor[1]~3_combout\ : std_logic;
SIGNAL \req_solver|process_0~13_combout\ : std_logic;
SIGNAL \req_solver|process_0~15_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~5_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~7_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~8_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~9_combout\ : std_logic;
SIGNAL \fsm|Equal3~0_combout\ : std_logic;
SIGNAL \fsm|current_floor[2]~4_combout\ : std_logic;
SIGNAL \fsm|current_floor[2]~5_combout\ : std_logic;
SIGNAL \req_solver|process_0~12_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~14_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~15_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~16_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~17_combout\ : std_logic;
SIGNAL \req_solver|next_floor_int~18_combout\ : std_logic;
SIGNAL \fsm|LessThan1~1_combout\ : std_logic;
SIGNAL \fsm|direction[1]~0_combout\ : std_logic;
SIGNAL \fsm|Selector2~0_combout\ : std_logic;
SIGNAL \fsm|state_reg.IDLE~DUPLICATE_q\ : std_logic;
SIGNAL \fsm|Selector3~0_combout\ : std_logic;
SIGNAL \fsm|state_reg.UP~q\ : std_logic;
SIGNAL \ssd_inst|Mux6~0_combout\ : std_logic;
SIGNAL \ssd_inst|Mux5~0_combout\ : std_logic;
SIGNAL \ssd_inst|Mux4~0_combout\ : std_logic;
SIGNAL \ssd_inst|Mux3~0_combout\ : std_logic;
SIGNAL \ssd_inst|Mux2~0_combout\ : std_logic;
SIGNAL \ssd_inst|Mux1~0_combout\ : std_logic;
SIGNAL \ssd_inst|Mux0~0_combout\ : std_logic;
SIGNAL \timer|count\ : std_logic_vector(25 DOWNTO 0);
SIGNAL \fsm|current_floor\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \fsm|direction\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \req_solver|next_floor_reg\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \fsm|sec_counter\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \req_solver|floors_bit_set\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \req_solver|last_requested_floor\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \timer|ALT_INV_count\ : std_logic_vector(25 DOWNTO 0);
SIGNAL \timer|ALT_INV_en_1s~q\ : std_logic;
SIGNAL \fsm|ALT_INV_sec_counter\ : std_logic_vector(0 DOWNTO 0);
SIGNAL \fsm|ALT_INV_direction[1]~0_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_LessThan1~1_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_current_floor\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \fsm|ALT_INV_Equal3~1_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_reg\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \fsm|ALT_INV_state_reg.DOWN~q\ : std_logic;
SIGNAL \fsm|ALT_INV_Selector5~3_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_direction\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \fsm|ALT_INV_current_floor[2]~4_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_LessThan1~2_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_state_reg.IDLE~q\ : std_logic;
SIGNAL \fsm|ALT_INV_Equal3~0_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_LessThan1~0_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_direction[1]~1_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_Selector0~0_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_current_floor[0]~2_combout\ : std_logic;
SIGNAL \ssd_inst|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_state_reg.DOOR_OPEN~q\ : std_logic;
SIGNAL \fsm|ALT_INV_LessThan2~0_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_state_reg.UP~q\ : std_logic;
SIGNAL \fsm|ALT_INV_LessThan2~1_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_Selector5~2_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_Equal3~2_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_current_floor[0]~0_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_Selector5~4_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_current_floor[3]~6_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_LessThan2~2_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~1_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_found~0_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_reg[2]~1_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~2_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~17_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~8_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~9_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~11_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_floors_bit_set\ : std_logic_vector(9 DOWNTO 0);
SIGNAL \req_solver|ALT_INV_next_floor_int~14_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~15_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~26_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~7_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~7_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_reg[2]~0_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~14_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~16_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~4_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~13_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~20_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~17_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~21_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~3_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_Selector0~1_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~0_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~5_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~6_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~22_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~11_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~24_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~3_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_reg[2]~2_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~4_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~23_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~0_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~8_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~16_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~10_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~12_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~2_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_internal_direction~q\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~6_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~1_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~12_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~15_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~18_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~25_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~27_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~19_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~5_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~10_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Mux0~1_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Decoder1~7_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Decoder1~9_combout\ : std_logic;
SIGNAL \timer|ALT_INV_Equal0~0_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Decoder1~6_combout\ : std_logic;
SIGNAL \ALT_INV_REQUEST[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_Enable~input_o\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~21_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_last_requested_floor\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \req_solver|ALT_INV_next_floor_int~22_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~30_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_floors_bit_set~2_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~19_combout\ : std_logic;
SIGNAL \timer|ALT_INV_Equal0~2_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_floors_bit_set~5_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Decoder1~3_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Decoder1~4_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~28_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~23_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_direction[1]~3_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Decoder1~1_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Decoder1~5_combout\ : std_logic;
SIGNAL \ALT_INV_REQUEST[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_REQUEST[1]~input_o\ : std_logic;
SIGNAL \req_solver|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \timer|ALT_INV_Equal0~1_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Decoder1~8_combout\ : std_logic;
SIGNAL \ALT_INV_RST~input_o\ : std_logic;
SIGNAL \req_solver|ALT_INV_has_pending_requests~q\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~33_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_floors_bit_set~0_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Decoder1~0_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_Decoder1~2_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~31_combout\ : std_logic;
SIGNAL \ALT_INV_REQUEST[2]~input_o\ : std_logic;
SIGNAL \timer|ALT_INV_Equal0~3_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~32_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_process_0~29_combout\ : std_logic;
SIGNAL \req_solver|ALT_INV_next_floor_int~20_combout\ : std_logic;
SIGNAL \fsm|ALT_INV_direction[0]~DUPLICATE_q\ : std_logic;
SIGNAL \timer|ALT_INV_count[0]~DUPLICATE_q\ : std_logic;
SIGNAL \timer|ALT_INV_count[1]~DUPLICATE_q\ : std_logic;
SIGNAL \req_solver|ALT_INV_internal_direction~DUPLICATE_q\ : std_logic;
SIGNAL \fsm|ALT_INV_direction[1]~DUPLICATE_q\ : std_logic;
SIGNAL \fsm|ALT_INV_state_reg.IDLE~DUPLICATE_q\ : std_logic;
SIGNAL \timer|ALT_INV_count[19]~DUPLICATE_q\ : std_logic;

BEGIN

ww_CLK <= CLK;
ww_RST <= RST;
ww_Enable <= Enable;
ww_REQUEST <= REQUEST;
moving_up_led <= ww_moving_up_led;
moving_down_led <= ww_moving_down_led;
door_open_led <= ww_door_open_led;
seven_seg_out <= ww_seven_seg_out;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\timer|ALT_INV_count\(2) <= NOT \timer|count\(2);
\timer|ALT_INV_count\(1) <= NOT \timer|count\(1);
\timer|ALT_INV_count\(9) <= NOT \timer|count\(9);
\timer|ALT_INV_count\(21) <= NOT \timer|count\(21);
\timer|ALT_INV_count\(0) <= NOT \timer|count\(0);
\timer|ALT_INV_count\(10) <= NOT \timer|count\(10);
\timer|ALT_INV_count\(17) <= NOT \timer|count\(17);
\timer|ALT_INV_count\(5) <= NOT \timer|count\(5);
\timer|ALT_INV_count\(24) <= NOT \timer|count\(24);
\timer|ALT_INV_count\(3) <= NOT \timer|count\(3);
\timer|ALT_INV_count\(23) <= NOT \timer|count\(23);
\timer|ALT_INV_count\(8) <= NOT \timer|count\(8);
\timer|ALT_INV_count\(14) <= NOT \timer|count\(14);
\timer|ALT_INV_count\(20) <= NOT \timer|count\(20);
\timer|ALT_INV_count\(19) <= NOT \timer|count\(19);
\timer|ALT_INV_count\(25) <= NOT \timer|count\(25);
\timer|ALT_INV_count\(7) <= NOT \timer|count\(7);
\timer|ALT_INV_count\(22) <= NOT \timer|count\(22);
\timer|ALT_INV_count\(13) <= NOT \timer|count\(13);
\timer|ALT_INV_count\(4) <= NOT \timer|count\(4);
\timer|ALT_INV_count\(12) <= NOT \timer|count\(12);
\timer|ALT_INV_count\(16) <= NOT \timer|count\(16);
\timer|ALT_INV_count\(11) <= NOT \timer|count\(11);
\timer|ALT_INV_count\(15) <= NOT \timer|count\(15);
\timer|ALT_INV_count\(18) <= NOT \timer|count\(18);
\timer|ALT_INV_count\(6) <= NOT \timer|count\(6);
\timer|ALT_INV_en_1s~q\ <= NOT \timer|en_1s~q\;
\fsm|ALT_INV_sec_counter\(0) <= NOT \fsm|sec_counter\(0);
\fsm|ALT_INV_direction[1]~0_combout\ <= NOT \fsm|direction[1]~0_combout\;
\fsm|ALT_INV_LessThan1~1_combout\ <= NOT \fsm|LessThan1~1_combout\;
\fsm|ALT_INV_current_floor\(2) <= NOT \fsm|current_floor\(2);
\fsm|ALT_INV_Equal3~1_combout\ <= NOT \fsm|Equal3~1_combout\;
\req_solver|ALT_INV_next_floor_reg\(0) <= NOT \req_solver|next_floor_reg\(0);
\fsm|ALT_INV_state_reg.DOWN~q\ <= NOT \fsm|state_reg.DOWN~q\;
\fsm|ALT_INV_current_floor\(0) <= NOT \fsm|current_floor\(0);
\fsm|ALT_INV_Selector5~3_combout\ <= NOT \fsm|Selector5~3_combout\;
\fsm|ALT_INV_direction\(0) <= NOT \fsm|direction\(0);
\fsm|ALT_INV_current_floor[2]~4_combout\ <= NOT \fsm|current_floor[2]~4_combout\;
\fsm|ALT_INV_LessThan1~2_combout\ <= NOT \fsm|LessThan1~2_combout\;
\fsm|ALT_INV_state_reg.IDLE~q\ <= NOT \fsm|state_reg.IDLE~q\;
\fsm|ALT_INV_Equal3~0_combout\ <= NOT \fsm|Equal3~0_combout\;
\fsm|ALT_INV_LessThan1~0_combout\ <= NOT \fsm|LessThan1~0_combout\;
\fsm|ALT_INV_direction[1]~1_combout\ <= NOT \fsm|direction[1]~1_combout\;
\fsm|ALT_INV_Selector0~0_combout\ <= NOT \fsm|Selector0~0_combout\;
\fsm|ALT_INV_current_floor[0]~2_combout\ <= NOT \fsm|current_floor[0]~2_combout\;
\req_solver|ALT_INV_next_floor_reg\(1) <= NOT \req_solver|next_floor_reg\(1);
\ssd_inst|ALT_INV_Mux0~0_combout\ <= NOT \ssd_inst|Mux0~0_combout\;
\fsm|ALT_INV_state_reg.DOOR_OPEN~q\ <= NOT \fsm|state_reg.DOOR_OPEN~q\;
\fsm|ALT_INV_direction\(1) <= NOT \fsm|direction\(1);
\fsm|ALT_INV_LessThan2~0_combout\ <= NOT \fsm|LessThan2~0_combout\;
\fsm|ALT_INV_current_floor\(1) <= NOT \fsm|current_floor\(1);
\req_solver|ALT_INV_next_floor_reg\(3) <= NOT \req_solver|next_floor_reg\(3);
\req_solver|ALT_INV_next_floor_reg\(2) <= NOT \req_solver|next_floor_reg\(2);
\fsm|ALT_INV_current_floor\(3) <= NOT \fsm|current_floor\(3);
\fsm|ALT_INV_state_reg.UP~q\ <= NOT \fsm|state_reg.UP~q\;
\fsm|ALT_INV_LessThan2~1_combout\ <= NOT \fsm|LessThan2~1_combout\;
\fsm|ALT_INV_Selector5~2_combout\ <= NOT \fsm|Selector5~2_combout\;
\fsm|ALT_INV_Equal3~2_combout\ <= NOT \fsm|Equal3~2_combout\;
\fsm|ALT_INV_current_floor[0]~0_combout\ <= NOT \fsm|current_floor[0]~0_combout\;
\fsm|ALT_INV_Selector5~4_combout\ <= NOT \fsm|Selector5~4_combout\;
\fsm|ALT_INV_current_floor[3]~6_combout\ <= NOT \fsm|current_floor[3]~6_combout\;
\fsm|ALT_INV_LessThan2~2_combout\ <= NOT \fsm|LessThan2~2_combout\;
\req_solver|ALT_INV_process_0~1_combout\ <= NOT \req_solver|process_0~1_combout\;
\req_solver|ALT_INV_found~0_combout\ <= NOT \req_solver|found~0_combout\;
\req_solver|ALT_INV_next_floor_reg[2]~1_combout\ <= NOT \req_solver|next_floor_reg[2]~1_combout\;
\req_solver|ALT_INV_next_floor_int~2_combout\ <= NOT \req_solver|next_floor_int~2_combout\;
\req_solver|ALT_INV_process_0~17_combout\ <= NOT \req_solver|process_0~17_combout\;
\req_solver|ALT_INV_next_floor_int~8_combout\ <= NOT \req_solver|next_floor_int~8_combout\;
\req_solver|ALT_INV_process_0~9_combout\ <= NOT \req_solver|process_0~9_combout\;
\req_solver|ALT_INV_next_floor_int~11_combout\ <= NOT \req_solver|next_floor_int~11_combout\;
\req_solver|ALT_INV_floors_bit_set\(9) <= NOT \req_solver|floors_bit_set\(9);
\req_solver|ALT_INV_next_floor_int~14_combout\ <= NOT \req_solver|next_floor_int~14_combout\;
\req_solver|ALT_INV_next_floor_int~15_combout\ <= NOT \req_solver|next_floor_int~15_combout\;
\req_solver|ALT_INV_process_0~26_combout\ <= NOT \req_solver|process_0~26_combout\;
\req_solver|ALT_INV_process_0~7_combout\ <= NOT \req_solver|process_0~7_combout\;
\req_solver|ALT_INV_next_floor_int~7_combout\ <= NOT \req_solver|next_floor_int~7_combout\;
\req_solver|ALT_INV_next_floor_reg[2]~0_combout\ <= NOT \req_solver|next_floor_reg[2]~0_combout\;
\req_solver|ALT_INV_process_0~14_combout\ <= NOT \req_solver|process_0~14_combout\;
\req_solver|ALT_INV_next_floor_int~16_combout\ <= NOT \req_solver|next_floor_int~16_combout\;
\req_solver|ALT_INV_process_0~4_combout\ <= NOT \req_solver|process_0~4_combout\;
\req_solver|ALT_INV_floors_bit_set\(6) <= NOT \req_solver|floors_bit_set\(6);
\req_solver|ALT_INV_floors_bit_set\(0) <= NOT \req_solver|floors_bit_set\(0);
\req_solver|ALT_INV_process_0~13_combout\ <= NOT \req_solver|process_0~13_combout\;
\req_solver|ALT_INV_process_0~20_combout\ <= NOT \req_solver|process_0~20_combout\;
\req_solver|ALT_INV_next_floor_int~17_combout\ <= NOT \req_solver|next_floor_int~17_combout\;
\req_solver|ALT_INV_process_0~21_combout\ <= NOT \req_solver|process_0~21_combout\;
\req_solver|ALT_INV_process_0~3_combout\ <= NOT \req_solver|process_0~3_combout\;
\fsm|ALT_INV_Selector0~1_combout\ <= NOT \fsm|Selector0~1_combout\;
\req_solver|ALT_INV_process_0~0_combout\ <= NOT \req_solver|process_0~0_combout\;
\req_solver|ALT_INV_floors_bit_set\(5) <= NOT \req_solver|floors_bit_set\(5);
\req_solver|ALT_INV_next_floor_int~5_combout\ <= NOT \req_solver|next_floor_int~5_combout\;
\req_solver|ALT_INV_next_floor_int~6_combout\ <= NOT \req_solver|next_floor_int~6_combout\;
\req_solver|ALT_INV_floors_bit_set\(3) <= NOT \req_solver|floors_bit_set\(3);
\req_solver|ALT_INV_process_0~22_combout\ <= NOT \req_solver|process_0~22_combout\;
\req_solver|ALT_INV_process_0~11_combout\ <= NOT \req_solver|process_0~11_combout\;
\req_solver|ALT_INV_process_0~24_combout\ <= NOT \req_solver|process_0~24_combout\;
\req_solver|ALT_INV_floors_bit_set\(7) <= NOT \req_solver|floors_bit_set\(7);
\req_solver|ALT_INV_next_floor_int~3_combout\ <= NOT \req_solver|next_floor_int~3_combout\;
\req_solver|ALT_INV_next_floor_reg[2]~2_combout\ <= NOT \req_solver|next_floor_reg[2]~2_combout\;
\req_solver|ALT_INV_next_floor_int~4_combout\ <= NOT \req_solver|next_floor_int~4_combout\;
\req_solver|ALT_INV_process_0~23_combout\ <= NOT \req_solver|process_0~23_combout\;
\req_solver|ALT_INV_next_floor_int~0_combout\ <= NOT \req_solver|next_floor_int~0_combout\;
\req_solver|ALT_INV_process_0~8_combout\ <= NOT \req_solver|process_0~8_combout\;
\req_solver|ALT_INV_process_0~16_combout\ <= NOT \req_solver|process_0~16_combout\;
\req_solver|ALT_INV_next_floor_int~10_combout\ <= NOT \req_solver|next_floor_int~10_combout\;
\req_solver|ALT_INV_next_floor_int~12_combout\ <= NOT \req_solver|next_floor_int~12_combout\;
\req_solver|ALT_INV_process_0~2_combout\ <= NOT \req_solver|process_0~2_combout\;
\req_solver|ALT_INV_internal_direction~q\ <= NOT \req_solver|internal_direction~q\;
\req_solver|ALT_INV_process_0~6_combout\ <= NOT \req_solver|process_0~6_combout\;
\req_solver|ALT_INV_next_floor_int~1_combout\ <= NOT \req_solver|next_floor_int~1_combout\;
\req_solver|ALT_INV_floors_bit_set\(1) <= NOT \req_solver|floors_bit_set\(1);
\req_solver|ALT_INV_floors_bit_set\(2) <= NOT \req_solver|floors_bit_set\(2);
\req_solver|ALT_INV_process_0~12_combout\ <= NOT \req_solver|process_0~12_combout\;
\req_solver|ALT_INV_process_0~15_combout\ <= NOT \req_solver|process_0~15_combout\;
\req_solver|ALT_INV_process_0~18_combout\ <= NOT \req_solver|process_0~18_combout\;
\req_solver|ALT_INV_process_0~25_combout\ <= NOT \req_solver|process_0~25_combout\;
\req_solver|ALT_INV_process_0~27_combout\ <= NOT \req_solver|process_0~27_combout\;
\req_solver|ALT_INV_process_0~19_combout\ <= NOT \req_solver|process_0~19_combout\;
\req_solver|ALT_INV_floors_bit_set\(4) <= NOT \req_solver|floors_bit_set\(4);
\req_solver|ALT_INV_process_0~5_combout\ <= NOT \req_solver|process_0~5_combout\;
\req_solver|ALT_INV_process_0~10_combout\ <= NOT \req_solver|process_0~10_combout\;
\req_solver|ALT_INV_floors_bit_set\(8) <= NOT \req_solver|floors_bit_set\(8);
\req_solver|ALT_INV_Equal0~0_combout\ <= NOT \req_solver|Equal0~0_combout\;
\req_solver|ALT_INV_Mux0~1_combout\ <= NOT \req_solver|Mux0~1_combout\;
\req_solver|ALT_INV_Decoder1~7_combout\ <= NOT \req_solver|Decoder1~7_combout\;
\req_solver|ALT_INV_Decoder1~9_combout\ <= NOT \req_solver|Decoder1~9_combout\;
\timer|ALT_INV_Equal0~0_combout\ <= NOT \timer|Equal0~0_combout\;
\req_solver|ALT_INV_Decoder1~6_combout\ <= NOT \req_solver|Decoder1~6_combout\;
\ALT_INV_REQUEST[0]~input_o\ <= NOT \REQUEST[0]~input_o\;
\ALT_INV_Enable~input_o\ <= NOT \Enable~input_o\;
\req_solver|ALT_INV_next_floor_int~21_combout\ <= NOT \req_solver|next_floor_int~21_combout\;
\req_solver|ALT_INV_last_requested_floor\(2) <= NOT \req_solver|last_requested_floor\(2);
\req_solver|ALT_INV_next_floor_int~22_combout\ <= NOT \req_solver|next_floor_int~22_combout\;
\req_solver|ALT_INV_process_0~30_combout\ <= NOT \req_solver|process_0~30_combout\;
\req_solver|ALT_INV_floors_bit_set~2_combout\ <= NOT \req_solver|floors_bit_set~2_combout\;
\req_solver|ALT_INV_next_floor_int~19_combout\ <= NOT \req_solver|next_floor_int~19_combout\;
\timer|ALT_INV_Equal0~2_combout\ <= NOT \timer|Equal0~2_combout\;
\req_solver|ALT_INV_last_requested_floor\(0) <= NOT \req_solver|last_requested_floor\(0);
\req_solver|ALT_INV_floors_bit_set~5_combout\ <= NOT \req_solver|floors_bit_set~5_combout\;
\req_solver|ALT_INV_Decoder1~3_combout\ <= NOT \req_solver|Decoder1~3_combout\;
\req_solver|ALT_INV_Decoder1~4_combout\ <= NOT \req_solver|Decoder1~4_combout\;
\req_solver|ALT_INV_process_0~28_combout\ <= NOT \req_solver|process_0~28_combout\;
\req_solver|ALT_INV_next_floor_int~23_combout\ <= NOT \req_solver|next_floor_int~23_combout\;
\fsm|ALT_INV_direction[1]~3_combout\ <= NOT \fsm|direction[1]~3_combout\;
\req_solver|ALT_INV_Decoder1~1_combout\ <= NOT \req_solver|Decoder1~1_combout\;
\req_solver|ALT_INV_Decoder1~5_combout\ <= NOT \req_solver|Decoder1~5_combout\;
\ALT_INV_REQUEST[3]~input_o\ <= NOT \REQUEST[3]~input_o\;
\ALT_INV_REQUEST[1]~input_o\ <= NOT \REQUEST[1]~input_o\;
\req_solver|ALT_INV_Mux0~0_combout\ <= NOT \req_solver|Mux0~0_combout\;
\timer|ALT_INV_Equal0~1_combout\ <= NOT \timer|Equal0~1_combout\;
\req_solver|ALT_INV_Decoder1~8_combout\ <= NOT \req_solver|Decoder1~8_combout\;
\ALT_INV_RST~input_o\ <= NOT \RST~input_o\;
\req_solver|ALT_INV_has_pending_requests~q\ <= NOT \req_solver|has_pending_requests~q\;
\req_solver|ALT_INV_process_0~33_combout\ <= NOT \req_solver|process_0~33_combout\;
\req_solver|ALT_INV_last_requested_floor\(3) <= NOT \req_solver|last_requested_floor\(3);
\req_solver|ALT_INV_floors_bit_set~0_combout\ <= NOT \req_solver|floors_bit_set~0_combout\;
\req_solver|ALT_INV_Decoder1~0_combout\ <= NOT \req_solver|Decoder1~0_combout\;
\req_solver|ALT_INV_Decoder1~2_combout\ <= NOT \req_solver|Decoder1~2_combout\;
\req_solver|ALT_INV_process_0~31_combout\ <= NOT \req_solver|process_0~31_combout\;
\ALT_INV_REQUEST[2]~input_o\ <= NOT \REQUEST[2]~input_o\;
\timer|ALT_INV_Equal0~3_combout\ <= NOT \timer|Equal0~3_combout\;
\req_solver|ALT_INV_process_0~32_combout\ <= NOT \req_solver|process_0~32_combout\;
\req_solver|ALT_INV_last_requested_floor\(1) <= NOT \req_solver|last_requested_floor\(1);
\req_solver|ALT_INV_process_0~29_combout\ <= NOT \req_solver|process_0~29_combout\;
\req_solver|ALT_INV_next_floor_int~20_combout\ <= NOT \req_solver|next_floor_int~20_combout\;
\fsm|ALT_INV_direction[0]~DUPLICATE_q\ <= NOT \fsm|direction[0]~DUPLICATE_q\;
\timer|ALT_INV_count[0]~DUPLICATE_q\ <= NOT \timer|count[0]~DUPLICATE_q\;
\timer|ALT_INV_count[1]~DUPLICATE_q\ <= NOT \timer|count[1]~DUPLICATE_q\;
\req_solver|ALT_INV_internal_direction~DUPLICATE_q\ <= NOT \req_solver|internal_direction~DUPLICATE_q\;
\fsm|ALT_INV_direction[1]~DUPLICATE_q\ <= NOT \fsm|direction[1]~DUPLICATE_q\;
\fsm|ALT_INV_state_reg.IDLE~DUPLICATE_q\ <= NOT \fsm|state_reg.IDLE~DUPLICATE_q\;
\timer|ALT_INV_count[19]~DUPLICATE_q\ <= NOT \timer|count[19]~DUPLICATE_q\;

-- Location: IOOBUF_X52_Y0_N2
\moving_up_led~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fsm|state_reg.UP~q\,
	devoe => ww_devoe,
	o => ww_moving_up_led);

-- Location: IOOBUF_X52_Y0_N19
\moving_down_led~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fsm|state_reg.DOWN~q\,
	devoe => ww_devoe,
	o => ww_moving_down_led);

-- Location: IOOBUF_X60_Y0_N2
\door_open_led~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \fsm|state_reg.DOOR_OPEN~q\,
	devoe => ww_devoe,
	o => ww_door_open_led);

-- Location: IOOBUF_X89_Y8_N39
\seven_seg_out[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ssd_inst|Mux6~0_combout\,
	devoe => ww_devoe,
	o => ww_seven_seg_out(0));

-- Location: IOOBUF_X89_Y11_N79
\seven_seg_out[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ssd_inst|Mux5~0_combout\,
	devoe => ww_devoe,
	o => ww_seven_seg_out(1));

-- Location: IOOBUF_X89_Y11_N96
\seven_seg_out[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ssd_inst|Mux4~0_combout\,
	devoe => ww_devoe,
	o => ww_seven_seg_out(2));

-- Location: IOOBUF_X89_Y4_N79
\seven_seg_out[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ssd_inst|Mux3~0_combout\,
	devoe => ww_devoe,
	o => ww_seven_seg_out(3));

-- Location: IOOBUF_X89_Y13_N56
\seven_seg_out[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ssd_inst|Mux2~0_combout\,
	devoe => ww_devoe,
	o => ww_seven_seg_out(4));

-- Location: IOOBUF_X89_Y13_N39
\seven_seg_out[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ssd_inst|Mux1~0_combout\,
	devoe => ww_devoe,
	o => ww_seven_seg_out(5));

-- Location: IOOBUF_X89_Y4_N96
\seven_seg_out[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ssd_inst|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => ww_seven_seg_out(6));

-- Location: IOIBUF_X32_Y0_N1
\CLK~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLK,
	o => \CLK~input_o\);

-- Location: CLKCTRL_G4
\CLK~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \CLK~input_o\,
	outclk => \CLK~inputCLKENA0_outclk\);

-- Location: IOIBUF_X40_Y0_N18
\RST~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_RST,
	o => \RST~input_o\);

-- Location: FF_X37_Y4_N26
\fsm|state_reg.IDLE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|Selector2~0_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|state_reg.IDLE~q\);

-- Location: MLABCELL_X39_Y5_N30
\timer|Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~29_sumout\ = SUM(( \timer|count\(0) ) + ( VCC ) + ( !VCC ))
-- \timer|Add0~30\ = CARRY(( \timer|count\(0) ) + ( VCC ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(0),
	cin => GND,
	sumout => \timer|Add0~29_sumout\,
	cout => \timer|Add0~30\);

-- Location: FF_X39_Y5_N31
\timer|count[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~29_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(0));

-- Location: MLABCELL_X39_Y5_N33
\timer|Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~5_sumout\ = SUM(( \timer|count[1]~DUPLICATE_q\ ) + ( GND ) + ( \timer|Add0~30\ ))
-- \timer|Add0~6\ = CARRY(( \timer|count[1]~DUPLICATE_q\ ) + ( GND ) + ( \timer|Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \timer|ALT_INV_count[1]~DUPLICATE_q\,
	cin => \timer|Add0~30\,
	sumout => \timer|Add0~5_sumout\,
	cout => \timer|Add0~6\);

-- Location: FF_X39_Y5_N35
\timer|count[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~5_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count[1]~DUPLICATE_q\);

-- Location: MLABCELL_X39_Y5_N36
\timer|Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~1_sumout\ = SUM(( \timer|count\(2) ) + ( GND ) + ( \timer|Add0~6\ ))
-- \timer|Add0~2\ = CARRY(( \timer|count\(2) ) + ( GND ) + ( \timer|Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \timer|ALT_INV_count\(2),
	cin => \timer|Add0~6\,
	sumout => \timer|Add0~1_sumout\,
	cout => \timer|Add0~2\);

-- Location: FF_X39_Y5_N38
\timer|count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~1_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(2));

-- Location: MLABCELL_X39_Y5_N39
\timer|Add0~101\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~101_sumout\ = SUM(( \timer|count\(3) ) + ( GND ) + ( \timer|Add0~2\ ))
-- \timer|Add0~102\ = CARRY(( \timer|count\(3) ) + ( GND ) + ( \timer|Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(3),
	cin => \timer|Add0~2\,
	sumout => \timer|Add0~101_sumout\,
	cout => \timer|Add0~102\);

-- Location: FF_X39_Y5_N41
\timer|count[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~101_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(3));

-- Location: MLABCELL_X39_Y5_N42
\timer|Add0~97\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~97_sumout\ = SUM(( \timer|count\(4) ) + ( GND ) + ( \timer|Add0~102\ ))
-- \timer|Add0~98\ = CARRY(( \timer|count\(4) ) + ( GND ) + ( \timer|Add0~102\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \timer|ALT_INV_count\(4),
	cin => \timer|Add0~102\,
	sumout => \timer|Add0~97_sumout\,
	cout => \timer|Add0~98\);

-- Location: FF_X39_Y5_N43
\timer|count[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~97_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(4));

-- Location: MLABCELL_X39_Y5_N45
\timer|Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~13_sumout\ = SUM(( \timer|count\(5) ) + ( GND ) + ( \timer|Add0~98\ ))
-- \timer|Add0~14\ = CARRY(( \timer|count\(5) ) + ( GND ) + ( \timer|Add0~98\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \timer|ALT_INV_count\(5),
	cin => \timer|Add0~98\,
	sumout => \timer|Add0~13_sumout\,
	cout => \timer|Add0~14\);

-- Location: FF_X39_Y5_N47
\timer|count[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~13_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(5));

-- Location: MLABCELL_X39_Y5_N48
\timer|Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~17_sumout\ = SUM(( \timer|count\(6) ) + ( GND ) + ( \timer|Add0~14\ ))
-- \timer|Add0~18\ = CARRY(( \timer|count\(6) ) + ( GND ) + ( \timer|Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(6),
	cin => \timer|Add0~14\,
	sumout => \timer|Add0~17_sumout\,
	cout => \timer|Add0~18\);

-- Location: FF_X39_Y5_N50
\timer|count[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~17_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(6));

-- Location: MLABCELL_X39_Y5_N51
\timer|Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~21_sumout\ = SUM(( \timer|count\(7) ) + ( GND ) + ( \timer|Add0~18\ ))
-- \timer|Add0~22\ = CARRY(( \timer|count\(7) ) + ( GND ) + ( \timer|Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \timer|ALT_INV_count\(7),
	cin => \timer|Add0~18\,
	sumout => \timer|Add0~21_sumout\,
	cout => \timer|Add0~22\);

-- Location: FF_X39_Y5_N52
\timer|count[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~21_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(7));

-- Location: MLABCELL_X39_Y5_N54
\timer|Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~25_sumout\ = SUM(( \timer|count\(8) ) + ( GND ) + ( \timer|Add0~22\ ))
-- \timer|Add0~26\ = CARRY(( \timer|count\(8) ) + ( GND ) + ( \timer|Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \timer|ALT_INV_count\(8),
	cin => \timer|Add0~22\,
	sumout => \timer|Add0~25_sumout\,
	cout => \timer|Add0~26\);

-- Location: FF_X39_Y5_N56
\timer|count[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~25_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(8));

-- Location: MLABCELL_X39_Y5_N57
\timer|Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~9_sumout\ = SUM(( \timer|count\(9) ) + ( GND ) + ( \timer|Add0~26\ ))
-- \timer|Add0~10\ = CARRY(( \timer|count\(9) ) + ( GND ) + ( \timer|Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \timer|ALT_INV_count\(9),
	cin => \timer|Add0~26\,
	sumout => \timer|Add0~9_sumout\,
	cout => \timer|Add0~10\);

-- Location: FF_X39_Y5_N59
\timer|count[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~9_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(9));

-- Location: FF_X39_Y5_N32
\timer|count[0]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~29_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count[0]~DUPLICATE_q\);

-- Location: MLABCELL_X39_Y5_N6
\timer|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Equal0~0_combout\ = ( !\timer|count\(7) & ( \timer|count[0]~DUPLICATE_q\ & ( (\timer|count\(6) & (!\timer|count\(9) & (!\timer|count\(8) & \timer|count\(5)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000010000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \timer|ALT_INV_count\(6),
	datab => \timer|ALT_INV_count\(9),
	datac => \timer|ALT_INV_count\(8),
	datad => \timer|ALT_INV_count\(5),
	datae => \timer|ALT_INV_count\(7),
	dataf => \timer|ALT_INV_count[0]~DUPLICATE_q\,
	combout => \timer|Equal0~0_combout\);

-- Location: MLABCELL_X39_Y4_N0
\timer|Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~33_sumout\ = SUM(( \timer|count\(10) ) + ( GND ) + ( \timer|Add0~10\ ))
-- \timer|Add0~34\ = CARRY(( \timer|count\(10) ) + ( GND ) + ( \timer|Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(10),
	cin => \timer|Add0~10\,
	sumout => \timer|Add0~33_sumout\,
	cout => \timer|Add0~34\);

-- Location: FF_X39_Y4_N2
\timer|count[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~33_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(10));

-- Location: MLABCELL_X39_Y4_N3
\timer|Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~37_sumout\ = SUM(( \timer|count\(11) ) + ( GND ) + ( \timer|Add0~34\ ))
-- \timer|Add0~38\ = CARRY(( \timer|count\(11) ) + ( GND ) + ( \timer|Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \timer|ALT_INV_count\(11),
	cin => \timer|Add0~34\,
	sumout => \timer|Add0~37_sumout\,
	cout => \timer|Add0~38\);

-- Location: FF_X39_Y4_N5
\timer|count[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~37_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(11));

-- Location: MLABCELL_X39_Y4_N6
\timer|Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~41_sumout\ = SUM(( \timer|count\(12) ) + ( GND ) + ( \timer|Add0~38\ ))
-- \timer|Add0~42\ = CARRY(( \timer|count\(12) ) + ( GND ) + ( \timer|Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(12),
	cin => \timer|Add0~38\,
	sumout => \timer|Add0~41_sumout\,
	cout => \timer|Add0~42\);

-- Location: FF_X39_Y4_N7
\timer|count[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~41_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(12));

-- Location: MLABCELL_X39_Y4_N9
\timer|Add0~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~45_sumout\ = SUM(( \timer|count\(13) ) + ( GND ) + ( \timer|Add0~42\ ))
-- \timer|Add0~46\ = CARRY(( \timer|count\(13) ) + ( GND ) + ( \timer|Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(13),
	cin => \timer|Add0~42\,
	sumout => \timer|Add0~45_sumout\,
	cout => \timer|Add0~46\);

-- Location: FF_X39_Y4_N11
\timer|count[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~45_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(13));

-- Location: MLABCELL_X39_Y4_N12
\timer|Add0~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~49_sumout\ = SUM(( \timer|count\(14) ) + ( GND ) + ( \timer|Add0~46\ ))
-- \timer|Add0~50\ = CARRY(( \timer|count\(14) ) + ( GND ) + ( \timer|Add0~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \timer|ALT_INV_count\(14),
	cin => \timer|Add0~46\,
	sumout => \timer|Add0~49_sumout\,
	cout => \timer|Add0~50\);

-- Location: FF_X39_Y4_N14
\timer|count[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~49_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(14));

-- Location: MLABCELL_X39_Y4_N15
\timer|Add0~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~53_sumout\ = SUM(( \timer|count\(15) ) + ( GND ) + ( \timer|Add0~50\ ))
-- \timer|Add0~54\ = CARRY(( \timer|count\(15) ) + ( GND ) + ( \timer|Add0~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(15),
	cin => \timer|Add0~50\,
	sumout => \timer|Add0~53_sumout\,
	cout => \timer|Add0~54\);

-- Location: FF_X39_Y4_N17
\timer|count[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~53_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(15));

-- Location: MLABCELL_X39_Y4_N18
\timer|Add0~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~57_sumout\ = SUM(( \timer|count\(16) ) + ( GND ) + ( \timer|Add0~54\ ))
-- \timer|Add0~58\ = CARRY(( \timer|count\(16) ) + ( GND ) + ( \timer|Add0~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(16),
	cin => \timer|Add0~54\,
	sumout => \timer|Add0~57_sumout\,
	cout => \timer|Add0~58\);

-- Location: FF_X39_Y4_N20
\timer|count[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~57_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(16));

-- Location: FF_X39_Y4_N29
\timer|count[19]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~73_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count[19]~DUPLICATE_q\);

-- Location: MLABCELL_X39_Y4_N21
\timer|Add0~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~61_sumout\ = SUM(( \timer|count\(17) ) + ( GND ) + ( \timer|Add0~58\ ))
-- \timer|Add0~62\ = CARRY(( \timer|count\(17) ) + ( GND ) + ( \timer|Add0~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(17),
	cin => \timer|Add0~58\,
	sumout => \timer|Add0~61_sumout\,
	cout => \timer|Add0~62\);

-- Location: FF_X39_Y4_N22
\timer|count[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~61_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(17));

-- Location: MLABCELL_X39_Y4_N24
\timer|Add0~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~65_sumout\ = SUM(( \timer|count\(18) ) + ( GND ) + ( \timer|Add0~62\ ))
-- \timer|Add0~66\ = CARRY(( \timer|count\(18) ) + ( GND ) + ( \timer|Add0~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(18),
	cin => \timer|Add0~62\,
	sumout => \timer|Add0~65_sumout\,
	cout => \timer|Add0~66\);

-- Location: FF_X39_Y4_N26
\timer|count[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~65_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(18));

-- Location: MLABCELL_X39_Y4_N27
\timer|Add0~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~73_sumout\ = SUM(( \timer|count[19]~DUPLICATE_q\ ) + ( GND ) + ( \timer|Add0~66\ ))
-- \timer|Add0~74\ = CARRY(( \timer|count[19]~DUPLICATE_q\ ) + ( GND ) + ( \timer|Add0~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \timer|ALT_INV_count[19]~DUPLICATE_q\,
	cin => \timer|Add0~66\,
	sumout => \timer|Add0~73_sumout\,
	cout => \timer|Add0~74\);

-- Location: FF_X39_Y4_N28
\timer|count[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~73_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(19));

-- Location: MLABCELL_X39_Y4_N30
\timer|Add0~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~85_sumout\ = SUM(( \timer|count\(20) ) + ( GND ) + ( \timer|Add0~74\ ))
-- \timer|Add0~86\ = CARRY(( \timer|count\(20) ) + ( GND ) + ( \timer|Add0~74\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(20),
	cin => \timer|Add0~74\,
	sumout => \timer|Add0~85_sumout\,
	cout => \timer|Add0~86\);

-- Location: FF_X39_Y4_N31
\timer|count[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~85_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(20));

-- Location: MLABCELL_X39_Y4_N33
\timer|Add0~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~77_sumout\ = SUM(( \timer|count\(21) ) + ( GND ) + ( \timer|Add0~86\ ))
-- \timer|Add0~78\ = CARRY(( \timer|count\(21) ) + ( GND ) + ( \timer|Add0~86\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \timer|ALT_INV_count\(21),
	cin => \timer|Add0~86\,
	sumout => \timer|Add0~77_sumout\,
	cout => \timer|Add0~78\);

-- Location: FF_X39_Y4_N35
\timer|count[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~77_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(21));

-- Location: MLABCELL_X39_Y4_N36
\timer|Add0~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~69_sumout\ = SUM(( \timer|count\(22) ) + ( GND ) + ( \timer|Add0~78\ ))
-- \timer|Add0~70\ = CARRY(( \timer|count\(22) ) + ( GND ) + ( \timer|Add0~78\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(22),
	cin => \timer|Add0~78\,
	sumout => \timer|Add0~69_sumout\,
	cout => \timer|Add0~70\);

-- Location: FF_X39_Y4_N38
\timer|count[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~69_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(22));

-- Location: MLABCELL_X39_Y4_N54
\timer|Equal0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Equal0~2_combout\ = ( \timer|count\(22) & ( !\timer|count\(18) & ( (!\timer|count\(16) & (\timer|count\(19) & (\timer|count\(21) & \timer|count\(17)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000001000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \timer|ALT_INV_count\(16),
	datab => \timer|ALT_INV_count\(19),
	datac => \timer|ALT_INV_count\(21),
	datad => \timer|ALT_INV_count\(17),
	datae => \timer|ALT_INV_count\(22),
	dataf => \timer|ALT_INV_count\(18),
	combout => \timer|Equal0~2_combout\);

-- Location: FF_X39_Y5_N34
\timer|count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~5_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(1));

-- Location: MLABCELL_X39_Y4_N48
\timer|Equal0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Equal0~1_combout\ = ( !\timer|count\(10) & ( \timer|count\(13) & ( (\timer|count\(12) & (\timer|count\(15) & (!\timer|count\(11) & \timer|count\(14)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000100000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \timer|ALT_INV_count\(12),
	datab => \timer|ALT_INV_count\(15),
	datac => \timer|ALT_INV_count\(11),
	datad => \timer|ALT_INV_count\(14),
	datae => \timer|ALT_INV_count\(10),
	dataf => \timer|ALT_INV_count\(13),
	combout => \timer|Equal0~1_combout\);

-- Location: MLABCELL_X39_Y4_N39
\timer|Add0~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~81_sumout\ = SUM(( \timer|count\(23) ) + ( GND ) + ( \timer|Add0~70\ ))
-- \timer|Add0~82\ = CARRY(( \timer|count\(23) ) + ( GND ) + ( \timer|Add0~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(23),
	cin => \timer|Add0~70\,
	sumout => \timer|Add0~81_sumout\,
	cout => \timer|Add0~82\);

-- Location: FF_X39_Y4_N40
\timer|count[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~81_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(23));

-- Location: MLABCELL_X39_Y4_N42
\timer|Add0~93\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~93_sumout\ = SUM(( \timer|count\(24) ) + ( GND ) + ( \timer|Add0~82\ ))
-- \timer|Add0~94\ = CARRY(( \timer|count\(24) ) + ( GND ) + ( \timer|Add0~82\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \timer|ALT_INV_count\(24),
	cin => \timer|Add0~82\,
	sumout => \timer|Add0~93_sumout\,
	cout => \timer|Add0~94\);

-- Location: FF_X39_Y4_N43
\timer|count[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~93_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(24));

-- Location: MLABCELL_X39_Y4_N45
\timer|Add0~89\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Add0~89_sumout\ = SUM(( \timer|count\(25) ) + ( GND ) + ( \timer|Add0~94\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \timer|ALT_INV_count\(25),
	cin => \timer|Add0~94\,
	sumout => \timer|Add0~89_sumout\);

-- Location: FF_X39_Y4_N47
\timer|count[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \timer|Add0~89_sumout\,
	clrn => \RST~input_o\,
	sclr => \timer|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|count\(25));

-- Location: MLABCELL_X39_Y5_N24
\timer|Equal0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Equal0~3_combout\ = ( \timer|count\(23) & ( !\timer|count\(24) & ( (\timer|count\(20) & (\timer|count\(3) & (\timer|count\(25) & \timer|count\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \timer|ALT_INV_count\(20),
	datab => \timer|ALT_INV_count\(3),
	datac => \timer|ALT_INV_count\(25),
	datad => \timer|ALT_INV_count\(4),
	datae => \timer|ALT_INV_count\(23),
	dataf => \timer|ALT_INV_count\(24),
	combout => \timer|Equal0~3_combout\);

-- Location: MLABCELL_X39_Y5_N12
\timer|Equal0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \timer|Equal0~4_combout\ = ( \timer|Equal0~1_combout\ & ( \timer|Equal0~3_combout\ & ( (\timer|count\(2) & (\timer|Equal0~0_combout\ & (\timer|Equal0~2_combout\ & \timer|count\(1)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \timer|ALT_INV_count\(2),
	datab => \timer|ALT_INV_Equal0~0_combout\,
	datac => \timer|ALT_INV_Equal0~2_combout\,
	datad => \timer|ALT_INV_count\(1),
	datae => \timer|ALT_INV_Equal0~1_combout\,
	dataf => \timer|ALT_INV_Equal0~3_combout\,
	combout => \timer|Equal0~4_combout\);

-- Location: FF_X39_Y5_N16
\timer|en_1s\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \timer|Equal0~4_combout\,
	clrn => \RST~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \timer|en_1s~q\);

-- Location: IOIBUF_X16_Y0_N1
\REQUEST[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_REQUEST(1),
	o => \REQUEST[1]~input_o\);

-- Location: IOIBUF_X8_Y0_N35
\REQUEST[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_REQUEST(2),
	o => \REQUEST[2]~input_o\);

-- Location: IOIBUF_X4_Y0_N52
\REQUEST[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_REQUEST(3),
	o => \REQUEST[3]~input_o\);

-- Location: IOIBUF_X36_Y0_N1
\Enable~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Enable,
	o => \Enable~input_o\);

-- Location: LABCELL_X35_Y5_N21
\req_solver|process_0~32\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~32_combout\ = ( \REQUEST[3]~input_o\ & ( (!\Enable~input_o\ & (!\REQUEST[1]~input_o\ & !\REQUEST[2]~input_o\)) ) ) # ( !\REQUEST[3]~input_o\ & ( !\Enable~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010100000000000001010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Enable~input_o\,
	datac => \ALT_INV_REQUEST[1]~input_o\,
	datad => \ALT_INV_REQUEST[2]~input_o\,
	dataf => \ALT_INV_REQUEST[3]~input_o\,
	combout => \req_solver|process_0~32_combout\);

-- Location: IOIBUF_X12_Y0_N18
\REQUEST[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_REQUEST(0),
	o => \REQUEST[0]~input_o\);

-- Location: FF_X39_Y5_N5
\req_solver|last_requested_floor[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \REQUEST[1]~input_o\,
	clrn => \RST~input_o\,
	sload => VCC,
	ena => \req_solver|process_0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|last_requested_floor\(1));

-- Location: FF_X39_Y5_N29
\req_solver|last_requested_floor[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \REQUEST[2]~input_o\,
	clrn => \RST~input_o\,
	sload => VCC,
	ena => \req_solver|process_0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|last_requested_floor\(2));

-- Location: FF_X39_Y5_N11
\req_solver|last_requested_floor[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \REQUEST[0]~input_o\,
	clrn => \RST~input_o\,
	sload => VCC,
	ena => \req_solver|process_0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|last_requested_floor\(0));

-- Location: MLABCELL_X39_Y5_N18
\req_solver|Equal0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Equal0~0_combout\ = ( \req_solver|last_requested_floor\(2) & ( \req_solver|last_requested_floor\(0) & ( (\REQUEST[0]~input_o\ & (\REQUEST[2]~input_o\ & (!\req_solver|last_requested_floor\(1) $ (\REQUEST[1]~input_o\)))) ) ) ) # ( 
-- !\req_solver|last_requested_floor\(2) & ( \req_solver|last_requested_floor\(0) & ( (\REQUEST[0]~input_o\ & (!\REQUEST[2]~input_o\ & (!\req_solver|last_requested_floor\(1) $ (\REQUEST[1]~input_o\)))) ) ) ) # ( \req_solver|last_requested_floor\(2) & ( 
-- !\req_solver|last_requested_floor\(0) & ( (!\REQUEST[0]~input_o\ & (\REQUEST[2]~input_o\ & (!\req_solver|last_requested_floor\(1) $ (\REQUEST[1]~input_o\)))) ) ) ) # ( !\req_solver|last_requested_floor\(2) & ( !\req_solver|last_requested_floor\(0) & ( 
-- (!\REQUEST[0]~input_o\ & (!\REQUEST[2]~input_o\ & (!\req_solver|last_requested_floor\(1) $ (\REQUEST[1]~input_o\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000001000001000000000001001000000000001000001000000000001",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_REQUEST[0]~input_o\,
	datab => \ALT_INV_REQUEST[2]~input_o\,
	datac => \req_solver|ALT_INV_last_requested_floor\(1),
	datad => \ALT_INV_REQUEST[1]~input_o\,
	datae => \req_solver|ALT_INV_last_requested_floor\(2),
	dataf => \req_solver|ALT_INV_last_requested_floor\(0),
	combout => \req_solver|Equal0~0_combout\);

-- Location: MLABCELL_X39_Y5_N0
\req_solver|process_0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~33_combout\ = ( \req_solver|last_requested_floor\(3) & ( \req_solver|Equal0~0_combout\ & ( (\req_solver|process_0~32_combout\ & !\REQUEST[3]~input_o\) ) ) ) # ( !\req_solver|last_requested_floor\(3) & ( \req_solver|Equal0~0_combout\ 
-- & ( (\req_solver|process_0~32_combout\ & \REQUEST[3]~input_o\) ) ) ) # ( \req_solver|last_requested_floor\(3) & ( !\req_solver|Equal0~0_combout\ & ( \req_solver|process_0~32_combout\ ) ) ) # ( !\req_solver|last_requested_floor\(3) & ( 
-- !\req_solver|Equal0~0_combout\ & ( \req_solver|process_0~32_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011001100110011001100000011000000110011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \req_solver|ALT_INV_process_0~32_combout\,
	datac => \ALT_INV_REQUEST[3]~input_o\,
	datae => \req_solver|ALT_INV_last_requested_floor\(3),
	dataf => \req_solver|ALT_INV_Equal0~0_combout\,
	combout => \req_solver|process_0~33_combout\);

-- Location: FF_X39_Y5_N23
\req_solver|last_requested_floor[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \REQUEST[3]~input_o\,
	clrn => \RST~input_o\,
	sload => VCC,
	ena => \req_solver|process_0~33_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|last_requested_floor\(3));

-- Location: LABCELL_X35_Y5_N0
\req_solver|floors_bit_set~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~5_combout\ = ( \req_solver|Equal0~0_combout\ & ( (\req_solver|last_requested_floor\(3) & (\REQUEST[0]~input_o\ & (!\REQUEST[3]~input_o\ & \req_solver|process_0~32_combout\))) ) ) # ( !\req_solver|Equal0~0_combout\ & ( 
-- (\REQUEST[0]~input_o\ & (!\REQUEST[3]~input_o\ & \req_solver|process_0~32_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110000000000000011000000000000000100000000000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_last_requested_floor\(3),
	datab => \ALT_INV_REQUEST[0]~input_o\,
	datac => \ALT_INV_REQUEST[3]~input_o\,
	datad => \req_solver|ALT_INV_process_0~32_combout\,
	dataf => \req_solver|ALT_INV_Equal0~0_combout\,
	combout => \req_solver|floors_bit_set~5_combout\);

-- Location: MLABCELL_X34_Y5_N12
\req_solver|process_0~26\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~26_combout\ = (!\fsm|current_floor\(2) & !\fsm|current_floor\(3))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000000000000111100000000000011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \fsm|ALT_INV_current_floor\(2),
	datad => \fsm|ALT_INV_current_floor\(3),
	combout => \req_solver|process_0~26_combout\);

-- Location: LABCELL_X35_Y5_N3
\req_solver|floors_bit_set~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~2_combout\ = ( \req_solver|Equal0~0_combout\ & ( (\req_solver|last_requested_floor\(3) & (!\REQUEST[0]~input_o\ & (!\REQUEST[3]~input_o\ & \req_solver|process_0~32_combout\))) ) ) # ( !\req_solver|Equal0~0_combout\ & ( 
-- (!\REQUEST[0]~input_o\ & (!\REQUEST[3]~input_o\ & \req_solver|process_0~32_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011000000000000001100000000000000010000000000000001000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_last_requested_floor\(3),
	datab => \ALT_INV_REQUEST[0]~input_o\,
	datac => \ALT_INV_REQUEST[3]~input_o\,
	datad => \req_solver|ALT_INV_process_0~32_combout\,
	dataf => \req_solver|ALT_INV_Equal0~0_combout\,
	combout => \req_solver|floors_bit_set~2_combout\);

-- Location: LABCELL_X35_Y5_N42
\req_solver|Decoder1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Decoder1~9_combout\ = ( \req_solver|Mux0~1_combout\ & ( (!\fsm|current_floor\(1) & (!\fsm|current_floor\(0) & \req_solver|process_0~26_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001000000010000000100000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(1),
	datab => \fsm|ALT_INV_current_floor\(0),
	datac => \req_solver|ALT_INV_process_0~26_combout\,
	dataf => \req_solver|ALT_INV_Mux0~1_combout\,
	combout => \req_solver|Decoder1~9_combout\);

-- Location: LABCELL_X35_Y5_N39
\req_solver|floors_bit_set~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~12_combout\ = ( !\req_solver|Decoder1~9_combout\ & ( ((!\REQUEST[2]~input_o\ & (!\REQUEST[1]~input_o\ & \req_solver|floors_bit_set~2_combout\))) # (\req_solver|floors_bit_set\(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100011111111000010001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_REQUEST[2]~input_o\,
	datab => \ALT_INV_REQUEST[1]~input_o\,
	datac => \req_solver|ALT_INV_floors_bit_set~2_combout\,
	datad => \req_solver|ALT_INV_floors_bit_set\(0),
	dataf => \req_solver|ALT_INV_Decoder1~9_combout\,
	combout => \req_solver|floors_bit_set~12_combout\);

-- Location: FF_X35_Y5_N41
\req_solver|floors_bit_set[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|floors_bit_set~12_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|floors_bit_set\(0));

-- Location: LABCELL_X35_Y5_N57
\req_solver|Decoder1~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Decoder1~7_combout\ = ( \req_solver|Mux0~1_combout\ & ( (\fsm|current_floor\(1) & (\fsm|current_floor\(0) & \req_solver|process_0~26_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000001010000000000000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(1),
	datac => \fsm|ALT_INV_current_floor\(0),
	datad => \req_solver|ALT_INV_process_0~26_combout\,
	dataf => \req_solver|ALT_INV_Mux0~1_combout\,
	combout => \req_solver|Decoder1~7_combout\);

-- Location: MLABCELL_X34_Y5_N33
\req_solver|floors_bit_set~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~10_combout\ = ( \REQUEST[2]~input_o\ & ( (!\req_solver|Decoder1~7_combout\ & \req_solver|floors_bit_set\(3)) ) ) # ( !\REQUEST[2]~input_o\ & ( (!\req_solver|Decoder1~7_combout\ & (((\REQUEST[1]~input_o\ & 
-- \req_solver|floors_bit_set~5_combout\)) # (\req_solver|floors_bit_set\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001000011110000000100001111000000000000111100000000000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_REQUEST[1]~input_o\,
	datab => \req_solver|ALT_INV_floors_bit_set~5_combout\,
	datac => \req_solver|ALT_INV_Decoder1~7_combout\,
	datad => \req_solver|ALT_INV_floors_bit_set\(3),
	dataf => \ALT_INV_REQUEST[2]~input_o\,
	combout => \req_solver|floors_bit_set~10_combout\);

-- Location: FF_X34_Y5_N35
\req_solver|floors_bit_set[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|floors_bit_set~10_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|floors_bit_set\(3));

-- Location: LABCELL_X35_Y5_N45
\req_solver|Decoder1~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Decoder1~2_combout\ = ( \req_solver|Mux0~1_combout\ & ( (\fsm|current_floor\(1) & (!\fsm|current_floor\(0) & \req_solver|process_0~26_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000010001000000000001000100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(1),
	datab => \fsm|ALT_INV_current_floor\(0),
	datad => \req_solver|ALT_INV_process_0~26_combout\,
	dataf => \req_solver|ALT_INV_Mux0~1_combout\,
	combout => \req_solver|Decoder1~2_combout\);

-- Location: LABCELL_X35_Y5_N6
\req_solver|floors_bit_set~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~4_combout\ = ( !\req_solver|Decoder1~2_combout\ & ( \req_solver|floors_bit_set~2_combout\ & ( ((!\REQUEST[2]~input_o\ & \REQUEST[1]~input_o\)) # (\req_solver|floors_bit_set\(2)) ) ) ) # ( !\req_solver|Decoder1~2_combout\ & ( 
-- !\req_solver|floors_bit_set~2_combout\ & ( \req_solver|floors_bit_set\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011000000000000000000110011111100110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \req_solver|ALT_INV_floors_bit_set\(2),
	datac => \ALT_INV_REQUEST[2]~input_o\,
	datad => \ALT_INV_REQUEST[1]~input_o\,
	datae => \req_solver|ALT_INV_Decoder1~2_combout\,
	dataf => \req_solver|ALT_INV_floors_bit_set~2_combout\,
	combout => \req_solver|floors_bit_set~4_combout\);

-- Location: FF_X34_Y4_N44
\req_solver|floors_bit_set[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \req_solver|floors_bit_set~4_combout\,
	clrn => \RST~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|floors_bit_set\(2));

-- Location: LABCELL_X35_Y5_N48
\req_solver|Mux0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Mux0~1_combout\ = ( \fsm|current_floor\(0) & ( \req_solver|floors_bit_set\(2) & ( (!\fsm|current_floor\(1) & (\req_solver|floors_bit_set\(1))) # (\fsm|current_floor\(1) & ((\req_solver|floors_bit_set\(3)))) ) ) ) # ( !\fsm|current_floor\(0) & 
-- ( \req_solver|floors_bit_set\(2) & ( (\fsm|current_floor\(1)) # (\req_solver|floors_bit_set\(0)) ) ) ) # ( \fsm|current_floor\(0) & ( !\req_solver|floors_bit_set\(2) & ( (!\fsm|current_floor\(1) & (\req_solver|floors_bit_set\(1))) # 
-- (\fsm|current_floor\(1) & ((\req_solver|floors_bit_set\(3)))) ) ) ) # ( !\fsm|current_floor\(0) & ( !\req_solver|floors_bit_set\(2) & ( (\req_solver|floors_bit_set\(0) & !\fsm|current_floor\(1)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011000000110000010100000101111100111111001111110101000001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_floors_bit_set\(1),
	datab => \req_solver|ALT_INV_floors_bit_set\(0),
	datac => \fsm|ALT_INV_current_floor\(1),
	datad => \req_solver|ALT_INV_floors_bit_set\(3),
	datae => \fsm|ALT_INV_current_floor\(0),
	dataf => \req_solver|ALT_INV_floors_bit_set\(2),
	combout => \req_solver|Mux0~1_combout\);

-- Location: LABCELL_X35_Y5_N27
\req_solver|Decoder1~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Decoder1~4_combout\ = ( \req_solver|Mux0~1_combout\ & ( (!\fsm|current_floor\(1) & (\fsm|current_floor\(0) & \req_solver|process_0~26_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000001000100000000000100010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(1),
	datab => \fsm|ALT_INV_current_floor\(0),
	datad => \req_solver|ALT_INV_process_0~26_combout\,
	dataf => \req_solver|ALT_INV_Mux0~1_combout\,
	combout => \req_solver|Decoder1~4_combout\);

-- Location: LABCELL_X33_Y5_N57
\req_solver|floors_bit_set~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~7_combout\ = ( !\req_solver|Decoder1~4_combout\ & ( ((!\REQUEST[1]~input_o\ & (!\REQUEST[2]~input_o\ & \req_solver|floors_bit_set~5_combout\))) # (\req_solver|floors_bit_set\(1)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100011111111000010001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_REQUEST[1]~input_o\,
	datab => \ALT_INV_REQUEST[2]~input_o\,
	datac => \req_solver|ALT_INV_floors_bit_set~5_combout\,
	datad => \req_solver|ALT_INV_floors_bit_set\(1),
	dataf => \req_solver|ALT_INV_Decoder1~4_combout\,
	combout => \req_solver|floors_bit_set~7_combout\);

-- Location: FF_X33_Y5_N59
\req_solver|floors_bit_set[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|floors_bit_set~7_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|floors_bit_set\(1));

-- Location: LABCELL_X35_Y5_N33
\req_solver|Decoder1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Decoder1~1_combout\ = ( \req_solver|Mux0~0_combout\ & ( (\fsm|current_floor\(1) & (\fsm|current_floor\(2) & (!\fsm|current_floor\(3) & !\fsm|current_floor\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000010000000000000001000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(1),
	datab => \fsm|ALT_INV_current_floor\(2),
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \fsm|ALT_INV_current_floor\(0),
	dataf => \req_solver|ALT_INV_Mux0~0_combout\,
	combout => \req_solver|Decoder1~1_combout\);

-- Location: LABCELL_X33_Y5_N54
\req_solver|floors_bit_set~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~3_combout\ = ( \req_solver|floors_bit_set~2_combout\ & ( (!\req_solver|Decoder1~1_combout\ & (((\REQUEST[1]~input_o\ & \REQUEST[2]~input_o\)) # (\req_solver|floors_bit_set\(6)))) ) ) # ( !\req_solver|floors_bit_set~2_combout\ & 
-- ( (!\req_solver|Decoder1~1_combout\ & \req_solver|floors_bit_set\(6)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000010000111100000001000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_REQUEST[1]~input_o\,
	datab => \ALT_INV_REQUEST[2]~input_o\,
	datac => \req_solver|ALT_INV_Decoder1~1_combout\,
	datad => \req_solver|ALT_INV_floors_bit_set\(6),
	dataf => \req_solver|ALT_INV_floors_bit_set~2_combout\,
	combout => \req_solver|floors_bit_set~3_combout\);

-- Location: FF_X33_Y5_N56
\req_solver|floors_bit_set[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|floors_bit_set~3_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|floors_bit_set\(6));

-- Location: MLABCELL_X34_Y5_N57
\req_solver|Decoder1~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Decoder1~8_combout\ = ( \req_solver|Mux0~0_combout\ & ( (\fsm|current_floor\(2) & (!\fsm|current_floor\(1) & (!\fsm|current_floor\(3) & !\fsm|current_floor\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001000000000000000100000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \fsm|ALT_INV_current_floor\(0),
	dataf => \req_solver|ALT_INV_Mux0~0_combout\,
	combout => \req_solver|Decoder1~8_combout\);

-- Location: LABCELL_X33_Y5_N21
\req_solver|floors_bit_set~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~11_combout\ = ( \req_solver|floors_bit_set~2_combout\ & ( (!\req_solver|Decoder1~8_combout\ & (((!\REQUEST[1]~input_o\ & \REQUEST[2]~input_o\)) # (\req_solver|floors_bit_set\(4)))) ) ) # ( !\req_solver|floors_bit_set~2_combout\ 
-- & ( (!\req_solver|Decoder1~8_combout\ & \req_solver|floors_bit_set\(4)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000100000111100000010000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_REQUEST[1]~input_o\,
	datab => \ALT_INV_REQUEST[2]~input_o\,
	datac => \req_solver|ALT_INV_Decoder1~8_combout\,
	datad => \req_solver|ALT_INV_floors_bit_set\(4),
	dataf => \req_solver|ALT_INV_floors_bit_set~2_combout\,
	combout => \req_solver|floors_bit_set~11_combout\);

-- Location: FF_X33_Y5_N23
\req_solver|floors_bit_set[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|floors_bit_set~11_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|floors_bit_set\(4));

-- Location: LABCELL_X35_Y5_N24
\req_solver|Decoder1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Decoder1~5_combout\ = ( \req_solver|Mux0~0_combout\ & ( (\fsm|current_floor\(1) & (\fsm|current_floor\(0) & (\fsm|current_floor\(2) & !\fsm|current_floor\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000001000000000000000100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(1),
	datab => \fsm|ALT_INV_current_floor\(0),
	datac => \fsm|ALT_INV_current_floor\(2),
	datad => \fsm|ALT_INV_current_floor\(3),
	dataf => \req_solver|ALT_INV_Mux0~0_combout\,
	combout => \req_solver|Decoder1~5_combout\);

-- Location: MLABCELL_X34_Y5_N30
\req_solver|floors_bit_set~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~8_combout\ = ( !\req_solver|Decoder1~5_combout\ & ( ((\REQUEST[1]~input_o\ & (\req_solver|floors_bit_set~5_combout\ & \REQUEST[2]~input_o\))) # (\req_solver|floors_bit_set\(7)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000111111111000000011111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_REQUEST[1]~input_o\,
	datab => \req_solver|ALT_INV_floors_bit_set~5_combout\,
	datac => \ALT_INV_REQUEST[2]~input_o\,
	datad => \req_solver|ALT_INV_floors_bit_set\(7),
	dataf => \req_solver|ALT_INV_Decoder1~5_combout\,
	combout => \req_solver|floors_bit_set~8_combout\);

-- Location: FF_X34_Y5_N32
\req_solver|floors_bit_set[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|floors_bit_set~8_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|floors_bit_set\(7));

-- Location: LABCELL_X35_Y5_N12
\req_solver|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Mux0~0_combout\ = ( \fsm|current_floor\(0) & ( \req_solver|floors_bit_set\(5) & ( (!\fsm|current_floor\(1)) # (\req_solver|floors_bit_set\(7)) ) ) ) # ( !\fsm|current_floor\(0) & ( \req_solver|floors_bit_set\(5) & ( (!\fsm|current_floor\(1) & 
-- ((\req_solver|floors_bit_set\(4)))) # (\fsm|current_floor\(1) & (\req_solver|floors_bit_set\(6))) ) ) ) # ( \fsm|current_floor\(0) & ( !\req_solver|floors_bit_set\(5) & ( (\fsm|current_floor\(1) & \req_solver|floors_bit_set\(7)) ) ) ) # ( 
-- !\fsm|current_floor\(0) & ( !\req_solver|floors_bit_set\(5) & ( (!\fsm|current_floor\(1) & ((\req_solver|floors_bit_set\(4)))) # (\fsm|current_floor\(1) & (\req_solver|floors_bit_set\(6))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011010100110101000000000000111100110101001101011111000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_floors_bit_set\(6),
	datab => \req_solver|ALT_INV_floors_bit_set\(4),
	datac => \fsm|ALT_INV_current_floor\(1),
	datad => \req_solver|ALT_INV_floors_bit_set\(7),
	datae => \fsm|ALT_INV_current_floor\(0),
	dataf => \req_solver|ALT_INV_floors_bit_set\(5),
	combout => \req_solver|Mux0~0_combout\);

-- Location: LABCELL_X35_Y5_N30
\req_solver|Decoder1~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Decoder1~3_combout\ = ( \req_solver|Mux0~0_combout\ & ( (!\fsm|current_floor\(1) & (\fsm|current_floor\(2) & (!\fsm|current_floor\(3) & \fsm|current_floor\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000001000000000000000100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(1),
	datab => \fsm|ALT_INV_current_floor\(2),
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \fsm|ALT_INV_current_floor\(0),
	dataf => \req_solver|ALT_INV_Mux0~0_combout\,
	combout => \req_solver|Decoder1~3_combout\);

-- Location: LABCELL_X33_Y5_N18
\req_solver|floors_bit_set~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~6_combout\ = ( \req_solver|floors_bit_set~5_combout\ & ( (!\req_solver|Decoder1~3_combout\ & (((!\REQUEST[1]~input_o\ & \REQUEST[2]~input_o\)) # (\req_solver|floors_bit_set\(5)))) ) ) # ( !\req_solver|floors_bit_set~5_combout\ & 
-- ( (!\req_solver|Decoder1~3_combout\ & \req_solver|floors_bit_set\(5)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000100000111100000010000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_REQUEST[1]~input_o\,
	datab => \ALT_INV_REQUEST[2]~input_o\,
	datac => \req_solver|ALT_INV_Decoder1~3_combout\,
	datad => \req_solver|ALT_INV_floors_bit_set\(5),
	dataf => \req_solver|ALT_INV_floors_bit_set~5_combout\,
	combout => \req_solver|floors_bit_set~6_combout\);

-- Location: FF_X33_Y5_N20
\req_solver|floors_bit_set[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|floors_bit_set~6_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|floors_bit_set\(5));

-- Location: LABCELL_X33_Y5_N36
\req_solver|process_0~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~3_combout\ = ( \req_solver|floors_bit_set\(5) & ( (!\fsm|current_floor\(3) & ((!\fsm|current_floor\(2) & ((!\fsm|current_floor\(1)) # (!\req_solver|floors_bit_set\(1)))) # (\fsm|current_floor\(2) & (!\fsm|current_floor\(1) & 
-- !\req_solver|floors_bit_set\(1))))) ) ) # ( !\req_solver|floors_bit_set\(5) & ( (!\req_solver|floors_bit_set\(1)) # ((!\fsm|current_floor\(2) & (!\fsm|current_floor\(1) & !\fsm|current_floor\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111110000000111111111000000011100000100000001110000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \req_solver|ALT_INV_floors_bit_set\(1),
	dataf => \req_solver|ALT_INV_floors_bit_set\(5),
	combout => \req_solver|process_0~3_combout\);

-- Location: LABCELL_X33_Y4_N45
\req_solver|Decoder1~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Decoder1~6_combout\ = ( !\fsm|current_floor\(2) & ( (!\fsm|current_floor\(1) & (\fsm|current_floor\(3) & (\req_solver|floors_bit_set\(9) & \fsm|current_floor\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010000000000000001000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(1),
	datab => \fsm|ALT_INV_current_floor\(3),
	datac => \req_solver|ALT_INV_floors_bit_set\(9),
	datad => \fsm|ALT_INV_current_floor\(0),
	dataf => \fsm|ALT_INV_current_floor\(2),
	combout => \req_solver|Decoder1~6_combout\);

-- Location: LABCELL_X35_Y5_N36
\req_solver|floors_bit_set~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~0_combout\ = (!\REQUEST[2]~input_o\ & (!\REQUEST[1]~input_o\ & \REQUEST[3]~input_o\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001000000010000000100000001000000010000000100000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_REQUEST[2]~input_o\,
	datab => \ALT_INV_REQUEST[1]~input_o\,
	datac => \ALT_INV_REQUEST[3]~input_o\,
	combout => \req_solver|floors_bit_set~0_combout\);

-- Location: LABCELL_X33_Y4_N57
\req_solver|floors_bit_set~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~9_combout\ = ( \req_solver|floors_bit_set~0_combout\ & ( (!\req_solver|Decoder1~6_combout\ & (((\req_solver|process_0~33_combout\ & \REQUEST[0]~input_o\)) # (\req_solver|floors_bit_set\(9)))) ) ) # ( 
-- !\req_solver|floors_bit_set~0_combout\ & ( (!\req_solver|Decoder1~6_combout\ & \req_solver|floors_bit_set\(9)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011110000000000001111000000010000111100000001000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~33_combout\,
	datab => \ALT_INV_REQUEST[0]~input_o\,
	datac => \req_solver|ALT_INV_Decoder1~6_combout\,
	datad => \req_solver|ALT_INV_floors_bit_set\(9),
	dataf => \req_solver|ALT_INV_floors_bit_set~0_combout\,
	combout => \req_solver|floors_bit_set~9_combout\);

-- Location: FF_X33_Y4_N59
\req_solver|floors_bit_set[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|floors_bit_set~9_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|floors_bit_set\(9));

-- Location: LABCELL_X33_Y5_N12
\req_solver|process_0~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~4_combout\ = ( \fsm|current_floor\(2) & ( \req_solver|floors_bit_set\(9) & ( (!\fsm|current_floor\(3) & !\req_solver|floors_bit_set\(3)) ) ) ) # ( !\fsm|current_floor\(2) & ( \req_solver|floors_bit_set\(9) & ( 
-- (!\fsm|current_floor\(3)) # ((!\fsm|current_floor\(1) & (!\req_solver|floors_bit_set\(3) & !\req_solver|floors_bit_set\(7)))) ) ) ) # ( \fsm|current_floor\(2) & ( !\req_solver|floors_bit_set\(9) & ( (!\req_solver|floors_bit_set\(3) & 
-- ((!\fsm|current_floor\(3)) # (!\req_solver|floors_bit_set\(7)))) ) ) ) # ( !\fsm|current_floor\(2) & ( !\req_solver|floors_bit_set\(9) & ( (!\fsm|current_floor\(3)) # ((!\req_solver|floors_bit_set\(3) & !\req_solver|floors_bit_set\(7))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111101010101010111100001010000011101010101010101010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(3),
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \req_solver|ALT_INV_floors_bit_set\(3),
	datad => \req_solver|ALT_INV_floors_bit_set\(7),
	datae => \fsm|ALT_INV_current_floor\(2),
	dataf => \req_solver|ALT_INV_floors_bit_set\(9),
	combout => \req_solver|process_0~4_combout\);

-- Location: MLABCELL_X34_Y4_N48
\req_solver|process_0~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~2_combout\ = ( \fsm|current_floor\(0) & ( (\req_solver|floors_bit_set\(2) & (((\fsm|current_floor\(1)) # (\fsm|current_floor\(3))) # (\fsm|current_floor\(2)))) ) ) # ( !\fsm|current_floor\(0) & ( (\req_solver|floors_bit_set\(2) & 
-- ((\fsm|current_floor\(3)) # (\fsm|current_floor\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0001001100010011000100110001001100010011001100110001001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \req_solver|ALT_INV_floors_bit_set\(2),
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \fsm|ALT_INV_current_floor\(1),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \req_solver|process_0~2_combout\);

-- Location: LABCELL_X33_Y4_N42
\req_solver|Decoder1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|Decoder1~0_combout\ = ( !\fsm|current_floor\(2) & ( (!\fsm|current_floor\(1) & (\fsm|current_floor\(3) & (\req_solver|floors_bit_set\(8) & !\fsm|current_floor\(0)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001000000000000000100000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(1),
	datab => \fsm|ALT_INV_current_floor\(3),
	datac => \req_solver|ALT_INV_floors_bit_set\(8),
	datad => \fsm|ALT_INV_current_floor\(0),
	dataf => \fsm|ALT_INV_current_floor\(2),
	combout => \req_solver|Decoder1~0_combout\);

-- Location: LABCELL_X33_Y4_N54
\req_solver|floors_bit_set~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|floors_bit_set~1_combout\ = ( !\req_solver|Decoder1~0_combout\ & ( ((\req_solver|process_0~33_combout\ & (!\REQUEST[0]~input_o\ & \req_solver|floors_bit_set~0_combout\))) # (\req_solver|floors_bit_set\(8)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010011111111000001001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~33_combout\,
	datab => \ALT_INV_REQUEST[0]~input_o\,
	datac => \req_solver|ALT_INV_floors_bit_set~0_combout\,
	datad => \req_solver|ALT_INV_floors_bit_set\(8),
	dataf => \req_solver|ALT_INV_Decoder1~0_combout\,
	combout => \req_solver|floors_bit_set~1_combout\);

-- Location: FF_X33_Y4_N56
\req_solver|floors_bit_set[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|floors_bit_set~1_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|floors_bit_set\(8));

-- Location: MLABCELL_X34_Y4_N12
\req_solver|process_0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~0_combout\ = ( \fsm|current_floor\(0) & ( (\req_solver|floors_bit_set\(8) & \fsm|current_floor\(3)) ) ) # ( !\fsm|current_floor\(0) & ( (\req_solver|floors_bit_set\(8) & (\fsm|current_floor\(3) & ((\fsm|current_floor\(1)) # 
-- (\fsm|current_floor\(2))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000011000000010000001100000011000000110000001100000011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \req_solver|ALT_INV_floors_bit_set\(8),
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \fsm|ALT_INV_current_floor\(1),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \req_solver|process_0~0_combout\);

-- Location: MLABCELL_X34_Y4_N45
\req_solver|process_0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~5_combout\ = ( \fsm|current_floor\(1) & ( \fsm|current_floor\(0) & ( (!\req_solver|floors_bit_set\(0) & ((!\req_solver|floors_bit_set\(4)) # ((!\fsm|current_floor\(3) & !\fsm|current_floor\(2))))) ) ) ) # ( !\fsm|current_floor\(1) & 
-- ( \fsm|current_floor\(0) & ( (!\req_solver|floors_bit_set\(0) & ((!\req_solver|floors_bit_set\(4)) # ((!\fsm|current_floor\(3) & !\fsm|current_floor\(2))))) ) ) ) # ( \fsm|current_floor\(1) & ( !\fsm|current_floor\(0) & ( (!\req_solver|floors_bit_set\(0) 
-- & ((!\req_solver|floors_bit_set\(4)) # ((!\fsm|current_floor\(3) & !\fsm|current_floor\(2))))) ) ) ) # ( !\fsm|current_floor\(1) & ( !\fsm|current_floor\(0) & ( (!\fsm|current_floor\(3) & (((!\req_solver|floors_bit_set\(0)) # (!\fsm|current_floor\(2))))) 
-- # (\fsm|current_floor\(3) & (!\req_solver|floors_bit_set\(4) & (!\req_solver|floors_bit_set\(0)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110101011100000111000001100000011100000110000001110000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(3),
	datab => \req_solver|ALT_INV_floors_bit_set\(4),
	datac => \req_solver|ALT_INV_floors_bit_set\(0),
	datad => \fsm|ALT_INV_current_floor\(2),
	datae => \fsm|ALT_INV_current_floor\(1),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \req_solver|process_0~5_combout\);

-- Location: LABCELL_X33_Y5_N39
\req_solver|process_0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~1_combout\ = ( \fsm|current_floor\(0) & ( (\req_solver|floors_bit_set\(6) & (((\fsm|current_floor\(2) & \fsm|current_floor\(1))) # (\fsm|current_floor\(3)))) ) ) # ( !\fsm|current_floor\(0) & ( (\fsm|current_floor\(3) & 
-- \req_solver|floors_bit_set\(6)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000000111110000000000011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \req_solver|ALT_INV_floors_bit_set\(6),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \req_solver|process_0~1_combout\);

-- Location: MLABCELL_X34_Y4_N54
\req_solver|process_0~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~6_combout\ = ( \req_solver|process_0~5_combout\ & ( !\req_solver|process_0~1_combout\ & ( (\req_solver|process_0~3_combout\ & (\req_solver|process_0~4_combout\ & (!\req_solver|process_0~2_combout\ & 
-- !\req_solver|process_0~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000100000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~3_combout\,
	datab => \req_solver|ALT_INV_process_0~4_combout\,
	datac => \req_solver|ALT_INV_process_0~2_combout\,
	datad => \req_solver|ALT_INV_process_0~0_combout\,
	datae => \req_solver|ALT_INV_process_0~5_combout\,
	dataf => \req_solver|ALT_INV_process_0~1_combout\,
	combout => \req_solver|process_0~6_combout\);

-- Location: MLABCELL_X34_Y4_N51
\req_solver|next_floor_int~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~0_combout\ = ( \req_solver|floors_bit_set\(6) & ( (!\fsm|current_floor\(3) & ((!\fsm|current_floor\(2)) # (!\fsm|current_floor\(1)))) ) ) # ( !\req_solver|floors_bit_set\(6) & ( (!\fsm|current_floor\(2) & 
-- (\req_solver|floors_bit_set\(2) & (!\fsm|current_floor\(1) & !\fsm|current_floor\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000000000001000000000000011111010000000001111101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \req_solver|ALT_INV_floors_bit_set\(2),
	datac => \fsm|ALT_INV_current_floor\(1),
	datad => \fsm|ALT_INV_current_floor\(3),
	dataf => \req_solver|ALT_INV_floors_bit_set\(6),
	combout => \req_solver|next_floor_int~0_combout\);

-- Location: LABCELL_X33_Y5_N33
\req_solver|process_0~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~8_combout\ = ( \req_solver|floors_bit_set\(5) & ( (!\fsm|current_floor\(3) & ((!\fsm|current_floor\(2)) # ((!\fsm|current_floor\(0) & !\fsm|current_floor\(1))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000100000001111000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(0),
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \fsm|ALT_INV_current_floor\(2),
	dataf => \req_solver|ALT_INV_floors_bit_set\(5),
	combout => \req_solver|process_0~8_combout\);

-- Location: MLABCELL_X34_Y4_N36
\req_solver|process_0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~9_combout\ = ( \fsm|current_floor\(1) & ( (!\fsm|current_floor\(3) & \req_solver|floors_bit_set\(9)) ) ) # ( !\fsm|current_floor\(1) & ( (\req_solver|floors_bit_set\(9) & ((!\fsm|current_floor\(3)) # ((!\fsm|current_floor\(0) & 
-- !\fsm|current_floor\(2))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011101100000000001110110000000000110011000000000011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(0),
	datab => \fsm|ALT_INV_current_floor\(3),
	datac => \fsm|ALT_INV_current_floor\(2),
	datad => \req_solver|ALT_INV_floors_bit_set\(9),
	dataf => \fsm|ALT_INV_current_floor\(1),
	combout => \req_solver|process_0~9_combout\);

-- Location: FF_X33_Y4_N49
\req_solver|internal_direction~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|internal_direction~0_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|internal_direction~DUPLICATE_q\);

-- Location: MLABCELL_X34_Y4_N15
\req_solver|next_floor_int~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~2_combout\ = ( !\req_solver|internal_direction~DUPLICATE_q\ & ( ((!\req_solver|floors_bit_set\(8) & ((!\req_solver|floors_bit_set\(4)) # (\fsm|current_floor\(2))))) # (\fsm|current_floor\(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100010011111111110001001111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \req_solver|ALT_INV_floors_bit_set\(8),
	datac => \req_solver|ALT_INV_floors_bit_set\(4),
	datad => \fsm|ALT_INV_current_floor\(3),
	dataf => \req_solver|ALT_INV_internal_direction~DUPLICATE_q\,
	combout => \req_solver|next_floor_int~2_combout\);

-- Location: MLABCELL_X34_Y5_N15
\req_solver|process_0~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~7_combout\ = ( \fsm|current_floor\(1) & ( (!\fsm|current_floor\(3) & (\req_solver|floors_bit_set\(7) & ((!\fsm|current_floor\(2)) # (!\fsm|current_floor\(0))))) ) ) # ( !\fsm|current_floor\(1) & ( (!\fsm|current_floor\(3) & 
-- \req_solver|floors_bit_set\(7)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000011000000110000001100000010000000110000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \fsm|ALT_INV_current_floor\(3),
	datac => \req_solver|ALT_INV_floors_bit_set\(7),
	datad => \fsm|ALT_INV_current_floor\(0),
	dataf => \fsm|ALT_INV_current_floor\(1),
	combout => \req_solver|process_0~7_combout\);

-- Location: LABCELL_X33_Y4_N24
\req_solver|next_floor_int~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~1_combout\ = ( \req_solver|floors_bit_set\(1) & ( \fsm|current_floor\(1) & ( (!\fsm|current_floor\(2) & (!\fsm|current_floor\(0) & (!\fsm|current_floor\(3) & \req_solver|floors_bit_set\(3)))) ) ) ) # ( 
-- !\req_solver|floors_bit_set\(1) & ( \fsm|current_floor\(1) & ( (!\fsm|current_floor\(2) & (!\fsm|current_floor\(0) & (!\fsm|current_floor\(3) & \req_solver|floors_bit_set\(3)))) ) ) ) # ( \req_solver|floors_bit_set\(1) & ( !\fsm|current_floor\(1) & ( 
-- (!\fsm|current_floor\(2) & (!\fsm|current_floor\(3) & ((!\fsm|current_floor\(0)) # (\req_solver|floors_bit_set\(3))))) ) ) ) # ( !\req_solver|floors_bit_set\(1) & ( !\fsm|current_floor\(1) & ( (!\fsm|current_floor\(2) & (!\fsm|current_floor\(3) & 
-- \req_solver|floors_bit_set\(3))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010100000100000001010000000000000100000000000000010000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \fsm|ALT_INV_current_floor\(0),
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \req_solver|ALT_INV_floors_bit_set\(3),
	datae => \req_solver|ALT_INV_floors_bit_set\(1),
	dataf => \fsm|ALT_INV_current_floor\(1),
	combout => \req_solver|next_floor_int~1_combout\);

-- Location: MLABCELL_X34_Y4_N30
\req_solver|next_floor_int~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~3_combout\ = ( !\req_solver|process_0~7_combout\ & ( !\req_solver|next_floor_int~1_combout\ & ( (!\req_solver|next_floor_int~0_combout\ & (!\req_solver|process_0~8_combout\ & (!\req_solver|process_0~9_combout\ & 
-- \req_solver|next_floor_int~2_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_next_floor_int~0_combout\,
	datab => \req_solver|ALT_INV_process_0~8_combout\,
	datac => \req_solver|ALT_INV_process_0~9_combout\,
	datad => \req_solver|ALT_INV_next_floor_int~2_combout\,
	datae => \req_solver|ALT_INV_process_0~7_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~1_combout\,
	combout => \req_solver|next_floor_int~3_combout\);

-- Location: LABCELL_X35_Y5_N54
\req_solver|process_0~30\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~30_combout\ = ( !\req_solver|floors_bit_set\(2) & ( (!\req_solver|floors_bit_set\(0) & (!\req_solver|floors_bit_set\(1) & !\req_solver|floors_bit_set\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000000000110000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \req_solver|ALT_INV_floors_bit_set\(0),
	datac => \req_solver|ALT_INV_floors_bit_set\(1),
	datad => \req_solver|ALT_INV_floors_bit_set\(3),
	dataf => \req_solver|ALT_INV_floors_bit_set\(2),
	combout => \req_solver|process_0~30_combout\);

-- Location: LABCELL_X33_Y4_N0
\req_solver|process_0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~29_combout\ = ( !\req_solver|floors_bit_set\(6) & ( (!\req_solver|floors_bit_set\(7) & (!\req_solver|floors_bit_set\(8) & !\req_solver|floors_bit_set\(9))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000000000000101000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_floors_bit_set\(7),
	datac => \req_solver|ALT_INV_floors_bit_set\(8),
	datad => \req_solver|ALT_INV_floors_bit_set\(9),
	dataf => \req_solver|ALT_INV_floors_bit_set\(6),
	combout => \req_solver|process_0~29_combout\);

-- Location: LABCELL_X35_Y5_N18
\req_solver|process_0~31\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~31_combout\ = ( \req_solver|process_0~29_combout\ & ( ((!\req_solver|process_0~30_combout\) # (\req_solver|floors_bit_set\(4))) # (\req_solver|floors_bit_set\(5)) ) ) # ( !\req_solver|process_0~29_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111111110011111111111111001111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \req_solver|ALT_INV_floors_bit_set\(5),
	datac => \req_solver|ALT_INV_process_0~30_combout\,
	datad => \req_solver|ALT_INV_floors_bit_set\(4),
	dataf => \req_solver|ALT_INV_process_0~29_combout\,
	combout => \req_solver|process_0~31_combout\);

-- Location: FF_X35_Y5_N19
\req_solver|has_pending_requests\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|process_0~31_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|has_pending_requests~q\);

-- Location: LABCELL_X33_Y4_N48
\req_solver|internal_direction~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|internal_direction~0_combout\ = ( \req_solver|internal_direction~q\ & ( \req_solver|process_0~31_combout\ & ( (!\req_solver|process_0~6_combout\ & (((!\fsm|state_reg.UP~q\) # (\req_solver|has_pending_requests~q\)) # 
-- (\req_solver|next_floor_int~3_combout\))) ) ) ) # ( !\req_solver|internal_direction~q\ & ( \req_solver|process_0~31_combout\ & ( ((!\req_solver|has_pending_requests~q\ & !\fsm|state_reg.UP~q\)) # (\req_solver|next_floor_int~3_combout\) ) ) ) # ( 
-- \req_solver|internal_direction~q\ & ( !\req_solver|process_0~31_combout\ & ( !\req_solver|process_0~6_combout\ ) ) ) # ( !\req_solver|internal_direction~q\ & ( !\req_solver|process_0~31_combout\ & ( \req_solver|next_floor_int~3_combout\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011101010101010101011110011001100111010101000101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~6_combout\,
	datab => \req_solver|ALT_INV_next_floor_int~3_combout\,
	datac => \req_solver|ALT_INV_has_pending_requests~q\,
	datad => \fsm|ALT_INV_state_reg.UP~q\,
	datae => \req_solver|ALT_INV_internal_direction~q\,
	dataf => \req_solver|ALT_INV_process_0~31_combout\,
	combout => \req_solver|internal_direction~0_combout\);

-- Location: FF_X33_Y4_N50
\req_solver|internal_direction\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|internal_direction~0_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|internal_direction~q\);

-- Location: LABCELL_X35_Y4_N27
\req_solver|process_0~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~10_combout\ = ( \req_solver|floors_bit_set\(8) & ( !\fsm|current_floor\(3) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \fsm|ALT_INV_current_floor\(3),
	dataf => \req_solver|ALT_INV_floors_bit_set\(8),
	combout => \req_solver|process_0~10_combout\);

-- Location: LABCELL_X35_Y4_N18
\req_solver|next_floor_reg[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_reg[2]~2_combout\ = ( \req_solver|process_0~15_combout\ & ( !\req_solver|next_floor_int~3_combout\ & ( (!\req_solver|process_0~9_combout\ & (!\req_solver|process_0~10_combout\ & ((!\req_solver|internal_direction~q\) # 
-- (\req_solver|process_0~6_combout\)))) ) ) ) # ( !\req_solver|process_0~15_combout\ & ( !\req_solver|next_floor_int~3_combout\ & ( (!\req_solver|internal_direction~q\) # (\req_solver|process_0~6_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101110111011101110100000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~6_combout\,
	datab => \req_solver|ALT_INV_internal_direction~q\,
	datac => \req_solver|ALT_INV_process_0~9_combout\,
	datad => \req_solver|ALT_INV_process_0~10_combout\,
	datae => \req_solver|ALT_INV_process_0~15_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~3_combout\,
	combout => \req_solver|next_floor_reg[2]~2_combout\);

-- Location: LABCELL_X33_Y5_N24
\req_solver|process_0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~17_combout\ = (\req_solver|floors_bit_set\(5) & (((\fsm|current_floor\(2) & \fsm|current_floor\(1))) # (\fsm|current_floor\(3))))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100001111000000010000111100000001000011110000000100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \req_solver|ALT_INV_floors_bit_set\(5),
	datad => \fsm|ALT_INV_current_floor\(3),
	combout => \req_solver|process_0~17_combout\);

-- Location: LABCELL_X33_Y5_N9
\req_solver|process_0~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~18_combout\ = ( \fsm|current_floor\(0) & ( (\req_solver|floors_bit_set\(4) & ((\fsm|current_floor\(3)) # (\fsm|current_floor\(2)))) ) ) # ( !\fsm|current_floor\(0) & ( (\req_solver|floors_bit_set\(4) & (((\fsm|current_floor\(2) & 
-- \fsm|current_floor\(1))) # (\fsm|current_floor\(3)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000011111000000000001111100000000010111110000000001011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \req_solver|ALT_INV_floors_bit_set\(4),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \req_solver|process_0~18_combout\);

-- Location: LABCELL_X33_Y4_N12
\req_solver|process_0~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~16_combout\ = ( \fsm|current_floor\(1) & ( \fsm|current_floor\(3) & ( (\req_solver|floors_bit_set\(9)) # (\req_solver|floors_bit_set\(8)) ) ) ) # ( !\fsm|current_floor\(1) & ( \fsm|current_floor\(3) & ( 
-- (!\req_solver|floors_bit_set\(8) & (\req_solver|floors_bit_set\(9) & (\fsm|current_floor\(2)))) # (\req_solver|floors_bit_set\(8) & (((\fsm|current_floor\(0)) # (\fsm|current_floor\(2))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000111010101110111011101110111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_floors_bit_set\(8),
	datab => \req_solver|ALT_INV_floors_bit_set\(9),
	datac => \fsm|ALT_INV_current_floor\(2),
	datad => \fsm|ALT_INV_current_floor\(0),
	datae => \fsm|ALT_INV_current_floor\(1),
	dataf => \fsm|ALT_INV_current_floor\(3),
	combout => \req_solver|process_0~16_combout\);

-- Location: MLABCELL_X34_Y4_N21
\req_solver|process_0~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~19_combout\ = ( !\req_solver|process_0~16_combout\ & ( !\req_solver|process_0~1_combout\ & ( (!\req_solver|process_0~17_combout\ & (\req_solver|process_0~18_combout\ & ((!\fsm|current_floor\(3)) # (!\req_solver|floors_bit_set\(7))))) 
-- ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(3),
	datab => \req_solver|ALT_INV_process_0~17_combout\,
	datac => \req_solver|ALT_INV_floors_bit_set\(7),
	datad => \req_solver|ALT_INV_process_0~18_combout\,
	datae => \req_solver|ALT_INV_process_0~16_combout\,
	dataf => \req_solver|ALT_INV_process_0~1_combout\,
	combout => \req_solver|process_0~19_combout\);

-- Location: LABCELL_X33_Y4_N30
\req_solver|next_floor_reg[2]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_reg[2]~0_combout\ = ( !\req_solver|process_0~16_combout\ & ( (!\req_solver|process_0~17_combout\ & (!\req_solver|process_0~1_combout\ & ((!\fsm|current_floor\(3)) # (!\req_solver|floors_bit_set\(7))))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100100000000000110010000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(3),
	datab => \req_solver|ALT_INV_process_0~17_combout\,
	datac => \req_solver|ALT_INV_floors_bit_set\(7),
	datad => \req_solver|ALT_INV_process_0~1_combout\,
	dataf => \req_solver|ALT_INV_process_0~16_combout\,
	combout => \req_solver|next_floor_reg[2]~0_combout\);

-- Location: LABCELL_X33_Y4_N9
\req_solver|process_0~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~20_combout\ = ( \fsm|current_floor\(2) & ( \req_solver|floors_bit_set\(3) ) ) # ( !\fsm|current_floor\(2) & ( (\fsm|current_floor\(3) & \req_solver|floors_bit_set\(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \req_solver|ALT_INV_floors_bit_set\(3),
	dataf => \fsm|ALT_INV_current_floor\(2),
	combout => \req_solver|process_0~20_combout\);

-- Location: MLABCELL_X34_Y4_N39
\req_solver|process_0~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~23_combout\ = ( \req_solver|floors_bit_set\(0) & ( (((\fsm|current_floor\(1)) # (\fsm|current_floor\(2))) # (\fsm|current_floor\(3))) # (\fsm|current_floor\(0)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001111111111111110111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(0),
	datab => \fsm|ALT_INV_current_floor\(3),
	datac => \fsm|ALT_INV_current_floor\(2),
	datad => \fsm|ALT_INV_current_floor\(1),
	dataf => \req_solver|ALT_INV_floors_bit_set\(0),
	combout => \req_solver|process_0~23_combout\);

-- Location: MLABCELL_X34_Y4_N0
\req_solver|found~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|found~0_combout\ = ( !\req_solver|process_0~17_combout\ & ( !\req_solver|process_0~1_combout\ & ( (!\req_solver|process_0~18_combout\ & (!\req_solver|process_0~16_combout\ & ((!\fsm|current_floor\(3)) # (!\req_solver|floors_bit_set\(7))))) ) ) 
-- )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~18_combout\,
	datab => \fsm|ALT_INV_current_floor\(3),
	datac => \req_solver|ALT_INV_process_0~16_combout\,
	datad => \req_solver|ALT_INV_floors_bit_set\(7),
	datae => \req_solver|ALT_INV_process_0~17_combout\,
	dataf => \req_solver|ALT_INV_process_0~1_combout\,
	combout => \req_solver|found~0_combout\);

-- Location: LABCELL_X33_Y5_N6
\req_solver|process_0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~21_combout\ = ( \fsm|current_floor\(3) & ( \req_solver|floors_bit_set\(1) ) ) # ( !\fsm|current_floor\(3) & ( (\req_solver|floors_bit_set\(1) & ((\fsm|current_floor\(2)) # (\fsm|current_floor\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000111111000000000011111100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \fsm|ALT_INV_current_floor\(2),
	datad => \req_solver|ALT_INV_floors_bit_set\(1),
	dataf => \fsm|ALT_INV_current_floor\(3),
	combout => \req_solver|process_0~21_combout\);

-- Location: MLABCELL_X34_Y4_N27
\req_solver|process_0~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~24_combout\ = ( !\req_solver|process_0~21_combout\ & ( (!\req_solver|process_0~2_combout\ & (!\req_solver|process_0~20_combout\ & (\req_solver|process_0~23_combout\ & \req_solver|found~0_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001000000000000000100000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~2_combout\,
	datab => \req_solver|ALT_INV_process_0~20_combout\,
	datac => \req_solver|ALT_INV_process_0~23_combout\,
	datad => \req_solver|ALT_INV_found~0_combout\,
	dataf => \req_solver|ALT_INV_process_0~21_combout\,
	combout => \req_solver|process_0~24_combout\);

-- Location: MLABCELL_X34_Y4_N9
\req_solver|next_floor_int~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~6_combout\ = ( \req_solver|process_0~20_combout\ & ( \req_solver|found~0_combout\ ) ) # ( !\req_solver|process_0~20_combout\ & ( (\req_solver|process_0~2_combout\ & \req_solver|found~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000001010101000000000101010100000000111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~2_combout\,
	datad => \req_solver|ALT_INV_found~0_combout\,
	dataf => \req_solver|ALT_INV_process_0~20_combout\,
	combout => \req_solver|next_floor_int~6_combout\);

-- Location: MLABCELL_X34_Y4_N6
\req_solver|process_0~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~22_combout\ = ( \req_solver|process_0~21_combout\ & ( (!\req_solver|process_0~20_combout\ & (!\req_solver|process_0~2_combout\ & \req_solver|found~0_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000110000000000000011000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \req_solver|ALT_INV_process_0~20_combout\,
	datac => \req_solver|ALT_INV_process_0~2_combout\,
	datad => \req_solver|ALT_INV_found~0_combout\,
	dataf => \req_solver|ALT_INV_process_0~21_combout\,
	combout => \req_solver|process_0~22_combout\);

-- Location: MLABCELL_X34_Y4_N24
\req_solver|next_floor_int~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~4_combout\ = ( !\req_solver|next_floor_int~3_combout\ & ( (!\req_solver|internal_direction~DUPLICATE_q\) # (\req_solver|process_0~6_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100001111111111110000111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \req_solver|ALT_INV_process_0~6_combout\,
	datad => \req_solver|ALT_INV_internal_direction~DUPLICATE_q\,
	dataf => \req_solver|ALT_INV_next_floor_int~3_combout\,
	combout => \req_solver|next_floor_int~4_combout\);

-- Location: LABCELL_X35_Y4_N54
\req_solver|next_floor_reg[2]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_reg[2]~1_combout\ = ( !\req_solver|process_0~22_combout\ & ( !\req_solver|next_floor_int~4_combout\ & ( (!\req_solver|process_0~19_combout\ & (\req_solver|next_floor_reg[2]~0_combout\ & (!\req_solver|process_0~24_combout\ & 
-- !\req_solver|next_floor_int~6_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~19_combout\,
	datab => \req_solver|ALT_INV_next_floor_reg[2]~0_combout\,
	datac => \req_solver|ALT_INV_process_0~24_combout\,
	datad => \req_solver|ALT_INV_next_floor_int~6_combout\,
	datae => \req_solver|ALT_INV_process_0~22_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~4_combout\,
	combout => \req_solver|next_floor_reg[2]~1_combout\);

-- Location: MLABCELL_X34_Y5_N39
\req_solver|process_0~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~11_combout\ = ( \req_solver|floors_bit_set\(4) & ( (!\fsm|current_floor\(3) & !\fsm|current_floor\(2)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011110000000000001111000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \fsm|ALT_INV_current_floor\(2),
	dataf => \req_solver|ALT_INV_floors_bit_set\(4),
	combout => \req_solver|process_0~11_combout\);

-- Location: MLABCELL_X34_Y5_N42
\req_solver|process_0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~25_combout\ = ( !\req_solver|process_0~11_combout\ & ( (!\req_solver|process_0~8_combout\ & (!\req_solver|process_0~14_combout\ & !\req_solver|process_0~13_combout\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100000000000000110000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \req_solver|ALT_INV_process_0~8_combout\,
	datac => \req_solver|ALT_INV_process_0~14_combout\,
	datad => \req_solver|ALT_INV_process_0~13_combout\,
	dataf => \req_solver|ALT_INV_process_0~11_combout\,
	combout => \req_solver|process_0~25_combout\);

-- Location: MLABCELL_X34_Y5_N6
\req_solver|process_0~27\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~27_combout\ = ( !\fsm|current_floor\(0) & ( (!\fsm|current_floor\(2) & (!\fsm|current_floor\(1) & (!\fsm|current_floor\(3) & \req_solver|floors_bit_set\(1)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000010000000000000001000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \req_solver|ALT_INV_floors_bit_set\(1),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \req_solver|process_0~27_combout\);

-- Location: MLABCELL_X34_Y5_N0
\req_solver|next_floor_int~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~21_combout\ = ( \req_solver|process_0~13_combout\ & ( \req_solver|process_0~26_combout\ & ( (\req_solver|floors_bit_set\(2) & (!\fsm|current_floor\(1) & !\req_solver|process_0~27_combout\)) ) ) ) # ( 
-- !\req_solver|process_0~13_combout\ & ( \req_solver|process_0~26_combout\ & ( (!\req_solver|process_0~27_combout\ & (((\req_solver|floors_bit_set\(2) & !\fsm|current_floor\(1))) # (\req_solver|floors_bit_set\(4)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001110101000000000011000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_floors_bit_set\(4),
	datab => \req_solver|ALT_INV_floors_bit_set\(2),
	datac => \fsm|ALT_INV_current_floor\(1),
	datad => \req_solver|ALT_INV_process_0~27_combout\,
	datae => \req_solver|ALT_INV_process_0~13_combout\,
	dataf => \req_solver|ALT_INV_process_0~26_combout\,
	combout => \req_solver|next_floor_int~21_combout\);

-- Location: LABCELL_X35_Y4_N6
\req_solver|next_floor_int~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~22_combout\ = ( \req_solver|process_0~25_combout\ & ( \req_solver|next_floor_int~21_combout\ & ( (!\req_solver|process_0~12_combout\ & (((!\req_solver|process_0~10_combout\ & \req_solver|process_0~9_combout\)) # 
-- (\req_solver|process_0~7_combout\))) ) ) ) # ( \req_solver|process_0~25_combout\ & ( !\req_solver|next_floor_int~21_combout\ & ( (!\req_solver|process_0~12_combout\ & ((!\req_solver|process_0~10_combout\) # (\req_solver|process_0~7_combout\))) ) ) ) # ( 
-- !\req_solver|process_0~25_combout\ & ( !\req_solver|next_floor_int~21_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111101011110000000000000000000000000010111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~10_combout\,
	datab => \req_solver|ALT_INV_process_0~9_combout\,
	datac => \req_solver|ALT_INV_process_0~7_combout\,
	datad => \req_solver|ALT_INV_process_0~12_combout\,
	datae => \req_solver|ALT_INV_process_0~25_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~21_combout\,
	combout => \req_solver|next_floor_int~22_combout\);

-- Location: LABCELL_X33_Y4_N33
\req_solver|process_0~28\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~28_combout\ = ( \fsm|current_floor\(2) & ( (\fsm|current_floor\(3) & \req_solver|floors_bit_set\(9)) ) ) # ( !\fsm|current_floor\(2) & ( (\fsm|current_floor\(3) & (\req_solver|floors_bit_set\(9) & \fsm|current_floor\(1))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000101000000000000010100000101000001010000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(3),
	datac => \req_solver|ALT_INV_floors_bit_set\(9),
	datad => \fsm|ALT_INV_current_floor\(1),
	dataf => \fsm|ALT_INV_current_floor\(2),
	combout => \req_solver|process_0~28_combout\);

-- Location: LABCELL_X33_Y4_N3
\req_solver|next_floor_int~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~19_combout\ = ( !\req_solver|process_0~28_combout\ & ( ((\req_solver|process_0~1_combout\ & ((!\req_solver|floors_bit_set\(7)) # (!\fsm|current_floor\(3))))) # (\req_solver|process_0~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111111101111000011111110111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_floors_bit_set\(7),
	datab => \fsm|ALT_INV_current_floor\(3),
	datac => \req_solver|ALT_INV_process_0~0_combout\,
	datad => \req_solver|ALT_INV_process_0~1_combout\,
	dataf => \req_solver|ALT_INV_process_0~28_combout\,
	combout => \req_solver|next_floor_int~19_combout\);

-- Location: LABCELL_X33_Y4_N6
\req_solver|next_floor_int~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~20_combout\ = ( \req_solver|process_0~19_combout\ & ( (\req_solver|process_0~20_combout\ & \req_solver|found~0_combout\) ) ) # ( !\req_solver|process_0~19_combout\ & ( (!\req_solver|found~0_combout\ & 
-- (((!\req_solver|next_floor_int~19_combout\)))) # (\req_solver|found~0_combout\ & (((!\req_solver|process_0~2_combout\ & !\req_solver|next_floor_int~19_combout\)) # (\req_solver|process_0~20_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111110100000101111111010000010100000101000001010000010100000101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~20_combout\,
	datab => \req_solver|ALT_INV_process_0~2_combout\,
	datac => \req_solver|ALT_INV_found~0_combout\,
	datad => \req_solver|ALT_INV_next_floor_int~19_combout\,
	dataf => \req_solver|ALT_INV_process_0~19_combout\,
	combout => \req_solver|next_floor_int~20_combout\);

-- Location: LABCELL_X35_Y4_N24
\req_solver|next_floor_int~23\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~23_combout\ = ( \req_solver|next_floor_int~20_combout\ & ( (!\req_solver|next_floor_int~4_combout\ & (!\req_solver|process_0~24_combout\)) # (\req_solver|next_floor_int~4_combout\ & ((\req_solver|next_floor_int~22_combout\))) ) 
-- ) # ( !\req_solver|next_floor_int~20_combout\ & ( (!\req_solver|next_floor_int~4_combout\ & (!\req_solver|process_0~24_combout\ & ((\req_solver|process_0~22_combout\)))) # (\req_solver|next_floor_int~4_combout\ & 
-- (((\req_solver|next_floor_int~22_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001110001011000000111000101110001011100010111000101110001011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~24_combout\,
	datab => \req_solver|ALT_INV_next_floor_int~4_combout\,
	datac => \req_solver|ALT_INV_next_floor_int~22_combout\,
	datad => \req_solver|ALT_INV_process_0~22_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~20_combout\,
	combout => \req_solver|next_floor_int~23_combout\);

-- Location: LABCELL_X35_Y4_N42
\req_solver|next_floor_int~24\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~24_combout\ = ( \req_solver|next_floor_int~23_combout\ & ( ((!\req_solver|next_floor_reg[2]~1_combout\ & ((!\req_solver|process_0~15_combout\) # (!\req_solver|next_floor_reg[2]~2_combout\)))) # (\fsm|current_floor\(0)) ) ) # ( 
-- !\req_solver|next_floor_int~23_combout\ & ( (\fsm|current_floor\(0) & (((\req_solver|process_0~15_combout\ & \req_solver|next_floor_reg[2]~2_combout\)) # (\req_solver|next_floor_reg[2]~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000101010101000000010101010111111101010101011111110101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(0),
	datab => \req_solver|ALT_INV_process_0~15_combout\,
	datac => \req_solver|ALT_INV_next_floor_reg[2]~2_combout\,
	datad => \req_solver|ALT_INV_next_floor_reg[2]~1_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~23_combout\,
	combout => \req_solver|next_floor_int~24_combout\);

-- Location: FF_X35_Y4_N43
\req_solver|next_floor_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|next_floor_int~24_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|next_floor_reg\(0));

-- Location: LABCELL_X36_Y4_N0
\fsm|Equal3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Equal3~1_combout\ = ( \fsm|current_floor\(1) & ( \fsm|current_floor\(0) & ( (!\req_solver|next_floor_reg\(1) & ((!\req_solver|next_floor_reg\(3)) # ((!\req_solver|next_floor_reg\(2))))) # (\req_solver|next_floor_reg\(1) & 
-- (!\req_solver|next_floor_reg\(3) & ((!\req_solver|next_floor_reg\(0))))) ) ) ) # ( !\fsm|current_floor\(1) & ( \fsm|current_floor\(0) & ( (!\req_solver|next_floor_reg\(1) & (!\req_solver|next_floor_reg\(0) & ((!\req_solver|next_floor_reg\(3)) # 
-- (!\req_solver|next_floor_reg\(2))))) # (\req_solver|next_floor_reg\(1) & (!\req_solver|next_floor_reg\(3))) ) ) ) # ( \fsm|current_floor\(1) & ( !\fsm|current_floor\(0) & ( (!\req_solver|next_floor_reg\(1) & ((!\req_solver|next_floor_reg\(3)) # 
-- ((!\req_solver|next_floor_reg\(2))))) # (\req_solver|next_floor_reg\(1) & (!\req_solver|next_floor_reg\(3) & ((\req_solver|next_floor_reg\(0))))) ) ) ) # ( !\fsm|current_floor\(1) & ( !\fsm|current_floor\(0) & ( (!\req_solver|next_floor_reg\(1) & 
-- (\req_solver|next_floor_reg\(0) & ((!\req_solver|next_floor_reg\(3)) # (!\req_solver|next_floor_reg\(2))))) # (\req_solver|next_floor_reg\(1) & (!\req_solver|next_floor_reg\(3))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010011101100101010001110110011101100010001001110110010101000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_next_floor_reg\(1),
	datab => \req_solver|ALT_INV_next_floor_reg\(3),
	datac => \req_solver|ALT_INV_next_floor_reg\(2),
	datad => \req_solver|ALT_INV_next_floor_reg\(0),
	datae => \fsm|ALT_INV_current_floor\(1),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \fsm|Equal3~1_combout\);

-- Location: LABCELL_X33_Y5_N27
\fsm|current_floor[3]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|current_floor[3]~6_combout\ = ( \fsm|current_floor\(0) & ( (\fsm|current_floor\(2) & (\fsm|current_floor\(1) & !\fsm|state_reg.DOWN~q\)) ) ) # ( !\fsm|current_floor\(0) & ( (!\fsm|current_floor\(2) & (!\fsm|current_floor\(1) & 
-- \fsm|state_reg.DOWN~q\)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001000000010000000100000010000000100000001000000010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \fsm|ALT_INV_state_reg.DOWN~q\,
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \fsm|current_floor[3]~6_combout\);

-- Location: LABCELL_X33_Y5_N0
\fsm|current_floor[3]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|current_floor[3]~7_combout\ = ( \fsm|current_floor[3]~6_combout\ & ( !\fsm|current_floor\(3) $ (((!\fsm|current_floor[0]~2_combout\) # ((!\fsm|Equal3~0_combout\ & !\fsm|Equal3~1_combout\)))) ) ) # ( !\fsm|current_floor[3]~6_combout\ & ( 
-- \fsm|current_floor\(3) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100010011111011000001001111101100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_Equal3~0_combout\,
	datab => \fsm|ALT_INV_current_floor[0]~2_combout\,
	datac => \fsm|ALT_INV_Equal3~1_combout\,
	datad => \fsm|ALT_INV_current_floor\(3),
	dataf => \fsm|ALT_INV_current_floor[3]~6_combout\,
	combout => \fsm|current_floor[3]~7_combout\);

-- Location: FF_X33_Y5_N2
\fsm|current_floor[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|current_floor[3]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|current_floor\(3));

-- Location: LABCELL_X36_Y4_N54
\fsm|LessThan2~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|LessThan2~1_combout\ = ( !\fsm|current_floor\(3) & ( (!\req_solver|next_floor_reg\(3) & (((\req_solver|next_floor_reg\(2) & !\fsm|current_floor\(2))))) # (\req_solver|next_floor_reg\(3) & (!\req_solver|next_floor_reg\(1) & 
-- (!\req_solver|next_floor_reg\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010110000100000001011000010000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_next_floor_reg\(1),
	datab => \req_solver|ALT_INV_next_floor_reg\(3),
	datac => \req_solver|ALT_INV_next_floor_reg\(2),
	datad => \fsm|ALT_INV_current_floor\(2),
	dataf => \fsm|ALT_INV_current_floor\(3),
	combout => \fsm|LessThan2~1_combout\);

-- Location: FF_X37_Y4_N31
\fsm|direction[1]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|direction[1]~2_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|direction[1]~DUPLICATE_q\);

-- Location: LABCELL_X37_Y4_N12
\fsm|Selector0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Selector0~0_combout\ = (!\fsm|direction[1]~DUPLICATE_q\ & !\fsm|state_reg.UP~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101000000000101010100000000010101010000000001010101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_direction[1]~DUPLICATE_q\,
	datad => \fsm|ALT_INV_state_reg.UP~q\,
	combout => \fsm|Selector0~0_combout\);

-- Location: LABCELL_X36_Y4_N6
\fsm|LessThan2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|LessThan2~0_combout\ = ( !\fsm|current_floor\(1) & ( \fsm|current_floor\(0) & ( (\req_solver|next_floor_reg\(1) & !\req_solver|next_floor_reg\(3)) ) ) ) # ( \fsm|current_floor\(1) & ( !\fsm|current_floor\(0) & ( (\req_solver|next_floor_reg\(1) & 
-- (!\req_solver|next_floor_reg\(3) & \req_solver|next_floor_reg\(0))) ) ) ) # ( !\fsm|current_floor\(1) & ( !\fsm|current_floor\(0) & ( (!\req_solver|next_floor_reg\(1) & (\req_solver|next_floor_reg\(0) & ((!\req_solver|next_floor_reg\(3)) # 
-- (!\req_solver|next_floor_reg\(2))))) # (\req_solver|next_floor_reg\(1) & (!\req_solver|next_floor_reg\(3))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0100010011101100000000000100010001000100010001000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_next_floor_reg\(1),
	datab => \req_solver|ALT_INV_next_floor_reg\(3),
	datac => \req_solver|ALT_INV_next_floor_reg\(2),
	datad => \req_solver|ALT_INV_next_floor_reg\(0),
	datae => \fsm|ALT_INV_current_floor\(1),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \fsm|LessThan2~0_combout\);

-- Location: LABCELL_X37_Y4_N6
\fsm|Selector0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Selector0~1_combout\ = ( \fsm|LessThan2~0_combout\ & ( \fsm|Equal3~0_combout\ & ( (!\fsm|state_reg.DOWN~q\ & ((!\fsm|Selector0~0_combout\) # ((!\fsm|direction[0]~DUPLICATE_q\ & \fsm|LessThan2~1_combout\)))) ) ) ) # ( !\fsm|LessThan2~0_combout\ & ( 
-- \fsm|Equal3~0_combout\ & ( (!\fsm|state_reg.DOWN~q\ & ((!\fsm|Selector0~0_combout\) # ((!\fsm|direction[0]~DUPLICATE_q\ & \fsm|LessThan2~1_combout\)))) ) ) ) # ( \fsm|LessThan2~0_combout\ & ( !\fsm|Equal3~0_combout\ & ( (!\fsm|state_reg.DOWN~q\ & 
-- ((!\fsm|direction[0]~DUPLICATE_q\) # (!\fsm|Selector0~0_combout\))) ) ) ) # ( !\fsm|LessThan2~0_combout\ & ( !\fsm|Equal3~0_combout\ & ( (!\fsm|state_reg.DOWN~q\ & ((!\fsm|Selector0~0_combout\) # ((!\fsm|direction[0]~DUPLICATE_q\ & 
-- \fsm|LessThan2~1_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101000001000101010101000100010101010000010001010101000001000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_state_reg.DOWN~q\,
	datab => \fsm|ALT_INV_direction[0]~DUPLICATE_q\,
	datac => \fsm|ALT_INV_LessThan2~1_combout\,
	datad => \fsm|ALT_INV_Selector0~0_combout\,
	datae => \fsm|ALT_INV_LessThan2~0_combout\,
	dataf => \fsm|ALT_INV_Equal3~0_combout\,
	combout => \fsm|Selector0~1_combout\);

-- Location: LABCELL_X37_Y4_N15
\fsm|direction[1]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|direction[1]~3_combout\ = ( \fsm|direction[1]~DUPLICATE_q\ & ( ((\fsm|LessThan1~0_combout\ & !\fsm|Equal3~0_combout\)) # (\fsm|LessThan1~1_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110000111111110011000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fsm|ALT_INV_LessThan1~0_combout\,
	datac => \fsm|ALT_INV_Equal3~0_combout\,
	datad => \fsm|ALT_INV_LessThan1~1_combout\,
	dataf => \fsm|ALT_INV_direction[1]~DUPLICATE_q\,
	combout => \fsm|direction[1]~3_combout\);

-- Location: LABCELL_X37_Y4_N42
\fsm|direction[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|direction[1]~1_combout\ = ( \fsm|LessThan2~0_combout\ & ( \fsm|Equal3~0_combout\ & ( (!\fsm|state_reg.DOOR_OPEN~q\ & ((!\fsm|direction[0]~DUPLICATE_q\) # ((!\fsm|LessThan2~1_combout\) # (\fsm|state_reg.IDLE~DUPLICATE_q\)))) ) ) ) # ( 
-- !\fsm|LessThan2~0_combout\ & ( \fsm|Equal3~0_combout\ & ( (!\fsm|state_reg.DOOR_OPEN~q\ & ((!\fsm|direction[0]~DUPLICATE_q\) # ((!\fsm|LessThan2~1_combout\) # (\fsm|state_reg.IDLE~DUPLICATE_q\)))) ) ) ) # ( \fsm|LessThan2~0_combout\ & ( 
-- !\fsm|Equal3~0_combout\ & ( (!\fsm|state_reg.DOOR_OPEN~q\ & ((!\fsm|direction[0]~DUPLICATE_q\) # (\fsm|state_reg.IDLE~DUPLICATE_q\))) ) ) ) # ( !\fsm|LessThan2~0_combout\ & ( !\fsm|Equal3~0_combout\ & ( (!\fsm|state_reg.DOOR_OPEN~q\ & 
-- ((!\fsm|direction[0]~DUPLICATE_q\) # ((!\fsm|LessThan2~1_combout\) # (\fsm|state_reg.IDLE~DUPLICATE_q\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010100010101010100010001010101010101000101010101010100010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_state_reg.DOOR_OPEN~q\,
	datab => \fsm|ALT_INV_direction[0]~DUPLICATE_q\,
	datac => \fsm|ALT_INV_LessThan2~1_combout\,
	datad => \fsm|ALT_INV_state_reg.IDLE~DUPLICATE_q\,
	datae => \fsm|ALT_INV_LessThan2~0_combout\,
	dataf => \fsm|ALT_INV_Equal3~0_combout\,
	combout => \fsm|direction[1]~1_combout\);

-- Location: FF_X37_Y4_N20
\fsm|direction[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|direction[0]~4_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|direction\(0));

-- Location: LABCELL_X37_Y4_N18
\fsm|direction[0]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|direction[0]~4_combout\ = ( \fsm|direction\(0) & ( \fsm|state_reg.IDLE~DUPLICATE_q\ & ( (!\fsm|direction[1]~1_combout\) # (\fsm|Selector0~1_combout\) ) ) ) # ( !\fsm|direction\(0) & ( \fsm|state_reg.IDLE~DUPLICATE_q\ & ( (\fsm|Selector0~1_combout\ & 
-- \fsm|direction[1]~1_combout\) ) ) ) # ( \fsm|direction\(0) & ( !\fsm|state_reg.IDLE~DUPLICATE_q\ & ( (((!\fsm|direction[1]~1_combout\) # (\fsm|direction[1]~3_combout\)) # (\fsm|Selector0~1_combout\)) # (\fsm|direction[1]~0_combout\) ) ) ) # ( 
-- !\fsm|direction\(0) & ( !\fsm|state_reg.IDLE~DUPLICATE_q\ & ( (!\fsm|direction[1]~0_combout\ & (\fsm|Selector0~1_combout\ & (!\fsm|direction[1]~3_combout\ & \fsm|direction[1]~1_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000100000111111110111111100000000001100111111111100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_direction[1]~0_combout\,
	datab => \fsm|ALT_INV_Selector0~1_combout\,
	datac => \fsm|ALT_INV_direction[1]~3_combout\,
	datad => \fsm|ALT_INV_direction[1]~1_combout\,
	datae => \fsm|ALT_INV_direction\(0),
	dataf => \fsm|ALT_INV_state_reg.IDLE~DUPLICATE_q\,
	combout => \fsm|direction[0]~4_combout\);

-- Location: FF_X37_Y4_N19
\fsm|direction[0]~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|direction[0]~4_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|direction[0]~DUPLICATE_q\);

-- Location: LABCELL_X36_Y4_N27
\fsm|LessThan2~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|LessThan2~2_combout\ = ( \fsm|LessThan2~0_combout\ & ( (\fsm|Equal3~0_combout\ & !\fsm|LessThan2~1_combout\) ) ) # ( !\fsm|LessThan2~0_combout\ & ( !\fsm|LessThan2~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000000001111000000000000111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \fsm|ALT_INV_Equal3~0_combout\,
	datad => \fsm|ALT_INV_LessThan2~1_combout\,
	dataf => \fsm|ALT_INV_LessThan2~0_combout\,
	combout => \fsm|LessThan2~2_combout\);

-- Location: LABCELL_X37_Y4_N57
\fsm|Selector5~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Selector5~2_combout\ = ( \fsm|state_reg.DOOR_OPEN~q\ & ( (\fsm|sec_counter\(0) & \timer|en_1s~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000011110000000000001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \fsm|ALT_INV_sec_counter\(0),
	datad => \timer|ALT_INV_en_1s~q\,
	dataf => \fsm|ALT_INV_state_reg.DOOR_OPEN~q\,
	combout => \fsm|Selector5~2_combout\);

-- Location: LABCELL_X36_Y4_N30
\fsm|Selector4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Selector4~0_combout\ = ( !\fsm|Selector5~2_combout\ & ( \fsm|direction[1]~DUPLICATE_q\ & ( (!\fsm|state_reg.IDLE~DUPLICATE_q\ & (!\fsm|direction[0]~DUPLICATE_q\ & !\fsm|LessThan1~2_combout\)) ) ) ) # ( !\fsm|Selector5~2_combout\ & ( 
-- !\fsm|direction[1]~DUPLICATE_q\ & ( (!\fsm|state_reg.IDLE~DUPLICATE_q\ & (\fsm|LessThan2~2_combout\ & !\fsm|LessThan1~2_combout\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000000000000000000000000010001000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_state_reg.IDLE~DUPLICATE_q\,
	datab => \fsm|ALT_INV_direction[0]~DUPLICATE_q\,
	datac => \fsm|ALT_INV_LessThan2~2_combout\,
	datad => \fsm|ALT_INV_LessThan1~2_combout\,
	datae => \fsm|ALT_INV_Selector5~2_combout\,
	dataf => \fsm|ALT_INV_direction[1]~DUPLICATE_q\,
	combout => \fsm|Selector4~0_combout\);

-- Location: LABCELL_X36_Y4_N15
\fsm|Equal3~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Equal3~2_combout\ = ( !\fsm|Equal3~0_combout\ & ( !\fsm|Equal3~1_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \fsm|ALT_INV_Equal3~1_combout\,
	dataf => \fsm|ALT_INV_Equal3~0_combout\,
	combout => \fsm|Equal3~2_combout\);

-- Location: LABCELL_X36_Y4_N18
\fsm|Selector3~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Selector3~1_combout\ = ( \fsm|direction[1]~0_combout\ & ( \fsm|Equal3~2_combout\ ) ) # ( !\fsm|direction[1]~0_combout\ & ( \fsm|Equal3~2_combout\ ) ) # ( \fsm|direction[1]~0_combout\ & ( !\fsm|Equal3~2_combout\ & ( \fsm|Selector5~2_combout\ ) ) ) # ( 
-- !\fsm|direction[1]~0_combout\ & ( !\fsm|Equal3~2_combout\ & ( ((!\fsm|state_reg.IDLE~DUPLICATE_q\ & ((!\fsm|direction[1]~DUPLICATE_q\) # (!\fsm|direction[0]~DUPLICATE_q\)))) # (\fsm|Selector5~2_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1110000011111111000000001111111111111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_direction[1]~DUPLICATE_q\,
	datab => \fsm|ALT_INV_direction[0]~DUPLICATE_q\,
	datac => \fsm|ALT_INV_state_reg.IDLE~DUPLICATE_q\,
	datad => \fsm|ALT_INV_Selector5~2_combout\,
	datae => \fsm|ALT_INV_direction[1]~0_combout\,
	dataf => \fsm|ALT_INV_Equal3~2_combout\,
	combout => \fsm|Selector3~1_combout\);

-- Location: FF_X36_Y4_N31
\fsm|state_reg.DOWN\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|Selector4~0_combout\,
	clrn => \RST~input_o\,
	ena => \fsm|Selector3~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|state_reg.DOWN~q\);

-- Location: LABCELL_X37_Y4_N3
\fsm|Selector5~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Selector5~3_combout\ = (!\fsm|state_reg.DOWN~q\ & !\fsm|state_reg.UP~q\)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000101000001010000010100000101000001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_state_reg.DOWN~q\,
	datac => \fsm|ALT_INV_state_reg.UP~q\,
	combout => \fsm|Selector5~3_combout\);

-- Location: LABCELL_X37_Y4_N39
\fsm|sec_counter[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|sec_counter[0]~0_combout\ = ( \fsm|Equal3~2_combout\ & ( !\fsm|sec_counter\(0) $ (((!\fsm|state_reg.DOOR_OPEN~q\) # (!\timer|en_1s~q\))) ) ) # ( !\fsm|Equal3~2_combout\ & ( !\fsm|sec_counter\(0) $ (((!\timer|en_1s~q\) # ((!\fsm|state_reg.DOOR_OPEN~q\ 
-- & \fsm|Selector5~3_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110111110010000011011111001000000101111110100000010111111010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_state_reg.DOOR_OPEN~q\,
	datab => \fsm|ALT_INV_Selector5~3_combout\,
	datac => \timer|ALT_INV_en_1s~q\,
	datad => \fsm|ALT_INV_sec_counter\(0),
	dataf => \fsm|ALT_INV_Equal3~2_combout\,
	combout => \fsm|sec_counter[0]~0_combout\);

-- Location: FF_X37_Y4_N41
\fsm|sec_counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|sec_counter[0]~0_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|sec_counter\(0));

-- Location: LABCELL_X37_Y4_N0
\fsm|current_floor[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|current_floor[0]~0_combout\ = ( \fsm|sec_counter\(0) & ( \timer|en_1s~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110011001100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \timer|ALT_INV_en_1s~q\,
	dataf => \fsm|ALT_INV_sec_counter\(0),
	combout => \fsm|current_floor[0]~0_combout\);

-- Location: LABCELL_X33_Y5_N48
\fsm|current_floor[0]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|current_floor[0]~1_combout\ = ( \fsm|current_floor\(0) & ( \fsm|Equal3~2_combout\ ) ) # ( \fsm|current_floor\(0) & ( !\fsm|Equal3~2_combout\ & ( ((!\RST~input_o\) # ((!\fsm|state_reg.IDLE~DUPLICATE_q\) # (!\fsm|current_floor[0]~0_combout\))) # 
-- (\fsm|state_reg.DOOR_OPEN~q\) ) ) ) # ( !\fsm|current_floor\(0) & ( !\fsm|Equal3~2_combout\ & ( (!\fsm|state_reg.DOOR_OPEN~q\ & (\RST~input_o\ & (\fsm|state_reg.IDLE~DUPLICATE_q\ & \fsm|current_floor[0]~0_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000010111111111111110100000000000000001111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_state_reg.DOOR_OPEN~q\,
	datab => \ALT_INV_RST~input_o\,
	datac => \fsm|ALT_INV_state_reg.IDLE~DUPLICATE_q\,
	datad => \fsm|ALT_INV_current_floor[0]~0_combout\,
	datae => \fsm|ALT_INV_current_floor\(0),
	dataf => \fsm|ALT_INV_Equal3~2_combout\,
	combout => \fsm|current_floor[0]~1_combout\);

-- Location: FF_X33_Y5_N50
\fsm|current_floor[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|current_floor[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|current_floor\(0));

-- Location: MLABCELL_X34_Y5_N18
\req_solver|process_0~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~14_combout\ = ( !\fsm|current_floor\(3) & ( \req_solver|floors_bit_set\(2) & ( (!\fsm|current_floor\(2) & !\fsm|current_floor\(1)) ) ) ) # ( !\fsm|current_floor\(3) & ( !\req_solver|floors_bit_set\(2) & ( (!\fsm|current_floor\(2) & 
-- (!\fsm|current_floor\(0) & (\req_solver|floors_bit_set\(1) & !\fsm|current_floor\(1)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000000000000000000000000010101010000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \fsm|ALT_INV_current_floor\(0),
	datac => \req_solver|ALT_INV_floors_bit_set\(1),
	datad => \fsm|ALT_INV_current_floor\(1),
	datae => \fsm|ALT_INV_current_floor\(3),
	dataf => \req_solver|ALT_INV_floors_bit_set\(2),
	combout => \req_solver|process_0~14_combout\);

-- Location: MLABCELL_X34_Y5_N24
\req_solver|next_floor_int~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~12_combout\ = ( \req_solver|process_0~8_combout\ & ( \req_solver|process_0~11_combout\ & ( (!\req_solver|process_0~14_combout\ & !\req_solver|process_0~13_combout\) ) ) ) # ( !\req_solver|process_0~8_combout\ & ( 
-- \req_solver|process_0~11_combout\ & ( (!\req_solver|process_0~14_combout\ & !\req_solver|process_0~13_combout\) ) ) ) # ( \req_solver|process_0~8_combout\ & ( !\req_solver|process_0~11_combout\ & ( (!\req_solver|process_0~14_combout\ & 
-- !\req_solver|process_0~13_combout\) ) ) ) # ( !\req_solver|process_0~8_combout\ & ( !\req_solver|process_0~11_combout\ & ( (!\req_solver|process_0~14_combout\ & (!\req_solver|process_0~13_combout\ & ((\req_solver|process_0~12_combout\) # 
-- (\req_solver|process_0~7_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010000010100000101000001010000010100000101000001010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~14_combout\,
	datab => \req_solver|ALT_INV_process_0~7_combout\,
	datac => \req_solver|ALT_INV_process_0~13_combout\,
	datad => \req_solver|ALT_INV_process_0~12_combout\,
	datae => \req_solver|ALT_INV_process_0~8_combout\,
	dataf => \req_solver|ALT_INV_process_0~11_combout\,
	combout => \req_solver|next_floor_int~12_combout\);

-- Location: LABCELL_X33_Y4_N18
\req_solver|next_floor_int~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~10_combout\ = ( \req_solver|process_0~17_combout\ & ( \req_solver|process_0~1_combout\ & ( !\req_solver|process_0~16_combout\ ) ) ) # ( !\req_solver|process_0~17_combout\ & ( \req_solver|process_0~1_combout\ & ( 
-- !\req_solver|process_0~16_combout\ ) ) ) # ( \req_solver|process_0~17_combout\ & ( !\req_solver|process_0~1_combout\ & ( !\req_solver|process_0~16_combout\ ) ) ) # ( !\req_solver|process_0~17_combout\ & ( !\req_solver|process_0~1_combout\ & ( 
-- (!\req_solver|process_0~16_combout\ & (((\req_solver|floors_bit_set\(7) & \fsm|current_floor\(3))) # (\req_solver|process_0~18_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_floors_bit_set\(7),
	datab => \req_solver|ALT_INV_process_0~16_combout\,
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \req_solver|ALT_INV_process_0~18_combout\,
	datae => \req_solver|ALT_INV_process_0~17_combout\,
	dataf => \req_solver|ALT_INV_process_0~1_combout\,
	combout => \req_solver|next_floor_int~10_combout\);

-- Location: LABCELL_X35_Y4_N51
\req_solver|next_floor_int~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~11_combout\ = ( !\req_solver|next_floor_int~4_combout\ & ( (!\req_solver|process_0~24_combout\ & (!\req_solver|next_floor_int~6_combout\ & (\req_solver|next_floor_int~10_combout\ & !\req_solver|process_0~22_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000000000000010000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~24_combout\,
	datab => \req_solver|ALT_INV_next_floor_int~6_combout\,
	datac => \req_solver|ALT_INV_next_floor_int~10_combout\,
	datad => \req_solver|ALT_INV_process_0~22_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~4_combout\,
	combout => \req_solver|next_floor_int~11_combout\);

-- Location: LABCELL_X35_Y4_N30
\req_solver|next_floor_int~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~13_combout\ = ( \req_solver|next_floor_reg[2]~1_combout\ & ( \req_solver|next_floor_int~11_combout\ & ( \fsm|current_floor\(2) ) ) ) # ( !\req_solver|next_floor_reg[2]~1_combout\ & ( \req_solver|next_floor_int~11_combout\ & ( 
-- ((!\req_solver|next_floor_reg[2]~2_combout\) # (!\req_solver|process_0~15_combout\)) # (\fsm|current_floor\(2)) ) ) ) # ( \req_solver|next_floor_reg[2]~1_combout\ & ( !\req_solver|next_floor_int~11_combout\ & ( \fsm|current_floor\(2) ) ) ) # ( 
-- !\req_solver|next_floor_reg[2]~1_combout\ & ( !\req_solver|next_floor_int~11_combout\ & ( (\req_solver|next_floor_reg[2]~2_combout\ & ((!\req_solver|process_0~15_combout\ & (\req_solver|next_floor_int~12_combout\)) # (\req_solver|process_0~15_combout\ & 
-- ((\fsm|current_floor\(2)))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010100000011001100110011001111111111111100110011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_next_floor_int~12_combout\,
	datab => \fsm|ALT_INV_current_floor\(2),
	datac => \req_solver|ALT_INV_next_floor_reg[2]~2_combout\,
	datad => \req_solver|ALT_INV_process_0~15_combout\,
	datae => \req_solver|ALT_INV_next_floor_reg[2]~1_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~11_combout\,
	combout => \req_solver|next_floor_int~13_combout\);

-- Location: FF_X35_Y4_N31
\req_solver|next_floor_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|next_floor_int~13_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|next_floor_reg\(2));

-- Location: LABCELL_X36_Y4_N42
\fsm|LessThan1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|LessThan1~0_combout\ = ( \fsm|current_floor\(1) & ( \fsm|current_floor\(0) & ( (!\req_solver|next_floor_reg\(1) & ((!\req_solver|next_floor_reg\(3)) # ((!\req_solver|next_floor_reg\(2))))) # (\req_solver|next_floor_reg\(1) & 
-- (!\req_solver|next_floor_reg\(3) & ((!\req_solver|next_floor_reg\(0))))) ) ) ) # ( !\fsm|current_floor\(1) & ( \fsm|current_floor\(0) & ( (!\req_solver|next_floor_reg\(1) & (!\req_solver|next_floor_reg\(0) & ((!\req_solver|next_floor_reg\(3)) # 
-- (!\req_solver|next_floor_reg\(2))))) ) ) ) # ( \fsm|current_floor\(1) & ( !\fsm|current_floor\(0) & ( (!\req_solver|next_floor_reg\(1) & ((!\req_solver|next_floor_reg\(3)) # (!\req_solver|next_floor_reg\(2)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010001010100010101000000000001110110010101000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_next_floor_reg\(1),
	datab => \req_solver|ALT_INV_next_floor_reg\(3),
	datac => \req_solver|ALT_INV_next_floor_reg\(2),
	datad => \req_solver|ALT_INV_next_floor_reg\(0),
	datae => \fsm|ALT_INV_current_floor\(1),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \fsm|LessThan1~0_combout\);

-- Location: LABCELL_X36_Y4_N39
\fsm|LessThan1~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|LessThan1~2_combout\ = ( \fsm|Equal3~0_combout\ & ( !\fsm|LessThan1~1_combout\ ) ) # ( !\fsm|Equal3~0_combout\ & ( (!\fsm|LessThan1~1_combout\ & !\fsm|LessThan1~0_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000100010001000100010001000100010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_LessThan1~1_combout\,
	datab => \fsm|ALT_INV_LessThan1~0_combout\,
	dataf => \fsm|ALT_INV_Equal3~0_combout\,
	combout => \fsm|LessThan1~2_combout\);

-- Location: LABCELL_X37_Y4_N30
\fsm|direction[1]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|direction[1]~2_combout\ = ( \fsm|direction\(1) & ( \fsm|state_reg.IDLE~DUPLICATE_q\ & ( (!\fsm|Selector0~1_combout\) # (!\fsm|direction[1]~1_combout\) ) ) ) # ( !\fsm|direction\(1) & ( \fsm|state_reg.IDLE~DUPLICATE_q\ & ( (!\fsm|Selector0~1_combout\ 
-- & \fsm|direction[1]~1_combout\) ) ) ) # ( \fsm|direction\(1) & ( !\fsm|state_reg.IDLE~DUPLICATE_q\ & ( (!\fsm|LessThan1~2_combout\) # ((!\fsm|Selector0~1_combout\) # ((!\fsm|direction[1]~1_combout\) # (\fsm|LessThan2~2_combout\))) ) ) ) # ( 
-- !\fsm|direction\(1) & ( !\fsm|state_reg.IDLE~DUPLICATE_q\ & ( (!\fsm|Selector0~1_combout\ & (\fsm|direction[1]~1_combout\ & ((!\fsm|LessThan1~2_combout\) # (!\fsm|LessThan2~2_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011001000111111111110111100000000110011001111111111001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_LessThan1~2_combout\,
	datab => \fsm|ALT_INV_Selector0~1_combout\,
	datac => \fsm|ALT_INV_LessThan2~2_combout\,
	datad => \fsm|ALT_INV_direction[1]~1_combout\,
	datae => \fsm|ALT_INV_direction\(1),
	dataf => \fsm|ALT_INV_state_reg.IDLE~DUPLICATE_q\,
	combout => \fsm|direction[1]~2_combout\);

-- Location: FF_X37_Y4_N32
\fsm|direction[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|direction[1]~2_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|direction\(1));

-- Location: LABCELL_X37_Y4_N36
\fsm|Selector5~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Selector5~4_combout\ = ( \fsm|Equal3~0_combout\ & ( (\fsm|state_reg.DOOR_OPEN~q\ & !\fsm|current_floor[0]~0_combout\) ) ) # ( !\fsm|Equal3~0_combout\ & ( (!\fsm|state_reg.DOOR_OPEN~q\ & (!\fsm|Selector5~3_combout\ & ((!\fsm|Equal3~1_combout\)))) # 
-- (\fsm|state_reg.DOOR_OPEN~q\ & (((!\fsm|current_floor[0]~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1101100001010000110110000101000001010000010100000101000001010000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_state_reg.DOOR_OPEN~q\,
	datab => \fsm|ALT_INV_Selector5~3_combout\,
	datac => \fsm|ALT_INV_current_floor[0]~0_combout\,
	datad => \fsm|ALT_INV_Equal3~1_combout\,
	dataf => \fsm|ALT_INV_Equal3~0_combout\,
	combout => \fsm|Selector5~4_combout\);

-- Location: LABCELL_X37_Y4_N48
\fsm|Selector5~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Selector5~5_combout\ = ( \fsm|Selector5~4_combout\ & ( \fsm|direction[0]~DUPLICATE_q\ & ( ((\fsm|direction\(1)) # (\fsm|state_reg.IDLE~q\)) # (\fsm|direction[1]~0_combout\) ) ) ) # ( \fsm|Selector5~4_combout\ & ( !\fsm|direction[0]~DUPLICATE_q\ & ( 
-- (\fsm|state_reg.IDLE~q\) # (\fsm|direction[1]~0_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010111110101111100000000000000000101111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_direction[1]~0_combout\,
	datac => \fsm|ALT_INV_state_reg.IDLE~q\,
	datad => \fsm|ALT_INV_direction\(1),
	datae => \fsm|ALT_INV_Selector5~4_combout\,
	dataf => \fsm|ALT_INV_direction[0]~DUPLICATE_q\,
	combout => \fsm|Selector5~5_combout\);

-- Location: FF_X37_Y4_N50
\fsm|state_reg.DOOR_OPEN\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|Selector5~5_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|state_reg.DOOR_OPEN~q\);

-- Location: LABCELL_X37_Y4_N54
\fsm|current_floor[0]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|current_floor[0]~2_combout\ = ( \timer|en_1s~q\ & ( (!\fsm|state_reg.DOOR_OPEN~q\ & (\fsm|sec_counter\(0) & (\fsm|state_reg.IDLE~q\ & \RST~input_o\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000100000000000000010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_state_reg.DOOR_OPEN~q\,
	datab => \fsm|ALT_INV_sec_counter\(0),
	datac => \fsm|ALT_INV_state_reg.IDLE~q\,
	datad => \ALT_INV_RST~input_o\,
	dataf => \timer|ALT_INV_en_1s~q\,
	combout => \fsm|current_floor[0]~2_combout\);

-- Location: LABCELL_X33_Y5_N42
\fsm|current_floor[1]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|current_floor[1]~3_combout\ = ( \fsm|current_floor\(1) & ( \fsm|current_floor\(0) & ( (!\fsm|current_floor[0]~2_combout\) # (((!\fsm|Equal3~0_combout\ & !\fsm|Equal3~1_combout\)) # (\fsm|state_reg.DOWN~q\)) ) ) ) # ( !\fsm|current_floor\(1) & ( 
-- \fsm|current_floor\(0) & ( (\fsm|current_floor[0]~2_combout\ & (!\fsm|state_reg.DOWN~q\ & ((\fsm|Equal3~1_combout\) # (\fsm|Equal3~0_combout\)))) ) ) ) # ( \fsm|current_floor\(1) & ( !\fsm|current_floor\(0) & ( (!\fsm|current_floor[0]~2_combout\) # 
-- ((!\fsm|state_reg.DOWN~q\) # ((!\fsm|Equal3~0_combout\ & !\fsm|Equal3~1_combout\))) ) ) ) # ( !\fsm|current_floor\(1) & ( !\fsm|current_floor\(0) & ( (\fsm|current_floor[0]~2_combout\ & (\fsm|state_reg.DOWN~q\ & ((\fsm|Equal3~1_combout\) # 
-- (\fsm|Equal3~0_combout\)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000100000011111111101111110000010000001100001110111111001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_Equal3~0_combout\,
	datab => \fsm|ALT_INV_current_floor[0]~2_combout\,
	datac => \fsm|ALT_INV_state_reg.DOWN~q\,
	datad => \fsm|ALT_INV_Equal3~1_combout\,
	datae => \fsm|ALT_INV_current_floor\(1),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \fsm|current_floor[1]~3_combout\);

-- Location: FF_X33_Y5_N44
\fsm|current_floor[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|current_floor[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|current_floor\(1));

-- Location: MLABCELL_X34_Y5_N54
\req_solver|process_0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~13_combout\ = ( \fsm|current_floor\(0) & ( (!\fsm|current_floor\(2) & (!\fsm|current_floor\(1) & (\req_solver|floors_bit_set\(3) & !\fsm|current_floor\(3)))) ) ) # ( !\fsm|current_floor\(0) & ( (!\fsm|current_floor\(2) & 
-- (\req_solver|floors_bit_set\(3) & !\fsm|current_floor\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000101000000000000010100000000000001000000000000000100000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \req_solver|ALT_INV_floors_bit_set\(3),
	datad => \fsm|ALT_INV_current_floor\(3),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \req_solver|process_0~13_combout\);

-- Location: MLABCELL_X34_Y5_N48
\req_solver|process_0~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~15_combout\ = ( !\req_solver|process_0~8_combout\ & ( !\req_solver|process_0~12_combout\ & ( (!\req_solver|process_0~13_combout\ & (!\req_solver|process_0~7_combout\ & (!\req_solver|process_0~14_combout\ & 
-- !\req_solver|process_0~11_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~13_combout\,
	datab => \req_solver|ALT_INV_process_0~7_combout\,
	datac => \req_solver|ALT_INV_process_0~14_combout\,
	datad => \req_solver|ALT_INV_process_0~11_combout\,
	datae => \req_solver|ALT_INV_process_0~8_combout\,
	dataf => \req_solver|ALT_INV_process_0~12_combout\,
	combout => \req_solver|process_0~15_combout\);

-- Location: LABCELL_X35_Y4_N45
\req_solver|next_floor_int~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~5_combout\ = ( \req_solver|process_0~9_combout\ & ( \req_solver|process_0~15_combout\ ) ) # ( !\req_solver|process_0~9_combout\ & ( (\req_solver|process_0~15_combout\ & \req_solver|process_0~10_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000001111000000000000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \req_solver|ALT_INV_process_0~15_combout\,
	datad => \req_solver|ALT_INV_process_0~10_combout\,
	dataf => \req_solver|ALT_INV_process_0~9_combout\,
	combout => \req_solver|next_floor_int~5_combout\);

-- Location: LABCELL_X33_Y4_N39
\req_solver|next_floor_int~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~7_combout\ = ( \fsm|current_floor\(3) & ( (!\req_solver|process_0~16_combout\ & (((\req_solver|process_0~17_combout\) # (\req_solver|process_0~1_combout\)) # (\req_solver|floors_bit_set\(7)))) ) ) # ( !\fsm|current_floor\(3) & ( 
-- (!\req_solver|process_0~16_combout\ & ((\req_solver|process_0~17_combout\) # (\req_solver|process_0~1_combout\))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110011001100000011001100110001001100110011000100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_floors_bit_set\(7),
	datab => \req_solver|ALT_INV_process_0~16_combout\,
	datac => \req_solver|ALT_INV_process_0~1_combout\,
	datad => \req_solver|ALT_INV_process_0~17_combout\,
	dataf => \fsm|ALT_INV_current_floor\(3),
	combout => \req_solver|next_floor_int~7_combout\);

-- Location: LABCELL_X35_Y4_N12
\req_solver|next_floor_int~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~8_combout\ = ( !\req_solver|process_0~22_combout\ & ( !\req_solver|next_floor_int~4_combout\ & ( (!\req_solver|process_0~19_combout\ & (!\req_solver|next_floor_int~7_combout\ & (!\req_solver|process_0~24_combout\ & 
-- !\req_solver|next_floor_int~6_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~19_combout\,
	datab => \req_solver|ALT_INV_next_floor_int~7_combout\,
	datac => \req_solver|ALT_INV_process_0~24_combout\,
	datad => \req_solver|ALT_INV_next_floor_int~6_combout\,
	datae => \req_solver|ALT_INV_process_0~22_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~4_combout\,
	combout => \req_solver|next_floor_int~8_combout\);

-- Location: LABCELL_X35_Y4_N0
\req_solver|next_floor_int~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~9_combout\ = ( \req_solver|next_floor_reg[2]~1_combout\ & ( \req_solver|next_floor_int~8_combout\ & ( \fsm|current_floor\(3) ) ) ) # ( !\req_solver|next_floor_reg[2]~1_combout\ & ( \req_solver|next_floor_int~8_combout\ & ( 
-- (!\req_solver|process_0~15_combout\) # (((!\req_solver|next_floor_int~4_combout\) # (\fsm|current_floor\(3))) # (\req_solver|next_floor_int~5_combout\)) ) ) ) # ( \req_solver|next_floor_reg[2]~1_combout\ & ( !\req_solver|next_floor_int~8_combout\ & ( 
-- \fsm|current_floor\(3) ) ) ) # ( !\req_solver|next_floor_reg[2]~1_combout\ & ( !\req_solver|next_floor_int~8_combout\ & ( (\req_solver|next_floor_int~4_combout\ & (((\req_solver|process_0~15_combout\ & \fsm|current_floor\(3))) # 
-- (\req_solver|next_floor_int~5_combout\))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000110111000011110000111111111111101111110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~15_combout\,
	datab => \req_solver|ALT_INV_next_floor_int~5_combout\,
	datac => \fsm|ALT_INV_current_floor\(3),
	datad => \req_solver|ALT_INV_next_floor_int~4_combout\,
	datae => \req_solver|ALT_INV_next_floor_reg[2]~1_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~8_combout\,
	combout => \req_solver|next_floor_int~9_combout\);

-- Location: FF_X35_Y4_N1
\req_solver|next_floor_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|next_floor_int~9_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|next_floor_reg\(3));

-- Location: LABCELL_X36_Y4_N24
\fsm|Equal3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Equal3~0_combout\ = ( \fsm|current_floor\(3) & ( (!\req_solver|next_floor_reg\(3)) # ((!\req_solver|next_floor_reg\(1) & (!\req_solver|next_floor_reg\(2) & \fsm|current_floor\(2)))) ) ) # ( !\fsm|current_floor\(3) & ( (!\req_solver|next_floor_reg\(3) 
-- & ((!\req_solver|next_floor_reg\(2) $ (!\fsm|current_floor\(2))))) # (\req_solver|next_floor_reg\(3) & (!\req_solver|next_floor_reg\(1) & (!\req_solver|next_floor_reg\(2)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010110011100000001011001110000011001100111011001100110011101100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_next_floor_reg\(1),
	datab => \req_solver|ALT_INV_next_floor_reg\(3),
	datac => \req_solver|ALT_INV_next_floor_reg\(2),
	datad => \fsm|ALT_INV_current_floor\(2),
	dataf => \fsm|ALT_INV_current_floor\(3),
	combout => \fsm|Equal3~0_combout\);

-- Location: LABCELL_X33_Y5_N30
\fsm|current_floor[2]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|current_floor[2]~4_combout\ = ( \fsm|current_floor\(0) & ( (\fsm|current_floor\(1) & !\fsm|state_reg.DOWN~q\) ) ) # ( !\fsm|current_floor\(0) & ( (!\fsm|current_floor\(1) & \fsm|state_reg.DOWN~q\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000110000001100000011000000110000110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fsm|ALT_INV_current_floor\(1),
	datac => \fsm|ALT_INV_state_reg.DOWN~q\,
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \fsm|current_floor[2]~4_combout\);

-- Location: LABCELL_X33_Y5_N3
\fsm|current_floor[2]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|current_floor[2]~5_combout\ = ( \fsm|current_floor[2]~4_combout\ & ( !\fsm|current_floor\(2) $ (((!\fsm|current_floor[0]~2_combout\) # ((!\fsm|Equal3~0_combout\ & !\fsm|Equal3~1_combout\)))) ) ) # ( !\fsm|current_floor[2]~4_combout\ & ( 
-- \fsm|current_floor\(2) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011111111000000001111111100010011111011000001001111101100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_Equal3~0_combout\,
	datab => \fsm|ALT_INV_current_floor[0]~2_combout\,
	datac => \fsm|ALT_INV_Equal3~1_combout\,
	datad => \fsm|ALT_INV_current_floor\(2),
	dataf => \fsm|ALT_INV_current_floor[2]~4_combout\,
	combout => \fsm|current_floor[2]~5_combout\);

-- Location: FF_X33_Y5_N5
\fsm|current_floor[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|current_floor[2]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|current_floor\(2));

-- Location: MLABCELL_X34_Y5_N9
\req_solver|process_0~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|process_0~12_combout\ = ( \fsm|current_floor\(1) & ( (!\fsm|current_floor\(2) & (\req_solver|floors_bit_set\(6) & !\fsm|current_floor\(3))) ) ) # ( !\fsm|current_floor\(1) & ( (\req_solver|floors_bit_set\(6) & !\fsm|current_floor\(3)) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000001010000000000000101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(2),
	datac => \req_solver|ALT_INV_floors_bit_set\(6),
	datad => \fsm|ALT_INV_current_floor\(3),
	dataf => \fsm|ALT_INV_current_floor\(1),
	combout => \req_solver|process_0~12_combout\);

-- Location: MLABCELL_X34_Y5_N36
\req_solver|next_floor_int~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~14_combout\ = ( \req_solver|process_0~26_combout\ & ( (!\req_solver|process_0~27_combout\ & (((!\fsm|current_floor\(1) & \req_solver|floors_bit_set\(2))) # (\req_solver|process_0~13_combout\))) ) ) # ( 
-- !\req_solver|process_0~26_combout\ & ( (\req_solver|process_0~13_combout\ & !\req_solver|process_0~27_combout\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100000000000011110000000000101111000000000010111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(1),
	datab => \req_solver|ALT_INV_floors_bit_set\(2),
	datac => \req_solver|ALT_INV_process_0~13_combout\,
	datad => \req_solver|ALT_INV_process_0~27_combout\,
	dataf => \req_solver|ALT_INV_process_0~26_combout\,
	combout => \req_solver|next_floor_int~14_combout\);

-- Location: MLABCELL_X34_Y5_N45
\req_solver|next_floor_int~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~15_combout\ = ( \req_solver|process_0~25_combout\ & ( (!\req_solver|process_0~12_combout\ & (!\req_solver|process_0~7_combout\ & !\req_solver|next_floor_int~14_combout\)) ) ) # ( !\req_solver|process_0~25_combout\ & ( 
-- !\req_solver|next_floor_int~14_combout\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000010100000000000001010000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~12_combout\,
	datac => \req_solver|ALT_INV_process_0~7_combout\,
	datad => \req_solver|ALT_INV_next_floor_int~14_combout\,
	dataf => \req_solver|ALT_INV_process_0~25_combout\,
	combout => \req_solver|next_floor_int~15_combout\);

-- Location: LABCELL_X33_Y4_N36
\req_solver|next_floor_int~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~16_combout\ = ( \req_solver|process_0~1_combout\ & ( !\req_solver|process_0~16_combout\ ) ) # ( !\req_solver|process_0~1_combout\ & ( (\req_solver|floors_bit_set\(7) & (!\req_solver|process_0~16_combout\ & 
-- \fsm|current_floor\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000010000000100000001000000010011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_floors_bit_set\(7),
	datab => \req_solver|ALT_INV_process_0~16_combout\,
	datac => \fsm|ALT_INV_current_floor\(3),
	dataf => \req_solver|ALT_INV_process_0~1_combout\,
	combout => \req_solver|next_floor_int~16_combout\);

-- Location: LABCELL_X35_Y4_N48
\req_solver|next_floor_int~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~17_combout\ = ( !\req_solver|next_floor_int~4_combout\ & ( (!\req_solver|process_0~24_combout\ & (!\req_solver|process_0~22_combout\ & ((\req_solver|next_floor_int~16_combout\) # (\req_solver|next_floor_int~6_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0010101000000000001010100000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_process_0~24_combout\,
	datab => \req_solver|ALT_INV_next_floor_int~6_combout\,
	datac => \req_solver|ALT_INV_next_floor_int~16_combout\,
	datad => \req_solver|ALT_INV_process_0~22_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~4_combout\,
	combout => \req_solver|next_floor_int~17_combout\);

-- Location: LABCELL_X35_Y4_N36
\req_solver|next_floor_int~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \req_solver|next_floor_int~18_combout\ = ( \req_solver|next_floor_reg[2]~1_combout\ & ( \req_solver|next_floor_int~17_combout\ & ( \fsm|current_floor\(1) ) ) ) # ( !\req_solver|next_floor_reg[2]~1_combout\ & ( \req_solver|next_floor_int~17_combout\ & ( 
-- (!\req_solver|process_0~15_combout\) # ((!\req_solver|next_floor_reg[2]~2_combout\) # (\fsm|current_floor\(1))) ) ) ) # ( \req_solver|next_floor_reg[2]~1_combout\ & ( !\req_solver|next_floor_int~17_combout\ & ( \fsm|current_floor\(1) ) ) ) # ( 
-- !\req_solver|next_floor_reg[2]~1_combout\ & ( !\req_solver|next_floor_int~17_combout\ & ( (\req_solver|next_floor_reg[2]~2_combout\ & ((!\req_solver|process_0~15_combout\ & (!\req_solver|next_floor_int~15_combout\)) # (\req_solver|process_0~15_combout\ & 
-- ((\fsm|current_floor\(1)))))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000100000001011000000001111111111111100111111110000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_next_floor_int~15_combout\,
	datab => \req_solver|ALT_INV_process_0~15_combout\,
	datac => \req_solver|ALT_INV_next_floor_reg[2]~2_combout\,
	datad => \fsm|ALT_INV_current_floor\(1),
	datae => \req_solver|ALT_INV_next_floor_reg[2]~1_combout\,
	dataf => \req_solver|ALT_INV_next_floor_int~17_combout\,
	combout => \req_solver|next_floor_int~18_combout\);

-- Location: FF_X35_Y4_N37
\req_solver|next_floor_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \req_solver|next_floor_int~18_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \req_solver|next_floor_reg\(1));

-- Location: LABCELL_X36_Y4_N57
\fsm|LessThan1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|LessThan1~1_combout\ = ( \fsm|current_floor\(3) & ( (!\req_solver|next_floor_reg\(3)) # ((!\req_solver|next_floor_reg\(1) & (!\req_solver|next_floor_reg\(2) & \fsm|current_floor\(2)))) ) ) # ( !\fsm|current_floor\(3) & ( 
-- (!\req_solver|next_floor_reg\(3) & (!\req_solver|next_floor_reg\(2) & \fsm|current_floor\(2))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000011000000000000001100000011001100111011001100110011101100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \req_solver|ALT_INV_next_floor_reg\(1),
	datab => \req_solver|ALT_INV_next_floor_reg\(3),
	datac => \req_solver|ALT_INV_next_floor_reg\(2),
	datad => \fsm|ALT_INV_current_floor\(2),
	dataf => \fsm|ALT_INV_current_floor\(3),
	combout => \fsm|LessThan1~1_combout\);

-- Location: LABCELL_X36_Y4_N36
\fsm|direction[1]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|direction[1]~0_combout\ = ( \fsm|LessThan2~0_combout\ & ( (!\fsm|LessThan1~1_combout\ & (\fsm|Equal3~0_combout\ & !\fsm|LessThan2~1_combout\)) ) ) # ( !\fsm|LessThan2~0_combout\ & ( (!\fsm|LessThan1~1_combout\ & (!\fsm|LessThan2~1_combout\ & 
-- ((!\fsm|LessThan1~0_combout\) # (\fsm|Equal3~0_combout\)))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1000101000000000100010100000000000001010000000000000101000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_LessThan1~1_combout\,
	datab => \fsm|ALT_INV_LessThan1~0_combout\,
	datac => \fsm|ALT_INV_Equal3~0_combout\,
	datad => \fsm|ALT_INV_LessThan2~1_combout\,
	dataf => \fsm|ALT_INV_LessThan2~0_combout\,
	combout => \fsm|direction[1]~0_combout\);

-- Location: LABCELL_X37_Y4_N24
\fsm|Selector2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Selector2~0_combout\ = ( \fsm|state_reg.IDLE~q\ & ( !\fsm|Selector5~2_combout\ ) ) # ( !\fsm|state_reg.IDLE~q\ & ( !\fsm|Selector5~2_combout\ & ( (!\fsm|direction[1]~0_combout\ & ((!\fsm|direction\(0)) # (!\fsm|direction\(1)))) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010100000111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_direction[1]~0_combout\,
	datac => \fsm|ALT_INV_direction\(0),
	datad => \fsm|ALT_INV_direction\(1),
	datae => \fsm|ALT_INV_state_reg.IDLE~q\,
	dataf => \fsm|ALT_INV_Selector5~2_combout\,
	combout => \fsm|Selector2~0_combout\);

-- Location: FF_X37_Y4_N25
\fsm|state_reg.IDLE~DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|Selector2~0_combout\,
	clrn => \RST~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|state_reg.IDLE~DUPLICATE_q\);

-- Location: LABCELL_X36_Y4_N48
\fsm|Selector3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \fsm|Selector3~0_combout\ = ( !\fsm|Selector5~2_combout\ & ( \fsm|direction[1]~DUPLICATE_q\ & ( (!\fsm|state_reg.IDLE~DUPLICATE_q\ & (!\fsm|direction[0]~DUPLICATE_q\ & (!\fsm|LessThan2~2_combout\ & \fsm|LessThan1~2_combout\))) ) ) ) # ( 
-- !\fsm|Selector5~2_combout\ & ( !\fsm|direction[1]~DUPLICATE_q\ & ( (!\fsm|state_reg.IDLE~DUPLICATE_q\ & !\fsm|LessThan2~2_combout\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010000010100000000000000000000000000000100000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_state_reg.IDLE~DUPLICATE_q\,
	datab => \fsm|ALT_INV_direction[0]~DUPLICATE_q\,
	datac => \fsm|ALT_INV_LessThan2~2_combout\,
	datad => \fsm|ALT_INV_LessThan1~2_combout\,
	datae => \fsm|ALT_INV_Selector5~2_combout\,
	dataf => \fsm|ALT_INV_direction[1]~DUPLICATE_q\,
	combout => \fsm|Selector3~0_combout\);

-- Location: FF_X36_Y4_N49
\fsm|state_reg.UP\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \fsm|Selector3~0_combout\,
	clrn => \RST~input_o\,
	ena => \fsm|Selector3~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \fsm|state_reg.UP~q\);

-- Location: LABCELL_X37_Y5_N51
\ssd_inst|Mux6~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ssd_inst|Mux6~0_combout\ = ( \fsm|current_floor\(0) & ( \fsm|current_floor\(1) & ( \fsm|current_floor\(3) ) ) ) # ( !\fsm|current_floor\(0) & ( \fsm|current_floor\(1) & ( \fsm|current_floor\(3) ) ) ) # ( \fsm|current_floor\(0) & ( !\fsm|current_floor\(1) 
-- & ( !\fsm|current_floor\(3) $ (\fsm|current_floor\(2)) ) ) ) # ( !\fsm|current_floor\(0) & ( !\fsm|current_floor\(1) & ( \fsm|current_floor\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111101001011010010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(3),
	datac => \fsm|ALT_INV_current_floor\(2),
	datae => \fsm|ALT_INV_current_floor\(0),
	dataf => \fsm|ALT_INV_current_floor\(1),
	combout => \ssd_inst|Mux6~0_combout\);

-- Location: LABCELL_X37_Y5_N42
\ssd_inst|Mux5~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ssd_inst|Mux5~0_combout\ = ( \fsm|current_floor\(0) & ( \fsm|current_floor\(1) & ( \fsm|current_floor\(3) ) ) ) # ( !\fsm|current_floor\(0) & ( \fsm|current_floor\(1) & ( (\fsm|current_floor\(3)) # (\fsm|current_floor\(2)) ) ) ) # ( 
-- \fsm|current_floor\(0) & ( !\fsm|current_floor\(1) & ( \fsm|current_floor\(2) ) ) ) # ( !\fsm|current_floor\(0) & ( !\fsm|current_floor\(1) & ( (\fsm|current_floor\(2) & \fsm|current_floor\(3)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011001100110011001100111111001111110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fsm|ALT_INV_current_floor\(2),
	datac => \fsm|ALT_INV_current_floor\(3),
	datae => \fsm|ALT_INV_current_floor\(0),
	dataf => \fsm|ALT_INV_current_floor\(1),
	combout => \ssd_inst|Mux5~0_combout\);

-- Location: LABCELL_X37_Y5_N12
\ssd_inst|Mux4~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ssd_inst|Mux4~0_combout\ = ( \fsm|current_floor\(0) & ( \fsm|current_floor\(1) & ( \fsm|current_floor\(3) ) ) ) # ( !\fsm|current_floor\(0) & ( \fsm|current_floor\(1) & ( (!\fsm|current_floor\(2)) # (\fsm|current_floor\(3)) ) ) ) # ( 
-- \fsm|current_floor\(0) & ( !\fsm|current_floor\(1) & ( (\fsm|current_floor\(2) & \fsm|current_floor\(3)) ) ) ) # ( !\fsm|current_floor\(0) & ( !\fsm|current_floor\(1) & ( (\fsm|current_floor\(2) & \fsm|current_floor\(3)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011000000110000001111001111110011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fsm|ALT_INV_current_floor\(2),
	datac => \fsm|ALT_INV_current_floor\(3),
	datae => \fsm|ALT_INV_current_floor\(0),
	dataf => \fsm|ALT_INV_current_floor\(1),
	combout => \ssd_inst|Mux4~0_combout\);

-- Location: LABCELL_X36_Y4_N12
\ssd_inst|Mux3~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ssd_inst|Mux3~0_combout\ = ( \fsm|current_floor\(0) & ( (!\fsm|current_floor\(3) & (!\fsm|current_floor\(2) $ (\fsm|current_floor\(1)))) # (\fsm|current_floor\(3) & ((\fsm|current_floor\(1)) # (\fsm|current_floor\(2)))) ) ) # ( !\fsm|current_floor\(0) & 
-- ( (!\fsm|current_floor\(1) & ((\fsm|current_floor\(2)))) # (\fsm|current_floor\(1) & (\fsm|current_floor\(3))) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100110011000011110011001111000011001111111100001100111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fsm|ALT_INV_current_floor\(3),
	datac => \fsm|ALT_INV_current_floor\(2),
	datad => \fsm|ALT_INV_current_floor\(1),
	dataf => \fsm|ALT_INV_current_floor\(0),
	combout => \ssd_inst|Mux3~0_combout\);

-- Location: LABCELL_X37_Y5_N30
\ssd_inst|Mux2~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ssd_inst|Mux2~0_combout\ = ( \fsm|current_floor\(0) & ( \fsm|current_floor\(1) ) ) # ( !\fsm|current_floor\(0) & ( \fsm|current_floor\(1) & ( \fsm|current_floor\(3) ) ) ) # ( \fsm|current_floor\(0) & ( !\fsm|current_floor\(1) ) ) # ( 
-- !\fsm|current_floor\(0) & ( !\fsm|current_floor\(1) & ( \fsm|current_floor\(2) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0011001100110011111111111111111100001111000011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fsm|ALT_INV_current_floor\(2),
	datac => \fsm|ALT_INV_current_floor\(3),
	datae => \fsm|ALT_INV_current_floor\(0),
	dataf => \fsm|ALT_INV_current_floor\(1),
	combout => \ssd_inst|Mux2~0_combout\);

-- Location: LABCELL_X37_Y5_N36
\ssd_inst|Mux1~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ssd_inst|Mux1~0_combout\ = ( \fsm|current_floor\(0) & ( \fsm|current_floor\(1) ) ) # ( !\fsm|current_floor\(0) & ( \fsm|current_floor\(1) & ( (!\fsm|current_floor\(2)) # (\fsm|current_floor\(3)) ) ) ) # ( \fsm|current_floor\(0) & ( 
-- !\fsm|current_floor\(1) & ( !\fsm|current_floor\(2) $ (\fsm|current_floor\(3)) ) ) ) # ( !\fsm|current_floor\(0) & ( !\fsm|current_floor\(1) & ( (\fsm|current_floor\(2) & \fsm|current_floor\(3)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000001100000011110000111100001111001111110011111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \fsm|ALT_INV_current_floor\(2),
	datac => \fsm|ALT_INV_current_floor\(3),
	datae => \fsm|ALT_INV_current_floor\(0),
	dataf => \fsm|ALT_INV_current_floor\(1),
	combout => \ssd_inst|Mux1~0_combout\);

-- Location: LABCELL_X37_Y5_N21
\ssd_inst|Mux0~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \ssd_inst|Mux0~0_combout\ = ( \fsm|current_floor\(0) & ( \fsm|current_floor\(1) & ( (!\fsm|current_floor\(3) & !\fsm|current_floor\(2)) ) ) ) # ( !\fsm|current_floor\(0) & ( \fsm|current_floor\(1) & ( !\fsm|current_floor\(3) ) ) ) # ( 
-- \fsm|current_floor\(0) & ( !\fsm|current_floor\(1) & ( !\fsm|current_floor\(3) $ (!\fsm|current_floor\(2)) ) ) ) # ( !\fsm|current_floor\(0) & ( !\fsm|current_floor\(1) & ( !\fsm|current_floor\(3) $ (!\fsm|current_floor\(2)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101101001011010010110100101101010101010101010101010000010100000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \fsm|ALT_INV_current_floor\(3),
	datac => \fsm|ALT_INV_current_floor\(2),
	datae => \fsm|ALT_INV_current_floor\(0),
	dataf => \fsm|ALT_INV_current_floor\(1),
	combout => \ssd_inst|Mux0~0_combout\);

-- Location: LABCELL_X29_Y32_N0
\~QUARTUS_CREATED_GND~I\ : cyclonev_lcell_comb
-- Equation(s):

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
;
END structure;


