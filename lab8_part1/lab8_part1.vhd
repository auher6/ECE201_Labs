library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
 
entity lab8_part1 is
	Port ( S : out STD_LOGIC_VECTOR(7 DOWNTO 0);
			COUT:	out STD_LOGIC;
			CIN:	in	STD_LOGIC;
			A	:	in	STD_LOGIC_VECTOR(7 DOWNTO 0);
			B	:	in	STD_LOGIC_VECTOR(7 DOWNTO 0));
	
	end lab8_part1;
	
ARCHITECTURE rtl OF lab8_part1 IS
	component Four_Bit_RCA
		PORT(
				A 	  : in STD_LOGIC_VECTOR  (3 downto 0);
				B 	  : in STD_LOGIC_VECTOR  (3 downto 0);
				Cin  : in STD_LOGIC;
				S    : out STD_LOGIC_VECTOR (3 downto 0);
				Cout : out STD_LOGIC
		);
	end component;
	
	SIGNAL cmid	:	std_logic;
	BEGIN
		RCA1:	Four_Bit_RCA port map(
		A(0)=>A(0),
		A(1)=>A(1),
		A(2)=>A(2),
		A(3)=>A(3),
		B(0)=>B(0),
		B(1)=>B(1),
		B(2)=>B(2),
		B(3)=>B(3),
		CIN=>cin,
		S(0)=>S(0),
		S(1)=>S(1),
		S(2)=>S(2),
		S(3)=>S(3),
		Cout=>cmid
		);
		RCA2:	Four_Bit_RCA port map(
		A(0)=>A(4),
		A(1)=>A(5),
		A(2)=>A(6),
		A(3)=>A(7),
		B(0)=>B(4),
		B(1)=>B(5),
		B(2)=>B(6),
		B(3)=>B(7),
		CIN=>cmid,
		S(0)=>S(4),
		S(1)=>S(5),
		S(2)=>S(6),
		S(3)=>S(7),
		Cout=>COUT
		);
	END rtl;