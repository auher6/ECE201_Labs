library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bit_adder8 is
    Port (
        A : in  STD_LOGIC_VECTOR(7 downto 0);
		  B : in  STD_LOGIC_VECTOR(7 downto 0);
        O : out STD_LOGIC_VECTOR(7 downto 0);
		  CIN: in STD_LOGIC;
		  Cout: out STD_LOGIC
		  
    );
end bit_adder8;

architecture struct of bit_adder8 is
	signal Au, Bu, Cinu, result : unsigned(8 downto 0);
    begin
		 Au(7 downto 0) <= unsigned (A);
		 Au(8) <= '0';
		 Bu(7 downto 0) <= unsigned (B);
		 Bu(8) <= '0';
		 Cinu <= (0=>CIN, others => '0');
		 result<=Au+Bu+Cinu;
		 O<=std_logic_vector (result(7 downto 0));
		 Cout<=result(8);
		 
    end struct;