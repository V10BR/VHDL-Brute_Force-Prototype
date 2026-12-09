-- Exemplo de sequência pseudoaleatória (LFSR de 7 bits):
-- Reset:   lfsr = "0000001" (1)   | LOAD = '1' -> ref_reg = 0 (1 - 1)
-- Clock 1: lfsr = "0000010" (2)   | LOAD = '1' -> ref_reg = 1 (2 - 1)
-- Clock 2: lfsr = "0000100" (4)   | LOAD = '1' -> ref_reg = 3 (4 - 1)
-- ... (os bits deslocam e o XOR realimenta a cada pulso de clock) ...
-- Clock N: lfsr = "1101110" (110) | > 100 -> ref_reg mantém o último válido
-- Clock N+1: lfsr = "1011101" (93)| <= 100 -> ref_reg = 92 (93 - 1)
-- Usuário inicia busca (LOAD = '0'): ref_reg trava em 92 (índice da senha na ROM)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity rng is
    port(
        CLOCK, RESET_N : in  std_logic;
        LOAD           : in  std_logic;                      -- 1 = sorteando, 0 = congelado
        REF_INDEX      : out std_logic_vector(6 downto 0)    -- posição da senha (0 a 99)
    );
end rng;

architecture rtl of rng is
    signal lfsr    : std_logic_vector(6 downto 0) := "0000001";   -- o "sorteador"
    signal ref_reg : std_logic_vector(6 downto 0) := (others => '0');
begin

    process(CLOCK, RESET_N)
    begin
        if RESET_N = '0' then
            lfsr    <= "0000001";
            ref_reg <= (others => '0');

        elsif rising_edge(CLOCK) then
            -- gira os bits; o novo bit é bit6 XOR bit5
            lfsr <= lfsr(5 downto 0) & (lfsr(6) xor lfsr(5));

            -- enquanto LOAD = 1, a referência acompanha o sorteador (só valores 1 a 100)
            if LOAD = '1' and unsigned(lfsr) <= 100 then
                ref_reg <= std_logic_vector(unsigned(lfsr) - 1);
            end if;
        end if;
    end process;

    REF_INDEX <= ref_reg;

end architecture rtl;
