library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity slow_count is
    Port (
        CLOCK_50      : in  std_logic;
		  output : out std_logic_vector (4 downto 0);
		  en: in std_logic;
		  R: in std_logic
    );
end slow_count;

architecture Behavioral of slow_count is

component hex7seg is

PORT(
			hex     : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
          display : OUT STD_LOGIC_VECTOR(0 TO 6)
);
end component;


    signal slow_count : unsigned(25 downto 0) := (others => '0');
    signal fast_count : unsigned(3 downto 0) := (others => '0');
    signal one_sec : std_logic := '0';
    signal result : unsigned(3 downto 0) := (others => '0');
	 
begin
	
    process (CLOCK_50, en, R)
    begin
	 if en = '1'	then
        if rising_edge(CLOCK_50) then
            fast_count <= fast_count + 1;

            if std_logic_vector(fast_count) = "1001" then 
                fast_count <= (others => '0');
                slow_count <= slow_count + 1;
            end if;

            if slow_count = 5000000-1 then
                slow_count <= (others => '0');
					 result<=result+1;

            end if;
				if std_logic_vector(result) = "1010" then 
					result <= (others => '0');
					slow_count <= slow_count + 1;
				end if;
        end if;
		  if(R='1')then
			result <= (others => '0');
			end if;
		 end if;
		

    end process;

	 
	 
end Behavioral;