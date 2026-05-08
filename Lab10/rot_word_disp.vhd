library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity rot_word_disp is
    Port (
        CLOCK_50      : in  std_logic;
        t             : out std_logic;
        disp, disp1, disp2, disp3, disp4, disp5 : out std_logic_vector(6 downto 0);
        en            : in std_logic;
        R             : in std_logic
    );
end rot_word_disp;

architecture Behavioral of rot_word_disp is

    component hex7seg is
        PORT (
            hex     : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
            display : OUT STD_LOGIC_VECTOR(0 TO 6)
        );
    end component;

    signal slow_count     : unsigned(25 downto 0) := (others => '0');
    signal fast_count, result     : unsigned(3 downto 0)  := (others => '0');
    signal one_sec  : std_logic           := '0';
	signal h0, h1, h2, h3, h4, h5 : std_logic_vector (3 downto 0);
	signal resultV : std_logic_vector (3 downto 0);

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
                one_sec <= not one_sec;
					 result<=result+1;

            end if;
				if std_logic_vector(result) = "0110" then 
					result <= (others => '0');
					slow_count <= slow_count + 1;
				end if;
        end if;
		  if(R='1')then
			result <= (others => '0');
			end if;
		 end if;
    end process;

	process(resultV)
		begin
		resultV<=std_logic_vector(result);
		if(resultV="0000")then
			h0<="0000";
			h1<="0001";
			h2<="1110";
			h3<="1101";
			h4<="1111";
			h5<="1111";
		end if;
		if(resultV="0001")then
			h1<="0000";
			h2<="0001";
			h3<="1110";
			h4<="1101";
			h0<="1111";
			h5<="1111";
		end if;
		if(resultV="0010")then
			h2<="0000";
			h3<="0001";
			h4<="1110";
			h5<="1101";
			h0<="1111";
			h1<="1111";
		end if;
		if(resultV="0011")then
			h3<="0000";
			h4<="0001";
			h5<="1110";
			h0<="1101";
			h1<="1111";
			h2<="1111";
		end if;
		if(resultV="0100")then
			h4<="0000";
			h5<="0001";
			h0<="1110";
			h1<="1101";
			h2<="1111";
			h3<="1111";
		end if;
		if(resultV="0101")then
			h5<="0000";
			h0<="0001";
			h1<="1110";
			h2<="1101";
			h3<="1111";
			h4<="1111";
		end if;
	end process;


			
    t <= one_sec;

    hex0: hex7seg port map(
        hex => h0,
        display => disp
    );
	 
	 hex1: hex7seg port map(
		hex=> h1,
		display => disp1
		);
		
	 hex2: hex7seg port map(
		hex=>  h2,
		display => disp2
		);	
		
	 hex3: hex7seg port map(
		hex=>  h3,
		display => disp3
		);
		
		 hex4: hex7seg port map(
		hex=>  h4,
		display => disp4
		);
		
		hex5: hex7seg port map(
		hex=>  h5,
		display => disp5
		);


end Behavioral;