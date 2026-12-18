--Einbinden einer Bibliothek für die Verwendung von std_logic_vector
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
use ieee.numeric_std.all;

----------------------------------------------------------------------------------
-- Entity 
----------------------------------------------------------------------------------
Entity ALU_8_Bit is
Port(
    CLK: in std_logic;
	 async_reset: in std_logic;
    Daten: in std_logic_vector(7 downto 0);
    Operation: in std_logic_vector(7 downto 0);
    Akkumulatorwert: out std_logic_vector(7 downto 0);
	 R1_Registerwert: out std_logic_vector(7 downto 0);
	 R2_Registerwert: out std_logic_vector(7 downto 0)
);
End ALU_8_Bit;

----------------------------------------------------------------------------------
-- Architecture
----------------------------------------------------------------------------------
Architecture Arch_ALU_8_Bit of ALU_8_Bit is

signal Verzoegerungs_Register_Wert: std_logic_vector(7 downto 0) := (others => '0');
signal Operations_Registerwert: std_logic_vector(7 downto 0) := (others => '0');
signal Steuerwort: std_logic_vector(31 downto 0) := (others => '0');
signal Speicher_Datenausgang: std_logic_vector(7 downto 0) := (others => '0');
signal Akkumulatorwert_intern: std_logic_vector(7 downto 0) := (others => '0');
signal MUX_R1_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal MUX_R2_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal R1_Ausgang_intern: std_logic_vector(7 downto 0) := (others => '0');
signal R2_Ausgang_intern: std_logic_vector(7 downto 0) := (others => '0');
signal AND_8_Bit_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal NAND_8_Bit_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal OR_8_Bit_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal NOR_8_Bit_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal XOR_8_Bit_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal XNOR_8_Bit_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal INV_8_Bit_R1_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal INV_8_Bit_R2_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal Addierer_8_Bit_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal Subtrahierer_8_Bit_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal Multiplizierer_8_Bit_Ausgang: std_logic_vector(15 downto 0) := (others => '0');
signal INV_8_Bit_Akku_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal INC_Akku_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal DEC_Akku_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal MUX_Akku_Daten_Ausgang: std_logic_vector(7 downto 0) := (others => '0');
signal MUX_D_SHR_Ausgang: std_logic:= '0';




begin

	
	Register_Steuerwerk: entity work.Register_8_Bit
		port map(CLK, '1', async_reset, '0', Operation, Operations_Registerwert, open);
	
	
	Steuerwerk_1: entity work.Steuerwerk
		port map(Operations_Registerwert, Steuerwort);
	
	
	Verzoegerungs_Register_1: entity work.Register_8_Bit
		port map(CLK, '1', async_reset, '0', Daten, Verzoegerungs_Register_Wert, open);
		
	MUX_R1: entity work.MUX_8_Bit_4x1
		port map(Steuerwort(4 downto 3), Verzoegerungs_Register_Wert, Speicher_Datenausgang, 
					Akkumulatorwert_intern, "00000000", MUX_R1_Ausgang);
					
	MUX_R2: entity work.MUX_8_Bit_4x1
		port map(Steuerwort(4 downto 3), Verzoegerungs_Register_Wert, Speicher_Datenausgang, 
					Akkumulatorwert_intern, "00000000", MUX_R2_Ausgang);
					
	Register_R1: entity work.Register_8_Bit
		port map(CLK, Steuerwort(1), async_reset, Steuerwort(0), MUX_R1_Ausgang, R1_Ausgang_intern, open);
		
	R1_Registerwert <= R1_Ausgang_intern;
	
	Register_R2: entity work.Register_8_Bit
		port map(CLK, Steuerwort(2), async_reset, Steuerwort(0), MUX_R2_Ausgang, R2_Ausgang_intern, open);
		
	R2_Registerwert <= R2_Ausgang_intern;
	
	AND_8_Bit_1: entity work.AND_8_Bit
		port map(R1_Ausgang_intern, R2_Ausgang_intern, AND_8_Bit_Ausgang);
					
	
	NAND_8_Bit_1: entity work.NAND_8_Bit
		port map(R1_Ausgang_intern, R2_Ausgang_intern, NAND_8_Bit_Ausgang);
		
	OR_8_Bit_1: entity work.OR_8_Bit
		port map(R1_Ausgang_intern, R2_Ausgang_intern, OR_8_Bit_Ausgang);
		
	NOR_8_Bit_1: entity work.NOR_8_Bit
		port map(R1_Ausgang_intern, R2_Ausgang_intern, NOR_8_Bit_Ausgang);
		
	XOR_8_Bit_1: entity work.XOR_8_Bit
		port map(R1_Ausgang_intern, R2_Ausgang_intern, XOR_8_Bit_Ausgang);
		
	XNOR_8_Bit_1: entity work.XNOR_8_Bit
		port map(R1_Ausgang_intern, R2_Ausgang_intern, XNOR_8_Bit_Ausgang);
	
	INV_8_Bit_R1_1: entity work.INV_8_Bit
		port map(R1_Ausgang_intern, INV_8_Bit_R1_Ausgang);
		
	INV_8_Bit_R2_1: entity work.INV_8_Bit
		port map(R2_Ausgang_intern, INV_8_Bit_R2_Ausgang);
		
	Addierer_8_Bit_1: entity work.Addierer_8_Bit
		port map(R1_Ausgang_intern, R2_Ausgang_intern, Addierer_8_Bit_Ausgang, open);
		
	Subtrahierer_8_Bit_1: entity work.Subtrahierer_8_Bit
		port map(R1_Ausgang_intern, R2_Ausgang_intern, Subtrahierer_8_Bit_Ausgang, open);
	
	Multiplizierer_8_Bit_1: entity work.Multiplizierer_8_Bit
		port map(R1_Ausgang_intern, R2_Ausgang_intern, Multiplizierer_8_Bit_Ausgang);
		
	INV_8_Bit_Akku_1: entity work.INV_8_Bit
		port map(Akkumulatorwert_intern, INV_8_Bit_Akku_Ausgang);
		
	INC_Akku_1: entity work.Addierer_8_Bit
		port map(Akkumulatorwert_intern, "00000001", INC_Akku_Ausgang, open);
		
	DEC_8_Bit_1: entity work.Subtrahierer_8_Bit
		port map(Akkumulatorwert_intern, "00000001", DEC_Akku_Ausgang, open);
	
	MUX_Akku_Daten: entity work.MUX_8_Bit_32x1
		port map(  s => Steuerwort(13 downto 9), 
					  D0  => R1_Ausgang_intern,
					  D1  => R2_Ausgang_intern,
					  D2  => AND_8_Bit_Ausgang,
					  D3  => NAND_8_Bit_Ausgang,
					  D4  => OR_8_Bit_Ausgang,
					  D5  => NOR_8_Bit_Ausgang,
					  D6  => XOR_8_Bit_Ausgang,
					  D7  => XNOR_8_Bit_Ausgang,
					  D8  => INV_8_Bit_R1_Ausgang,
					  D9  => INV_8_Bit_R2_Ausgang,
					  D10 => Addierer_8_Bit_Ausgang,
					  D11 => Subtrahierer_8_Bit_Ausgang,
					  D12 => Multiplizierer_8_Bit_Ausgang(7 downto 0),
					  D13 => INV_8_Bit_Akku_Ausgang,
					  D14 => INC_Akku_Ausgang,
					  D15 => DEC_Akku_Ausgang,
					  D16 => "00000000",
					  D17 => "00000000",
					  D18 => "00000000",
					  D19 => "00000000",
					  D20 => "00000000",
					  D21 => "00000000",
					  D22 => "00000000",
					  D23 => "00000000",
					  D24 => "00000000",
					  D25 => "00000000",
					  D26 => "00000000",
					  D27 => "00000000",
					  D28 => "00000000",
					  D29 => "00000000",
					  D30 => "00000000",
					  D31 => "00000000",
					  y => MUX_Akku_Daten_Ausgang);
					  
					  
	MUX_D_SHR_1: entity work.MUX_1_Bit_2x1
		port map(Steuerwort(8), '0', Akkumulatorwert_intern(7), MUX_D_SHR_Ausgang);
		
	Akkumulator_1: entity work.Schieberegister_8_Bit
		port map(Steuerwort(5), Steuerwort(7 downto 6), CLK, MUX_Akku_Daten_Ausgang, 
					MUX_D_SHR_Ausgang, '0', async_reset, Steuerwort(0), Akkumulatorwert_intern);
					
	Akkumulatorwert <= Akkumulatorwert_intern;
	
	--Speicher_1: entity work.Speicher_8_Bit_16_Adressen
	--	port map(Verzoegerungs_Register_Wert(3 downto 0), Akkumulatorwert_intern, async_reset,
	--				Steuerwort(0), CLK, Steuerwort(14), Speicher_Datenausgang);

	Speicher_1: entity work.Speicher_8_Bit_256_Adressen
		port map(Verzoegerungs_Register_Wert, Akkumulatorwert_intern, async_reset,
					Steuerwort(0), CLK, Steuerwort(14), Speicher_Datenausgang);
	


End Arch_ALU_8_Bit;