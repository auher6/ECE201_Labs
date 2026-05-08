library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity hot_seq_detect is
    Port (
        CLK : in STD_LOGIC;
        RST : in STD_LOGIC;
        W : in STD_LOGIC;
        Output : out STD_LOGIC
    );
end hot_seq_detect;

architecture behavioral of hot_seq_detect is
    type state_type is (S0, S1, S2);
	 ATTRIBUTE ENUM_ENCODING: STRING;
	 ATTRIBUTE ENUM_ENCODING of state_type: type is "001 010 100";
    signal PS, NS : state_type;

begin
    process(CLK, RST)
    begin
        if RST = '0' then
            PS <= S0;
        elsif rising_edge(CLK) then
            PS <= NS;
        end if;
    end process;

    process(PS, W)
    begin
	 Output<='0';
        case PS is
            when S0 =>
				Output<='0';
                if W = '1' then
                    NS <= S1;
                else
                    NS <= S0;
                end if;
            when S1 =>
				Output<='0';
                if W = '1' then
                    NS <= S2;
                else
                    NS <= S0;
                end if;
            when S2 =>
				Output<='1';
                if W = '1' then
                    NS <= S2;
                else
                    NS <= S0;
                end if;
            when others =>
                NS <= S0;
        end case;
    end process;

    

end behavioral;