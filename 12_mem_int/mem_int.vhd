LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY mem_int IS
		PORT(	mclock:in std_logic;
				pclock:in std_logic;
				resetn: in std_logic;
				run: in std_logic;
				BusW: buffer std_logic_vector (8 downto 0);
				Done: buffer std_logic;
				CLK_50: in std_logic
		);
end mem_int;

Architecture behav of mem_int is

component proc is
    PORT ( DIN                 : IN      STD_LOGIC_VECTOR(8 DOWNTO 0);
           Clock, Resetn, Run  : IN      STD_LOGIC;
           Done                : BUFFER  STD_LOGIC;
           BusWires            : BUFFER  STD_LOGIC_VECTOR(8 DOWNTO 0)
			 );
end component;

COMPONENT debounce IS
	port(
			clk     : IN  STD_LOGIC;  --input clock
			button  : IN  STD_LOGIC;  --input signal to be debounced
			result  : OUT STD_LOGIC); --debounced signal
end component;
	
Component slow_count is
	port(
		  CLOCK_50      : in  std_logic;
		  disp : out std_logic_vector (4 downto 0);
		  en: in std_logic;
		  R: in std_logic
		 );
end component;

Component inst_mem is
	port(
			address:in std_logic_vector (4 downto 0);
			clock: in std_logic;
			q: out std_logic_vector (8 downto 0)
		 );
end component;
			
signal nData : std_logic_vector (4 downto 0);	
signal memOut : std_logic_vector (8 downto 0);		
signal regpclk : std_logic;
signal regmclk : std_logic;
			
BEGIN
		---Debounce clock
	DBP: debounce port map (CLK_50, pclock, regpclk);
	DBM: debounce port map (CLK_50, mclock, regmclk);
	
	
	sc: slow_count port map(			
			CLOCK_50 => regmclk,
			R => resetn,
			en => '1', 			
			disp => nData	);
			
	im: inst_mem port map(
			address => nData,
			clock => regmclk,
			q=>memOut);
			
	p: proc port map(
			DIN =>memOut,
         Clock => regpclk,
			Resetn => resetn,
			Run => run,
         Done  => Done,
         BusWires => BusW
			);
		
END behav;