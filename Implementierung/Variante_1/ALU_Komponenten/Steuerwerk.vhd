--Einbinden einer Bibliothek für die Verwendung von std_logic_vector
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
use ieee.numeric_std.all;

----------------------------------------------------------------------------------
-- Entity 
----------------------------------------------------------------------------------
Entity Steuerwerk is
Port(
	Operation: in std_logic_vector(7 downto 0);
	Steuerwort: out std_logic_vector(31 downto 0)
);
End Steuerwerk;


----------------------------------------------------------------------------------
-- Architecture
----------------------------------------------------------------------------------
Architecture Arch_Steuerwerk of Steuerwerk is

	signal Operant: std_logic;
	signal s: std_logic_vector(4 downto 0);

	
	Begin
	
	Operant <= not ((Operation(7) OR Operation(6)) OR Operation(5));
	
	AND_5x1: entity work.AND_5x1
		port map(Operation(4 downto 0), Operant, s);

	MUX_32_Bit_32x1: entity work.MUX_32_Bit_32x1
		port map(
		  s => s,
		  D0  => x"00000000",
		  D1  => x"00000001",
		  D2  => x"00000002",
		  D3  => x"0000000a",
		  D4  => x"00000012",
		  D5  => x"00000004",
		  D6  => x"0000000c",
		  D7  => x"00000014",
		  D8  => x"000000e0",
		  D9  => x"000002e0",
		  D10 => x"00004000",
		  D11 => x"000004e0",
		  D12 => x"000006e0",
		  D13 => x"000008e0",
		  D14 => x"00000ae0",
		  D15 => x"00000ce0",
		  D16 => x"00000ee0",
		  D17 => x"000010e0",
		  D18 => x"000012e0",
		  D19 => x"00001ae0",
		  D20 => x"000014e0",
		  D21 => x"000016e0",
		  D22 => x"000018e0",
		  D23 => x"000000a0",
		  D24 => x"00000060",
		  D25 => x"00000160",
		  D26 => x"00001ce0",
		  D27 => x"00001ee0",
		  D28 => x"00000000",
		  D29 => x"00000000",
		  D30 => x"00000000",
		  D31 => x"00000000",
		  y => Steuerwort);

End Arch_Steuerwerk;