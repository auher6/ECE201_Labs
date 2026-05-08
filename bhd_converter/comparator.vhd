LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY comparator IS
	PORT(
			V	:IN	STD_LOGIC_VECTOR(3 DOWNTO 0);
			Z	:OUT	STD_LOGIC

		);
	END comparator;
	
	ARCHITECTURE rtl OF comparator IS
	BEGIN
		z<=(V(3)AND(V(2)))OR(V(3)AND(V(1)));
	END rtl;