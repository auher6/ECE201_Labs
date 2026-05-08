library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity sync_count is
    Port (
        clk : in  std_logic;            
        Clr : in  std_logic;           
        En : in std_logic;             
		  disp : out std_logic_vector (6 downto 0)
    );
end sync_count;

architecture Behavioral of sync_count is

--component hex7seg is

--PORT(
--			hex     : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
--          display : OUT STD_LOGIC_VECTOR(0 TO 6)
--);
--end component;

component debounce is
  PORT (
    clk     : IN  STD_LOGIC;  --input clock
    button  : IN  STD_LOGIC;  --input signal to be debounced
    result  : OUT STD_LOGIC); --debounced signal
end component;

    signal regC : std_logic_vector(3 downto 0) := "0000";

begin
	

    process (clk, Clr)
    begin
	 if (rising_edge(clk)) then
        if Clr = '1' then
            regC <= "0000";
        elsif rising_edge(clk) then
            if En = '1' then
                if regC = "1001" then
                    regC <= "0000";
                else
                    regC <= regC + 1;
                end if;
            end if;
        end if;
	 end if;
    end process;
	 


	--hex0: hex7seg port map(
   -- hex => regC,
	-- display =>disp
	-- );
	 
	 
end Behavioral;