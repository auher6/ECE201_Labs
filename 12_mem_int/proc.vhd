LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY proc IS
    PORT ( DIN                 : IN      STD_LOGIC_VECTOR(8 DOWNTO 0);
           Clock, Resetn, Run  : IN      STD_LOGIC;
           Done                : BUFFER  STD_LOGIC;
           BusWires            : BUFFER  STD_LOGIC_VECTOR(8 DOWNTO 0);
			  CLK_50 : IN STD_LOGIC);
			  
END proc;
   
ARCHITECTURE Behavior OF proc IS
   ------------------------------------------------------------------
   -- Define components --
   ------------------------------------------------------------------
   COMPONENT busmux IS
	    PORT ( DIN, G, R0, R1, R2 : IN STD_LOGIC_VECTOR(8 DOWNTO 0);
				  R3, R4, R5, R6, R7 : IN STD_LOGIC_VECTOR(8 DOWNTO 0);
           Rout : IN STD_LOGIC_VECTOR(0 TO 7);
           Gout, DINout : IN STD_LOGIC;
           BusWires : OUT STD_LOGIC_VECTOR(8 DOWNTO 0));
	end component;
	
	COMPONENT regn IS
		GENERIC ( n : INTEGER := 9);
		PORT ( R           : IN      STD_LOGIC_VECTOR(n-1 DOWNTO 0);
				Rin, Clock  : IN      STD_LOGIC;
				Q           : BUFFER  STD_LOGIC_VECTOR(n-1 DOWNTO 0));
	end component;
	
   COMPONENT addsub IS
		 PORT ( AddSub : IN STD_LOGIC;
			A, B : IN STD_LOGIC_VECTOR(8 DOWNTO 0);
			Sum : OUT STD_LOGIC_VECTOR(8 DOWNTO 0));
	end component;
	
	COMPONENT controlunit IS
		 PORT ( Clock, Resetn, Run : IN STD_LOGIC;
          IR : IN STD_LOGIC_VECTOR(1 to 9);
          IRin, DINout, Ain, Gin, Gout : OUT STD_LOGIC;
          AddSub : OUT STD_LOGIC;
          Rout, Rin : OUT STD_LOGIC_VECTOR(0 TO 7);
          Done : BUFFER STD_LOGIC);
	end component;
	
	COMPONENT debounce IS
		port(
			clk     : IN  STD_LOGIC;  --input clock
			button  : IN  STD_LOGIC;  --input signal to be debounced
			result  : OUT STD_LOGIC); --debounced signal
	end component;
	
   ------------------------------------------------------------------
   -- Define intermediate signals --
   ------------------------------------------------------------------
	signal regclk : std_logic;
	signal ROut0, ROut1, ROut2, ROut3 : std_logic_vector (8 downto 0);
	signal ROut4, ROut5, ROut6, ROut7 : std_logic_vector (8 downto 0);
	signal DINout, Gout, AddSubIn, Ain, IRin, Gin : std_logic;
	signal R0in, R1in, R2in, R3in, R4in, R5in, R6in, R7in : std_logic;
	signal GoutTOMUX, Aout, AddSubOut, MUXout: std_logic_vector (8 downto 0);
	signal FSMRin, MUXROut : std_logic_vector (7 downto 0);
	signal IRout : std_logic_vector (1 to 9);
BEGIN

	---Debounce clock
	DB: debounce port map (CLK_50, Clock, regclk);
	--regclk<=Clock;
   ------------------------------------------------------------------
   -- Connect registers (R1 - R7, A, G, IR) --
   ------------------------------------------------------------------
	--Registers
	R0: regn port map(
		Clock=>regclk,
		R=>BusWires,
		Rin=>FSMRin(7),
		Q=>ROut0
	);
	R1: regn port map(
		Clock=>regclk,
		R=>BusWires,
		Rin=>FSMRin(6),
		Q=>ROut1
	);
	R2: regn port map(
		Clock=>regclk,
		R=>BusWires,
		Rin=>FSMRin(5),
		Q=>ROut2
	);
	R3: regn port map(
		Clock=>regclk,
		R=>BusWires,
		Rin=>FSMRin(4),
		Q=>ROut3
	);
	R4: regn port map(
		Clock=>regclk,
		R=>BusWires,
		Rin=>FSMRin(3),
		Q=>ROut4
	);
	R5: regn port map(
		Clock=>regclk,
		R=>BusWires,
		Rin=>FSMRin(2),
		Q=>ROut5
	);
	R6: regn port map(
		Clock=>regclk,
		R=>BusWires,
		Rin=>FSMRin(1),
		Q=>ROut6
	);
	R7: regn port map(
		Clock=>regclk,
		R=>BusWires,
		Rin=>FSMRin(0),
		Q=>ROut7
	);
	--A
	A: regn port map(
		Clock=>regclk,
		R=>BusWires,
		Rin=>Ain,
		Q=>Aout
	);
	--G
	G: regn port map(
		Clock=>regclk,
		R=>AddSubOut,
		Rin=>Gin,
		Q=>GoutTOMUX
	);
	--IR
	IR: regn port map(
		Clock=>regclk,
		R=>DIN,
		Rin=>IRin,
		Q=>IRout
	);
   ------------------------------------------------------------------
   -- Connect bus multiplexer --
   ------------------------------------------------------------------
	--MULTIPLEXER
		BM: busmux port map
		(
			DIN => DIN, 
			G => GoutTOMUX,
			R0 => Rout0,
			R1 => Rout1,
			R2 => Rout2,
			R3 => Rout3,
			R4 => Rout4,
			R5 => Rout5,
			R6 => Rout6,
			R7 => Rout7,
         Rout => MUXRout,
         Gout => Gout,
			DINout => DINout,
         BusWires => BusWires
		);
   ------------------------------------------------------------------
   -- Connect addsub --
   ------------------------------------------------------------------
	--ADDSUB
		AS: addsub port map
		( 
		  AddSub=> AddSubIn,
		  A=> Aout,
		  B=> BusWires,
		  Sum=> AddSubOut
		);
   ------------------------------------------------------------------
   -- Connect control unit --
   ------------------------------------------------------------------
    --Control unit
		CU: controlunit port map
		(
			Clock => regclk,
			Resetn => Resetn,
			Run => Run,
         IR => IRout,
         IRin => IRin,
			DINout => DINout,
			Ain => Ain,
			Gin => Gin, 
			Gout => Gout,
         AddSub => AddSubIn,
         Rout => MUXRout,
			Rin => FSMRin,
         Done => Done
		);
END Behavior;


