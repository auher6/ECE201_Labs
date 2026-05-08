LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY mux_4b_2to1 IS
	PORT(
			Z	:IN	STD_LOGIC;
			A	:IN	STD_LOGIC_VECTOR(3 DOWNTO 0);
			V	:IN	STD_LOGIC_VECTOR(3 DOWNTO 0);
			O	:OUT	STD_LOGIC_VECTOR(3 DOWNTO 0)

		);
	END mux_4b_2to1;
	
	ARCHITECTURE rtl OF mux_4b_2to1 IS
	BEGIN
		O(3)<=(NOT(Z)AND(V(3)))OR(Z AND (A(3)));
		O(2)<=(NOT(Z)AND(V(2)))OR(Z AND (A(2)));
		O(1)<=(NOT(Z)AND(V(1)))OR(Z AND (A(1)));
		O(0)<=(NOT(Z)AND(V(0)))OR(Z AND (A(0)));
	END rtl;