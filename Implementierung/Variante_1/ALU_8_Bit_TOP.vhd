--Einbinden einer Bibliothek für die Verwendung von std_logic_vector
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
use ieee.numeric_std.all;

----------------------------------------------------------------------------------
-- Top-Level-Entity 
----------------------------------------------------------------------------------
Entity ALU_8_Bit_TOP is
Port(
	CLK_50MHz: in std_logic;
	ALU_CLK: in std_logic;
	Daten_Eingang: in std_logic_vector(7 downto 0);
	Daten_Eingang_auf_LED: out std_logic_vector(7 downto 0);
	async_reset: in std_logic;
	ALU_Akkumulatorwert: out std_logic_vector(7 downto 0);
	R1_Registerwert: out std_logic_vector(7 downto 0);
	R2_Registerwert: out std_logic_vector(7 downto 0);
	Taster_Auswahl_Operation: in std_logic;
	Sieben_Segment_5: out std_logic_vector (6 downto 0);
	Sieben_Segment_4: out std_logic_vector (6 downto 0);
	Sieben_Segment_3: out std_logic_vector (6 downto 0);
	Bestaetigungs_LED: out std_logic
);
End ALU_8_Bit_TOP;


----------------------------------------------------------------------------------
-- Architecture
----------------------------------------------------------------------------------
Architecture Arch_ALU_8_Bit_TOP of ALU_8_Bit_TOP is
	
	signal Operation: std_logic_vector(7 downto 0);
	
	
Begin
	
	--Über die folgende Einheit legt der Nutzer fest, welche Operation in der ALU durchgeführt werden soll.
	Auswahl_Operation_1: entity work.Auswahl_Operation
		port map(CLK_50MHz, Taster_Auswahl_Operation, Sieben_Segment_5, Sieben_Segment_4, Sieben_Segment_3,
					Operation);
					
	--Die folgende Einheit sorgt dafür, dass bei Betätigung des Tasters "ALU_CLK" die Bestätigungs-LED für 1 Sekunde aufleuchtet.
	Aufleuchten_Bestaetigungs_LED_1: entity work.Aufleuchten_Bestaetigungs_LED
		port map(CLK_50MHz, ALU_CLK, Bestaetigungs_LED);
					
	--In der folgenden Einheit ist die eigentliche ALU implementiert
	ALU_8_Bit_1: entity work.ALU_8_Bit
		port map(ALU_CLK, async_reset, Daten_Eingang, Operation, ALU_Akkumulatorwert, 
					R1_Registerwert, R2_Registerwert);
					
	Daten_Eingang_auf_LED <= Daten_Eingang;
		
		
End Arch_ALU_8_Bit_TOP;





