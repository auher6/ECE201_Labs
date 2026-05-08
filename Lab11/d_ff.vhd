library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity d_ff is
    Port ( 
        CLK, R, D  : in STD_LOGIC;
		  Q	:	out STD_LOGIC

    );
end d_ff;

architecture Behavioral of d_ff is
begin

    dff: process (R, CLK)
    begin	 
	 
		if (R='1') then Q<='0';
		elsif (rising_edge(CLK)) then Q <= D;
		end if;
    end process dff;
end Behavioral;