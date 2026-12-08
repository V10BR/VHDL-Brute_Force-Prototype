library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity seg7 is
    port(
        DIGIT : in  std_logic_vector(3 downto 0);   -- dígito de 0 a F
        SEG   : out std_logic_vector(6 downto 0)    -- segmentos g f e d c b a (0 = aceso)
    );
end seg7;

architecture rtl of seg7 is
begin
    with DIGIT select
        SEG <= "1000000" when x"0",
               "1111001" when x"1",
               "0100100" when x"2",
               "0110000" when x"3",
               "0011001" when x"4",
               "0010010" when x"5",
               "0000010" when x"6",
               "1111000" when x"7",
               "0000000" when x"8",
               "0010000" when x"9",
               "0001000" when x"A",
               "0000011" when x"B",
               "1000110" when x"C",
               "0100001" when x"D",
               "0000110" when x"E",
               "0001110" when others;   -- F
end architecture rtl;