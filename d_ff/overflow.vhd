library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity overflow is
    Port (
        A : in  std_logic_vector(7 downto 0); 
        B : in  std_logic_vector(7 downto 0); 
        Sum : in std_logic_vector(7 downto 0); 
        Outp : out std_logic 
    );
end overflow;

architecture Behavioral of overflow is
begin
	process(A,B,SUM)
		begin 
			if ((Sum(7)='1')AND (A(7)='0') AND (B(7)='0')) then Outp<='1';
			elsif((Sum(7)='0') AND (A(7)='1') AND (B(7)='1')) then Outp<='1';
			else Outp<='0';
		end if;
	end process;

end Behavioral;