library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

entity B8_Accumulator is
    Port ( 
        A  : in STD_LOGIC_VECTOR(7 DOWNTO 0);
		  Reset, CLK, CLK50 : in STD_LOGIC;  
		  Cout, OFlow : out STD_LOGIC;
		  Aout1, Aout2, Sout1, Sout2 : out STD_LOGIC_VECTOR(6 DOWNTO 0);
		  SUM	: out STD_LOGIC_VECTOR (7 downto 0)

    );
end B8_Accumulator;

architecture struct of B8_ACCUMULATOR is

component d_ff is
PORT(
        CLK, R, D : in STD_LOGIC;
		  Q	:	out STD_LOGIC
);
end component;

component overflow is
PORT (
        A : in  std_logic_vector(7 downto 0); 
        B : in  std_logic_vector(7 downto 0); 
        Sum : in std_logic_vector(7 downto 0); 
        Outp : out std_logic 
);
end component;

component hex7seg is

PORT(
			hex     : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
          display : OUT STD_LOGIC_VECTOR(0 TO 6)
);
end component;

component B8_register is

PORT(
        CLK, R : in STD_LOGIC;
		  S	:	in STD_LOGIC_VECTOR (7 downto 0);
		  Ot	:	out STD_LOGIC_VECTOR (7 downto 0)
);
end component;

component debounce is
  PORT (
    clk     : IN  STD_LOGIC;  --input clock
    button  : IN  STD_LOGIC;  --input signal to be debounced
    result  : OUT STD_LOGIC); --debounced signal
	end component;
	
component bit_adder8
	PORT(
        A : in  STD_LOGIC_VECTOR(7 downto 0);
		  B : in  STD_LOGIC_VECTOR(7 downto 0);
        O : out STD_LOGIC_VECTOR(7 downto 0);
		  Cout: out STD_LOGIC;
		  CIN: in STD_LOGIC
    );
end component;
	
	signal regclk, carryout, outx, FFO1, FFO2 : std_logic;
	signal out1, out2, out3 :std_logic_vector(7 downto 0);
	
	
begin
		DebounceClock: debounce PORT MAP(CLK50, CLK, regclk);
		 
		Reg1: B8_Register PORT MAP (
			CLK=>regclk,
			R=>Reset,
			S=>A,
			Ot=>out1
		
		);
		
			BinAdd: bit_adder8 PORT MAP (
			A=>out1,
			B=>out3,
			O=>out2,
			Cout=>carryout,
			CIN=>'0'
		);
		
		Reg2: B8_Register PORT MAP (
			CLK=>regclk,
			R=>Reset,
			S=>out2,
			Ot=>out3
		
		);
		

		
		Over: overflow port map (
			A=>out1,
			B=>out3,
			Sum=>out2,
			Outp=>Outx
			);
			
		DFF1: d_ff port map (
			CLK=>regclk,
			R=>Reset,
			D=>carryout,
			Q=>FFO2
		);
		
		DFF2: d_ff port map (
			CLK=>regclk,
			R=>Reset,
			D=>Outx,
			Q=>FFO1
		);
			
		
		 dispA1: hex7seg PORT MAP (
		 hex(0)=>A(0),
		 hex(1)=>A(1),
		 hex(2)=>A(2),
		 hex(3)=>A(3),
		 display=>Aout1
		 );
		 
		 dispA2: hex7seg PORT MAP (
		 hex(0)=>A(4),
		 hex(1)=>A(5),
		 hex(2)=>A(6),
		 hex(3)=>A(7),
		 display=>Aout2
		 );
		 
		 dispB1: hex7seg PORT MAP (
		 hex(0)=>out3(0),
		 hex(1)=>out3(1),
		 hex(2)=>out3(2),
		 hex(3)=>out3(3),
		 display=>Sout1
		 );
		 
		 dispB2: hex7seg PORT MAP (
		 hex(0)=>out3(4),
		 hex(1)=>out3(5),
		 hex(2)=>out3(6),
		 hex(3)=>out3(7),
		 display=>Sout2
		 );
		 
		 
		 Cout<=FFO2;
		 OFlow<=FFO1;
		 SUM<=Out2;
		 
		 
end struct;