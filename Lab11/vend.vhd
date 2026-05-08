-- A Moore machine's outputs are dependent only on the current state.
-- The output is written only when the state changes. (State
-- transitions are synchronous.)
library ieee;
use ieee.std_logic_1164.all;

entity vend is
port(
	CLK50 : in std_logic;
	clk : in std_logic;
	RST : in std_logic;
	D, N: in std_logic;
	Output: out std_logic := '0';
	PS: out std_logic_vector (2 downto 0)
	
);
end entity;

architecture rtl of vend is
--	component debounce is
 -- PORT (
 --   clk     : IN  STD_LOGIC;  --input clock
--    button  : IN  STD_LOGIC;  --input signal to be debounced
 --   result  : OUT STD_LOGIC); --debounced signal
--	end component;
	
-- Build an enumerated type for the state machine
type state_type is (s1, s2, s3, s4, s5);
-- Register to hold the current state
signal state : state_type;
signal regclk : std_logic;
begin
--DebounceClock: debounce PORT MAP(CLK50, CLK, regclk);
-- Logic to advance to the next state
process (clk, RST)
begin
	if RST = '0' then
		state <= s1;
		output<='0';
elsif (rising_edge(clk)) then
	case state is
		when s1=>
			if D='1' AND N='1' then
				state<=s4;
				Output<='1';
			elsif D = '1' then
				state <= s2;
			   Output<='0';
			elsif N = '1' then
				state <= s3;
			   Output<='0';
			else 
				state<=s1;
				Output<='0';
			end if;
		when s2=>
			if D='1' AND N='1' then
				state<=s2;
				Output<='0';
			elsif D = '1' then
				state <= s5;
				Output<='1';
			elsif N = '1' then
				state <= s4;
				Output<='1';
			else
				state<=s2;
		      Output<='0';
			end if;
		when s3=>
			if D='1' AND N='1' then
				state<=s3;
				Output<='1';
			elsif D = '1' then
				state <= s4;
				Output<='1';
			elsif N = '1' then
				state <= s2;
				Output<='0';
			else
				state<=s3;
				Output<='0';
			end if;
		when s4 =>
			if D='1' AND N='1' then
				state<=s4;
				Output<='1';
			elsif D = '0' AND N = '0'then
				state <= s1;
				Output<='0';
			elsif N='1' then
				state<=s3;
				Output<='0';
			else
				state<=s2;
				Output<='0';
			end if;
		when s5 =>
			if D='1' AND N='1' then
				state<=s5;
				Output<='1';
			elsif D = '0' AND N = '0'then
				state <= s3;
				Output<='0';
			elsif D='1'then
				state<=s4;
				Output<='1';
			else
				state<=s2;
				Output<='0';
			end if;
	end case;
end if;
end process;
-- Output depends solely on the current state
process (state)
begin
	case state is
		when s1 =>
			PS <= "001";
		when s2 =>
			PS <= "010";
		when s3 =>
			PS <= "011";
		when s4 =>
			PS <= "100";
		when s5 =>
			PS <= "101";
		end case;
end process;
end rtl;