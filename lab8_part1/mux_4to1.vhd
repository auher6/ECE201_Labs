
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity mux_4to1 is
    Port ( 
        A : in STD_LOGIC_VECTOR (4 DOWNTO 0);
        B : in STD_LOGIC_VECTOR (4 DOWNTO 0);
        C : in STD_LOGIC_VECTOR (4 DOWNTO 0);
        D : in STD_LOGIC_VECTOR (4 DOWNTO 0);
        S : in STD_LOGIC_VECTOR(1 DOWNTO 0);
        O: out STD_LOGIC_VECTOR (4 DOWNTO 0)
    );
end mux_4to1;

architecture Behavioral of mux_4to1 is
begin
    process (A, B, C, D, S)
    begin
		case S is
            when "00" => O <= A;
            when "01" => O <= B;
            when "10" => O <= C;
            when "11" => O <= D;
				when others => O <= (others => '0');
				end case;
    end process;
end Behavioral;