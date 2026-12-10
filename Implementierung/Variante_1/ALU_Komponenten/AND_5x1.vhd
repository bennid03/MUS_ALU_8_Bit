--Einbinden einer Bibliothek für die Verwendung von std_logic_vector
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
use ieee.numeric_std.all;

----------------------------------------------------------------------------------
-- Entity 
----------------------------------------------------------------------------------
Entity AND_5x1 is
Port(
	Operand_1_5Bit: in std_logic_vector(4 downto 0);
	Operand_2_1Bit: in std_logic;
	Ausgang: out std_logic_vector(4 downto 0)
);
End AND_5x1;


----------------------------------------------------------------------------------
-- Architecture
----------------------------------------------------------------------------------
Architecture Arch_AND_5x1 of AND_5x1 is

	Begin
	
	Ausgang(0) <= Operand_1_5Bit(0) AND Operand_2_1Bit;
	Ausgang(1) <= Operand_1_5Bit(1) AND Operand_2_1Bit;
	Ausgang(2) <= Operand_1_5Bit(2) AND Operand_2_1Bit;
	Ausgang(3) <= Operand_1_5Bit(3) AND Operand_2_1Bit;
	Ausgang(4) <= Operand_1_5Bit(4) AND Operand_2_1Bit;

End Arch_AND_5x1;