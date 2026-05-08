LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY bhd_converter IS
	PORT(
			Vo	:IN	STD_LOGIC_VECTOR(3 DOWNTO 0);
			h	:OUT	STD_LOGIC_VECTOR(6 DOWNTO 0);
			d0 :OUT	STD_LOGIC_VECTOR(6 DOWNTO 0);
			d1	:OUT	STD_LOGIC_VECTOR(6 DOWNTO 0)

		);
	END bhd_converter;
	
	ARCHITECTURE rtl OF bhd_converter IS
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
	component comparator
		PORT(
			V	:IN	STD_LOGIC_VECTOR(3 DOWNTO 0);
			Z	:OUT	STD_LOGIC
		
		);
	end component;
	component circuit_a
		PORT(
			V	:IN	STD_LOGIC_VECTOR(3 DOWNTO 0);
			A	:OUT	STD_LOGIC_VECTOR(3 DOWNTO 0)
		);
	end component;
	component mux_4b_2to1
		PORT(
			Z	:IN	STD_LOGIC;
			A	:IN	STD_LOGIC_VECTOR(3 DOWNTO 0);
			V	:IN	STD_LOGIC_VECTOR(3 DOWNTO 0);
			O	:OUT	STD_LOGIC_VECTOR(3 DOWNTO 0)
			);
	end component;
	component circuit_b
		PORT(
			Z	:IN	STD_LOGIC;
			Y	:OUT	STD_LOGIC_VECTOR(3 DOWNTO 0)
			);
	end component;
	
	signal Zin, Zo : std_logic;
	signal Ao, Oo, Bo:	std_logic_vector(3 DOWNTO 0);
	
	BEGIN
		hex: display_decoder port map(
		A=>h(0),
		B=>h(1),
		C=>h(2),
		D=>h(3),
		E=>h(4),
		F=>h(5),
		G=>h(6),
		X=>Vo);
		
		compare: comparator port map(
		V=>Vo,
		Z=>Zo);
		
		c_a: circuit_a port map(
		V=>Vo,
		A=>Ao
		);
		
		mux: mux_4b_2to1 port map(
		V=>Vo,
		A=>Ao,
		O=>Oo,
		Z=>Zo
		);
		
		dec0: display_decoder port map(
		A=>d0(0),
		B=>d0(1),
		C=>d0(2),
		D=>d0(3),
		E=>d0(4),
		F=>d0(5),
		G=>d0(6),
		X=>Oo
		);
		
		c_b: circuit_b port map(
		Z=>Zo,
		Y=>Bo
		);
		
		dec1:display_decoder port map(
		A=>d1(0),
		B=>d1(1),
		C=>d1(2),
		D=>d1(3),
		E=>d1(4),
		F=>d1(5),
		G=>d1(6),
		X=>Bo
		);
		
	END rtl;