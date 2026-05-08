LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY dual_digit_display IS
	PORT(
			A	:OUT	STD_LOGIC_VECTOR(1 DOWNTO 0);
			B	:OUT	STD_LOGIC_VECTOR(1 DOWNTO 0);
			C	:OUT	STD_LOGIC_VECTOR(1 DOWNTO 0);
			D	:OUT	STD_LOGIC_VECTOR(1 DOWNTO 0);
			E	:OUT	STD_LOGIC_VECTOR(1 DOWNTO 0);
			F	:OUT	STD_LOGic_VECTOR(1 DOWNTO 0);
			G	:OUT	STD_LOGIC_VECTOR(1 DOWNTO 0);
			X	:IN	STD_LOGIC_VECTOR(7 DOWNTO 0)

		);
	END dual_digit_display;
	
	ARCHITECTURE rtl OF dual_digit_display IS
	component display_decoder
		PORT(
			A	:OUT	STD_LOGIC;
			B	:OUT	STD_LOGIC;
			C	:OUT	STD_LOGIC;
			D	:OUT	STD_LOGIC;
			E	:OUT	STD_LOGIC;
			F	:OUT	STD_LOGic;
			G	:OUT	STD_LOGIC;
			X	:IN	STD_LOGIC_VECTOR(3 DOWNTO 0)
		);
	end component;
	BEGIN
		hex0: display_decoder port map(
		A=>A(0),
		B=>B(0),
		C=>C(0),
		D=>D(0),
		E=>E(0),
		F=>F(0),
		G=>G(0),
		X(0)=>X(0),
		X(1)=>X(1),
		X(2)=>X(2),
		X(3)=>X(3));
		hex1: display_decoder port map(
		A=>A(1),
		B=>B(1),
		C=>C(1),
		D=>D(1),
		E=>E(1),
		F=>F(1),
		G=>G(1),
		X(0)=>X(4),
		X(1)=>X(5),
		X(2)=>X(6),
		X(3)=>X(7));
	END rtl;