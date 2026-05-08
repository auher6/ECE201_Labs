LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY display_decoder IS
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
	END display_decoder;
	
	ARCHITECTURE dataflow OF display_decoder IS
	BEGIN
		A <=(NOT(X(3))AND(NOT(X(2)))AND(NOT(X(1)))AND(X(0)))OR(NOT(X(3))AND(X(2))AND
		(NOT(X(1)))AND(NOT(X(0))))OR((X(3))AND(NOT(X(2)))AND(X(1))AND(X(0)))
		OR((X(3))AND(X(2))AND(NOT(X(1)))AND(X(0)));
		
		B <=((X(3))AND(X(2))AND(NOT(X(1)))AND(NOT(X(0))))OR(NOT(X(3))AND(X(2))
		AND(NOT(X(1)))AND(X(0)))OR((X(3))AND(X(1))AND(X(0)))
		OR((X(2))AND(X(1))AND(NOT(X(0))));
		
		C <=((NOT(X(3))AND(NOT(X(2)))AND(X(1))AND(NOT(X(0))))OR((X(3))AND
		(X(2))AND(NOT(X(0))))OR((X(3))AND(X(2))AND(X(1))));
		
		D <=(NOT(X(3))AND(X(2))AND(NOT(X(1)))AND(NOT(X(0))))OR
		(NOT(X(3))AND(NOT(X(2)))AND(NOT(X(1)))AND(X(0)))
		OR((X(2))AND(X(1))AND(X(0)))OR((X(3))AND(NOT(X(2)))AND(X(1))AND(NOT(X(0))));
		
		E <=(NOT(X(3))AND(X(0)))OR(NOT(X(3))AND(X(2))AND(NOT(X(1))))
		OR((NOT(X(2)))AND(NOT(X(1)))AND(X(0)));
		
		F <=(NOT(X(3))AND(NOT(X(2)))AND(X(0)))OR(NOT(X(3))AND(NOT(X(2)))AND(X(1)))
		OR(NOT(X(3))AND(X(1))AND(X(0)))OR((X(3))AND(X(2))AND(NOT(X(1)))AND(X(0)));
		
		G <=(NOT(X(3))AND(NOT(X(2)))AND(NOT(X(1))))OR((X(3))AND(X(2))AND(NOT(X(1)))
		AND(NOT(X(0))))OR(NOT(X(3))AND(X(2))AND(X(1))AND(X(0)));
	END dataflow;