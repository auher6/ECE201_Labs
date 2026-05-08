LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY mem_counter IS
		port(
			mclock : in std_logic;
			reset : in std_logic;
			cout : out std_logic_vector (4 downto 0)
		 );
end mem_counter;

Architecture behav of mem_counter is

BEGIN
	process(mclock, reset)
    begin
        if reset = '1' then
            cout <= (others => '0');
        elsif rising_edge(mclock) then
				
        end if;
END behav;