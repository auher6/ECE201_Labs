library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity B8_register is
    Port ( 
        CLK, R  : in STD_LOGIC;
		  S	:	in STD_LOGIC_VECTOR (7 downto 0);
		  Ot	:	out STD_LOGIC_VECTOR (7 downto 0)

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
				
	ff1	:	d_ff
	 port map
	 (
	 CLK=>CLK,
	 R=>R,
	 D=>S(0),
	 Q=>Ot(0)
	 );
	 
	 	ff2	:	d_ff
	 port map
	 (
	 CLK=>CLK,
	 R=>R,
	 D=>S(1),
	 Q=>Ot(1)
	 );
	 
	 	ff3	:	d_ff
	 port map
	 (
	 CLK=>CLK,
	 R=>R,
	 D=>S(2),
	 Q=>Ot(2)
	 );
	 
	 	ff4	:	d_ff
	 port map
	 (
	 CLK=>CLK,
	 R=>R,
	 D=>S(3),
	 Q=>Ot(3)
	 );
	 
	 	ff5	:	d_ff
	 port map
	 (
	 CLK=>CLK,
	 R=>R,
	 D=>S(4),
	 Q=>Ot(4)
	 );
	 
	 ff6	:	d_ff
	 port map
	 (
	 CLK=>CLK,
	 R=>R,
	 D=>S(5),
	 Q=>Ot(5)
	 );
	 
	 ff7	:	d_ff
	 port map
	 (
	 CLK=>CLK,
	 R=>R,
	 D=>S(6),
	 Q=>Ot(6)
	 );
	 
	 ff8	:	d_ff
	 port map
	 (
	 CLK=>CLK,
	 R=>R, 
	 D=>S(7),
	 Q=>Ot(7)
	 );
	 	

		
end struct;