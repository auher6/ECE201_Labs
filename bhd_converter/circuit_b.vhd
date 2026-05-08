LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY circuit_b IS
	PORT(
			Z	:IN	STD_LOGIC;
			Y	:OUT	STD_LOGIC_VECTOR(3 DOWNTO 0)

		);
	END circuit_b;
	
	ARCHITECTURE rtl OF circuit_b IS
	BEGIN
		Y(3)<='0';
		Y(2)<='0';
		Y(1)<='0';
		Y(0)<=Z;
	END rtl;