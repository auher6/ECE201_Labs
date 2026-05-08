/*library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity B8_register is
    Port ( 
        CLK, R  : in STD_LOGIC;
		  S	:	in STD_LOGIC_VECTOR (7 downto 0);
		  O	:	out STD_LOGIC_VECTOR (7 downto 0)

    );
end B8_register;

architecture struct of B8_register is
component d_ff is
  PORT (
		  CLK, R, D  : in STD_LOGIC;
		  Q	:	out STD_LOGIC);
	end component;
signal FFO : std_logic_vector(7 downto 0);
begin
	process(R,FFO)
	begin
	if R = '1' then
         FFO <= (others => '0');
	end if;
	end process;
	ff1	:	d_ff
	 port map
	 (B<=B,
	 R<=R,
	 CLK<=CLK,
	 D<=S(0),
	 Q<=FFO(0)
	 );
	 
	 	ff2	:	d_ff
	 port map
	 (B<=B,
	 R<=R,
	 CLK<=CLK,
	 D<=S(1),
	 Q<=FFO(1)
	 );
	 
	 	ff3	:	d_ff
	 port map
	 (B<=B,
	 R<=R,
	 CLK<=CLK,
	 D<=S(2),
	 Q<=FFO(2)
	 );
	 
	 	ff4	:	d_ff
	 port map
	 (B<=B,
	 R<=R,
	 CLK<=CLK,
	 D<=S(3),
	 Q<=FFO(3)
	 );
	 
	 	ff5	:	d_ff
	 port map
	 (B<=B,
	 R<=R,
	 CLK<=CLK,
	 D<=S(4),
	 Q<=FFO(4)
	 );
	 
	 ff6	:	d_ff
	 port map
	 (B<=B,
	 R<=R,
	 CLK<=CLK,
	 D<=S(5),
	 Q<=FFO(5)
	 );
	 
	 ff7	:	d_ff
	 port map
	 (B<=B,
	 R<=R,
	 CLK<=CLK,
	 D<=S(6),
	 Q<=FFO(6)
	 );
	 
	 ff8	:	d_ff
	 port map(
	 B<=B,
	 R<=R, 
	 CLK<=CLK,
	 D<=S(7),
	 Q<=FFO(7)
	 );
	 
	 O<=FFO;
		
end struct;