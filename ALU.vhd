library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;
 
entity ALU is
	Port (  SEL : in STD_LOGIC_VECTOR (2 downto 0);
		b : in STD_LOGIC_vector (7 downto 0);
		a  : in STD_LOGIC_vector (7 downto 0);
		y	 : out STD_LOGIC_vector (7 downto 0));
	end ALU;
 
architecture behav of ALU is
 
begin
		with SEL select
			y<=b"00000000" when "000",
				A AND B	when "001",
				A OR B when "010",
				A XOR B when "011",
				NOT(A) when "100",
				std_logic_vector(unsigned(A)-unsigned(B)) when "101",
				std_logic_vector(unsigned(A)+unsigned(B)) when "110",
				b"11111111" when "111",
				b"00000000" when others;
end behav;