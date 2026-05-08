library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity seq_detect is
    Port (
		  CLK50 : in std_logic;
        CLK : in std_logic;
        RST : in std_logic;
        W : in std_logic;
        Output : out std_logic;
		  NS : out std_logic;
		  PS : out std_logic
    );
end seq_detect;

architecture struct of seq_detect is
	    
	 component d_ff is
    PORT(
        CLK, R, D  : in STD_LOGIC;
		  Q	:	out STD_LOGIC
     );    
	 end component;
	
	--component debounce is
 -- PORT (
 --   clk     : IN  STD_LOGIC;  --input clock
 --   button  : IN  STD_LOGIC;  --input signal to be debounced
 --   result  : OUT STD_LOGIC); --debounced signal
--	end component;
	 
    signal temp1, temp2, regclk: std_logic;
	 signal q1, q0  : std_logic;
begin
	 --DebounceClock: debounce PORT MAP(CLK50, CLK, regclk);*/
	 temp2<=(q1 OR q0)AND W;
    temp1<= W AND (NOT(q0)) AND (NOT(q1));

    DFF1 : d_ff port map (D => temp1, CLK => clk, R => RST, Q => q0);

    DFF2 : d_ff port map (D => temp2, CLK => clk, R => RST, Q => q1);
	 
	 output<=q1;
	 PS<=q0 ;
	 NS<=q1;



end struct;