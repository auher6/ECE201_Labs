LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY circuit_a IS
	PORT(
			V	:IN	STD_LOGIC_VECTOR(3 DOWNTO 0);
			A	:OUT	STD_LOGIC_VECTOR(3 DOWNTO 0)

		);
	END circuit_a;
	
	ARCHITECTURE rtl OF circuit_a IS
	BEGIN
		A(3)<='0';
		A(2)<=V(3)AND(V(2))AND(V(1));
		A(1)<=V(3)AND(V(2))AND(NOT(V(1)));
		A(0)<=((V(3))AND(NOT(V(2)))AND(V(1))AND((V(0))))
		OR((V(3))AND(V(2))AND(V(1))AND(V(0)))
		OR ((V(3))AND(V(2))AND(NOT(V(1)))AND(V(0)));
	END rtl;